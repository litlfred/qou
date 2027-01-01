---
# qou-tn6f
$schema: bean/1.0.0
title: 'GAP: count of surviving normal-form words in inductive GB reduction'
status: completed
type: task
priority: normal
tags:
    - narrative-proof
created_at: 2026-11-29T16:33:44Z
updated_at: 2026-12-27T23:47:09Z
parent: qou-uisz
---

prop:inductive-gb-reduction now proves min(6*12^{k-1}, n!). The table's reduced sizes 2, 8, 32, 128 and the earlier binomial bound C(A-1, floor((A-1)/2)) are underived and mutually inconsistent. Either derive a count of surviving normal-form words (with the strand count n of the nuclear word fixed: def:derived-atom says H_A(q) but nucleons live in H_3(q)) or remove the column.

From the narrative-proof owner-items pass, 2026-11-29.



## 2026-12-27 21:28Z claimed
Claimed by 'Prove so(N) and sp(N) braid relations' (session_01Qmmkt6dpvByZmfxNxuzADw).



# qou-tn6f: done once PR for prop:separated-support-count merges
- Derived: under the Hecke basis rule, one separated inductive step has exactly |N||C||𝔑| words over a domain (Lean QOU/Confinement/SeparatedSupportCount.lean).
- The 2, 8, 32, 128 column and the binomial bound were already gone from main; the leftover sentence is binned.
- NEW follow-up bean (owner card 2026-12-27 21:40Z): def:derived-atom says A(Z,N) ∈ H_A(q), but steps 3–4 put each nucleon in H_3(q), and notation-collisions writes the electron-free core as B_K ∈ H_{3A}(q) and the neutral atom as H_{A+Z}(q). Fix the strand count of steps 5–6.

## 2026-12-27 23:47Z: litlfred/qou#21033 merged
The separated-support count is added. Closed. The follow-up on the strand count is split off.
