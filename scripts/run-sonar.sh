#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT_DIR"

SONAR_PROJECT_KEY="${SONAR_PROJECT_KEY:-truvideo-sdk-image-net}"
SONAR_PROJECT_NAME="${SONAR_PROJECT_NAME:-truvideo-sdk-image-net}"
SONAR_HOST_URL="${SONAR_HOST_URL:?Set SONAR_HOST_URL to your SonarQube Server URL.}"
SONAR_TOKEN="${SONAR_TOKEN:?Set SONAR_TOKEN before running SonarQube analysis.}"
SOLUTION_FILE="${SOLUTION_FILE:-TruVideoImageiOSBinding.sln}"
CONFIGURATION="${CONFIGURATION:-Release}"
SONAR_INCLUSIONS="${SONAR_INCLUSIONS:-TruVideoImageiOSBinding/ApiDefinition.cs,TruVideoImageiOSBinding/Structs.cs,TruvideoImage/TruvideoImage/TruvideoImage.swift,TruvideoImage/TruvideoImage/TruvideoImage.h,scripts/**/*.sh,.github/workflows/**/*.yml}"
SONAR_EXCLUSIONS="${SONAR_EXCLUSIONS:-**/bin/**,**/obj/**,**/xcframeworks/**,**/*.xcframework/**,**/*.framework/**,**/*.dSYM/**,**/derivedData/**,**/archives/**}"

export PATH="$PATH:$HOME/.dotnet/tools"

if ! dotnet sonarscanner --version >/dev/null 2>&1; then
  dotnet tool install --global dotnet-sonarscanner
fi

dotnet sonarscanner begin \
  /k:"$SONAR_PROJECT_KEY" \
  /n:"$SONAR_PROJECT_NAME" \
  /d:sonar.host.url="$SONAR_HOST_URL" \
  /d:sonar.token="$SONAR_TOKEN" \
  /d:sonar.projectBaseDir="$ROOT_DIR" \
  /d:sonar.dotnet.excludeTestProjects=true \
  /d:sonar.scanner.scanAll=true \
  /d:sonar.inclusions="$SONAR_INCLUSIONS" \
  /d:sonar.exclusions="$SONAR_EXCLUSIONS"

dotnet restore "$SOLUTION_FILE"
dotnet build "$SOLUTION_FILE" --configuration "$CONFIGURATION" --no-restore

dotnet sonarscanner end /d:sonar.token="$SONAR_TOKEN"
