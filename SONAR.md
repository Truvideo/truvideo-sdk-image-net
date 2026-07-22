# SonarQube Analysis

This repository uses `scripts/run-sonar.sh` for SonarQube analysis.

## GitHub Actions

Create these repository secrets before running `.github/workflows/sonarqube.yml`:

- `SONAR_HOST_URL`: SonarQube Server URL, for example `https://sonarqube.example.com`
- `SONAR_TOKEN`: project or user token with Execute Analysis permission

The workflow runs on `main`, `master`, `develop`, `prod-v**`, `prod_v**` branches, pull requests to
those branches, and manual dispatch.

SonarQube shows `Project's Main Branch is not analyzed yet` until an analysis is uploaded from the
branch configured as the project's main branch. Run the workflow on that branch, or merge this setup
into that branch, before expecting the main project card to show its Quality Gate.

## Local Run

```sh
export SONAR_HOST_URL="https://sonarqube.example.com"
export SONAR_TOKEN="<token>"
./scripts/run-sonar.sh
```

Optional overrides:

- `SONAR_PROJECT_KEY`, default `truvideo-sdk-image-net`
- `SONAR_PROJECT_NAME`, default `truvideo-sdk-image-net`
- `SOLUTION_FILE`, default `TruVideoImageiOSBinding.sln`
- `CONFIGURATION`, default `Release`
- `SONAR_INCLUSIONS`, default handwritten binding, wrapper, script, and workflow files
- `SONAR_EXCLUSIONS`, default generated build output, bundled frameworks, symbols, and archives

The default source exclusion list is intentionally broad. This repository contains vendored
`.xcframework` artifacts, so the scan excludes binary frameworks and generated build output while
keeping analysis focused on the handwritten binding and wrapper files.
