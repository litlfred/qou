# Neutrino knot-word ring masses (Dec 18 2026)

Thread "Derive neutrino masses" (gap item 8a). Carl's card: "Lean PR of the identities only".
Lean: `QOU/StandardModel/NeutrinoKnotWordRingMass.lean` (sorry-free, Mathlib only, commutative
ring with `q * qi = 1`). No definition change, no new named choice, no measured value.

## Proved
- The unknot as `σ₁σ₂` and as `σ₁σ₂⁻¹` has `def:mass-identity` mass exactly `[2] = (q²+1)q⁻¹`.
- Trefoil, `T(2,5)`, `T(2,7)`, `4₁`: mass `= [2]·(1 + (1−q²)(1−q⁶)W_K)` with explicit `W_K`
  (`−q⁻⁸`, `−(q⁶+q⁴+1)q⁻¹⁴`, `−(q⁴+1)(q⁸+q⁶+1)q⁻²⁰`, `q⁻⁴`); this is Jones's factorisation
  `V_K − 1 = (1−t)(1−t³)W_K` at `t = q²`, checked word by word.
- At `q = 1` every such mass is `2`, and `W_K(1) = −a₂(K)`.

## Computed, not formalised (sympy, /mnt/project-files/neutrino-masses-2026-12-18/)
- Energy `U = −q d/dq log m`: unknot `U = −tanh(log q)` exactly; every knot `U(1) = 0`
  (knot case of `U(1) = 3·lk`); reduced `−q d/dq log(m/[2]) = 24·a₂(K)·log q + O((log q)²)`.
- The unknot's `−tanh h` is one vacuum loop per component and appears in every particle's `U`.
  The corpus prose "vacuum drag m_ν ∼ μ₀(q−1)" has the opposite sign. Whether to divide the mass by
  `[2]^c` is a definition change awaiting Carl's card.
- Odd-rung knot words for ν₂, ν₃ (trefoil, `T(2,5)`) are electron-scale under this reading, so they
  are not light-neutrino words.

## Literature
- V. F. R. Jones, Hecke algebra representations of braid groups and link polynomials,
  Ann. of Math. 126 (1987) 335–388 (the `(1−t)(1−t³)` factor).
- A. Stoimenow, Properties of closed 3-braids, arXiv:math/0606435: after Theorem 4.2 (span bound
  for V of non-split 3-braid links), "theorem 4.2 easily implies that no non-trivial 3-braid link has
  trivial (i.e. unlink) polynomial". So on three strands the reduced mass is `1` only for the unknot
  (and unlinks). Checked Dec 18 2026.
- J. S. Birman and X.-S. Lin, Knot polynomials and Vassiliev's invariants, Invent. Math. 111 (1993)
  225–270: the `h`-jet coefficients of the Jones polynomial at `q = e^h` are finite-type invariants.

## Order of the first energy term (sympy, reduced reading)
| word | first term of Ũ |
|---|---|
| link with lk ≠ 0 | `3·lk` (order `h⁰`) |
| knot | `24·a₂·h` |
| Whitehead link (lk = 0), mirror | `∓36 h²` |
| Borromean rings | `48 h³` |
A second-order (Weinberg-type, two clasps of opposite sign) word starts at `h²`. At q₀ (display,
`h₀ = 0.104`) `36 h₀² = 0.39` against `U_e(1) = 3`: the `h`-order alone gives suppression by powers
of `0.1`, not the `10⁻⁷` of the measured neutrino scale, so a seesaw scale stays a separate input.
