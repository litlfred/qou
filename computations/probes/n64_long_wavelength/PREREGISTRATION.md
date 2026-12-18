# Preregistration: N64 long-wavelength effective action from the Hecke structure

**Date:** 2026-12-13. **Issue:** #14178. Committed alone, before any probe or Lean in this directory runs. Not blind: the author knows the classical lattice results (Symanzik: a reflection-symmetric lattice action has no O(a) artefact).

## Question

N64 (register `intro-named-choices.md`) says the continuum actions of SM rows 2, 3, 33 are long-wavelength effective actions of the fixed-q0 lattice "with error of order (a/xi)^2". Is that error order derived from the Hecke algebra, and what of N64 is left once it is?

## Objects

- `J_m` = multiplicative Jucys–Murphy element of H_n(q), `J_1 = 1`, `J_{m+1} = s_m J_m s_m`, with `s^2 = (q - q^-1) s + 1` (corpus `qJM`). Eigenvalue `q^(2c)` on the seminormal vector, c the content (Ram 1997 Thm 4.1; corpus `QJucysMurphyEigen`).
- Bar-symmetric Laplacian `Delta_m := J_m + J_m^-1 - 2` (summand of corpus `barSymJMSum`; `QHeatKernelRate.heatRate_block` proves the block eigenvalue sum of `(q^c - q^-c)^2`).
- `P_c(q) := sum_{j<c} q^(2j) = q^(c-1) [c]_q`. Reading (corpus N65 and PR 14168): `q = e^lambda`, `lambda = a/xi`, content c plays the role of lattice momentum in units of 1/xi.

## Tests and predictions

- **T1 (Lean, any ring).** `J + J' - 2 = (J - 1)(1 - J')` when `J J' = 1`: the Laplacian is forward difference times backward difference. Predict: holds.
- **T2 (Lean, any commutative ring).** `(q - 1)^2` divides `P_n - n q^(n-1)`: the symmetric q-integer departs from n at second order. Predict: holds, via the reflection j -> n-1-j, with no division by 2.
- **T3 (Lean, any commutative ring).** `(q - 1)^4` divides `(q^2 - 1)^2 (P_c^2 - c^2 q^(2(c-1)))`, i.e. the eigenvalue `(q^c - q^-c)^2` of `Delta` departs from its leading term `c^2 (q - q^-1)^2` at relative order two. Plus the clearing identity `q^(2c)(q^c - q'^c)^2 = (q^2 - 1)^2 P_c^2` when `q q' = 1`. Predict: holds.
- **T4 (Lean, contrast).** The un-symmetrised derivative `(J - 1)/(q^2 - 1)` has eigenvalue `P_c`, and `P_c - c = (q - 1) Q_c` with `Q_c(1) = c(c - 1)`: a first-order artefact for every c >= 2. Predict: holds. So the second-order claim rests on bar symmetry, not on the Hecke relation alone.
- **T5 (probe, exact, n <= 5, every m).** In the T_w basis over Z[q, q^-1], every coefficient of `Delta_m` is divisible by `h^2 = (q - q^-1)^2`, and the quotient at q = 1 equals `(L_m)^2` in Z[S_n], `L_m = sum_{i<m} (i m)` the additive JM element. Predict: holds. If divisibility fails coefficientwise, the result is spectral only, and that is recorded.
- **T6 (probe, mpmath, proton pin string 1.1099785827513808).** Relative artefact `(q^c - q^-c)^2 / (2 c lambda)^2 - 1` for c = 1..4 equals `c^2 lambda^2 / 3` to leading order. Predict: holds; the c = 1 value is about 3.6e-3.

## What would count as what

- All of T1-T5 hold: the error-order clause of N64 is Derived, given the bar-symmetric generator (the corpus heat-kernel generator) and the Reading N65. N64 then narrows to (i) choosing the bar-symmetric form as the kinetic term (reflection symmetry), and (ii) isotropy of the k^2 term in four dimensions (an irreducible point group; anisotropy at order a^2 k^4 is inside the derived error). Register edits are proposed to the N-table thread, not made here.
- T5 fails: the statement is spectral (per block), not an algebra identity; N64's clause is still derived per block.
- T2 or T3 fails: the clause is not derived; record a negative.

Nothing measured enters any Lean statement. T6 is the only numeric line and uses only the pin string.
