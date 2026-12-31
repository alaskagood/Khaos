#!/usr/bin/env bash
set -eu
root=$(cd "$(dirname "$0")/.." && pwd)
cd "$root"
temp=$(mktemp -d)
trap 'rm -rf -- "$temp"' EXIT
mkdir "$temp/src"
cp orbe/*.blood "$temp/src/"
out="$root/Khaos.exe"
case "${1:-full}" in
  blood)
    sed -i 's/^const BLOOD_ONLY: bool = false$/const BLOOD_ONLY: bool = true/' "$temp/src/edicion.blood"
    grep -qx 'const BLOOD_ONLY: bool = true' "$temp/src/edicion.blood"
    out="$root/Khaos-Blood.exe"
    ;;
  full) ;;
  *) echo "Usage: bash docs/build.sh [full|blood]" >&2; exit 2 ;;
esac
cd "$temp/src"
export BLOOD_CPU=generic
blood check
blood lint
BLOOD_NO_VERDICT_CACHE=1 blood test
blood build orbe.main --emit-ir --target x86_64-pc-windows-msvc -o "$temp/ir"
cd "$root/orbe"
printf '1 ICON "%s/../Orbe.ico"\n2 RCDATA "%s/../Horizonte.jpg"\n3 RCDATA "%s/../Emblema.bgra"\n4 RCDATA "%s/../Umbral.jpg"\n5 ICON "%s/../Orbe-Tor.ico"\n6 RCDATA "%s/../EmblemaTor.bgra"\n10 RCDATA "%s/../marcas/YouTube.png"\n11 RCDATA "%s/../marcas/Google.png"\n12 RCDATA "%s/../marcas/Wikipedia.png"\n13 RCDATA "%s/../marcas/GitHub.png"\n14 RCDATA "%s/../marcas/Reddit.png"\n15 RCDATA "%s/../marcas/Spotify.png"\n16 RCDATA "%s/../marcas/DuckDuckGo.png"\n17 RCDATA "%s/../marcas/Tor.png"\n18 RCDATA "%s/../marcas/Tor-wordmark.png"\n20 RCDATA "%s/../tipografias/ChakraPetch-Bold.ttf"\n21 RCDATA "%s/../tipografias/Lato-Regular.ttf"\n22 RCDATA "%s/../tipografias/Lato-Bold.ttf"\n' "$PWD" "$PWD" "$PWD" "$PWD" "$PWD" "$PWD" "$PWD" "$PWD" "$PWD" "$PWD" "$PWD" "$PWD" "$PWD" "$PWD" "$PWD" "$PWD" "$PWD" "$PWD" > "$temp/icons.rc"
if [[ "${1:-full}" == blood ]]; then
    sed -i -E '/^(4|5|6|10|11|14|15|17|18) /d' "$temp/icons.rc"
fi
x86_64-w64-mingw32-windres -J rc -O coff -o "$temp/ir/orbe_icon.o" < "$temp/icons.rc"
cd "$temp/ir"
sed -i -e '/^declare void @blood_restore_abnormal_exit/d' -e 's/@blood_restore_abnormal_exit/@__blood_default_blood_restore_abnormal_exit/g' -e '/^!llvm.linker.options/d' *-rt.ll
ls *.ll | xargs -P4 -n1 clang --target=x86_64-pc-windows-msvc -Wno-override-module -ffp-contract=off -c -flto -O2 -ffunction-sections -fdata-sections
printf '  .text\n  .globl __chkstk\n__chkstk:\n  jmp ___chkstk_ms\n  .data\n  .globl _fltused\n_fltused:\n  .long 0x9875\n' | x86_64-w64-mingw32-as -o stack.o
gcc=x86_64-w64-mingw32-gcc
runtime=$(dirname "$($gcc -print-file-name=crtbegin.o)")
system=$(dirname "$($gcc -print-file-name=crt2.o)")
ld.lld -m i386pep --subsystem windows --stack 8388608 --exclude-all-symbols --gc-sections -s -o "$out" \
    "$system/crt2.o" "$runtime/crtbegin.o" -L"$runtime" -L"$system" *.o \
    -lws2_32 -lbcrypt -lsynchronization -lucrt -luser32 -lgdi32 -lgdiplus -lshlwapi -lwinhttp -ldwmapi -lole32 \
    -lmingw32 -lgcc -lgcc_eh -lmoldname -lmingwex -lmsvcrt -lkernel32 -lpthread -lcomdlg32 -ladvapi32 -lshell32 "$runtime/crtend.o"
