import Mathlib.NumberTheory.LSeries.RiemannZeta
import Mathlib.NumberTheory.LSeries.Nonvanishing

/-!
# The shallow half of RH for `ζ`: the critical strip and the `s ↦ 1 − s` pairing

**Human-readable statement** (the semantic equivalent required by the owner
ruling of 2026-11-28; prose in `q-geometric-langlands/weil-bound-intro.md`):

> Let `s` be a non-trivial zero of the Riemann zeta function, i.e.
> `ζ(s) = 0` and `s` is not one of `−2, −4, −6, …`. Then `0 < Re s < 1`, and
> `1 − s` is again a non-trivial zero.

All objects are Mathlib's (`riemannZeta`, `Complex.Gamma`); nothing of QOU is
used. The proof is the functional equation
`ζ(1 − s) = 2 (2π)^{−s} Γ(s) cos(πs/2) ζ(s)` (`riemannZeta_one_sub`) together
with non-vanishing on `Re s ≥ 1` (`riemannZeta_ne_zero_of_one_le_re`).

**Why it is here.** It is the global counterpart of the finite-field fact in
`cor:spectral-half-line`: there the functional equation pairs `ρ ↦ 1 − ρ` and
forces the exponents to be symmetric about `Re ρ = 1/2` without putting them
on it (`Σ Re ρᵢ = g`). Here the same pairing, from the archimedean factor
`π^{−s/2} Γ(s/2)`, makes the zero set symmetric about `Re s = 1/2`. In the
finite-field case Castelnuovo–Severi then supplies the line; globally no such
input is known, and that missing step is the Riemann hypothesis. This module
proves the symmetric half only. It is analytic (`Γ`, `cos`, complex powers),
so it lives behind the transcendental boundary.

Archimedean step: T1 `re_lt_one_of_zero`. The remaining 4 statement(s) of this file are one per module in the `ZeroSymmetry/` chain; import `QOU.Transcendental.Zeta.ZeroSymmetry.RiemannHypothesisIffReLeHalf` for all of them.
-/

set_option autoImplicit false

open Complex Real

namespace QOU.Transcendental.Zeta

/-- A non-trivial zero, in Mathlib's sense (`RiemannHypothesis` excludes the
same set). -/
def IsNontrivialZero (s : ℂ) : Prop :=
  riemannZeta s = 0 ∧ ¬ ∃ n : ℕ, s = -2 * ((n : ℂ) + 1)

/-- A zero has `Re s < 1`. -/
theorem re_lt_one_of_zero {s : ℂ} (h : riemannZeta s = 0) : s.re < 1 := by
  by_contra hc
  exact riemannZeta_ne_zero_of_one_le_re (le_of_not_gt hc) h

end QOU.Transcendental.Zeta
