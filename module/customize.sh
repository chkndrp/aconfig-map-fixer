#  Simple flashable script to fix AConfig maps after testing DSUs.
#  Copyright (C) 2026 chkndrp
#
#  This program is free software: you can redistribute it and/or modify
#  it under the terms of the GNU General Public License as published by
#  the Free Software Foundation, either version 3 of the License, or
#  (at your option) any later version.
#
#  This program is distributed in the hope that it will be useful,
#  but WITHOUT ANY WARRANTY; without even the implied warranty of
#  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
#  GNU General Public License for more details.
#
#  You should have received a copy of the GNU General Public License
#  along with this program.  If not, see <https://www.gnu.org/licenses/>.

aconfig_map_fix() {
    TARGET_DIR="/metadata/aconfig/maps"
    BACKUP_DIR="/metadata/aconfig/maps.bak"

    if [ -z "$MODDIR" ];
        then MODDIR=${MODPATH:-.}
    fi

    ui_print "[+] Fixing AConfig maps"
    ui_print

    if [ -d "$TARGET_DIR" ];
        then
            if [ -d "$BACKUP_DIR" ];
                then
                    ui_print "[+] Removing old backup..."
                    if ! rm -rf "$BACKUP_DIR";
                        then
                            ui_print "[FAIL] Could not remove old backup"
                            abort "[FAIL] Metadata partition might be busy or protected."
                    fi
            fi

            ui_print "[+] Renaming directory..."
            if mv "$TARGET_DIR" "$BACKUP_DIR";
                then ui_print "[SUCCESS] Done. Restart your device twice."
                else
                    ui_print "[FAIL] Metadata partition might be busy or protected."
                    abort "[FAIL] Could not rename $TARGET_DIR."
            fi
        else
            ui_print "[FAIL] $TARGET_DIR not found"
            abort "[FAIL] This script may already have been run on this system session."
    fi

    ui_print
}

if [ "${ACONFIG_MAP_FIX_ACTION:-0}" -ne 1 ];
    then
        aconfig_map_fix
        abort "[SUCCESS] This script will now abort for a native cleanup."
fi
