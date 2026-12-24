---
# qou-kzjb
$schema: bean/1.0.0
title: 'KZ braid representation vs Jimbo R-matrix on the Drinfeld category D_ℏ (split from qou-zoyv)'
status: todo
type: task
priority: normal
created_at: 2026-12-07T16:40:00Z
updated_at: 2026-12-07T16:40:00Z
parent: qou-o9ge
---

Split from qou-zoyv on 2026-12-07 (thread "Build the Lean and Mathlib foundations"). qou-zoyv's ribbon result is on main (PR #7743: D_ℏ is a monoidal, braided, ribbon category on |ℏ| ≤ 1/12; `qDim_V_eq_qint_two`). What it left open is the "stream goal": identify the braid representation coming from the KZ associator on D_ℏ with the Jimbo R-matrix representation (Drinfeld–Kohno at the level of D_ℏ). Related: qou-gzsp (KZ ≅ Jimbo comparison with gaps as hypotheses), qou-dgsw.

**2026-12-23, PR #18138 (issue #18137).** The conjugacy to Jimbo's braids for gl(N), so(N) and sp(N) at every nilpotent parameter, and the BMW relations, are in it (`HAdicDrinfeld/ConjugacyAllLevels.lean`). Not yet on main: it merges after the Kohno B, C, D branch `claude/kohno-bcd-7rv0kw`. Session: https://claude.ai/code/session_01Qmmkt5a1xDRYx8MVsKzHEq

**2026-12-23, PR #18138 merged** (12:19Z, merge commit `5844ef16e2`). On main now. Session: https://claude.ai/code/session_01Qmmkt5a1xDRYx8MVsKzHEq
