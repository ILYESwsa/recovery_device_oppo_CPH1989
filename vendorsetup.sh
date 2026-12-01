#
#	This file is part of the OrangeFox Recovery Project
# 	Copyright (C) 2026 The OrangeFox Recovery Project
#
#	OrangeFox is free software: you can redistribute it and/or modify
#	it under the terms of the GNU General Public License as published by
#	the Free Software Foundation, either version 3 of the License, or
#	any later version.
#
#	OrangeFox is distributed in the hope that it will be useful,
#	but WITHOUT ANY WARRANTY; without even the implied warranty of
#	MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
#	GNU General Public License for more details.
#
# 	This software is released under GPL version 3 or any later version.
#	See <http://www.gnu.org/licenses/>.
#
# 	Please maintain this if you use this script or any part of it
#

#set -o xtrace
FDEVICE="CPH1989"

fox_get_target_device() {
local chkdev
  if echo "$BASH_SOURCE" | grep -q "/$FDEVICE/"; then
      FOX_BUILD_DEVICE="$FDEVICE"
  elif set | grep BASH_ARGV | grep -w \"$FDEVICE\"; then
      AERA_BUILD_DEVICE="$FDEVICE"
  elif echo "${BASH_SOURCE[0]}" | grep -q "/$FDEVICE/"; then
      AERA_BUILD_DEVICE="$FDEVICE"
  elif echo "$0" | grep -q "$FDEVICE"; then
      AERA_BUILD_DEVICE="$FDEVICE"
  fi
}

if [ -z "$AERA_BUILD_DEVICE" ]; then
	AERA_get_target_device
fi

if [ "$1" = "$FDEVICE" -o "$AERA_BUILD_DEVICE" = "$FDEVICE" ]; then

# Flashlight
export AERA_FLASHLIGHT_ENABLE="1"
export AERA_FL_PATH1="/system/flashlight"
export AERA_USE_GREEN_LED="0"

#features
export AERA_ENABLE_APP_MANAGER="1"
#export AERA_SUPPORT_OZIP_DECRYPTION=1
#export AERA_USE_NANO_EDITOR="1"
#export AERA_USE_XZ_UTILS="1"

#reduce the size for booting
export AERA_REMOVE_BASH="1"
export AERA_EXCLUDE_NANO_EDITOR="1"
export AERA_DRASTIC_SIZE_REDUCTION="1"

#settings
export AERA_SETTINGS_ROOT_DIRECTORY="/persist/OFRP"
export AERA_MISCELLANEOUS_ROOT_DIRECTORY="/data/media/OFRP"
export AERA_QUICK_BACKUP_LIST="/boot;/storage;"
export AERA_DEFAULT_TIMEZONE="WET-2"
export AERA_ALLOW_DISABLE_NAVBAR="0"
export AERA_DONT_KEEP_LOG_HISTORY="1"
export AERA_FBE_METADATA_MOUNT_IGNORE="1"
export AERA_ADVANCED_SECURITY=1

export AERA_NO_TREBLE_COMPATIBILITY_CHECK="1"
export AERA_VANILLA_BUILD="1"
export AERA_USE_LEGACY_BATTERY_SERVICES="1"

# about
export AERA_MAINTAINER="Omar"
export AERA_BUILD_STATUS="Unofficial"
export AERA_BUILD_TYPE="Alpha"
export AERA_TARGET_DEVICES="CPH1989,OP4C4B,OP4C4BL1"
export TARGET_DEVICE_ALT="OP4C4B"

# status bar
export AERA_SCREEN_H="2340"
export AERA_STATUS_INDENT_LEFT="73"
export AERA_STATUS_INDENT_RIGHT="73"
export AERA_STATUS_H="73"

# Decryption and format data
#export AERA_ALLOW_EARLY_SETTINGS_LOAD="1"
#export AERA_NO_RELOAD_AFTER_DECRYPTION="1"
#export AERA_FIX_DECRYPTION_ON_DATA_MEDIA="1"
export AERA_UNBIND_SDCARD_F2FS="1"

fi

