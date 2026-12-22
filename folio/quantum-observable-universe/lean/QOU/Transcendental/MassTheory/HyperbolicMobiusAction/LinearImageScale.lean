import Mathlib.MeasureTheory.Constructions.Polish.Basic
import QOU.Core.QuaternionPoincareExtension
import QOU.Transcendental.MassTheory.HyperbolicVolumeInversion
import QOU.Transcendental.MassTheory.HyperbolicVolumeInversion.HypVolumeLinearImage

/-!
# `HyperbolicMobiusAction`, step 1 of 8: `hypVolume_linear_image_scale`

Split from `QOU.Transcendental.MassTheory.HyperbolicMobiusAction` so that each module carries one archimedean
step (strangler ratchet `transcendental-per-theorem`, `qou-lean-rules` §7e). The algebra is in
`QOU.Core.QuaternionPoincareExtension`; the file's overview is in `HyperbolicMobiusAction.lean`.

Archimedean step: T3 hypVolume_linear_image_scale
-/

namespace QOU.Archimedean.HyperbolicMobius

-- The ring-first algebra keeps its old names here (`qou-lean-rules` §7e).
export QOU.Core.QuaternionPoincare (cq emb coords slice upperHalf reflX reflX_reflX horiz diagMap
  diagMap_apply poincareExt poincareExt_mapsTo poincareExt_one poincareExt_mul
  poincareExt_translation poincareExt_diagonal det_translation det_matS det_diagonal)

open MeasureTheory Set
open QOU.Archimedean.HyperbolicVolume

/-- **A height-scaling linear map preserves `hypVolume`.** If `L` is injective,
`(L x)₂ = s x₂` with `s > 0`, and `|det L| = s³`, then `hypVolume (L '' A) = hypVolume A`.
Lebesgue measure scales by `s³` and the density `1/z³` by `s⁻³`. -/
theorem hypVolume_linear_image_scale {L : (Fin 3 → ℝ) →L[ℝ] (Fin 3 → ℝ)} {s : ℝ} (hs : 0 < s)
    (hdet : |L.det| = s ^ 3) (hL2 : ∀ x, L x 2 = s * x 2) (hinj : Function.Injective L)
    {A : Set (Fin 3 → ℝ)} (hA : MeasurableSet A) : hypVolume (L '' A) = hypVolume A := by
  rw [hypVolume, withDensity_apply' _ _, withDensity_apply' _ _,
    lintegral_image_eq_lintegral_abs_det_fderiv_mul volume hA
      (fun x _ => L.hasFDerivAt.hasFDerivWithinAt) hinj.injOn]
  refine setLIntegral_congr_fun hA fun x _ => ?_
  rw [hdet, hypDensity, hypDensity, hL2, ← ENNReal.ofReal_mul (by positivity)]
  congr 1
  have hs3 : s ^ 3 ≠ 0 := pow_ne_zero 3 hs.ne'
  rw [mul_pow, one_div, one_div, mul_inv, ← mul_assoc, mul_inv_cancel₀ hs3, one_mul]

end QOU.Archimedean.HyperbolicMobius
