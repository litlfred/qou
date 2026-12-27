import QOU.Transcendental.MathlibExt.ArnoldSphere.DecayHelicity.ExistsPairLe
import QOU.Transcendental.MathlibExt.ArnoldSphere.DecayBounds
import Mathlib.Analysis.Calculus.BumpFunction.FiniteDimension

/-!
# `DecayHelicity`, step 16 of 17: `integrable_pair_curl`

Split from `QOU.Transcendental.MathlibExt.ArnoldSphere.DecayHelicity` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 integrable_pair_curl
-/

set_option autoImplicit false

open MeasureTheory Filter Topology Set Real
open scoped ENNReal
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking

namespace MathlibExt.ArnoldSphere

section Cut
variable {A : E3 → E3} {C c : ℝ}
variable (hA : ContDiff ℝ 2 A) (hC : 0 ≤ C) (bA : ∀ x, ‖A x‖ ≤ C * h1 x)
  (bJ : ∀ x, ‖curl A x‖ ≤ C * h1 x ^ 2)
include hA hC bA bJ

lemma integrable_pair_curl :
    Integrable fun p : E3 × E3 => gauss p.1 p.2 (curl A p.1) (curl A p.2) := by
  obtain ⟨K, hK, h⟩ := exists_pair_le hA hC bA bJ
  have hc : Continuous (curl A) := (contDiff_curl hA).continuous
  refine (integrable_majorant.const_mul K).mono' (aesm_pairOf hc)
    (Eventually.of_forall fun p => ?_)
  set r : ℝ := (1 + ‖p.1‖ + ‖p.2‖)⁻¹ with hrd
  have n1 := norm_nonneg p.1
  have n2 := norm_nonneg p.2
  have hr : 0 < r := by positivity
  have e : ∀ x : E3, ‖x‖ ≤ ‖p.1‖ + ‖p.2‖ → ‖r • x‖ < 1 := fun x hx => by
    rw [norm_smul, Real.norm_eq_abs, abs_of_pos hr, hrd, inv_mul_lt_one₀ (by positivity)]
    linarith
  have h2 := h r hr (inv_le_one_of_one_le₀ (by linarith)) p
  rwa [curl_cut_eq hA (e p.1 (by linarith)), curl_cut_eq hA (e p.2 (by linarith))] at h2

end Cut

end MathlibExt.ArnoldSphere
