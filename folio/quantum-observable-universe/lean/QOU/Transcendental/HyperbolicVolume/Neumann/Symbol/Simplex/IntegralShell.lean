import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Simplex.IsCompactCorner
import Mathlib.MeasureTheory.Integral.Bochner.Set
import Mathlib.MeasureTheory.Measure.Lebesgue.Basic

/-!
# The integral of a function that is supported near a vertex of a tetrahedron

Archimedean step: T3 norm_integral_near_vertex_le
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Core.CornerSimplex
open MeasureTheory Set Filter

/-- **The bound `8 ε³ K`** for a function that vanishes where the sum of the coordinates is more than `2 ε`. -/
theorem norm_integral_near_vertex_le {R : (Fin 3 → ℝ) → ℂ} {ε K : ℝ} (hε : 0 < ε) (hK : 0 ≤ K)
    (h1 : ∀ q ∈ corner ℝ 3 \ {0}, 2 * ε < ∑ j, q j → R q = 0) (h2 : ∀ q ∈ corner ℝ 3 \ {0}, ‖R q‖ ≤ K) :
    ‖∫ q in corner ℝ 3, R q‖ ≤ 8 * ε ^ 3 * K := by
  obtain ⟨A, hA⟩ : ∃ A : Set (Fin 3 → ℝ), A = corner ℝ 3 ∩ {q | ∑ j, q j ≤ 2 * ε} := ⟨_, rfl⟩
  have hm : MeasurableSet (corner ℝ 3) := (isCompact_corner 3).isClosed.measurableSet
  have hAm : MeasurableSet A := hA ▸ hm.inter (isClosed_le (continuous_finset_sum _ fun j _ => continuous_apply j) continuous_const).measurableSet
  have h0 : ∀ᵐ q ∂(volume : Measure (Fin 3 → ℝ)), q ≠ 0 := compl_mem_ae_iff.2 (measure_singleton (0 : Fin 3 → ℝ))
  have hA' : A ⊆ corner ℝ 3 := hA ▸ inter_subset_left
  have h3 : ∀ᵐ q ∂(volume : Measure (Fin 3 → ℝ)), q ∈ corner ℝ 3 \ A → R q = 0 := by
    filter_upwards [h0] with q hq0 hq
    exact h1 q ⟨hq.1, hq0⟩ (not_le.1 fun h => hq.2 (hA ▸ ⟨hq.1, h⟩))
  have e1 : ∫ q in corner ℝ 3, R q = ∫ q in A, R q :=
    setIntegral_eq_of_subset_of_ae_diff_eq_zero hm.nullMeasurableSet hA' h3
  have hsub : A ⊆ Icc 0 fun _ => 2 * ε := fun q hq' => by
    have hq : q ∈ corner ℝ 3 ∩ {q | ∑ j, q j ≤ 2 * ε} := hA ▸ hq'
    exact ⟨fun j => hq.1.1 j, fun j => (Finset.single_le_sum (fun k _ => hq.1.1 k) (Finset.mem_univ j)).trans hq.2⟩
  have hvol : (volume : Measure (Fin 3 → ℝ)).real A ≤ 8 * ε ^ 3 := by
    refine (measureReal_mono hsub (isCompact_Icc.measure_lt_top.ne)).trans (le_of_eq ?_)
    rw [Measure.real, Real.volume_Icc_pi_toReal (fun j => by simpa using hε.le)]
    simp; ring
  have hAf : volume A < ⊤ := (measure_mono hA').trans_lt (isCompact_corner 3).measure_lt_top
  have hb : ∀ᵐ q ∂(volume.restrict A), ‖R q‖ ≤ K := by
    filter_upwards [ae_restrict_mem hAm, ae_restrict_of_ae h0] with q hq hq0
    exact h2 q ⟨hA' hq, hq0⟩
  rw [e1, mul_comm]
  exact (norm_setIntegral_le_of_norm_le_const_ae hAf hb).trans (mul_le_mul_of_nonneg_left hvol hK)

end QOU.HyperbolicVolume.Neumann
