import QOU.Transcendental.MassTheory.FormCMellinOrder.MellinMoment

/-!
# `FormCMellinOrder`, step 2 of 14: `mellin_term`

Split from `QOU.Transcendental.MassTheory.FormCMellinOrder` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FormCMellinOrder.lean`.

Archimedean step: T3 mellin_term
-/

namespace QOU.Archimedean
namespace FormCMellinOrder

open Real MeasureTheory Set
open QOU.Archimedean.AlphaEmFormCConditionalContent (deltaB3)
open QOU.Archimedean.FormCTwoLoopStructure (properTime_moment exp_two_log twoLoopGaussian)

/-- **Mellin order `k` on the `n`-th Bose term.** For `k > 0`, `r > 0`,
`(1/r) ∫₀^∞ (s^{k−1}/Γ(k)) (e^{−rs} − e^{−r(s+x)}) ds = (1 − e^{−rx}) / r^{k+1}`. -/
theorem mellin_term {k r : ℝ} (hk : 0 < k) (hr : 0 < r) (x : ℝ) :
    (1 / r) * ∫ s in Ioi (0 : ℝ),
        s ^ (k - 1) / Real.Gamma k * (exp (-(r * s)) - exp (-(r * (s + x)))) =
      (1 - exp (-(r * x))) / r ^ (k + 1) := by
  have hpt : ∀ s : ℝ, s ^ (k - 1) / Real.Gamma k * (exp (-(r * s)) - exp (-(r * (s + x)))) =
      ((1 - exp (-(r * x))) / Real.Gamma k) * (s ^ (k - 1) * exp (-(r * s))) := by
    intro s
    rw [show -(r * (s + x)) = -(r * s) + -(r * x) by ring, Real.exp_add]
    ring
  simp_rw [hpt]
  rw [integral_const_mul, mellin_moment hk hr, rpow_add hr, rpow_one]
  have hG : Real.Gamma k ≠ 0 := (Real.Gamma_pos_of_pos hk).ne'
  have hrk : r ^ k ≠ 0 := (rpow_pos_of_pos hr k).ne'
  field_simp

end FormCMellinOrder
end QOU.Archimedean
