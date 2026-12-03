$ErrorActionPreference = 'Stop';
$toolsDir = "$(Split-Path -parent $MyInvocation.MyCommand.Definition)"
$url64      = 'https://github.com/jj-vcs/jj/releases/download/v0.48.0/jj-v0.48.0-x86_64-pc-windows-msvc.zip'
$checksum64 = 'aa752a2ec0f9c71495b7f8a2aaf26c0f5569597a2dcd42b9172089e2da4ca6c5'

$packageArgs = @{
  packageName    = 'jujutsu.portable'
  unzipLocation  = $toolsDir
  fileType       = 'zip'
  url64            = $url64
  checksumType64   = 'sha256'
  checksum64       = $checksum64
}

Install-ChocolateyZipPackage @packageArgs
