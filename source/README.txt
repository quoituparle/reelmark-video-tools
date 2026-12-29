Reelmark installer 1.0.1 | Video tools, Windows x86-64

This archive contains the complete unmodified source trees used to build the separate FFmpeg and FFprobe executables, the x264 library they link, both projects' license notices and the scripts controlling the build. The resulting tools are distributed under GNU GPL version 3 without warranty. See COPYING.GPLv3. FFmpeg copyright the FFmpeg developers. x264 copyright the x264 project, GPL version 2 or later. Use the code and notices inside the archives for individual contributor names. No code from the Reelmark user interface or license issuer is needed to build these command line programs.

Inputs
ffmpeg-9.1.tar.xz from https://ffmpeg.org/releases/ffmpeg-9.1.tar.xz
SHA256 1A4D394AE63D190A526CD052EB4415C156B5C5E2DF37EFAB41A7DE0B8FDE2433
x264.tar.gz from https://codeload.github.com/mirror/x264/tar.gz/c24e06c2e184345ceb33eb20a15d1024d9fd3497
SHA256 090D730E867FC63631782A1287974635D1237D0FA7C6FD1D09FD543620A56689

Build on Windows x64 with PowerShell 7 and Windows tar. Extract this ZIP under a short writable path without spaces. Keep source and work as siblings. Create the work folder. Use these general-purpose build tools in work, verifying SHA256 before use.

1. Extract https://github.com/skeeto/w64devkit/releases/download/v2.12.1/w64devkit-x64-2.12.1.7z.exe with 7-Zip into work so work/w64devkit/bin/gcc.exe exists.
SHA256 4B83A2D99084CD47A63D7845CFCF6CB21423A2B941EF59F7B17D152D82E3333A
2. Extract https://github.com/git-for-windows/git/releases/download/v2.56.1.windows.2/MinGit-2.56.1.2-64-bit.zip into work/mingit so work/mingit/usr/bin/sh.exe exists.
SHA256 E9A9CAD9BE796C049D2BF709AADB728D85615011675B8E0C67548BDA66F30D28
3. Extract https://www.nasm.us/pub/nasm/releasebuilds/2.16.03/win64/nasm-2.16.03-win64.zip into work so work/nasm-2.16.03/nasm.exe exists.
SHA256 3EE4782247BCB874378D02F7EAB4E294A84D3D15F3F6EE2DE2F47A46AA7226E6
4. Run pwsh -NoProfile -File source/build.ps1 from the parent folder. This unpacks the source archives, builds static x264 and compiles FFmpeg with its network protocols disabled. The exact configuration is in source/build.sh. Build paths, timestamps and compiler settings may affect the binary hash. The log is work/build.log. The compiled programs are work/ffmpeg/ffmpeg.exe and work/ffmpeg/ffprobe.exe. To use your own build with Reelmark, close Reelmark and back up the VideoTools folder beside Reelmark.exe. Copy both compiled executables into VideoTools. A repair or upgrade may restore the supplied versions.

Download this source package at https://reelmark.nimlark.com/source
