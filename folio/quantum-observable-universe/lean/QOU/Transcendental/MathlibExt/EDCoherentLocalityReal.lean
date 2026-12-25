/-
  Locality on the exceptional divisor from spin-coherent overlaps.

  The exceptional divisor `𝒮_p ≅ ℙ¹ ≅ S²` (`def:exceptional-divisor`) is also the
  coadjoint orbit of `SU(2)` of radius `j`, i.e. the sphere of spin-`j`
  coherent states.  Two states at directions separated by the angle `γ` have
  overlap probability

      p_n(γ) = cos(γ/2)^(2n),     n = 2j  (a standard identity, Perelomov).

  This file proves the decay that makes the pre-collision interaction LOCAL on
  the divisor, with a neighbourhood that shrinks as the label grows:

  * `overlap_zero`   : `p_n(0) = 1`;
  * `overlap_le`     : `p_n(γ) ≤ (1 + γ²/4)^{-n}` for `|γ| ≤ π`;
  * `overlap_le_inv` : `p_n(γ) ≤ 1 / (1 + n γ²/4)`, so `p_n(γ) ≤ ε` as soon as
    `γ² ≥ 4 (1/ε − 1) / n` — the interaction lives within an angle
    `O(1/√n)` of coincidence.

  The overlap is fibre data on the divisor: it is not a base-level observable
  (`virtual-particles-exceptional-divisor`), which is the precise sense of
  "non-directly-observable behaviour before the collision".  The identity
  `p = cos^{2n}(γ/2)` is cited, not re-derived here.

  Archimedean (ℝ): real trigonometry.
-/
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith
import MathlibExt.EDCoherentLocality

set_option autoImplicit false

namespace EDCoherentLocality

/-! Archimedean step: T3 `overlap_zero`. The remaining 3 statement(s) of this file are one per module in the `EDCoherentLocalityReal/` chain; import `QOU.Transcendental.MathlibExt.EDCoherentLocalityReal.OverlapLeInv` for all of them. -/

open Real

/-- Spin-coherent overlap probability at angle `γ`, label `n = 2j`. -/
noncomputable def overlap (n : ℕ) (γ : ℝ) : ℝ := (Real.cos (γ / 2)) ^ (2 * n)

theorem overlap_zero (n : ℕ) : overlap n 0 = 1 := by
  simp [overlap]


end EDCoherentLocality
