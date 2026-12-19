# Preregistration: Yukawa vertex word and the h-order of ψ²H³ and ψ²XH

Written 2026-12-13 before any code in this directory was run. Bean `qou-wlkl` (Yukawa step; owner
card "All three, in that order"). Scope (a): exact arithmetic, a Reading, never Derived.
Definitions are those of `computations/probes/dim6_h_order/PREREGISTRATION.md`.

## Source of the Yukawa word (not redone here)

PR #14160 (thread "Settle weak carrier and EM exponent", head 9501519caf), audit
`2026-12-13-higgs-braided-properties.md`: P1 reads the Higgs as the connection across the chiral
gap, σ − σ⁻¹ = h·1 (Chamseddine–Connes 1997, §3); P2 reads the clasp e = q − σ, e² = [2]e, with the
open cup–cap e as the force vertex. Its vacuum scalars (h vs [2]) are left unpicked; this probe does
not pick one.

## Readings under test (both reported)

* Y1 = σ₀ − σ₀⁻¹ (P1). Section term by term: T₀ − T₀ = 0, so D(Y1) = Y1.
* Y2 = e = q·1 − σ₀ (P2), classical lift 1 − T₀, so D(Y2) = (q − 1)·1. q is not in Z[h]; work
  h-adically, q = 1 + h/2 + O(h²).

## Claims (pass/fail fixed now)

1. ord(Y1) = 1 with leading symbol the identity; D(Y1) = h·1 exactly (both sections).
2. ord(Y2) = 1 with leading symbol ½·identity.
3. Because both departures are central scalars, the connected order of any product with one Yukawa
   factor is exactly 1 + the connected order of the other factors, and a Yukawa factor can never be
   a zero divisor. Checked exactly for Y1 in the products below; for Y2 it follows from claim 2.
4. Products (Readings, built to match the AEW tree/loop count, so agreement is not a prediction):
   ψ²H³ (tree) = Y·H, H = σ⁸; ψ²XH (loop) = Y·V·H. Predicted connected order 2 and 3.
   Shared- and disjoint-strand placements on H₃/H₄ are all reported.

## Expected caveat to report either way

If claim 1 holds, the Yukawa word carries no braid content beyond the scalar h: inserting it only
multiplies by h. That is a statement about the Reading, not about the Yukawa coupling.
