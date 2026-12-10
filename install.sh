#!/usr/bin/env sh
# Installs Draculinho for the apps you pick.
#   ./install.sh                 interactive menu
#   ./install.sh zed ghostty     install only these
#   ./install.sh all
# Works from a checkout or piped from curl (files come from GitHub main).
set -eu

RAW="https://raw.githubusercontent.com/eduardoborges/draculinho/main/themes"
HERE="$(cd "$(dirname "$0")" 2>/dev/null && pwd || pwd)"
CFG="${XDG_CONFIG_HOME:-$HOME/.config}"
APPS="vscode zed ghostty rex herdr claude-code grok chrome opencode lazygit lazydocker xcode android-studio slack luvus btop druk spotifast wallpaper"

# theme <app> <file>: prints the local path of a theme file, downloading it when there is no checkout.
theme() {
  if [ -f "$HERE/themes/$1/$2" ]; then
    printf '%s\n' "$HERE/themes/$1/$2"
  else
    tmp="$(mktemp)"
    curl -fsSL "$RAW/$1/$2" -o "$tmp"
    printf '%s\n' "$tmp"
  fi
}

say() { printf '  %s\n' "$*"; }

install_vscode() {
  for bin in code cursor codium; do
    if command -v "$bin" >/dev/null 2>&1; then
      "$bin" --install-extension eduardoborges.draculinho >/dev/null && say "$bin: extension installed"
      found=1
    fi
  done
  [ "${found:-}" ] || say "no code/cursor/codium CLI found. Search for Draculinho in the extension panel."
}

install_zed() {
  mkdir -p "$CFG/zed/themes"
  cp "$(theme zed draculinho.json)" "$CFG/zed/themes/draculinho.json"
  say "copied to $CFG/zed/themes/. Pick it with cmd+k cmd+t or set \"theme\": \"Draculinho\"."
}

install_ghostty() {
  mkdir -p "$CFG/ghostty/themes"
  cp "$(theme ghostty draculinho)" "$CFG/ghostty/themes/draculinho"
  conf="$CFG/ghostty/config"
  touch "$conf"
  if grep -qE '^theme *=' "$conf"; then
    sed -i.bak -E 's/^theme *=.*/theme = draculinho/' "$conf" && rm -f "$conf.bak"
  else
    printf 'theme = draculinho\n' >> "$conf"
  fi
  say "theme = draculinho set in $conf. Reload Ghostty (cmd+shift+, on macOS)."
}

# Rex names an imported theme after the file, so the copy has to be called Draculinho.
install_rex() {
  dir="$CFG/rex/themes"
  mkdir -p "$dir"
  cp "$(theme rex Draculinho)" "$dir/Draculinho"
  if command -v rex >/dev/null 2>&1 && rex --autostart=false do client.theme.import path="$dir/Draculinho" >/dev/null 2>&1; then
    say "imported and selected in Rex."
  else
    say "copied to $dir/. In Rex, open Settings > Themes > Import Theme, press cmd+shift+g and paste that path."
  fi
}

install_herdr() {
  conf="$CFG/herdr/config.toml"
  mkdir -p "$CFG/herdr"
  touch "$conf"
  if grep -q '^\[theme\.custom\]' "$conf"; then
    say "$conf already has [theme.custom]. Merge $RAW/herdr/draculinho.toml by hand."
    return
  fi
  src="$(theme herdr draculinho.toml)"
  if grep -q '^\[theme\]' "$conf"; then
    sed -i.bak -E '/^\[theme\]/,/^\[/ s/^name *=.*/name = "dracula"/' "$conf" && rm -f "$conf.bak"
    { printf '\n'; sed -n '/^\[theme\.custom\]/,$p' "$src"; } >> "$conf"
  else
    { printf '\n'; grep -v '^#' "$src"; } >> "$conf"
  fi
  say "[theme.custom] added to $conf on top of dracula."
  if command -v herdr >/dev/null 2>&1; then
    herdr config check >/dev/null 2>&1 || say "warning: herdr config check failed, review $conf"
    herdr server reload-config >/dev/null 2>&1 && say "herdr reloaded" || say "start herdr to see it"
  fi
}

install_claude_code() {
  dir="${CLAUDE_CONFIG_DIR:-$HOME/.claude}"
  mkdir -p "$dir/themes"
  cp "$(theme claude-code draculinho.json)" "$dir/themes/draculinho.json"
  settings="$dir/settings.json"
  if command -v python3 >/dev/null 2>&1; then
    python3 - "$settings" <<'PY'
import json, sys, os
p = sys.argv[1]
d = json.load(open(p)) if os.path.exists(p) else {}
d["theme"] = "custom:draculinho"
json.dump(d, open(p, "w"), indent=2); open(p, "a").write("\n")
PY
    say "theme set to custom:draculinho in $settings. Takes effect on the next session."
  else
    say "copied to $dir/themes/. Pick Draculinho with /theme."
  fi
}

