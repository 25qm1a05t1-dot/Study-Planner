@REM Licensed to the Apache Software Foundation (ASF) under one
@REM or more contributor license agreements.  See the NOTICE file
@REM distributed with this work for additional information
@REM regarding copyright ownership.  The ASF licenses this file
@REM to you under the Apache License, Version 2.0 (the
@REM "License"); you may not use this file except in compliance
@REM with the License.  You may obtain a copy of the License at
@REM
@REM    http://www.apache.org/licenses/LICENSE-2.0
@REM
@REM Unless required by applicable law or agreed to in writing,
@REM software distributed under the License is distributed on an
@REM "AS IS" BASIS, WITHOUT WARRANTIES OR CONDITIONS OF ANY
@REM KIND, either express or implied.  See the License for the specific
@REM specific language governing permissions and limitations
@REM under the License.

@REM ----------------------------------------------------------------------------
@REM Apache Maven Wrapper startup batch script, version 3.3.2
@REM
@REM Optional ENV vars
@REM   MVNW_REPOURL - repo url base for downloading maven distribution
@REM   MVNW_USERNAME/MVNW_PASSWORD - user and password for downloading maven
@REM   MVNW_VERBOSE - true: enable verbose log; others: silence the output
@REM ----------------------------------------------------------------------------

@IF "%__MVNW_ARG0_NAME__%"=="" (SET __MVNW_ARG0_NAME__=%~nx0)
@SET __MVNW_CMD__=
@SET __MVNW_ERROR__=
@SET __MVNW_PSMODULEP_SAVE=%PSModulePath%
@SET PSModulePath=
@FOR /F "usebackq tokens=1* delims==" %%A IN (`powershell -noprofile "& {$scriptDir='%~dp0'; $script='%~f0'; $code = ((Get-Content -Raw $script) -replace '(?s)^.*?\r?\n<# :','' -replace '#>\s*$',''); icm -ScriptBlock ([Scriptblock]::Create($code)) -NoNewScope}"`) DO @(
  IF "%%A"=="MVN_CMD" (set __MVNW_CMD__=%%B) ELSE IF "%%B"=="" (echo %%A) ELSE (echo %%A=%%B)
)
@SET PSModulePath=%__MVNW_PSMODULEP_SAVE%
@SET __MVNW_PSMODULEP_SAVE=
@SET __MVNW_ARG0_NAME__=
@SET MVNW_USERNAME=
@SET MVNW_PASSWORD=
@IF NOT "%__MVNW_CMD__%"=="" (%__MVNW_CMD__% %*)
@EXIT /B %ERRORLEVEL%
<# :
$ErrorActionPreference = 'Stop'
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12

$MVNW_VERBOSE = if ($env:MVNW_VERBOSE -eq 'true') { $true } else { $false }
$distributionUrl = ''
$propsFile = Join-Path $scriptDir '.mvn\wrapper\maven-wrapper.properties'
if (Test-Path $propsFile) {
  Get-Content $propsFile | ForEach-Object {
    if ($_ -match '^\s*distributionUrl\s*=\s*(.+?)\s*$') {
      $distributionUrl = $Matches[1]
    }
  }
}
if (-not $distributionUrl) {
  Write-Error "distributionUrl not found in $propsFile"
  exit 1
}
if ($env:MVNW_REPOURL) {
  $distributionUrl = $distributionUrl -replace '^https?://[^/]+', $env:MVNW_REPOURL.TrimEnd('/')
}

$distFileName = Split-Path $distributionUrl -Leaf
$distName = $distFileName -replace '-bin\.zip$', ''
$wrapperHome = if ($env:MAVEN_USER_HOME) { Join-Path $env:MAVEN_USER_HOME 'wrapper\dists' } else { Join-Path $env:USERPROFILE '.m2\wrapper\dists' }
$distDir = Join-Path $wrapperHome $distName
$mvnCmd = Join-Path $distDir "$distName\bin\mvn.cmd"

if (-not (Test-Path $mvnCmd)) {
  if (-not (Test-Path $distDir)) {
    New-Item -ItemType Directory -Path $distDir -Force | Out-Null
  }
  $zipPath = Join-Path $distDir $distFileName
  if ($MVNW_VERBOSE) { Write-Host "Downloading $distributionUrl ..." }
  $webClient = New-Object System.Net.WebClient
  if ($env:MVNW_USERNAME -and $env:MVNW_PASSWORD) {
    $webClient.Credentials = New-Object System.Net.NetworkCredential($env:MVNW_USERNAME, $env:MVNW_PASSWORD)
  }
  $webClient.DownloadFile($distributionUrl, $zipPath)
  Expand-Archive -Path $zipPath -DestinationPath $distDir -Force
  Remove-Item $zipPath -Force
}

Write-Output "MVN_CMD=$mvnCmd"
exit 0
#>
