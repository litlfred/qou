---
# qou-fst4
$schema: bean/1.0.0
title: Trace h^4 coefficient m^2 (z^2 - 1) on zero-linking pure 3-braids, for every word length
status: in-progress
type: task
priority: medium
tags:
    - filtration
    - hecke
created_at: 2026-12-17T13:37:44Z
updated_at: 2026-12-22T15:55:25Z
parent: qou-fst0
---

Probe T8: for 692 non-trivial zero-linking pure words, L <= 10, m in {+-1, +-2}: beta - 1 = h^2 m (T0T1 - T1T0) + O(h^3) and tr beta - 1 = m^2 (z^2 - 1) h^4 + O(h^5). Not proved for all L. Two routes: carry degrees 2..4 through the letter induction; or use that the trace mod h^5 factors through ZP_3/I^5 (finite rank 57) so the identity reduces to finitely many checks. Research.


## 2026-12-22 claimed
Claimed by thread "Prove the Wulff stiffness limit" (lane B2 research, https://claude.ai/code/session_01Qmmkt8B5tfg6onU4LmB8aA). Plan: lower-central-series filtration for any group of h-unipotent units (gamma_n maps into 1 + h^n A), the degree-2 symbol law on zero-linking words as m (T0T1 - T1T0) given gamma_2/gamma_3 of P3 cyclic on [A12,A23]; then the trace h^4 law. Branch claude/fst4-symbol-law-2026-12-22.
