## Purpose

Track a coherent set of Satuk Desktop source trees that can run alongside an unmodified Plasma installation. Keep the suite installable independently of the distribution image.

## Implementation

1. Maintain the integration manifest, workspace, feature matrix, dependency locks and end-to-end validation. Treat the individual repositories as the source of truth.
2. Keep portable configuration and window policy in core, protocol ownership in the selected backend and controls in a restartable shell. A desktop login starts exactly one native window manager. Optional XWayland does not fulfill the native X11 target.
3. Require a first frame, usable keyboard focus, safe fallback, session-scoped environment and an orderly exit before treating any session as runnable. Keep the existing session chooser and fallback visible.
4. Ship a minimal default and opt-in profiles. Avoid background polling and unconditional animation. Record evidence before making performance claims.

## Acceptance

- Verify every imported directory against its pinned upstream Git tree. Reject edits outside a controlled sync. Ensure a stale or missing component cannot pass integration.
- Require reproducible standalone and aggregate builds when crates exist. Confirm core changes are exercised by both backends with the same tests.
- Run the same terminal, file manager, layout, input, portal, lock, restart and exit scenarios in isolated Wayland and real Xorg sessions. Confirm Plasma still works afterward.
- Record exact software revisions, test environment, real images, resource use, known issues and tests that could not run. A draft release must remain blocked while licensing is undecided.
