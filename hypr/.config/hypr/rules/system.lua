-- Floating windows
hl.window_rule({ match = { tag = "floating-window" }, float = true })
hl.window_rule({ match = { tag = "floating-window" }, center = true })
hl.window_rule({ match = { tag = "floating-window" }, size = { 800, 700 } })

hl.window_rule({ match = { class = "(org.omega.bluetui|org.omega.impala|org.omega.wiremix|org.omega.btop|org.omega.terminal|org.omega.bash|org.gnome.NautilusPreviewer|org.gnome.Evince|com.gabm.satty|Omega|About|TUI.float|imv|mpv)" }, tag =
"+floating-window" })
 hl.window_rule({ match = { class = "(xdg-desktop-portal-gtk)", title = "^(Open.*Files?|Open [F|f]older.*|Save.*Files?|Save.*Image.*|Save.*As|Save|All Files|.*wants to [open|save].*|[C|c]hoose.*)" }, tag =
 "+floating-window" })
 hl.window_rule({ match = { class = "thunar", title = "^(File.*Operation.*)" }, tag =
 "+floating-window" })
hl.window_rule({ match = { class = "org.gnome.Calculator" }, float = true })
hl.window_rule({
match = {
class= "^(org\\.localsend\\.localsend_app|localsend|Share)$"}, 
  float = true,
  center = true,
  size = { 1100, 700 },

})
