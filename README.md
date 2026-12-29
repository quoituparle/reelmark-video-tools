# Reelmark video tools for Windows

This repository provides the build scripts and corresponding sources for FFmpeg 9.1 and x264 used by [Reelmark for Windows](https://reelmark.nimlark.com/), a local MP4 home movie search application. The Windows app itself is distributed separately.

- [Download the exact video source ZIP](https://reelmark.nimlark.com/source) at no charge. It contains the FFmpeg and x264 archives, GPL text, build instructions and both build scripts.
- [Check release SHA-256 values](https://reelmark.nimlark.com/SHA256SUMS.txt).
- [Search converted home movies by scene](https://reelmark.nimlark.com/find-home-video-scenes) or [review camcorder date stamps](https://reelmark.nimlark.com/vhs-date-stamps).

## Working with converted tapes

Use the [sample tape log](examples/README.md) to note timestamps and check a frame with FFmpeg. A [blank home video inventory template](https://reelmark.nimlark.com/home-video-inventory-template) is available for spreadsheet users. The template is independent of the application and the video tool source release.

## Build

Extract the ZIP into a writable directory on Windows x64. See [the build notes](source/README.txt) for exact tool versions and hashes. Use PowerShell 7 to run `pwsh -NoProfile -File source/build.ps1`. The compiled commands are in `work/ffmpeg`. Networking is disabled in this build. The tools process local files and pipes.

The combined video utilities are distributed under [GPL version 3](source/COPYING.GPLv3). Copyright and source notices are included with the source archives. No warranty is provided. The Reelmark application uses the two programs as separate executables.

Please do not post personal footage, local file paths, activation codes or receipts in issues.
