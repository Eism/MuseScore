#!/usr/bin/env python3
# SPDX-License-Identifier: GPL-3.0-only
# MuseScore-Studio-CLA-applies
#
# MuseScore Studio
# Music Composition & Notation
#
# Copyright (C) 2026 MuseScore Limited and others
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

import json
import sys

if len(sys.argv) != 3:
    print(f"Usage: {sys.argv[0]} <release_info.json> <major_upgrade_info.json>", file=sys.stderr)
    sys.exit(1)

RELEASE_INFO_FILE = sys.argv[1]
MAJOR_UPGRADE_FILE = sys.argv[2]

with open(RELEASE_INFO_FILE, "r", encoding="utf-8") as f:
    release_info = json.load(f)

with open(MAJOR_UPGRADE_FILE, "r", encoding="utf-8") as f:
    major_upgrade = json.load(f)

release_info["majorUpgrade"] = major_upgrade

with open(RELEASE_INFO_FILE, "w", encoding="utf-8") as f:
    json.dump(release_info, f)
