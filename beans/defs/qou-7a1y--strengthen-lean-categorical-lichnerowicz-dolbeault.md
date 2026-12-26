---
# qou-7a1y
$schema: bean/1.0.0
title: 'Strengthen Lean: categorical-lichnerowicz — Dolbeault reading as its own proposition; ring-first quarter'
status: in-progress
type: task
tags:
    - lean
created_at: 2026-12-08T00:26:43Z
updated_at: 2026-12-15T13:30:00Z
parent: qou-u3jb
---

Block categorical-lichnerowicz. The Bring/Dolbeault paragraphs moved to rem:categorical-lichnerowicz-dolbeault. To prove them: a separate proposition whose lean.ref is QOU.Lichnerowicz.DolbeaultDiracSquare (scaled_dirac_sq_fst, kahler_identity_dim_one, skew_adjoint_of_closed), with its own narrative proof, stating the Chern-connection and closed-trace inputs as hypotheses. Also restate categorical_lichnerowicz ring-first: replace the ⅟4 / Invertible (4 : R) fraction by a hypothesis of the form 4 • C = Sc (no fractions).

2026-12-15 (thread 'Strengthen seven QOU-chapter Lean proofs'): the ring-first part is done on main (2026-12-14, owner card 'Curvature endomorphism form'): categorical_lichnerowicz takes cR in the algebra, no ⅟4 / Invertible 4. Still open: the Dolbeault reading as its own proposition with lean.ref QOU.Lichnerowicz.DolbeaultDiracSquare. That adds a new result block, so it needs its own owner card; not done here.

_2026-12-26T11:40Z_ — Claimed by thread "Derive the Dirac operator follow-ups" (https://claude.ai/code/session_01VQDpPfbmCjxD4Y5mVNx9Cm). Draft on branch claude/dolbeault-reading-prop-2026-12-26: prop:dolbeault-reading-square + prf, lean.ref QOU.Lichnerowicz.DolbeaultDirac.dolbeault_reading (bundle of scaled_dirac_sq_fst, degree preservation, kahler_identity_dim_one); remark links it. KG PASS. PR only on the owner's card.
