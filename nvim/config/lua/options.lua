require "nvchad.options"

-- add yours here!

local o = vim.o
o.cursorlineopt ='both' -- to enable cursorline!
o.scrolloff = 5
o.sidescrolloff = 25
o.winborder = 'rounded'
o.title = true
o.titlestring = [[%{v:progname}: %f %h%m%r%w]]
o.wrap = false
o.spell = true
o.spelllang = "en_us,it"