# toml_set <file> <section> <key> <value>: sets key = value inside [section], adding the section or the key when missing.
toml_set() {
  tmp="$(mktemp)"
  if ! grep -q "^\[$2\]" "$1"; then
    cp "$1" "$tmp"
    [ -s "$1" ] && printf '\n' >> "$tmp"
    printf '[%s]\n%s = %s\n' "$2" "$3" "$4" >> "$tmp"
  elif sed -n "/^\[$2\]/,/^\[/p" "$1" | grep -qE "^$3 *="; then
    sed -E "/^\[$2\]/,/^\[/ s|^$3 *=.*|$3 = $4|" "$1" > "$tmp"
  else
    sed "/^\[$2\]/a\\
$3 = $4
" "$1" > "$tmp"
  fi
  cat "$tmp" > "$1"
  rm -f "$tmp"
}

install_grok() {
  conf="${GROK_HOME:-$HOME/.grok}/config.toml"
  mkdir -p "$(dirname "$conf")"
  touch "$conf"
  toml_set "$conf" ui theme '"terminal"'
  toml_set "$conf" features terminal_theme true
  say "theme = \"terminal\" set in $conf. Grok takes its colors from the terminal, so run it in Ghostty with Draculinho. Restart Grok."
}

install_chrome() {
  dest="$CFG/draculinho/chrome"
  mkdir -p "$dest"
  cp "$(theme chrome manifest.json)" "$dest/manifest.json"
  say "saved to $dest. Open chrome://extensions, turn on Developer mode, click Load unpacked and pick that folder."
}

install_opencode() {
  mkdir -p "$CFG/opencode/themes"
  cp "$(theme opencode draculinho.json)" "$CFG/opencode/themes/draculinho.json"
  conf="$CFG/opencode/opencode.json"
  if command -v python3 >/dev/null 2>&1; then
    python3 - "$conf" <<'PY'
import json, sys, os
p = sys.argv[1]
d = json.load(open(p)) if os.path.exists(p) else {"$schema": "https://opencode.ai/config.json"}
d["theme"] = "draculinho"
json.dump(d, open(p, "w"), indent=2); open(p, "a").write("\n")
PY
    say "theme set to draculinho in $conf."
  else
    say "copied to $CFG/opencode/themes/. Set \"theme\": \"draculinho\" in opencode.json."
  fi
}

# yaml_theme <app> <dir>: writes the config when it is empty, otherwise leaves it alone and says so.
yaml_theme() {
  conf="$2/config.yml"
  mkdir -p "$2"
  if [ -s "$conf" ] && ! grep -q 'Draculinho' "$conf"; then
    say "$conf already has content. Merge $RAW/$1/config.yml under gui: by hand."
    return
  fi
  cp "$(theme "$1" config.yml)" "$conf"
  say "written to $conf"
}

install_lazygit() {
  case "$(uname)" in Darwin) dir="$HOME/Library/Application Support/lazygit" ;; *) dir="$CFG/lazygit" ;; esac
  [ -d "$CFG/lazygit" ] && dir="$CFG/lazygit"
  yaml_theme lazygit "$dir"
}

install_lazydocker() {
  case "$(uname)" in Darwin) dir="$HOME/Library/Application Support/lazydocker" ;; *) dir="$CFG/lazydocker" ;; esac
  [ -d "$CFG/lazydocker" ] && dir="$CFG/lazydocker"
  yaml_theme lazydocker "$dir"
}

install_xcode() {
  dir="$HOME/Library/Developer/Xcode/UserData/FontAndColorThemes"
  mkdir -p "$dir"
  cp "$(theme xcode Draculinho.xccolortheme)" "$dir/Draculinho.xccolortheme"
  defaults write com.apple.dt.Xcode XCFontAndColorCurrentDarkTheme Draculinho.xccolortheme 2>/dev/null
  say "installed. Restart Xcode, or pick it in Settings > Themes. Fonts point to Dank Mono."
}

install_android_studio() {
  found=
  for d in "$HOME/Library/Application Support/Google"/AndroidStudio* "$CFG"/Google/AndroidStudio*; do
    [ -d "$d" ] || continue
    mkdir -p "$d/colors"
    cp "$(theme jetbrains Draculinho.icls)" "$d/colors/Draculinho.icls"
    say "copied to $d/colors/"
    found=1
  done
  [ "$found" ] || say "no Android Studio config dir found. Import themes/jetbrains/Draculinho.icls in Settings > Editor > Color Scheme."
  [ "$found" ] && say "pick Draculinho in Settings > Editor > Color Scheme."
}

install_slack() {
  str="$(cat "$(theme slack draculinho.txt)")"
  if command -v pbcopy >/dev/null 2>&1; then printf '%s' "$str" | pbcopy; say "theme string copied to the clipboard."; fi
  say "Slack > Preferences > Themes > Custom theme, paste: $str"
}

