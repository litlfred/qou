import QOU.Transcendental.BraidKnotOctonion.PLMoveVertexNear.ContinuousRatioPt
import BraidKnotOctonion.PLMoveVertex
import QOU.Transcendental.BraidKnotOctonion.PLStability
import QOU.Core.PL.VertexFunction

/-!
# `PLMoveVertexNear`, step 11 of 12: `exists_ratio`

Split from `QOU.Transcendental.BraidKnotOctonion.PLMoveVertexNear` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 exists_ratio
-/

set_option autoImplicit false
namespace QOU.MathlibExt.PL
open Set Filter Topology
section Near
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
variable {X : Type*} [TopologicalSpace X] {x₀ : X}

/-- **Choosing the buffer ratio.** For small `r` the corner triangle at `v` misses the path
`b … a` and any compact family of segments avoiding `v`. -/
theorem exists_ratio {N : ℕ} {V : Fin (N + 3) → E} (hP : (polyOf V).IsSimple)
    {J : Type*} [Finite J] (s t : J → E) (hR : ∀ j, V (Fin.last (N + 2)) ∉ segment ℝ (s j) (t j)) :
    ∃ r, 0 < r ∧ r < 1 ∧
      (∀ k : Fin (N + 1), segment ℝ (V k.castSucc.castSucc) (V k.succ.castSucc) ∩
        convexHull ℝ {ratioPt r (V (Fin.last (N + 2))) (V (iA N)),
          ratioPt r (V (Fin.last (N + 2))) (V 0), V (Fin.last (N + 2))} = ∅) ∧
      (∀ j, segment ℝ (s j) (t j) ∩
        convexHull ℝ {ratioPt r (V (Fin.last (N + 2))) (V (iA N)),
          ratioPt r (V (Fin.last (N + 2))) (V 0), V (Fin.last (N + 2))} = ∅) := by
  set v := V (Fin.last (N + 2))
  have hq : Continuous fun r : ℝ => ratioPt r v (V (iA N)) := by simp only [ratioPt]; fun_prop
  have hp : Continuous fun r : ℝ => ratioPt r v (V 0) := by simp only [ratioPt]; fun_prop
  have base : ∀ S : Set E, v ∉ S → S ∩ convexHull ℝ {ratioPt 0 v (V (iA N)),
      ratioPt 0 v (V 0), v} = ∅ := by
    intro S hS
    simp only [ratioPt, zero_smul, add_zero, mem_singleton_iff, insert_eq_of_mem,
      convexHull_singleton]
    exact eq_empty_iff_forall_notMem.mpr fun z ⟨hz, hz'⟩ => hS (hz' ▸ hz)
  have e1 : ∀ k : Fin (N + 1), ∀ᶠ r in 𝓝 (0 : ℝ), segment ℝ (V k.castSucc.castSucc)
      (V k.succ.castSucc) ∩ convexHull ℝ {ratioPt r v (V (iA N)), ratioPt r v (V 0), v} = ∅ :=
    fun k => eventually_segment_inter_convexHull_eq_empty (x₀ := (0 : ℝ))
      continuous_const continuous_const hq hp continuous_const
      (base _ (corner_v_notMem_core hP k))
  have e2 : ∀ j, ∀ᶠ r in 𝓝 (0 : ℝ), segment ℝ (s j) (t j) ∩
      convexHull ℝ {ratioPt r v (V (iA N)), ratioPt r v (V 0), v} = ∅ :=
    fun j => eventually_segment_inter_convexHull_eq_empty (x₀ := (0 : ℝ))
      continuous_const continuous_const hq hp continuous_const (base _ (hR j))
  obtain ⟨ε, hε, hεP⟩ := Metric.eventually_nhds_iff.mp
    ((Filter.eventually_all.mpr e1).and (Filter.eventually_all.mpr e2))
  refine ⟨min (ε / 2) (1 / 2), by positivity, by
    have := min_le_right (ε / 2) (1 / 2); linarith, hεP ?_⟩
  rw [Real.dist_eq, sub_zero, abs_of_pos (by positivity)]
  have := min_le_left (ε / 2) (1 / 2); linarith

end Near
end QOU.MathlibExt.PL
