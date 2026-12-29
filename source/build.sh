#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")/../work"
export PATH="$PWD/mingit/usr/bin:$PWD/nasm-2.16.03:$PWD/w64devkit/bin:/c/Windows/System32"
export LC_ALL=C
export TMPDIR="$PWD/temp"
mkdir -p temp prefix
export TEMP="$(pwd -W)/temp"
export TMP="$TEMP"
dest="$(pwd -W)/prefix"
export PKG_CONFIG_PATH="$dest/lib/pkgconfig"
export CC=gcc
export MAKEFLAGS="-j2"
command -v gcc
command -v make
command -v pkg-config
asm=()
xasm=()
if ! command -v nasm; then asm=(--disable-asm); xasm=(--disable-x86asm); fi
cd x264
if [ ! -f ../prefix/lib/libx264.a ]; then
  bash ./configure --host=x86_64-w64-mingw32 --prefix="$dest" --enable-static --disable-cli --disable-opencl --disable-lavf --disable-swscale --disable-ffms --disable-gpac --disable-lsmash "${asm[@]}"
  make -j2
  make install
fi
cd ../ffmpeg
if [ ! -s ffbuild/config.mak ]; then
  bash configure --prefix="$dest" --arch=x86_64 --target-os=mingw32 --cc=gcc --enable-static --disable-shared \
   --disable-autodetect --disable-debug --disable-doc --disable-ffplay --disable-network --disable-everything \
   --enable-gpl --enable-version3 --enable-libx264 --pkg-config-flags=--static \
   --enable-protocol=file,pipe --enable-demuxer=mov --enable-muxer=mp4,mov,image2pipe \
   --enable-decoder=h264,hevc,mpeg4,mpeg2video,mpeg1video,mjpeg,dvvideo,h263,vp8,vp9,prores,png,bmp,rawvideo,aac,aac_latm,ac3,eac3,mp3,mp3float,mp2,alac,flac,opus,vorbis,pcm_s16le,pcm_s24le,pcm_s32le,pcm_s16be,pcm_f32le,pcm_u8 \
   --enable-encoder=libx264,bmp,aac --enable-parser=h264,hevc,mpeg4video,mpegvideo,mjpeg,aac,ac3,mpegaudio,vp9,opus,flac \
   --enable-bsf=aac_adtstoasc,h264_mp4toannexb,hevc_mp4toannexb,extract_extradata \
   --enable-filter=scale,select,setsar,setpts,asetpts,format,aformat,aresample,anull,null,trim,atrim,fps,transpose,hflip,vflip,rotate,crop,pad,split,asplit,volume \
   --disable-devices --disable-hwaccels "${xasm[@]}"
fi
make -j2 ffmpeg.exe ffprobe.exe
./ffmpeg.exe -version
./ffprobe.exe -version