install_luvus() {
  src="$(theme luvus draculinho.toml)"
  if command -v luvus >/dev/null 2>&1; then
    luvus theme install "$src" --yes >/dev/null && luvus theme use draculinho >/dev/null && say "installed and selected in Luvus."
  else
    mkdir -p "$HOME/.luvus/themes"
    cp "$src" "$HOME/.luvus/themes/draculinho.toml"
    say "copied to ~/.luvus/themes/. Run luvus theme use draculinho."
  fi
}

install_btop() {
  mkdir -p "$CFG/btop/themes"
  cp "$(theme btop draculinho.theme)" "$CFG/btop/themes/draculinho.theme"
  conf="$CFG/btop/btop.conf"
  touch "$conf"
  if grep -qE '^color_theme *=' "$conf"; then
    # btop.conf is often a symlink into dotfiles, and sed -i on macOS refuses those.
    tmp="$(mktemp)"
    sed -E 's|^color_theme *=.*|color_theme = "draculinho"|' "$conf" > "$tmp"
    cat "$tmp" > "$conf"
    rm -f "$tmp"
  else
    printf 'color_theme = "draculinho"\n' >> "$conf"
  fi
  say "color_theme set in $conf. Restart btop."
}

install_druk() {
  mkdir -p "$CFG/druk/extensions/draculinho"
  cp "$(theme druk extension.json)" "$CFG/druk/extensions/draculinho/extension.json"
  say "copied to $CFG/druk/extensions/draculinho/. Press r in the extensions panel and pick Draculinho."
}

install_spotifast() {
  case "$(uname)" in Darwin) dir="$HOME/Library/Application Support/me.paolino.spotifast/themes" ;; *) dir="$CFG/spotifast/themes" ;; esac
  mkdir -p "$dir"
  cp "$(theme spotifast Draculinho.json)" "$dir/Draculinho.json"
  command -v spotifast >/dev/null 2>&1 && spotifast reload-themes >/dev/null 2>&1 || true
  say "copied to $dir/. Pick Draculinho in Settings > Appearance > Theme."
}

install_wallpaper() {
  name="${WALLPAPER:-dots}"
  if [ "$(uname)" != Darwin ]; then
    say "only macOS is automated. Set themes/wallpaper/$name.png in your desktop settings."
    return
  fi
  dest="$CFG/draculinho/wallpaper/$name.png"
  mkdir -p "$(dirname "$dest")"
  cp "$(theme wallpaper "$name.png")" "$dest"
  osascript -e "tell application \"System Events\" to tell every desktop to set picture to POSIX file \"$dest\""
  # macOS only sets the current Space, so copy its entry to every other Space in the wallpaper store.
  python3 - "$dest" <<'PY'
import copy, os, plistlib, sys, time
p = os.path.expanduser("~/Library/Application Support/com.apple.wallpaper/Store/Index.plist")

def nodes(n):
    if isinstance(n, dict):
        if "Desktop" in n:
            yield n
        for v in n.values():
            yield from nodes(v)

def points_to(n, path):
    cfg = n["Desktop"]["Content"]["Choices"][0].get("Configuration")
    return bool(cfg) and path in plistlib.loads(cfg).get("url", {}).get("relative", "")

for _ in range(20):
    d = plistlib.load(open(p, "rb"))
    src = next((n["Desktop"] for n in nodes(d) if points_to(n, sys.argv[1])), None)
    if src:
        break
    time.sleep(0.25)
else:
    sys.exit("wallpaper store never picked up the new image")
for n in nodes(d):
    n["Desktop"] = copy.deepcopy(src)
plistlib.dump(d, open(p, "wb"), fmt=plistlib.FMT_BINARY)
PY
  killall WallpaperAgent 2>/dev/null || true
  say "$name set on every Space. Pick another with WALLPAPER=crosses or WALLPAPER=rings."
}

pick() {
  i=1
  for a in $APPS; do printf '  %d) %s\n' "$i" "$a"; i=$((i + 1)); done
  printf '  a) all\n\nInstall which? (numbers separated by spaces) '
  read -r answer </dev/tty
  case "$answer" in
    a|all|"") printf '%s\n' "$APPS" ;;
    *) for n in $answer; do
         i=1
         for a in $APPS; do [ "$i" = "$n" ] && printf '%s ' "$a"; i=$((i + 1)); done
       done; printf '\n' ;;
  esac
}

if [ "$#" -eq 0 ]; then
  printf 'Draculinho installer\n\n'
  chosen="$(pick)"
elif [ "$1" = "all" ]; then
  chosen="$APPS"
else
  chosen="$*"
fi

for app in $chosen; do
  case " $APPS " in
    *" $app "*) printf '\n%s\n' "$app"; "install_$(printf '%s' "$app" | tr - _)" ;;
    *) printf '\nunknown app: %s (options: %s)\n' "$app" "$APPS" >&2; exit 1 ;;
  esac
done
printf '\n'
