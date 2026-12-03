#!/usr/bin/env nu

# Modular dotfiles installer driven by <program>/install-info.toml manifests.
def main [
  ...programs: string      # Specific program folders to install
  --all (-a)               # Install all programs that define install-info.toml
  --only-links (-l)        # Only create config symlinks (skip packages and hooks)
  --no-packages            # Skip package installation
  --no-hooks               # Skip post_install hooks
  --dry-run (-n)           # Print planned actions without making changes
  --list                   # List available programs and exit
] {
  let root = $env.FILE_PWD
  let registry = discover-programs $root

  if $list {
    print "Available programs:"
    for name in ($registry | columns | sort) {
      print $"  - ($name)"
    }
    return
  }

  let requested = if $all {
    $registry | columns | sort
  } else {
    $programs
  }

  if ($requested | is-empty) {
    print "Usage: nu install.nu [--all | <program>...] [--only-links] [--no-packages] [--no-hooks] [--dry-run] [--list]"
    print ""
    print "Available programs:"
    for name in ($registry | columns | sort) {
      print $"  - ($name)"
    }
    return
  }

  let ordered = resolve-order $requested $registry
  print $"Install order: ($ordered | str join ' -> ')"

  if (not $only_links) and (not $no_packages) {
    install-packages $ordered $registry $dry_run
  }

  for prog in $ordered {
    let info = ($registry | get $prog)
    apply-links $root $prog $info.links $dry_run
  }

  if (not $only_links) and (not $no_hooks) {
    for prog in $ordered {
      let info = ($registry | get $prog)
      run-hooks $root $prog $info.hooks.post_install $dry_run
    }
  }

  print "Done."
}

def discover-programs [root: path] {
  let manifests = glob ($root | path join "*" "install-info.toml")
  mut registry = {}

  for manifest in $manifests {
    let prog_dir = ($manifest | path dirname)
    let name = ($prog_dir | path basename)
    let raw = (open $manifest)

    let deps = ($raw | get -o depends_on | default [])
    let pkg_section = ($raw | get -o packages | default {})
    let arch_pkgs = ($pkg_section | get -o arch | default [])
    let aur_pkgs = ($pkg_section | get -o aur | default [])
    let links = ($raw | get -o links | default {})
    let hooks_section = ($raw | get -o hooks | default {})
    let post_install = ($hooks_section | get -o post_install | default [])

    $registry = ($registry | upsert $name {
      depends_on: $deps
      packages: {
        arch: $arch_pkgs
        aur: $aur_pkgs
      }
      links: $links
      hooks: {
        post_install: $post_install
      }
    })
  }

  $registry
}

def resolve-order [requested: list<string>, registry: record] {
  mut state = { visited: [], visiting: [], order: [] }

  for prog in $requested {
    $state = (visit-program $prog $registry $state)
  }

  $state.order
}

def visit-program [name: string, registry: record, state: record] {
  if $name in $state.visited {
    return $state
  }

  if not ($name in ($registry | columns)) {
    error make { msg: $"Unknown program '($name)'. Run with --list to see available programs." }
  }

  if $name in $state.visiting {
    error make { msg: $"Dependency cycle detected involving '($name)'." }
  }

  mut next = ($state | upsert visiting ($state.visiting | append $name))
  let deps = ($registry | get $name | get depends_on)

  for dep in $deps {
    $next = (visit-program $dep $registry $next)
  }

  {
    visited: ($next.visited | append $name)
    visiting: ($next.visiting | where $it != $name)
    order: ($next.order | append $name)
  }
}

def install-packages [ordered: list<string>, registry: record, dry_run: bool] {
  let arch_pkgs = ($ordered | each {|p| $registry | get $p | get packages.arch } | flatten | uniq)
  let aur_pkgs = ($ordered | each {|p| $registry | get $p | get packages.aur } | flatten | uniq)

  if not ($arch_pkgs | is-empty) {
    print $"Official packages \(pacman\): ($arch_pkgs | str join ' ')"
    if not $dry_run {
      if (which pacman | is-empty) {
        error make { msg: "pacman not found; cannot install Arch packages." }
      }
      sudo pacman -S --needed ...$arch_pkgs
    }
  }

  if not ($aur_pkgs | is-empty) {
    let aur_helper = if not (which paru | is-empty) {
      "paru"
    } else if not (which yay | is-empty) {
      "yay"
    } else {
      ""
    }

    print $"AUR packages: ($aur_pkgs | str join ' ')"
    if not $dry_run {
      if ($aur_helper | is-empty) {
        error make { msg: "No AUR helper (paru or yay) found. Run ./bootstrap.sh or install paru first." }
      }
      ^$aur_helper -S --needed ...$aur_pkgs
    }
  }
}

def apply-links [root: path, prog: string, links: record, dry_run: bool] {
  if ($links | is-empty) {
    return
  }

  let timestamp = (date now | format date "%Y%m%d%H%M%S")

  for entry in ($links | transpose src dest) {
    let src_path = ($root | path join $prog $entry.src)
    let dest_path = ($entry.dest | path expand --no-symlink)

    if not ($src_path | path exists) {
      error make { msg: $"Source path missing for ($prog): ($src_path)" }
    }

    if ($dest_path | path exists --no-symlink) {
      let current_type = ($dest_path | path type)
      if $current_type == "symlink" {
        let current_target = (^readlink $dest_path | str trim)
        if $current_target == $src_path {
          print $"[ok] ($dest_path) -> ($src_path)"
          continue
        }
      }

      let backup_path = $"($dest_path).bak.($timestamp)"
      print $"[backup] ($dest_path) -> ($backup_path)"
      if not $dry_run {
        mv $dest_path $backup_path
      }
    }

    print $"[link] ($dest_path) -> ($src_path)"
    if not $dry_run {
      mkdir ($dest_path | path dirname)
      ^ln -sfn $src_path $dest_path
    }
  }
}

def run-hooks [root: path, prog: string, hooks: list<string>, dry_run: bool] {
  if ($hooks | is-empty) {
    return
  }

  let prog_dir = ($root | path join $prog)
  for cmd in $hooks {
    print $"[hook:($prog)] ($cmd)"
    if not $dry_run {
      do {
        cd $prog_dir
        nu -c $cmd
      }
    }
  }
}
