#!/usr/bin/env bash
# Replaces the upstream app name in the generated iOS localizations.
# Runs on CI right before the build and is not committed, so upstream strings merge cleanly.
# Texts that link to or credit Organic Maps itself keep its name.
set -euo pipefail

DIR="${1:-$(dirname "$0")/../Maps/LocalizedStrings}"
KEEP='^"(support_organic_maps|share_get_om|share_open_in_om_or_browser)"|omaps\.app|organicmaps\.app'

find "$DIR" -name '*.strings' -print0 |
  KEEP="$KEEP" xargs -0 perl -i -pe 's/Organic Maps/Eternal Maps/g if /^"/ && !/$ENV{KEEP}/'
