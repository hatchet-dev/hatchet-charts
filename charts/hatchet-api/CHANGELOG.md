# Changelog - Hatchet API

All notable changes to the Hatchet API Helm chart will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [0.24.1] - 2026-12-10

- Add `jobResources`, applied to every container in the bootstrap Jobs (setup, seed, migration and `create-worker-token`, plus their `check-db-connection` init containers and the placeholder container used when `quickstartJob.enabled` is false). These were the only pods in the chart with no way to set requests or limits, which blocked installs on clusters whose admission policies require them. Defaults to `{}`, so existing releases are unchanged.

## [0.24.0] - 2026-12-07

- Update the default Hatchet image to [`v0.123.4`](https://github.com/hatchet-dev/hatchet/releases/tag/v0.123.4) for the API, setup, migration and seed Jobs.

## [0.22.0] - 2026-11-23

- Update the default Hatchet image to [`v0.120.24`](https://github.com/hatchet-dev/hatchet/releases/tag/v0.120.24) for the API, setup, migration and seed Jobs.

## [0.21.1] - 2026-11-12

- Remove the `SYS_PTRACE` capability and `shareProcessNamespace` from the setup, migration, seed and worker-token Job containers. They were only needed to stop a Cloud SQL proxy sidecar that these Jobs no longer run, and they blocked clusters enforcing the Pod Security `baseline` profile or running Falco.

## [0.21.0] - 2026-10-26

- Update the default Hatchet image to [`v0.114.2`](https://github.com/hatchet-dev/hatchet/releases/tag/v0.114.2) for the API, setup, migration and seed Jobs.

## [0.20.0] - 2026-10-09

- Update the default Hatchet image to [`v0.110.5`](https://github.com/hatchet-dev/hatchet/releases/tag/v0.110.5) for the API, setup, migration and seed Jobs.

## [0.19.0] - 2026-09-15

- Update the default Hatchet image to [`v0.107.0`](https://github.com/hatchet-dev/hatchet/releases/tag/v0.107.0) for the API, setup, migration and seed Jobs.

## [0.18.0] - 2026-09-08

- Update the default Hatchet image to [`v0.106.5`](https://github.com/hatchet-dev/hatchet/releases/tag/v0.106.5) for the API, setup, migration and seed Jobs.

## [0.17.0] - 2026-08-31

- Update the default Hatchet image to [`v0.105.16`](https://github.com/hatchet-dev/hatchet/releases/tag/v0.105.16) for the API, setup, migration and seed Jobs.

## [0.16.0] - 2026-08-25

- Update the default Hatchet image to [`v0.105.2`](https://github.com/hatchet-dev/hatchet/releases/tag/v0.105.2) for the API, setup, migration and seed Jobs.

## [0.15.0] - 2026-08-17

- Update the default Hatchet image to [`v0.101.27`](https://github.com/hatchet-dev/hatchet/releases/tag/v0.101.27) for the API, setup, migration and seed Jobs.

## [0.14.0] - 2026-08-04

- Update the default Hatchet image to [`v0.98.9`](https://github.com/hatchet-dev/hatchet/releases/tag/v0.98.9) for the API, setup, migration and seed Jobs.

## [0.13.3] - 2026-07-17

- Move the PodDisruptionBudget out of `deployment.yaml` into its own `pdb.yaml` template, and bump it from the removed `policy/v1beta1` API version to `policy/v1`. Setting `podDisruptionBudget` previously failed to install on Kubernetes 1.25+, where `policy/v1beta1` no longer exists.
- Propagate `image.pullSecrets` to the setup, `create-worker-token` and pre-upgrade migration Job pod specs. Previously only the Deployment received them, so on a private registry the Jobs failed to pull their image and the release never bootstrapped.
- Fix the PodDisruptionBudget template rendering invalid YAML when `podDisruptionBudget` sets more than one key (for example `maxUnavailable` together with `unhealthyPodEvictionPolicy`).

## [0.13.2] - 2026-07-16

- Automatically clean up the setup and `create-worker-token` Jobs (and their Completed pods) via a new `jobTTLSecondsAfterFinished` value (default `600`), so finished bootstrap pods no longer accumulate in the namespace. Set it to `null` to keep the previous behaviour of retaining finished Jobs indefinitely.

## [0.13.1] - 2026-07-16

- Make the Cloud SQL Auth Proxy sidecar flags configurable via `cloudSQLSidecar.args` (defaults to `--private-ip`, `--structured-logs`, `--port=5432`); `cloudSQLSidecar.address` is still appended as the final proxy argument.
- Remove the hardcoded `SERVER_DEFAULT_ENGINE_VERSION=V1` environment variable from the setup Job.

## [0.13.0] - 2026-07-14

- Updates the default Hatchet image to [`v0.94.10`](https://github.com/hatchet-dev/hatchet/releases/tag/v0.94.10).

## [0.12.4] - 2026-07-09

- Render `envFrom` and `deploymentEnvFrom` through `tpl` in the deployment and setup Job templates, so secret/configmap names can reference release values (e.g. `name: '{{ .Release.Name }}-postgres-secret'`).

## [0.12.3] - 2026-07-07

- Chart version bump only; no template changes in this release.

## [0.12.2] - 2026-07-06

- Add icon for chart
- Enable signing of chart

## [0.12.1] - 2026-07-05

- Added JSON schema for values

## [0.12.0] - 2026-06-30

- Updates the default Hatchet image to [`v0.90.13`](https://github.com/hatchet-dev/hatchet/releases/tag/v0.90.13).

## [0.11.0] - 2026-05-19

- Run database migrations as a Helm pre-upgrade hook so failed migrations block new application pods from rolling out.
- Add configurable `migrationJob.activeDeadlineSeconds` and `migrationJob.backoffLimit` values.
- Retain failed migration hook Jobs by default for debugging.
- Fix setup Job template rendering invalid YAML on upgrade when both `migrationJob.enabled=true` (the install-time path is skipped on upgrade) and `seedJob.enabled=false`: omit `initContainers:` instead of emitting a bare `[]` at the wrong indentation.
- Honor `migrationJob.activeDeadlineSeconds` and `migrationJob.backoffLimit` on the install-time setup Job as well; previously those values only applied to the pre-upgrade hook Job and the install-time Job used hardcoded values (15-minute ceiling).

## [0.10.5] - 2026-05-01

- Updates the default Hatchet image to [`v0.84.0`](https://github.com/hatchet-dev/hatchet/releases/tag/v0.84.0).

## [0.10.4] - 2026-03-11

- Updates the default Hatchet image to [`v0.79.12`](https://github.com/hatchet-dev/hatchet/releases/tag/v0.79.12).

## [0.10.3] - 2026-01-13

- Updates the default Hatchet image to [`v0.74.14`](https://github.com/hatchet-dev/hatchet/releases/tag/v0.74.14).

## [0.10.2] - 2026-01-09

- Updates the default Hatchet image to [`v0.74.9`](https://github.com/hatchet-dev/hatchet/releases/tag/v0.74.9).

## [0.10.1] - 2025-11-01

- Introduce `sharedConfig.image.tag` variable to set the same tag for all Hatchet images
- Inject `.Values.deploymentEnvFrom` for `check-db-connection` init container

## [0.10.0] - 2025-09-22

- Use image tag `v0.71.0` for all Hatchet services
- Change default image `pullPolicy` to be `IfNotPresent` from `Always`
- Allow new Helm value option `deployment.extraPorts` to expose extra ports such as the Prometheus metrics server
- Add a new `initContainer` called `check-db-connection` for the setup job to check if the database is live and reachable as a first step

## [0.9.2] - 2025-04-03

## [0.9.1] - 2025-04-03

## [0.9.0] - 2025-04-01

## [0.8.0] - 2024-11-25

## [0.7.0] - 2024-11-22

## [0.6.6] - 2024-09-26

## [0.6.5] - 2024-09-26

## [0.6.4] - 2024-09-26

## [0.6.3] - 2024-08-23

## [0.6.2] - 2024-08-23

## [0.6.1] - 2024-08-22

## [0.6.0] - 2024-08-22

## [0.5.0] - 2024-08-20

## [0.4.0] - 2024-06-18

## [0.3.0] - 2024-06-13

## [0.2.0] - 2024-03-02

## [0.1.0] - 2024-02-21

[Unreleased]: https://github.com/hatchet-dev/hatchet-charts/compare/hatchet-api-0.24.1...HEAD
[0.24.1]: https://github.com/hatchet-dev/hatchet-charts/releases/tag/hatchet-api-0.24.1
[0.24.0]: https://github.com/hatchet-dev/hatchet-charts/releases/tag/hatchet-api-0.24.0
[0.22.0]: https://github.com/hatchet-dev/hatchet-charts/releases/tag/hatchet-api-0.22.0
[0.21.1]: https://github.com/hatchet-dev/hatchet-charts/releases/tag/hatchet-api-0.21.1
[0.21.0]: https://github.com/hatchet-dev/hatchet-charts/releases/tag/hatchet-api-0.21.0
[0.20.0]: https://github.com/hatchet-dev/hatchet-charts/releases/tag/hatchet-api-0.20.0
[0.19.0]: https://github.com/hatchet-dev/hatchet-charts/releases/tag/hatchet-api-0.19.0
[0.18.0]: https://github.com/hatchet-dev/hatchet-charts/releases/tag/hatchet-api-0.18.0
[0.17.0]: https://github.com/hatchet-dev/hatchet-charts/releases/tag/hatchet-api-0.17.0
[0.16.0]: https://github.com/hatchet-dev/hatchet-charts/releases/tag/hatchet-api-0.16.0
[0.15.0]: https://github.com/hatchet-dev/hatchet-charts/releases/tag/hatchet-api-0.15.0
[0.14.0]: https://github.com/hatchet-dev/hatchet-charts/releases/tag/hatchet-api-0.14.0
[0.13.3]: https://github.com/hatchet-dev/hatchet-charts/releases/tag/hatchet-api-0.13.3
[0.13.2]: https://github.com/hatchet-dev/hatchet-charts/releases/tag/hatchet-api-0.13.2
[0.13.1]: https://github.com/hatchet-dev/hatchet-charts/releases/tag/hatchet-api-0.13.1
[0.13.0]: https://github.com/hatchet-dev/hatchet-charts/releases/tag/hatchet-api-0.13.0
[0.12.4]: https://github.com/hatchet-dev/hatchet-charts/releases/tag/hatchet-api-0.12.4
[0.12.3]: https://github.com/hatchet-dev/hatchet-charts/releases/tag/hatchet-api-0.12.3
[0.12.2]: https://github.com/hatchet-dev/hatchet-charts/releases/tag/hatchet-api-0.12.2
[0.12.1]: https://github.com/hatchet-dev/hatchet-charts/releases/tag/hatchet-api-0.12.1
[0.12.0]: https://github.com/hatchet-dev/hatchet-charts/releases/tag/hatchet-api-0.12.0
[0.11.0]: https://github.com/hatchet-dev/hatchet-charts/releases/tag/hatchet-api-0.11.0
[0.10.5]: https://github.com/hatchet-dev/hatchet-charts/releases/tag/hatchet-api-0.10.5
[0.10.4]: https://github.com/hatchet-dev/hatchet-charts/releases/tag/hatchet-api-0.10.4
[0.10.3]: https://github.com/hatchet-dev/hatchet-charts/releases/tag/hatchet-api-0.10.3
[0.10.2]: https://github.com/hatchet-dev/hatchet-charts/releases/tag/hatchet-api-0.10.2
[0.10.1]: https://github.com/hatchet-dev/hatchet-charts/releases/tag/hatchet-api-0.10.1
[0.10.0]: https://github.com/hatchet-dev/hatchet-charts/releases/tag/hatchet-api-0.10.0
[0.9.2]: https://github.com/hatchet-dev/hatchet-charts/releases/tag/hatchet-api-0.9.2
[0.9.1]: https://github.com/hatchet-dev/hatchet-charts/releases/tag/hatchet-api-0.9.1
[0.9.0]: https://github.com/hatchet-dev/hatchet-charts/releases/tag/hatchet-api-0.9.0
[0.8.0]: https://github.com/hatchet-dev/hatchet-charts/releases/tag/hatchet-api-0.8.0
[0.7.0]: https://github.com/hatchet-dev/hatchet-charts/releases/tag/hatchet-api-0.7.0
[0.6.6]: https://github.com/hatchet-dev/hatchet-charts/releases/tag/hatchet-api-0.6.6
[0.6.5]: https://github.com/hatchet-dev/hatchet-charts/releases/tag/hatchet-api-0.6.5
[0.6.4]: https://github.com/hatchet-dev/hatchet-charts/releases/tag/hatchet-api-0.6.4
[0.6.3]: https://github.com/hatchet-dev/hatchet-charts/releases/tag/hatchet-api-0.6.3
[0.6.2]: https://github.com/hatchet-dev/hatchet-charts/releases/tag/hatchet-api-0.6.2
[0.6.1]: https://github.com/hatchet-dev/hatchet-charts/releases/tag/hatchet-api-0.6.1
[0.6.0]: https://github.com/hatchet-dev/hatchet-charts/releases/tag/hatchet-api-0.6.0
[0.5.0]: https://github.com/hatchet-dev/hatchet-charts/releases/tag/hatchet-api-0.5.0
[0.4.0]: https://github.com/hatchet-dev/hatchet-charts/releases/tag/hatchet-api-0.4.0
[0.3.0]: https://github.com/hatchet-dev/hatchet-charts/releases/tag/hatchet-api-0.3.0
[0.2.0]: https://github.com/hatchet-dev/hatchet-charts/releases/tag/hatchet-api-0.2.0
[0.1.0]: https://github.com/hatchet-dev/hatchet-charts/releases/tag/hatchet-api-0.1.0
