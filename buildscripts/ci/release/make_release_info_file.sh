#!/usr/bin/env bash
# SPDX-License-Identifier: GPL-3.0-only
# MuseScore-Studio-CLA-applies
#
# MuseScore Studio
# Music Composition & Notation
#
# Copyright (C) 2021 MuseScore Limited and others
#
# This program is free software: you can redistribute it and/or modify
# it under the terms of the GNU General Public License version 3 as
# published by the Free Software Foundation.
#
# This program is distributed in the hope that it will be useful,
# but WITHOUT ANY WARRANTY; without even the implied warranty of
# MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
# GNU General Public License for more details.
#
# You should have received a copy of the GNU General Public License
# along with this program.  If not, see <https://www.gnu.org/licenses/>.

ARTIFACTS_DIR=build.artifacts

GITHUB_TOKEN=""
GITHUB_REPOSITORY=""

RELEASE_TAG=""
OUTPUT_FILE_NAME="release_info.json"

while [[ "$#" -gt 0 ]]; do
    case $1 in
        --token) GITHUB_TOKEN="$2"; shift ;;
        --repo) GITHUB_REPOSITORY="$2"; shift ;;
        --release_tag) RELEASE_TAG="$2"; shift ;;
        --output_file_name) OUTPUT_FILE_NAME="$2"; shift ;;
        *) echo "Unknown parameter passed: $1"; exit 1 ;;
    esac
    shift
done

echo "=== Get release info ==="

RELEASE_URL="https://api.github.com/repos/${GITHUB_REPOSITORY}/releases/latest"
if [ ! -z "$RELEASE_TAG" ]; then RELEASE_URL="https://api.github.com/repos/${GITHUB_REPOSITORY}/releases/tags/${RELEASE_TAG}"; fi

RELEASE_INFO=$(curl \
  -H "Accept: application/vnd.github+json" \
  -H "Authorization: Bearer ${GITHUB_TOKEN}" \
  $RELEASE_URL)

mkdir -p $ARTIFACTS_DIR
echo "$RELEASE_INFO" > "$ARTIFACTS_DIR/$OUTPUT_FILE_NAME"
cat "$ARTIFACTS_DIR/$OUTPUT_FILE_NAME"

pip install markdown

HERE="$(cd "$(dirname "$0")" && pwd)"
python3 "$HERE/correct_release_info.py" "$ARTIFACTS_DIR/$OUTPUT_FILE_NAME"
