$ErrorActionPreference='Stop'
Set-Location (Join-Path $PSScriptRoot '../work')
$p=Get-Process -Id $PID
$p.PriorityClass='BelowNormal'
$p.ProcessorAffinity=15
$env:HOME=$PWD.Path
$env:MSYSTEM='MINGW64'
$env:CHERE_INVOKING='1'
$env:Path="$PWD\mingit\usr\bin;$PWD\w64devkit\bin;$env:WINDIR\System32"
$env:MSYS2_ARG_CONV_EXCL='--prefix='
if(!(Test-Path 'x264/configure')){New-Item -Type Directory x264 -Force|Out-Null;tar.exe -xf ../source/x264.tar.gz --strip-components 1 -C x264}
if(!(Test-Path 'ffmpeg/configure')){New-Item -Type Directory ffmpeg -Force|Out-Null;tar.exe -xf ../source/ffmpeg-9.1.tar.xz --strip-components 1 -C ffmpeg}
if(!(Test-Path 'mingit/usr/bin/bash.exe')){Copy-Item -LiteralPath 'mingit/usr/bin/sh.exe' -Destination 'mingit/usr/bin/bash.exe'}
& ./mingit/usr/bin/bash.exe --noprofile --norc ../source/build.sh *> build.log
$code=$LASTEXITCODE
Get-Content build.log -Tail 12
if($code){throw "Build failed $code"}
