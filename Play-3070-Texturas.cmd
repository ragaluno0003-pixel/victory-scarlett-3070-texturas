@echo off
setlocal EnableExtensions EnableDelayedExpansion
cd /d "%~dp0"

set "runner=%~dp0victory.exe"
if not exist "!runner!" set "runner=%~dp0target\release\victory.exe"
if not exist "!runner!" (
    echo victory.exe nao encontrado. Extraia o ZIP da Release inteiro.
    pause
    exit /b 1
)

echo Scarlett - texturas detalhadas, perfil Series S
set "gameFolder="
set /p "gameFolder=Pasta que contem game_scarlett_master.exe: "
set "gameFolder=!gameFolder:"=!"
if not defined gameFolder (
    echo Nenhuma pasta selecionada.
    pause
    exit /b 1
)
if not exist "!gameFolder!\game_scarlett_master.exe" (
    echo Executavel do jogo nao encontrado na pasta indicada.
    pause
    exit /b 1
)

for /f "tokens=1 delims==" %%V in ('set VICTORY_ 2^>nul') do set "%%V="
set "VICTORY_GAME_DIR=!gameFolder!"
set "VICTORY_CACHE_DIR=%LOCALAPPDATA%\VIctory\cache-scarlett-3070"
set "VICTORY_DATA_DIR=%LOCALAPPDATA%\VIctory\data-scarlett-3070"
set "VICTORY_PIPELINE_BOOK=1"
set "VICTORY_LOG=warn"
set "VICTORY_FRAME_INTERVAL_MS=16.667"
set "VICTORY_DYNAMIC_SLOTS=524288"
set "VICTORY_MAX_PRELUDES=32"
set "VICTORY_TEXTURE_ROOM_PERCENT=92"
set "VICTORY_PAGE_POOL=1"
set "VICTORY_STAGING_PACK=1"
set "VICTORY_LEVELS_ON_DEMAND=0"
set "VICTORY_WAIT_RESIDENT=0"
set "VICTORY_JOIN_COPIES=0"
set "VICTORY_REFRESH_ONCE=1"
set "VICTORY_CARD_REHASH_RUNS=1"
set "VICTORY_BACK_OWN_VIEW=1"
set "VICTORY_WIDE_MERGE=1"
set "VICTORY_MIRROR_FAST=1"
set "VICTORY_PIPELINE_WAIT_MS=50"
set "VICTORY_ASYNC_SUBMIT=1"
set "VICTORY_QUEUE2=1"
set "VICTORY_INDIRECT_WINDOW=1"
set "VICTORY_TEXTURE_NO_WAIT=1"
set "VICTORY_COPY_PLAIN=1"
set "VICTORY_WIDE_TEXTURES=1"
set "VICTORY_INDIRECT_GATHER=1"
set "VICTORY_LATE_WAIT_LISTS=1024"
set "VICTORY_CARD_FILLS_BATCH=0"
set "VICTORY_GATHER_DISPATCH=0"
set "VICTORY_RELAY=2"
set "VICTORY_WIDE_BACK=1"
set "VICTORY_RELAY_COPY=1"
set "VICTORY_CARD_STEPS=2"
set "VICTORY_INDIRECT_BATCH=2"
set "VICTORY_MAP_THREADS=1"
set "VICTORY_CARD_AWAKE=0"
set "VICTORY_SHOW_AFTER=1"
set "VICTORY_JOIN_PARTS=8"
set "VICTORY_UPLOAD_AHEAD=1"
set "VICTORY_CARD_BUFFERS_MIN_KB=64"
set "VICTORY_POOL_DISCARD=1"
set "VICTORY_FILL_TITLE=1"
set "VICTORY_PARTIAL_DELTA=1"
set "VICTORY_BAKE_DELTA=1"
set "VICTORY_MAP_LOCK_FINE=1"
set "VICTORY_POOL_CAP=1"
set "VICTORY_TABLE_MEMO=1"
set "VICTORY_LIST_ALIAS_EXACT=1"
set "VICTORY_LIST_HOLD=1"
set "VICTORY_EARLY_TEXTURES_MS=40"
set "VICTORY_BAKE_TEXTURES_MS=10000"
set "VICTORY_HEAP_PASS_MAX=0"
set "VICTORY_HEAP_CHANGED_MAX=0"
set "VICTORY_LEAVE_OUT=02384a60fda6f2d0"
set "VICTORY_WC_NO_BACK=1"
set "VICTORY_WC_NO_BACK_MIN_KB=1024"
set "VICTORY_SYNC_IN_PLACE=1"
set "VICTORY_SPANS_QUICK=1"
set "VICTORY_SYNC_FINE=1"
set "VICTORY_HEAP_SYNC_FIRST=1"
set "VICTORY_HEAP_SYNC_AT_SUBMIT=1"
set "VICTORY_SOFT_VIEWS=copies"
set "VICTORY_SAMPLERS_MADE=1"
set "VICTORY_TABLE_NAMED_ONLY=1"
set "VICTORY_QUEUE_MARKS=1"
set "VICTORY_PORT_CONSTANTS=1"
set "VICTORY_EARLY_DEPTH=1"
set "VICTORY_CARD_BUFFERS_MB=896"
set "VICTORY_CARD_WINDOWS_MB=384"
set "VICTORY_TEXTURE_MIP_DROP=0"
set "VICTORY_SEND_SPARE_MB=256"
set "VICTORY_LAND_THREADS=4"
set "VICTORY_HEAP_PASS_ASIDE=1"
set "VICTORY_LAND_TAKEN=1"
set "VICTORY_GPU_ONLY=1"
set "VICTORY_KNOWN_WRITES=1"
set "VICTORY_AMBIENT=0.8"
set "VICTORY_AMBIENT_AIR=1.5"

"!runner!" run "!gameFolder!\game_scarlett_master.exe" --execute --console series-s
set "code=!errorlevel!"
if not "!code!"=="0" pause
exit /b !code!
