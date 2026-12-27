import QOU.Transcendental.MathlibExt.ArnoldSphere.DecayHelicity.IntegrablePairCurl
import QOU.Transcendental.MathlibExt.ArnoldSphere.DecayBounds
import Mathlib.Analysis.Calculus.BumpFunction.FiniteDimension

/-!
# `DecayHelicity`, step 17 of 17: `helicity_decay`

Split from `QOU.Transcendental.MathlibExt.ArnoldSphere.DecayHelicity` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 helicity_decay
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

/-- **Helicity is the double integral of Gauss's density**, for a potential of class `C²` with
`|A| ≤ C (1 + |x|²)⁻¹` and `|curl A| ≤ C (1 + |x|²)⁻²`. -/
theorem helicity_decay : helicity (curl A) A =
    ∫ p : E3 × E3, gauss p.1 p.2 (curl A p.1) (curl A p.2) := by
  obtain ⟨K, hK, h⟩ := exists_pair_le hA hC bA bJ
  obtain ⟨L, hL, hl⟩ := exists_norm_curl_cut_le hA hC bA bJ
  let r : ℕ → ℝ := fun n => ((n : ℝ) + 1)⁻¹
  have hr : ∀ n, 0 < r n := fun n => by positivity
  have hr1 : ∀ n, r n ≤ 1 := fun n => inv_le_one_of_one_le₀ (by simp)
  have hr0 : Tendsto r atTop (𝓝 0) := by
    simpa [r, one_div] using tendsto_one_div_add_atTop_nhds_zero_nat 
  have hev : ∀ x : E3, ∀ᶠ n in atTop, ‖r n • x‖ < 1 := by
    intro x
    have h1 : Tendsto (fun n => ‖r n • x‖) atTop (𝓝 0) := by
      simpa using (hr0.smul_const x).norm
    exact h1.eventually_lt_const one_pos
  have hcn : ∀ n, Continuous (curl (cut A (r n))) := fun n =>
    (contDiff_curl (contDiff_cut hA _)).continuous
  have hcs : ∀ n, HasCompactSupport (curl (cut A (r n))) := by
    intro n
    refine HasCompactSupport.intro (isCompact_closedBall (0 : E3) (2 / r n)) fun x hx => ?_
    refine curl_cut_eq_zero hA ?_
    rw [mem_closedBall_zero_iff, not_le, div_lt_iff₀ (hr n)] at hx
    rwa [norm_smul, Real.norm_eq_abs, abs_of_pos (hr n), mul_comm]
  have hi : ∀ n, Integrable fun p : E3 × E3 =>
      gauss p.1 p.2 (curl (cut A (r n)) p.1) (curl (cut A (r n)) p.2) := fun n =>
    (integrable_majorant.const_mul K).mono' (aesm_pairOf (hcn n))
      (Eventually.of_forall (h (r n) (hr n) (hr1 n)))
  have hE : ∀ n, helicity (curl (cut A (r n))) (cut A (r n)) =
      ∫ p : E3 × E3, gauss p.1 p.2 (curl (cut A (r n)) p.1) (curl (cut A (r n)) p.2) := by
    intro n
    rw [helicity_eq_gauss (contDiff_curl (contDiff_cut hA _)) (hcs n)
      (div_curl (contDiff_cut hA _)) ((contDiff_cut hA _).of_le (by norm_num)) fun _ => rfl]
    exact (integral_prod _ (hi n)).symm
  have t1 : Tendsto (fun n => ∫ p : E3 × E3,
      gauss p.1 p.2 (curl (cut A (r n)) p.1) (curl (cut A (r n)) p.2)) atTop
      (𝓝 (∫ p : E3 × E3, gauss p.1 p.2 (curl A p.1) (curl A p.2))) := by
    refine tendsto_integral_of_dominated_convergence _ (fun n => aesm_pairOf (hcn n))
      (integrable_majorant.const_mul K)
      (fun n => Eventually.of_forall (h (r n) (hr n) (hr1 n))) (Eventually.of_forall fun p => ?_)
    refine tendsto_const_nhds.congr' ?_
    filter_upwards [hev p.1, hev p.2] with n a1 a2
    rw [curl_cut_eq hA a1, curl_cut_eq hA a2]
  have t2 : Tendsto (fun n => helicity (curl (cut A (r n))) (cut A (r n))) atTop
      (𝓝 (helicity (curl A) A)) := by
    unfold helicity
    refine tendsto_integral_of_dominated_convergence (fun x => 6 * (L * C) * h1 x ^ 2)
      (fun n => ?_) (integrable_weight.const_mul _) (fun n => Eventually.of_forall fun x => ?_)
      (Eventually.of_forall fun x => ?_)
    · have a := (contDiff_cut hA (r n)).continuous
      have b := hcn n
      exact (by unfold dotProduct; fun_prop : Continuous fun y =>
        curl (cut A (r n)) y ⬝ᵥ cut A (r n) y).aestronglyMeasurable
    · have p1 := h1_pos x
      have p2 := h1_le_one x
      rw [Real.norm_eq_abs]
      refine (abs_dot_le _ _).trans ?_
      calc 3 * (‖curl (cut A (r n)) x‖ * ‖cut A (r n) x‖)
          ≤ 3 * (L * (h1 x ^ 2 + r n * h1 x) * (C * h1 x)) := by
            gcongr
            · exact hl _ (hr n) x
            · exact (norm_cut_le _ _).trans (bA x)
        _ ≤ 3 * (L * (1 * h1 x + 1 * h1 x) * (C * h1 x)) := by
            gcongr
            · nlinarith
            · exact hr1 n
        _ = _ := by ring
    · refine tendsto_const_nhds.congr' ?_
      filter_upwards [hev x] with n a1
      have hmem : r n • x ∈ Metric.closedBall (0 : E3) bump.rIn := by
        rw [mem_closedBall_zero_iff]; exact a1.le
      rw [curl_cut_eq hA a1, cut, bump.one_of_mem_closedBall hmem, one_smul]
  refine tendsto_nhds_unique t2 ?_
  simpa only [hE] using t1

end Cut



end MathlibExt.ArnoldSphere
