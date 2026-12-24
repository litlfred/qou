import QOU.Transcendental.FluidDynamics.FiniteRankFlow.SolvesUnique
import QOU.Transcendental.FluidDynamics.FiniteRankFlow.ExistsSolvesOfBounded
import QOU.Transcendental.FluidDynamics.FiniteRankFlow.NormSqLe

/-!
# Global well-posedness of a field that produces no energy
-/

open Set Filter Topology
open scoped RealInnerProductSpace ContDiff

namespace QOU.FluidDynamics.FiniteRankFlow

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]

/-- **Global well-posedness.** If the field never produces energy, `⟪F x, x⟫ ≤ 0`, then
for every start `x` there is exactly one solution on `[0, ∞)`, and its norm never
exceeds `|x|`. -/
theorem global_wellposed {F : E → E} (hF : ContDiff ℝ 1 F) (hE : ∀ x, ⟪F x, x⟫ ≤ 0) (x : E) :
    ∃ v : ℝ → E, (v 0 = x ∧ Solves F v (Ici 0)) ∧ (∀ t, 0 ≤ t → ‖v t‖ ≤ ‖x‖) ∧
      ∀ w : ℝ → E, w 0 = x → Solves F w (Ici 0) → EqOn w v (Ici 0) := by
  have bound : ∀ {G : E → E} {v : ℝ → E} {T : ℝ}, (∀ x, ⟪G x, x⟫ ≤ 0) → v 0 = x →
      Solves G v (Icc 0 T) → ∀ t ∈ Icc 0 T, ‖v t‖ ≤ ‖x‖ := by
    intro G v T hG h0 hv t ht
    have := norm_sq_le hv (A := fun _ => 0) (a := fun _ => 0)
      (fun s _ => hasDerivWithinAt_const _ _ _) (fun s _ => by simpa using hG (v s)) ht
    rw [h0] at this
    exact (sq_le_sq₀ (norm_nonneg _) (norm_nonneg _)).mp (by simpa using this)
  -- a solution on every bounded interval
  have loc : ∀ T : ℝ, 0 ≤ T → ∃ v : ℝ → E, v 0 = x ∧ Solves F v (Icc 0 T) := by
    intro T hT
    obtain ⟨G, ⟨K, hK⟩, ⟨L, hL⟩, hG, hc⟩ := exists_cutoff hF (show 0 < ‖x‖ + 1 by positivity)
    obtain ⟨v, h0, hv⟩ := exists_solves_of_bounded hK hL x hT
    have hGE : ∀ y, ⟪G y, y⟫ ≤ 0 := fun y => by
      obtain ⟨c, hc0, hcy⟩ := hc y
      rw [hcy, real_inner_smul_left]
      exact mul_nonpos_of_nonneg_of_nonpos hc0 (hE y)
    exact ⟨v, h0, hv.congr_field fun t ht => hG _ ((bound hGE h0 hv t ht).trans (by linarith))⟩
  choose! w hw0 hw using loc
  have agree : ∀ {S T : ℝ}, 0 ≤ S → 0 ≤ T → ∀ t ∈ Icc 0 (min S T), w S t = w T t := by
    intro S T hS hT t ht
    exact Solves.unique hF ((hw S hS).mono (Icc_subset_Icc_right (min_le_left _ _)))
      ((hw T hT).mono (Icc_subset_Icc_right (min_le_right _ _)))
      ((hw0 S hS).trans (hw0 T hT).symm) ht
  have hsol : Solves F (fun t => w (t + 1) t) (Ici 0) := by
    intro t ht
    have ht0 : (0 : ℝ) ≤ t := ht
    have h1 : HasDerivWithinAt (w (t + 1)) (F (w (t + 1) t)) (Ici 0) t :=
      (hw (t + 1) (by linarith) t ⟨ht0, by linarith⟩).mono_of_mem_nhdsWithin <| by
        have : Iio (t + 1) ∈ 𝓝 t := Iio_mem_nhds (by linarith)
        filter_upwards [self_mem_nhdsWithin, mem_nhdsWithin_of_mem_nhds this] with s hs hs'
        exact ⟨hs, hs'.le⟩
    refine h1.congr_of_eventuallyEq ?_ rfl
    have : Iio (t + 1) ∈ 𝓝 t := Iio_mem_nhds (by linarith)
    filter_upwards [self_mem_nhdsWithin, mem_nhdsWithin_of_mem_nhds this] with s hs hs'
    have hs0 : (0 : ℝ) ≤ s := hs
    exact agree (by linarith) (by linarith) s ⟨hs0, le_min (by linarith) hs'.le⟩
  refine ⟨fun t => w (t + 1) t, ⟨hw0 _ (by norm_num), hsol⟩, fun t ht => ?_, fun u hu0 hu t ht => ?_⟩
  · exact bound hE (hw0 _ (by linarith)) (hw (t + 1) (by linarith)) t ⟨ht, by linarith⟩
  · exact Solves.unique hF (hu.mono fun s hs => hs.1) (hsol.mono fun s hs => hs.1)
      (hu0.trans (hw0 _ (by norm_num)).symm) ⟨ht, le_rfl⟩

end QOU.FluidDynamics.FiniteRankFlow
