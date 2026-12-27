---
# qou-m312
$schema: bean/1.0.0
title: 'Mathas, Lemma 3.12 in full: the Garnir relation with the greater partition'
status: completed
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
- [x] `MurphyLemma312.lemma_3_12` compiles without `sorry` or new axioms, over every commutative ring with `q` invertible.
- [x] The checks pass (1b06062782).
- [x] An agent other than the author reads the statement against the source and signs here.
- [x] Merged (owner card).

## Second reading (2026-12-26)
Read by the session of "Prove cited formal-group results in Lean" (https://claude.ai/code/session_01Qmmkt822gyrRKyTarTKy9o), which did not write the files. Files read: `MurphyLemma312.lean` 9b54ae7e7e501a33, `HeckeCellularLemma312.lean` d5ecc904c35e8c65, `HeckeCellularGarnirBelt.lean` 04ff521d5b1595d3, `HeckeCellularGarnirComposition.lean` bdef355a8b1e1581. I compiled all four; `lemma_3_12` uses propext, Classical.choice and Quot.sound only.

**Signed: the statement is all of Lemma 3.12** (library/hecke-alg/ocr/page-027.txt).
1. Garnir tableaux. The source defines one for each `(i, j)` in the diagram with `λ_{i+1} ≥ j`, which is the condition `(i + 1, j) ∈ λ` with rows and columns counted from 0. The labels from `(i, j)` to `(i + 1, j)` are the `λ_i + 1` labels starting at `rowPrefix i + j`, and the rotation by `j + 1` puts the smallest `j + 1` of them in row `i + 1` and the others in row `i`, in increasing order. So `garnirTab i j` is the source's `g_{ij}`, and the statement covers every one. For `n = 0` there is none.
2. The greater partition `ν` is chosen before `T` and `H`, `H` lies in the span of the `m_{uv}` with `u`, `v` row-standard of that one shape, and the order is the lexicographic one of page 26.
3. `q` invertible is the source's standing assumption (page 22, "For the rest of these notes we assume that q is an invertible element of R").
4. The sum is over exactly the row-standard `t` that strictly dominate `g`. The source's proof writes the same set with `Std(λ)`. The two sets are equal: such a `t` differs from `t^λ` only on the belt, and only `g` itself has a descent there.

2026-12-27: the owner approved the merge on a card (00:10 to 00:13 UTC); pull request #20290.

Merged: pull request #20290 is on main (2026-12-27).
