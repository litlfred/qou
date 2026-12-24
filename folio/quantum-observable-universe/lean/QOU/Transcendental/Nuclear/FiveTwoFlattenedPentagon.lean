import QOU.Transcendental.Nuclear.FiveTwoFlattenedPentagon.FlatPentagonSumSwap

/-!
# FiveTwoFlattenedPentagon: the archimedean step

The algebraic part of this module lives in `QOU.Core.FiveTwoFlattenedPentagon` (same namespace, same
declaration names). This file keeps what needs the real place.

The real place enters through `flatRogers_self` (kept with it, because their statements or proofs are analytic or use it: `flatRogers`, `hasDerivAt_flatRogers`, `flatPentagonSum`, `hasDerivAt_flatPentagonSum`, `flatPentagonSum_eq_of_region`, `flatPentagonSum_eq_pentagonSum`, `flatPentagonSum_ofReal`, `flatPentagonSum_eq_pi_sq_div_two_of_region`, `flatPentagonSum_eq_pi_sq_div_two`, `not_pentagonRegular_of_prod_eq_one`, `flatPentagonSum_symm`, `flatPentagonSum_swap`, …). Every declaration whose statement and proof are algebraic lives in Core.

The earlier steps of this file are a chain of modules under `FiveTwoFlattenedPentagon/`, one
archimedean step each (issue #12834).

Archimedean step: T3 flatPentagonSum_eq_pi_sq_div_two'
-/

namespace QOU.QBeta.FiveTwoFlattenedPentagon
open QOU.MathlibExt _root_.FiveTwo QOU.QBeta.FiveTwoComplexPentagon
section OnTheCut

/-- The flattened identity with the **complex** slot fixed: for any `v` off both
cuts and any real `a ∈ (0,1)`, `Σ flatRogers = π²/2`. This is
`flatPentagonSum_eq_pi_sq_div_two` read through the symmetry, and it is the base
point a second transport would start from. -/
theorem flatPentagonSum_eq_pi_sq_div_two' {a : ℝ} (h0 : 0 < a) (h1 : a < 1)
    {v : ℂ} (hv : v ∈ rogersDomain) :
    flatPentagonSum v ((a : ℝ) : ℂ) = ((Real.pi ^ 2 / 2 : ℝ) : ℂ) := by
  rw [flatPentagonSum_symm]
  exact flatPentagonSum_eq_pi_sq_div_two h0 h1 hv

end OnTheCut

end QOU.QBeta.FiveTwoFlattenedPentagon

namespace QOU.QBeta.FiveTwoFlattenedPentagon
open QOU.MathlibExt _root_.FiveTwo QOU.QBeta.FiveTwoComplexPentagon
section OnTheCut

/-- **The pentagon is not regular at the 5₂ conjugate pair.**

If the third root `c` is real in `(0,1)` — as `y₃ = 0.4301597…` is — then
`1 − ab` is the negative real `(c−1)/c` and `PentagonRegular b a` fails outright.
No choice of region reaches it; the configuration is on the boundary. -/
theorem not_pentagonRegular_of_prod_eq_one {a b : ℂ} {c : ℝ}
    (hprod : a * b * (c : ℂ) = 1) (h0 : 0 < c) (h1 : c < 1) :
    ¬ PentagonRegular b a := by
  intro h
  have hc : ((c : ℝ) : ℂ) ≠ 0 := by exact_mod_cast h0.ne'
  have hval : (1 : ℂ) - a * b = (((c - 1) / c : ℝ) : ℂ) := by
    have := one_sub_mul_of_prod_eq_one hprod
    push_cast
    field_simp
    linear_combination this
  exact not_mem_slitPlane_ofReal_neg (div_neg_of_neg_of_pos (by linarith) h0)
    (hval ▸ h.2.2.1.1)

end OnTheCut
end QOU.QBeta.FiveTwoFlattenedPentagon
