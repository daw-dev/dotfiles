local pref_by_location = require("pref-by-location")
pref_by_location:setup({
  prefs = {
    { location = ".*/Downloads", sort = { "btime", reverse = true, dir_first = true }, linemode = "btime" },
  },
})
