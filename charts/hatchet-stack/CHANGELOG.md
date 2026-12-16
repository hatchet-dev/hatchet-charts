# Changelog - Hatchet Stack

All notable changes to the Hatchet Stack Helm chart will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [0.24.1] - 2026-12-16

- The bundled Postgres now starts with `timezone='UTC'`. Hatchet refuses to start on a database whose timezone is not UTC, and the Postgres image defaults to GMT.

## [0.24.0] - 2026-12-07

- Update the default Hatchet image to [`v0.123.4`](https://github.com/hatchet-dev/hatchet/releases/tag/v0.123.4).
- Bump the bundled `hatchet-api` and `hatchet-frontend` subcharts to `0.24.0`.

## [0.23.0] - 2026-11-30

- **Breaking.** `sharedConfig.serverAuthSetEmailVerified` now defaults to `"f"`. The old default marked every signup as verified without proof, which lets anyone who can reach the signup page claim an email address they do not own. New email and password signups are blocked with a verify-your-email error. The seeded admin and Google or GitHub logins are unaffected. Set it to `"t"` only for local testing.

## [0.22.0] - 2026-11-23

- Update the default Hatchet image to [`v0.120.24`](https://github.com/hatchet-dev/hatchet/releases/tag/v0.120.24).
- Bump the bundled `hatchet-api` and `hatchet-frontend` subcharts to `0.22.0`.

## [0.21.1] - 2026-11-12

- Bump the bundled `hatchet-api` subchart to `0.21.1`, which removes the `SYS_PTRACE` capability and `shareProcessNamespace` from the setup, migration, seed and worker-token Job containers.

## [0.21.0] - 2026-10-26

- Update the default Hatchet image to [`v0.114.2`](https://github.com/hatchet-dev/hatchet/releases/tag/v0.114.2).
- Bump the bundled `hatchet-api` and `hatchet-frontend` subcharts to `0.21.0`.

## [0.20.0] - 2026-10-09

- Update the default Hatchet image to [`v0.110.5`](https://github.com/hatchet-dev/hatchet/releases/tag/v0.110.5).
- Bump the bundled `hatchet-api` and `hatchet-frontend` subcharts to `0.20.0`.

## [0.19.0] - 2026-09-15

- Update the default Hatchet image to [`v0.107.0`](https://github.com/hatchet-dev/hatchet/releases/tag/v0.107.0).
- Bump the bundled `hatchet-api` and `hatchet-frontend` subcharts to `0.19.0`.

## [0.18.0] - 2026-09-08

- Update the default Hatchet image to [`v0.106.5`](https://github.com/hatchet-dev/hatchet/releases/tag/v0.106.5).
- Bump the bundled `hatchet-api` and `hatchet-frontend` subcharts to `0.18.0`.

## [0.17.0] - 2026-08-31

- Update the default Hatchet image to [`v0.105.16`](https://github.com/hatchet-dev/hatchet/releases/tag/v0.105.16).
- Bump the bundled `hatchet-api` and `hatchet-frontend` subcharts to `0.17.0`.

## [0.16.0] - 2026-08-25

- Update the default Hatchet image to [`v0.105.2`](https://github.com/hatchet-dev/hatchet/releases/tag/v0.105.2).
- Bump the bundled `hatchet-api` and `hatchet-frontend` subcharts to `0.16.0`.

## [0.15.0] - 2026-08-17

- Update the default Hatchet image to [`v0.101.27`](https://github.com/hatchet-dev/hatchet/releases/tag/v0.101.27).
- Bump the bundled `hatchet-api` and `hatchet-frontend` subcharts to `0.15.0`.

## [0.14.0] - 2026-08-04

- Update the default Hatchet image to [`v0.98.9`](https://github.com/hatchet-dev/hatchet/releases/tag/v0.98.9).
- Bump the bundled `hatchet-api` and `hatchet-frontend` subcharts to `0.14.0`.

## [0.13.3] - 2026-07-17

- Add `caddy.address` to configure the Caddy site address (the top line of the generated Caddyfile). Defaults to `http://localhost:8080`, unchanged from previous releases, which serves only requests with `Host: localhost` and matches the documented `kubectl port-forward` workflow. Set it to `":8080"` to serve any `Host` instead, e.g. when fronting Caddy with an ingress, service mesh or VPN overlay such as Tailscale.
- Add `caddy.service.type` to configure the Caddy Service type. Defaults to `LoadBalancer`, unchanged from previous releases. Set it to `ClusterIP` to front Caddy with your own ingress instead of provisioning a cloud load balancer.
- Bump the bundled `hatchet-api` and `hatchet-frontend` subcharts to `0.13.3`: the PodDisruptionBudget moves to the `policy/v1` API version so it installs on Kubernetes 1.25+, and `image.pullSecrets` now reach the bootstrap Job pod specs. See those charts' changelogs for details.
- Raise the documented Kubernetes prerequisite from 1.18+ to 1.30+. The chart already depended on APIs newer than 1.18, so the previous floor was inaccurate.

## [0.13.2] - 2026-07-16

- The bundled `hatchet-api` subcharts now clean up their setup and `create-worker-token` Jobs automatically via `jobTTLSecondsAfterFinished` (default `600`), so Completed bootstrap pods no longer accumulate. See the `hatchet-api` changelog for details.
- Bump the bundled `hatchet-api` and `hatchet-frontend` subcharts to `0.13.2`.

## [0.13.1] - 2026-07-16

- Remove the hardcoded `SERVER_DEFAULT_ENGINE_VERSION` key from the rendered `hatchet-shared-config` Secret.
- Bump the bundled `hatchet-api` and `hatchet-frontend` subcharts to `0.13.1`.

## [0.13.0] - 2026-07-14

- Updates the default Hatchet image to [`v0.94.10`](https://github.com/hatchet-dev/hatchet/releases/tag/v0.94.10).

## [0.12.4] - 2026-07-09

- Add `global.sharedConfigSecretName` to rename the `hatchet-shared-config` Secret (defaults to `hatchet-shared-config`). The value is passed through `tpl`, so a release-scoped name such as `'{{ .Release.Name }}-shared-config'` lets multiple releases run in the same namespace without a name collision.
- Render each backend component's `envFrom` (and `deploymentEnvFrom`) through `tpl`, so secret/configmap names can reference release values.

## [0.12.3] - 2026-07-07

- Chart version bump only; no template changes in this release.

## [0.12.2] - 2026-07-06

- Add icon for chart
- Enable signing of chart

## [0.12.1] - 2026-07-05

- Added JSON schema for values
- Added NOTES.txt

## [0.12.0] - 2026-06-30

- Updates the default Hatchet image to [`v0.90.13`](https://github.com/hatchet-dev/hatchet/releases/tag/v0.90.13).

## [0.11.0] - 2026-05-19

- Run API database migrations as a Helm pre-upgrade hook so failed migrations block new application pods from rolling out.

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
- Fix Caddy's image tag value
- Set `postgres.primary.resourcesPreset` to `"medium"`

## [0.10.0] - 2025-09-22

- Use image tag `v0.71.0` for all Hatchet services
- Change default image `pullPolicy` to be `IfNotPresent` from `Always`
- Allow option to set custom Caddy image
- Use `bitnamilegacy` repository for Bitnami charts
- Upgrade Bitnami `postgresql` chart to `16.7.27`
- Upgrade Bitnami `rabbitmq` chart to `16.0.14`

## [0.9.2] - 2025-04-03

## [0.9.1] - 2025-04-03

## [0.9.0] - 2025-04-01

## [0.8.0] - 2024-11-25

## [0.7.0] - 2024-11-22

## [0.6.6] - 2024-09-26

## [0.6.5] - 2024-09-26

## [0.6.3] - 2024-08-23

## [0.6.2] - 2024-08-23

## [0.6.1] - 2024-08-22

## [0.6.0] - 2024-08-22

## [0.5.0] - 2024-08-20

## [0.4.0] - 2024-06-18

## [0.3.0] - 2024-06-13

## [0.2.0] - 2024-03-02

## [0.1.0] - 2024-02-21

[Unreleased]: https://github.com/hatchet-dev/hatchet-charts/compare/hatchet-stack-0.24.1...HEAD
[0.24.1]: https://github.com/hatchet-dev/hatchet-charts/releases/tag/hatchet-stack-0.24.1
[0.24.0]: https://github.com/hatchet-dev/hatchet-charts/releases/tag/hatchet-stack-0.24.0
[0.23.0]: https://github.com/hatchet-dev/hatchet-charts/releases/tag/hatchet-stack-0.23.0
[0.22.0]: https://github.com/hatchet-dev/hatchet-charts/releases/tag/hatchet-stack-0.22.0
[0.21.1]: https://github.com/hatchet-dev/hatchet-charts/releases/tag/hatchet-stack-0.21.1
[0.21.0]: https://github.com/hatchet-dev/hatchet-charts/releases/tag/hatchet-stack-0.21.0
[0.20.0]: https://github.com/hatchet-dev/hatchet-charts/releases/tag/hatchet-stack-0.20.0
[0.19.0]: https://github.com/hatchet-dev/hatchet-charts/releases/tag/hatchet-stack-0.19.0
[0.18.0]: https://github.com/hatchet-dev/hatchet-charts/releases/tag/hatchet-stack-0.18.0
[0.17.0]: https://github.com/hatchet-dev/hatchet-charts/releases/tag/hatchet-stack-0.17.0
[0.16.0]: https://github.com/hatchet-dev/hatchet-charts/releases/tag/hatchet-stack-0.16.0
[0.15.0]: https://github.com/hatchet-dev/hatchet-charts/releases/tag/hatchet-stack-0.15.0
[0.14.0]: https://github.com/hatchet-dev/hatchet-charts/releases/tag/hatchet-stack-0.14.0
[0.13.3]: https://github.com/hatchet-dev/hatchet-charts/releases/tag/hatchet-stack-0.13.3
[0.13.2]: https://github.com/hatchet-dev/hatchet-charts/releases/tag/hatchet-stack-0.13.2
[0.13.1]: https://github.com/hatchet-dev/hatchet-charts/releases/tag/hatchet-stack-0.13.1
[0.13.0]: https://github.com/hatchet-dev/hatchet-charts/releases/tag/hatchet-stack-0.13.0
[0.12.4]: https://github.com/hatchet-dev/hatchet-charts/releases/tag/hatchet-stack-0.12.4
[0.12.3]: https://github.com/hatchet-dev/hatchet-charts/releases/tag/hatchet-stack-0.12.3
[0.12.2]: https://github.com/hatchet-dev/hatchet-charts/releases/tag/hatchet-stack-0.12.2
[0.12.1]: https://github.com/hatchet-dev/hatchet-charts/releases/tag/hatchet-stack-0.12.1
[0.12.0]: https://github.com/hatchet-dev/hatchet-charts/releases/tag/hatchet-stack-0.12.0
[0.11.0]: https://github.com/hatchet-dev/hatchet-charts/releases/tag/hatchet-stack-0.11.0
[0.10.5]: https://github.com/hatchet-dev/hatchet-charts/releases/tag/hatchet-stack-0.10.5
[0.10.4]: https://github.com/hatchet-dev/hatchet-charts/releases/tag/hatchet-stack-0.10.4
[0.10.3]: https://github.com/hatchet-dev/hatchet-charts/releases/tag/hatchet-stack-0.10.3
[0.10.2]: https://github.com/hatchet-dev/hatchet-charts/releases/tag/hatchet-stack-0.10.2
[0.10.1]: https://github.com/hatchet-dev/hatchet-charts/releases/tag/hatchet-stack-0.10.1
[0.10.0]: https://github.com/hatchet-dev/hatchet-charts/releases/tag/hatchet-stack-0.10.0
[0.9.2]: https://github.com/hatchet-dev/hatchet-charts/releases/tag/hatchet-stack-0.9.2
[0.9.1]: https://github.com/hatchet-dev/hatchet-charts/releases/tag/hatchet-stack-0.9.1
[0.9.0]: https://github.com/hatchet-dev/hatchet-charts/releases/tag/hatchet-stack-0.9.0
[0.8.0]: https://github.com/hatchet-dev/hatchet-charts/releases/tag/hatchet-stack-0.8.0
[0.7.0]: https://github.com/hatchet-dev/hatchet-charts/releases/tag/hatchet-stack-0.7.0
[0.6.6]: https://github.com/hatchet-dev/hatchet-charts/releases/tag/hatchet-stack-0.6.6
[0.6.5]: https://github.com/hatchet-dev/hatchet-charts/releases/tag/hatchet-stack-0.6.5
[0.6.3]: https://github.com/hatchet-dev/hatchet-charts/releases/tag/hatchet-stack-0.6.3
[0.6.2]: https://github.com/hatchet-dev/hatchet-charts/releases/tag/hatchet-stack-0.6.2
[0.6.1]: https://github.com/hatchet-dev/hatchet-charts/releases/tag/hatchet-stack-0.6.1
[0.6.0]: https://github.com/hatchet-dev/hatchet-charts/releases/tag/hatchet-stack-0.6.0
[0.5.0]: https://github.com/hatchet-dev/hatchet-charts/releases/tag/hatchet-stack-0.5.0
[0.4.0]: https://github.com/hatchet-dev/hatchet-charts/releases/tag/hatchet-stack-0.4.0
[0.3.0]: https://github.com/hatchet-dev/hatchet-charts/releases/tag/hatchet-stack-0.3.0
[0.2.0]: https://github.com/hatchet-dev/hatchet-charts/releases/tag/hatchet-stack-0.2.0
[0.1.0]: https://github.com/hatchet-dev/hatchet-charts/releases/tag/hatchet-stack-0.1.0
