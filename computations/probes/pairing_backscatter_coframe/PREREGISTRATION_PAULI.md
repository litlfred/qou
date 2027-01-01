# Preregistration 7: the Pauli switch for the pn pair (written before any run)

Date 2026-12-29. Coordinator relay 20:20Z under the standing new-result rule; follows PR 21593
(merged) and the exterior-states-of-a-sum Lean of PR 21572. Already seen and declared: measured `r/Δ`
on shared j-subshell nuclei 0.513 (A<40, n 18), 0.437 (40–100, n 24); unshared 0.281, 0.308, 0.248,
0.218 by band; S1 = 0.743, S2 = 0.233. Before writing this file I estimated PS1 by hand from typical
light subshells (about 0.47 and 0.39); that estimate is why PS1 is predicted to pass, and it is declared.

## Derivation

Two nucleons in the same spatial orbital need an even relative motion, so their spin-isospin state lies
in the exterior square of `C² ⊗ C²` (PR 21572: `Λ²(V ⊕ W) = Λ²V ⊕ V⊗W ⊕ Λ²W`). The cup in both spin and
isospin is symmetric and is excluded there; among the pn states that remain the isospin-cup share is
`[3]/[2]²` (reading S1). In different spatial orbitals odd relative motion allows the double cup (S2).

## Readings (labels: Mayer–Jensen subshells as in preregistration 5)

- **PS**: `w = w_S1 = ½[3]/[2]²` if the odd p and odd n share a j-subshell, else `w_S2 = ½/[2]²`.
- **PS1**: on a shared subshell `j`, the pair shares a spatial orbital (one of `j + ½` time-reversed
  orbital pairs, Markov-uniform) with probability `g = 2/(2j+1)`; `w = g w_S1 + (1 − g) w_S2`. Else S2.
- **PS2**: as PS1 with `g` = vacancy share of the shared subshell, `(Ω − k_p − k_n + 2)/Ω`, `Ω = 2j+1`,
  `k_p`, `k_n` the protons and neutrons in it under naive filling (the partial-filling share).

`r/Δ = 2w − (1 − w)c₁` (Lean `oddodd_residual_weighted`).

## Test T13

Cells: shared subshell × {A<40, 40–100} and unshared × all four bands (cells with n ≥ 5). Pass if the
predicted median is within 0.1 of the measured median in every cell. **Predict: PS FAIL** (shared cells
off by 0.23 and 0.31), **PS1 PASS**, **PS2 FAIL** (no estimate made; guessed).
T14: β Q for PS1 with T3 scoring; pass if 1009 median and oo→ee median are both ≤ C1's (11.750 %,
11.165 %). **Predict FAIL** (it lies close to S2, which scored 11.93 %).

Nothing selected or wired. 0 fitted parameters. Scope (a).
