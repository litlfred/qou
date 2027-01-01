import Mathlib.NumberTheory.LSeries.HurwitzZetaValues

/-!
# The Casimir prefactor π²/720 as a product of zeta values

`rem:casimir-epsilon-vacuum-weight-question` (formerly part of `conj:casimir-epsilon-vacuum`) names the prefactor `π²/720` and says it should come from
`ζ(-3)`. This file proves the number theory behind that, with no physical input:
`ζ(-3) = 1/120` and `π²/720 = ζ(2) · ζ(-3)`. In the textbook derivation `π²/6` comes from the
transverse momentum integral, not from `ζ(2)`; the second identity is numerical. One archimedean statement. It does not
prove the reading in that remark, which concerns a mode count and a measured force.
-/

namespace QOU.Observations.CasimirZeta

open Complex Real

/-- `ζ(-3) = 1/120` and `π²/720 = ζ(2) ζ(-3)`. -/
theorem casimir_prefactor_zeta :
    riemannZeta (-3) = 1 / 120 ∧ ((Real.pi : ℝ) : ℂ) ^ 2 / 720 = riemannZeta 2 * riemannZeta (-3) := by
  have h3 : riemannZeta (-3) = 1 / 120 := by
    have := riemannZeta_neg_nat_eq_bernoulli' 3
    rw [bernoulli'_four] at this
    norm_num at this ⊢
    exact this
  refine ⟨h3, ?_⟩
  rw [h3, riemannZeta_two]
  ring

end QOU.Observations.CasimirZeta
