// Waterfox user preferences (loaded on every startup; Waterfox never overwrites this file).
// Derived from the live profile at ~/.waterfox/nwmkCbqi.Profile 1/prefs.js and Invalidprefs.js.
// To change a setting, edit this file or use about:config, then restart Waterfox.
// Runtime state, telemetry/client IDs, cached timestamps and private databases are intentionally excluded.

// ---------------------------------------------------------------------------
// Appearance & theme (Waterfox Photon / smoke / dark)
// ---------------------------------------------------------------------------
user_pref("browser.theme.waterfox.browserStyle", "photon");
user_pref("browser.theme.waterfox.color", "smoke");
user_pref("browser.theme.waterfox.mode", "dark");
user_pref("extensions.activeThemeID", "firefox-compact-dark@mozilla.org");
user_pref("layout.css.prefers-color-scheme.content-override", 0); // always dark content
user_pref("browser.uidensity", 0);                                 // normal UI density

// Vertical tabs + sidebar layout (toolbar and sidebar button order).
user_pref("sidebar.verticalTabs", true);
user_pref("sidebar.main.tools", "aichat,history,bookmarks,opentabs");
user_pref("browser.tabs.verticalTabs.tree.autoAttach", 2);
user_pref("browser.uiCustomization.state", "{\"placements\":{\"widget-overflow-fixed-list\":[],\"unified-extensions-area\":[],\"nav-bar\":[\"sidebar-button\",\"back-button\",\"forward-button\",\"stop-reload-button\",\"customizableui-special-spring1\",\"vertical-spacer\",\"urlbar-container\",\"waterfox-blocker-toolbar-button\",\"customizableui-special-spring2\",\"downloads-button\",\"fxa-toolbar-menu-button\",\"reset-pbm-toolbar-button\",\"unified-extensions-button\",\"firefox-view-button\",\"alltabs-button\"],\"toolbar-menubar\":[\"menubar-items\"],\"TabsToolbar\":[],\"vertical-tabs\":[\"tabbrowser-tabs\"],\"PersonalToolbar\":[\"import-button\",\"personal-bookmarks\"],\"status-bar\":[\"screenshot-button\",\"zoom-controls\",\"fullscreen-button\",\"status-text\"]},\"seen\":[\"reset-pbm-toolbar-button\",\"waterfox-feeds-button\",\"developer-button\",\"screenshot-button\"],\"dirtyAreaCache\":[\"nav-bar\",\"vertical-tabs\",\"status-bar\",\"toolbar-menubar\",\"TabsToolbar\",\"PersonalToolbar\"],\"currentVersion\":25,\"newElementCount\":2}");

// ---------------------------------------------------------------------------
// New tab page (clean, no highlights or top sites)
// ---------------------------------------------------------------------------
user_pref("browser.newtabpage.activity-stream.feeds.section.highlights", false);
user_pref("browser.newtabpage.activity-stream.feeds.topsites", false);
user_pref("browser.newtabpage.activity-stream.hideLogo", true);
user_pref("browser.newtabpage.activity-stream.newtabWallpapers.customWallpaper.theme", "dark");
user_pref("browser.newtabpage.activity-stream.newtabWallpapers.user.enabled", true);

// ---------------------------------------------------------------------------
// Search & privacy
// ---------------------------------------------------------------------------
user_pref("browser.urlbar.placeholderName", "DuckDuckGo");
user_pref("browser.urlbar.placeholderName.private", "DuckDuckGo");
user_pref("browser.search.region", "TN");
user_pref("browser.contentblocking.category", "standard");
user_pref("privacy.clearOnShutdown_v2.formdata", true);

// Opt out of telemetry, studies, discovery and default-browser nags.
user_pref("app.shield.optoutstudies.enabled", false);
user_pref("browser.crashReports.unsubmittedCheck.autoSubmit2", false);
user_pref("browser.discovery.enabled", false);
user_pref("browser.shell.checkDefaultBrowser", false);
user_pref("datareporting.healthreport.uploadEnabled", false);
user_pref("datareporting.policy.dataSubmissionEnabled", false);
user_pref("termsofuse.bypassNotification", true);

// ---------------------------------------------------------------------------
// Downloads & devtools
// ---------------------------------------------------------------------------
user_pref("browser.download.lastDir", "/home/omega/Pictures");
user_pref("devtools.toolbox.host", "right");
user_pref("devtools.toolbox.selectedTool", "webconsole");
