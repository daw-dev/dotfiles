def get-devices [] {
  if ("lab.conf" | path exists) {
    open lab.conf | lines | where $it != "" | parse -r "^(?<device>\\w+)\\[.*$" | uniq
  } else {
    []
  }
}

def run-terminals [] {
  get-devices | where device != "wireshark" | each {|dev| job spawn { ghostty -e kathara connect -l $dev.device }};
}

def get-devices-names [] {
  get-devices | get device | 
}

def run-terminal [...dev: string@get-devices-names] {
  $dev | each { |dev| job spawn { ghostty -e kathara connect -l $dev } }
}
