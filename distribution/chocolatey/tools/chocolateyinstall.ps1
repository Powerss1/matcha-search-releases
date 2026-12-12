$ErrorActionPreference = 'Stop'

$packageName = 'matchasearch'
$installerType = 'exe'
$url64 = 'https://github.com/Powerss1/matcha-search-releases/releases/download/v1.1.15/MatchaSearch-setup-x64-1.1.15.exe'
$checksum64 = 'db068a0bc5b516fa8fa127b250ca52c1c15a1a38b45c919e7e84585f9e5b70ad'
$checksumType64 = 'sha256'

$packageArgs = @{
  packageName    = $packageName
  fileType       = $installerType
  url64bit       = $url64
  checksum64     = $checksum64
  checksumType64 = $checksumType64
  silentArgs     = '/VERYSILENT /SUPPRESSMSGBOXES /NORESTART'
  validExitCodes = @(0)
}

Install-ChocolateyPackage @packageArgs
