#!/bin/sh
# Rebuilds index.html from the source files in parts/.
cd "$(dirname "$0")"
{ cat parts/head.part parts/data.part parts/android.part parts/foldables.part; printf '</script><script>\n'; cat parts/app.part; printf '</script></body></html>\n'; } > index.html
