((environment
  name: (curly_group_text) @env_name
  (#eq? @env_name "minted")
  (begin
    (curly_group_text) @lang)
  (content) @injection.content)
 (#eq? @lang "rust")
 (#set! injection.language "rust"))

((environment
  name: (curly_group_text) @env_name
  (#eq? @env_name "rustcode")
  (content) @injection.content)
 (#set! injection.language "rust"))

((environment
  name: (curly_group_text) @env_name
  (#eq? @env_name "rustcodelinenos")
  (content) @injection.content)
 (#set! injection.language "rust"))

((generic_command
  command: (command_name) @cmd
  (#eq? @cmd "rustinline")
  (curly_group) @injection.content)
 (#set! injection.language "rust"))
