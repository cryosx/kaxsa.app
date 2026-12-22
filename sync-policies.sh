#!/bin/sh
# Copies each app's privacy policy from its repo into this site, with the page's front matter.
# The app repo stays the source; run this before publishing. Add a line per app.
set -e
cd "$(dirname "$0")"

copy() { # copy <source markdown> <site folder> <title>
  mkdir -p "$2"
  {
    printf -- '---\nlayout: default\ntitle: %s\npermalink: /%s/privacy/\n---\n\n' "$3" "$2"
    # Drop the draft note at the top of the source.
    sed '/^<!--.*-->$/d' "$1"
  } > "$2/privacy.md"
  echo "updated $2/privacy.md"
}

copy ../a_home_app/docs/privacy-policy.md a-home-app "a home app privacy policy"
copy ../a_music_app/docs/privacy-policy.md a-music-app "a music app privacy policy"
copy ../a_browser_app/docs/privacy-policy.md a-browser-app "a browser app privacy policy"
