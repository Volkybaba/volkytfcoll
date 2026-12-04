#!/bin/bash
# PORTMASTER: volkytfcoll.zip, VolkyTFColl.sh
XDG_DATA_HOME=${XDG_DATA_HOME:-$HOME/.local/share}

if [ -d "/opt/system/Tools/PortMaster/" ]; then
  controlfolder="/opt/system/Tools/PortMaster"
elif [ -d "/opt/tools/PortMaster/" ]; then
  controlfolder="/opt/tools/PortMaster"
elif [ -d "$XDG_DATA_HOME/PortMaster/" ]; then
  controlfolder="$XDG_DATA_HOME/PortMaster"
else
  controlfolder="/roms/ports/PortMaster"
fi

source $controlfolder/control.txt
[ -f "${controlfolder}/mod_${CFW_NAME}.txt" ] && source "${controlfolder}/mod_${CFW_NAME}.txt"
get_controls

# VolkyTFColl - OpenTIE (TIE Fighter reimplementation), native aarch64, GLES shim.
# Game data NOT included: put TIE Fighter data in volkytfcoll/gamedata (engine points at it).

# GAMEDIR: $directory is the CFW default; also check /roms and /mnt/mmc (MUOS) — use the folder with the game.
for _cand in "/$directory/ports/volkytfcoll" "/roms2/ports/volkytfcoll" "/roms/ports/volkytfcoll" "/mnt/mmc/ports/volkytfcoll"; do
  if [ -f "$_cand/VolkyTFColl" ]; then
    GAMEDIR="$_cand/"
    break
  fi
done
unset _cand
GAMEDIR=${GAMEDIR:-/$directory/ports/volkytfcoll/}
CONFDIR="$GAMEDIR/conf/"
TFDATA="$GAMEDIR/gamedata"
mkdir -p "$GAMEDIR/conf"
cd $GAMEDIR

# Shaders ship packed (shaders.tar.gz, PortMaster 100-file limit); extracted once on first launch.
SHADER_ARCHIVE="$GAMEDIR/shaders.tar.gz"
if [ ! -f "$GAMEDIR/shaders/scene_pbr_mesh.vert.spv" ]; then
  if [ -f "$SHADER_ARCHIVE" ]; then
    echo "Extracting shaders, this can take a few minutes..."
    if ! gunzip -c "$SHADER_ARCHIVE" | tar --no-same-owner -xf -; then
      pm_show_error "Could not extract $SHADER_ARCHIVE. Check that there is enough free space, then launch again." --title "Extraction failed"
      exit 1
    fi
  else
    pm_show_error "No shaders found and shaders.tar.gz is missing. Reinstall the port." --title "Extraction failed"
    exit 1
  fi
fi

# Jump pilots (J00-J104): extract once before the game starts (sentinel J00.tfr).
# Synchronous — the game cannot start until extraction finishes or exits 1 on error.
PILOTS_ARCHIVE="$GAMEDIR/pilots.zip"
PILOT_SENTINEL="$GAMEDIR/conf/TotallyOpen/OpenTIE/VolkyTolky_J00.tfr"
if [ ! -f "$PILOT_SENTINEL" ]; then
  if [ -f "$PILOTS_ARCHIVE" ]; then
    echo "Extracting pilots, this can take a moment..."
    mkdir -p "$GAMEDIR/conf/TotallyOpen/OpenTIE"
    if ! unzip -o -q "$PILOTS_ARCHIVE" -d "$GAMEDIR/conf/TotallyOpen/OpenTIE/"; then
      pm_show_error "Could not extract $PILOTS_ARCHIVE. Check that there is enough free space, then launch again." --title "Extraction failed"
      exit 1
    fi
  else
    pm_show_error "No pilots found and pilots.zip is missing. Reinstall the port." --title "Extraction failed"
    exit 1
  fi
fi

