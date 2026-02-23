#!/bin/sh

set -e
. "$(dirname "$0")/.common.sh"

: "${latest_url:=$(latest_url)}"

: "${latest_deb:=$(dl_file "$latest_url")}"

unpack_deb "$DESTDIR" "$latest_deb"
