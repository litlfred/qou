import QOU.Transcendental.Nuclear.FiveTwoFlattenedPentagon.FlatRogersSelf

/-!
# `FiveTwoFlattenedPentagon`, step 2 of 11: `hasDerivAt_flatRogers`

Split from `QOU.Transcendental.Nuclear.FiveTwoFlattenedPentagon` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoFlattenedPentagon.lean`.

Archimedean step: T3 hasDerivAt_flatRogers
-/

namespace QOU.QBeta.FiveTwoFlattenedPentagon
open QOU.MathlibExt _root_.FiveTwo QOU.QBeta.FiveTwoComplexPentagon

/-- **The derivative of the flattened term is `rogersDeriv`, exactly.**

The two hypotheses on `Λ`, `Λ'` are that they differentiate *like* `log f` and
`log(1−f)` — which for the pentagon's expansions is a rational-function identity,
not a branch choice. Note `log f` still appears in `flatRogers`, and its
derivative cancels against the `Λ'` term; that cancellation is the whole
mechanism. -/
theorem hasDerivAt_flatRogers {f lam lamp : ℂ → ℂ} {f' x : ℂ}
    (hf : HasDerivAt f f' x) (hz : f x ∈ rogersDomain)
    (hlam : HasDerivAt lam (f' / f x) x)
    (hlamp : HasDerivAt lamp (-(f' / (1 - f x))) x) :
    HasDerivAt (fun w => flatRogers (f w) (lam w) (lamp w))
      (rogersDeriv (f x) (lam x) (lamp x) * f') x := by
  have h0 : f x ≠ 0 := ne_zero_of_mem_rogersDomain hz
  have h1 : (1 : ℂ) - f x ≠ 0 := one_sub_ne_zero_of_mem_rogersDomain hz
  have hli : HasDerivAt (fun w => cLiTwoExt (f w))
      (-(Complex.log (1 - f x) / f x) * f') x :=
    (hasDerivAt_cLiTwoExt' hz.2 h0).comp x hf
  have hlogf : HasDerivAt (fun w => Complex.log (f w)) ((f x)⁻¹ * f') x :=
    (Complex.hasDerivAt_log hz.1).comp x hf
  have hinner : HasDerivAt (fun w => 1 - f w) (-f') x := by
    simpa using (hasDerivAt_const x (1 : ℂ)).fun_sub hf
  have hlog1f : HasDerivAt (fun w => Complex.log (1 - f w)) (((1 - f x)⁻¹) * (-f')) x := by
    have hc : HasDerivAt (Complex.log ∘ fun w => 1 - f w) (((1 - f x)⁻¹) * (-f')) x :=
      (Complex.hasDerivAt_log (one_sub_mem_slitPlane_iff.mpr hz.2)).comp x hinner
    exact hc
  have hprod : HasDerivAt (fun w => lam w * lamp w / 2)
      ((f' / f x * lamp x + lam x * -(f' / (1 - f x))) / 2) x :=
    (hlam.mul hlamp).div_const 2
  have hlast : HasDerivAt (fun w => (Complex.log (1 - f w) - lamp w) * Complex.log (f w))
      ((((1 - f x)⁻¹) * (-f') - -(f' / (1 - f x))) * Complex.log (f x)
        + (Complex.log (1 - f x) - lamp x) * ((f x)⁻¹ * f')) x :=
    (hlog1f.sub hlamp).mul hlogf
  refine ((hli.add hprod).add hlast).congr_deriv ?_
  unfold rogersDeriv
  field_simp
  ring

end QOU.QBeta.FiveTwoFlattenedPentagon
