def "nu-complete cd" [place: record] {
    let query = ($place.command | last)

    # TODO: use eza
    let defaults = ls -f
      | where type == dir
      | get name
      | each {|name|
          let base = ($name | path basename) ++ '/'
          let fixed_base = if ($base | str contains " ") { $"'($base)'" } else { $base }
          {
            description: $name,
            value: $fixed_base,
            display_override: $base,
          }
        };

    if ($query | is-empty) {
        return $defaults
    }

    try {
        let matches = ^zoxide query --list $query 
          | lines
          | parse -r $"\(?<description>\(?i)^.*/\(?<value>($query)[^/]*))$"
          | uniq-by value
          | insert display_override {|row| $row.value }
          # TODO: use eza
          | update value {|row| if ($row.value | str contains " ") { $"'($row.value)'" } else { $row.value }};

        ($matches | where ($it.description not-in ($defaults | each {|val| $val.description}))) ++ $defaults
    } catch {
        []
    }
}

# Jump to a directory using only keywords.
def --env --wrapped __zoxide_z [...rest: string@"nu-complete cd"] {
  let path = match $rest {
    [] => {'~'},
    [ '-' ] => {'-'},
    [ $arg ] if ($arg | path expand | path type) == 'dir' => {$arg}
    _ => {
      zoxide query --exclude $env.PWD -- ...$rest | str trim -r -c "\n"
    }
  }
  cd $path
}

# Jump to a directory using interactive search.
def --env --wrapped __zoxide_zi [...rest:string] {
  cd $'(zoxide query --interactive -- ...$rest | str trim -r -c "\n")'
}

alias cd = __zoxide_z
alias cdi = __zoxide_zi
