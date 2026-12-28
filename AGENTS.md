# AGENTS.md

Unity package `com.yes2games.yes2sdk`, the Yes2SDK for WebGL games. README.md is the product documentation; its Contributing and Automated tests sections are for work on this repository.

## Check

- `bash 'scripts~/checks.sh'` runs the Node checks that CI runs. Run it before you push. It needs Node and no Unity.
- One check: `node 'scripts~/test-jslib-bridges.mjs'`.
- EditMode tests need a Unity editor and licence; CI runs them through `ci~/consumer` (README.md, Automated tests).

## Rules

- Unity 2021.3 is the oldest supported editor.
- Every new file or folder in the package needs its `.meta` file with a new GUID. Unity ignores folders whose name ends in `~`.
- `ci~/core-contracts/` is a copy checked byte for byte against `ci~/core-contracts.lock.json`. Do not edit it by hand (README.md, Contributing).
- The control plane assembly compiles only with `YES2SDK_CONTROL_PLANE`.
- `package.json` is the only version source and Release Please moves it. Do not edit a version by hand.
- A push to `main` moves the `edge` tag, which games can install from, and merging the release pull request publishes a release.
- Changes reach `main` through a pull request.

## House rules

- Add no code comments. Keep the ones that are there.
- No AI attribution in commits, pull requests or issues.
- Never commit, print or log a secret, token or key.
