---
# qou-m312
$schema: bean/1.0.0
title: 'Mathas, Lemma 3.12 in full: the Garnir relation with the greater partition'
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-26T17:44:00Z
updated_at: 2026-12-26T17:44:00Z
parent: qou-5vkl
---

Claim `hecke-alg#lemma:3.12`. Lean had the algebra half (bean qou-i94k): `x_λ T_{d(g)} = Σ T_f x_ν − Σ x_λ T_{d(t)}` over some row-standard `t` that dominate `g`. Missing were: that the sum is over all such `t`, and that the first sum is a combination of `m_{uv}` with `u`, `v` row-standard of one partition greater than `λ`.

Held by "Prove cited information and knot results in Lean" (lane R5-N7), session https://claude.ai/code/session_01Qmmkt6Vx9S8JDg5t5LMy6H.

## Done when
- [ ] `MurphyLemma312.lemma_3_12` compiles without `sorry` or new axioms, over every commutative ring with `q` invertible.
- [ ] The checks pass.
- [ ] An agent other than the author reads the statement against the source and signs here.
- [ ] Merged (owner card).
