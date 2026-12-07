---
# qou-m2tr
title: Are the transient parts of the jet mass integrand traceless? (conj:descended-level-zero)
status: in-progress
type: task
created_at: 2026-12-04T23:45:00Z
updated_at: 2026-12-07T14:20:00Z
parent: qou-mfx2
---

After qou-3d49 (PR #11621, Carl's card 2026-12-04 23:31Z "Telescoping + named conj"), conj:descended-level-zero states exactly: tr((1−τ̂_n) α^(n+1)) = 0 for every n. Task: compute the transient traces of the actual jet integrand α^(n) (needs the jet-level integrands of def:mass-identity), prove or refute. Also open: lem:descent step 2 (connection restriction) for noncommutative A, which prop:descended-counted-once uses.

## 2026-12-07 — in review: draft PR #12881 (issue #12880), branch claude/project-thread-8p0ex6 (https://claude.ai/code/session_01Qmmkt68amx48GFd2QTgNiV)
See docs/audits/2026-12-07-mtower-m2tr-transient-traces.md. Finite type proved (Lean DescendedLevelZeroFiniteType: conj ⇔ stationary tower). Regularised Peter–Weyl: unknot, unlink, Hopf pass under scheme S; knotted components (trefoil, figure-eight, nucleons) have Gaussian summands, so scheme S gives no value. Open: a false-theta regularisation (owner's call); lem:descent step 2 for noncommutative A.