# Log: all output to log.txt (also shown on screen)
> "$GAMEDIR/log.txt" && exec > >(tee "$GAMEDIR/log.txt") 2>&1
echo "VolkyTFColl - $(date)"
echo "GAMEDIR=$GAMEDIR"
echo "TFDATA=$TFDATA"

# Game data lives in this port's own gamedata folder (not copied).
if [ ! -d "$TFDATA" ]; then
  pm_show_error "Game data not found: $TFDATA
Put your TIE Fighter data (1995 Collector's CD-ROM or 1998 Windows) in this folder: $TFDATA" --title "Game data missing"
  exit 1
fi

# Required common files (OpenTIE ValidateCommon): stop early if missing.
for f in STRINGS.DAT RESOURCE RESOURCE/TITLE.LFD RESOURCE/MAINMENU.LFD MISSION RES320 CP320; do
  if [ ! -e "$TFDATA/$f" ]; then
    pm_show_error "Missing data file: $TFDATA/$f
This folder is not a complete TIE Fighter install (1995 or 1998)." --title "Game data missing"
    exit 1
  fi
done

# TIE98 signature (all 5 must be present): 0 = TIE95, 5 = TIE98,
# in-between = broken/mixed install (the engine rejects it too).
SIG=0
for f in RESOURCE/MM640.LFD RESOURCE/BRIEF640.LFD RESOURCE/REG640.LFD RESOURCE/TRAIN640.LFD IVFILES; do
  [ -e "$TFDATA/$f" ] && SIG=$((SIG+1))
done
if [ "$SIG" -eq 5 ]; then
  TIEFLAG="--tie98-data"
  echo "Data: TIE98 (1998 Windows)"
elif [ "$SIG" -eq 0 ]; then
  TIEFLAG="--tie95-data"
  echo "Data: TIE95 (1995 Collector's CD-ROM)"
else
  pm_show_error "Incomplete TIE98 signature ($SIG/5 files: MM640/BRIEF640/REG640/TRAIN640/IVFILES).
Use a complete TIE98 install, or a pure TIE95 install with no TIE98 files." --title "Game data incomplete"
  exit 1
fi

# OpenTIE user config goes to conf/
export XDG_DATA_HOME="$CONFDIR"

# Fullscreen: default config is fullscreen=false; seed fullscreen:true
# only when the user has no config yet (user changes are never touched).
USERCFG="$CONFDIR/TotallyOpen/OpenTIE/config.yaml"
if [ ! -f "$USERCFG" ]; then
  mkdir -p "$(dirname "$USERCFG")"
  printf 'version: 6\n\nvideo:\n  fullscreen: true\n' > "$USERCFG"
fi

# conf backup (first launch only): keep a known-good copy next to conf/ so a
# broken config can be restored. Created once, never overwritten.
if [ -d "$GAMEDIR/conf" ] && [ ! -d "$GAMEDIR/conf.bak" ]; then
  mkdir -p "$GAMEDIR/conf.bak"
  cp -r "$GAMEDIR/conf/." "$GAMEDIR/conf.bak/"
  cat > "$GAMEDIR/read.me" <<'CONFBK'
If your game doesn't start, copy the contents of this conf.bak folder into the conf folder and try.
CONFBK
fi

export LD_LIBRARY_PATH="$GAMEDIR/lib:$LD_LIBRARY_PATH"

# Fn (guide) is the screenshot key; SDL controller config from PortMaster.
export SDL_GAMECONTROLLERCONFIG="${sdl_controllerconfig%,},guide:b10"
$GPTOKEYB "VolkyTFColl" -c "$GAMEDIR/VolkyTFColl.gptk" &
sleep 1
pgrep -a gptokeyb || echo "WARNING: gptokeyb is not running"
GPTOKEYB_PID=$!

pm_platform_helper "$GAMEDIR/VolkyTFColl"

./VolkyTFColl $TIEFLAG "$TFDATA"
EXIT_CODE=$?
echo "VolkyTFColl exit code: $EXIT_CODE"

kill $GPTOKEYB_PID 2>/dev/null
pm_finish
exit $EXIT_CODE
