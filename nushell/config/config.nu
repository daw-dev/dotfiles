$env.config.show_banner = false
$env.EDITOR = "nvim"
$env.VISUAL = "nvim"

alias grep = grep --color=always
alias eza = eza --icons --git-ignore
alias cat = bat

source "completion/cargo.nu"
source "completion/jujutsu.nu"
source "completion/git.nu"
source "completion/starship.nu"
use "completion/docker.nu"

source "kathara-helpers.nu"
source "yazi.nu"
source "custom-cd.nu"

# let fish_completer = {|spans|
#   fish --command $"complete '--do-complete=($spans | str replace --all "'" "\\'" | str join ' ')'"
#     | from tsv --flexible --noheaders --no-infer
#     | rename value description
#     | update value {|row|
#       let value = $row.value
#       let need_quote = ['\' ',' '[' ']' '(' ')' ' ' '\t' "'" '"' "`"] | any {$in in $value}
#       if ($need_quote and ($value | path exists)) {
#         let expanded_path = if ($value starts-with ~) {$value | path expand --no-symlink} else {$value}
#         $'"($expanded_path | str replace --all "\"" "\\\"")"'
#       } else {$value}
#   }
# }
#
# $env.config = {
#   completions: {
#     external: {
#       enable: true
#       completer: $fish_completer
#     }
#   }
# }

def paruq [] {
  paru -Qe | parse -r `^(?<package>[\w-]+)\s(?<version>\d+\.\d+(?:\.\d+)?(?:-\d+)?)$`
}

$env.config.keybindings ++= [
  {
    name: toggle_sudo
    modifier: control_shift
    keycode: char_g
    mode: [emacs vi_insert vi_normal]
    event: {
        send: executehostcommand
        cmd: "let cmd = (commandline); commandline edit (if $cmd starts-with sudo { $cmd | str replace -r '^sudo ' '' } else { 'sudo ' ++ $cmd });"
    }
  }
]

$env.PATH ++= [("~/.cargo/bin" | path expand), ("~/.local/bin" | path expand)]

alias gay = agy
