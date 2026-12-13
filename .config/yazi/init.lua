require("full-border"):setup {
  -- Available values: ui.Border.PLAIN, ui.Border.ROUNDED
  -- ya pkg add yazi-rs/plugins:full-border
  type = ui.Border.ROUNDED,
}

require("whoosh"):setup {
  jump_notify = false,
  keys = "0123456789abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ",
  bookmarks_path = os.getenv("HOME") .. "/.config/yazi/plugins/whoosh.yazi/bookmarks",
  home_alias_enabled = true,
  path_truncate_enabled = false,
  path_max_depth = 3,
  fzf_path_truncate_enabled = false,
  fzf_path_max_depth = 5,
}

require("relative-motions"):setup({
  show_numbers = "relative",
  show_motion = true,
  enter_mode = "first"
})

-- show disk in status bar
-- https://github.com/sxyazi/yazi/issues/2493#issuecomment-2875924677
Status:children_add(function()
    local command = "df -kh .|awk '!/^Filesystem/{printf \" %s / %s \", $3, $4}'"
    local info = ui.Span(io.popen(command):read('*a')):fg("green")
    return info
end, 1500, Header.RIGHT)

