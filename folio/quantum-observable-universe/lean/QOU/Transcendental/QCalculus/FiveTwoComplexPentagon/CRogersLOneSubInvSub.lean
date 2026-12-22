import QOU.Transcendental.QCalculus.FiveTwoComplexPentagon.CRogersLAddOneSub

/-! Chain step of `QOU.Transcendental.QCalculus.FiveTwoComplexPentagon`: `cRogersL_one_sub_inv_sub`. Statement and proof unchanged. -/

namespace QOU.QBeta.FiveTwoComplexPentagon
open QOU.MathlibExt _root_.FiveTwo
section Reflection
open FiveTwoRogersReflection

/-- **The anharmonic relation, evaluated.** Reflection at `1/z` minus inversion:

    L(1 − 1/z) − L(z) = π²/3 + ½·log(−z)² − ½·log z·log(−z)

`z ↦ 1 − 1/z` is the order-3 element of the anharmonic group, and Route 55 showed
it carries the 5₂ saddle cubic onto `X³ − X + 1`. This is that map read on `L`,
and it is the analytic content of Route 58's link G4 — what remains there is
evaluating the two logarithms, i.e. branch pinning. -/
theorem cRogersL_one_sub_inv_sub {z : ℂ} (hz : z ∈ invDomain) (harg : z.arg ≠ Real.pi)
    (hzi : z⁻¹ ∈ rogersDomain) :
    cRogersL (1 - z⁻¹) - cRogersL z
      = ((Real.pi ^ 2 / 3 : ℝ) : ℂ) + Complex.log (-z) ^ 2 / 2
        - Complex.log z * Complex.log (-z) / 2 := by
  have h1 := cRogersL_add_one_sub hzi
  have h2 := cRogersL_add_inv hz harg
  push_cast at h1 h2 ⊢
  linear_combination h1 - h2

end Reflection
end QOU.QBeta.FiveTwoComplexPentagon
