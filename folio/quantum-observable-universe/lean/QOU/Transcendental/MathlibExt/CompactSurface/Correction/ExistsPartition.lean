import QOU.Transcendental.MathlibExt.CompactSurface.Correction.MemTarget

/-!
# Solving `∂̄ u = Ω` up to an integral operator: `exists_partition`

One step towards `exists_dbar`; see `Correction.lean`.

Archimedean step: T3 exists_partition
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
universe u
open Set Filter Topology Metric Dolbeault
open scoped Manifold ContDiff

namespace CompactSurface

variable {X : Type u} [TopologicalSpace X] [ChartedSpace ℂ X] [T2Space X] {ι : Type*} [Fintype ι]

namespace DiscCover

variable (C : DiscCover X ι)

/-- A partition of unity in the discs of radius `3/4`. -/
theorem exists_partition : ∃ ψ : ι → ℂ → ℂ, (∀ i, ContDiff ℝ 2 (ψ i)) ∧
    (∀ i w, 3 / 4 < ‖w‖ → ψ i w = 0) ∧ ∀ x, ∑ i, ext (C.e i) (ψ i) x = 1 := by
  obtain ⟨β, hβ, h1, h0, hn⟩ := exists_cutoff (r := 1 / 2) (R := 3 / 4) (by norm_num) (by norm_num)
  let b : ℂ → ℂ := fun w => (β w : ℂ)
  have hb : ContDiff ℝ 2 b := Complex.ofRealCLM.contDiff.comp hβ
  have hb0 : ∀ w, 3 / 4 < ‖w‖ → b w = 0 := fun w hw => by simp only [b, h0 w hw]; simp
  let S : X → ℂ := fun x => ∑ i, ext (C.e i) b x
  have hS : ∀ x, S x ≠ 0 := fun x => by
    have e : S x = ((∑ i, (C.e i).source.indicator (fun x => β (C.e i x)) x : ℝ) : ℂ) := by
      simp only [S, ext, Complex.ofReal_sum]
      refine Finset.sum_congr rfl fun i _ => ?_
      by_cases hx : x ∈ (C.e i).source
      · rw [indicator_of_mem hx, indicator_of_mem hx]
      · rw [indicator_of_notMem hx, indicator_of_notMem hx, Complex.ofReal_zero]
    rw [e, Complex.ofReal_ne_zero]
    refine ne_of_gt (Finset.sum_pos' (fun i _ => indicator_nonneg (fun _ _ => hn _) _) ?_)
    obtain ⟨i, hi, hx⟩ := C.cover x
    exact ⟨i, Finset.mem_univ i, by rw [indicator_of_mem hi, h1 _ hx.le]; norm_num⟩
  refine ⟨fun i w => b w / S ((C.e i).symm w), fun i => ?_, fun i w hw => ?_, fun x => ?_⟩
  · refine contDiff_iff_contDiffAt.2 fun w => ?_
    rcases le_or_gt ‖w‖ 1 with hw | hw
    · have hwt := C.mem_target i (hw.trans (by norm_num))
      have h2 : ContDiffAt ℝ 2 (fun w => S ((C.e i).symm w)) w := by
        refine ContDiffAt.sum fun j _ => ?_
        exact ext_contDiffAt (C.md i) (C.md j) (C.ball j) hb (by norm_num) hb0 hwt
      have h3 := hb.contDiffAt.mul (h2.inv (hS _))
      exact h3.congr_of_eventuallyEq (Eventually.of_forall fun v => div_eq_mul_inv _ _)
    · refine (contDiffAt_const (c := (0 : ℂ))).congr_of_eventuallyEq ?_
      filter_upwards [(isOpen_lt continuous_const continuous_norm).eventually_mem hw] with v hv
      rw [hb0 v ((by norm_num : (3 / 4 : ℝ) < 1).trans hv), zero_div]
  · simp only [hb0 w hw, zero_div]
  · have e : ∀ i, ext (C.e i) (fun w => b w / S ((C.e i).symm w)) x = ext (C.e i) b x / S x :=
      fun i => by
        by_cases hx : x ∈ (C.e i).source
        · rw [ext_of_mem hx, ext_of_mem hx, (C.e i).left_inv hx]
        · rw [ext_of_notMem hx, ext_of_notMem hx, zero_div]
    rw [Finset.sum_congr rfl fun i _ => e i, ← Finset.sum_div]
    exact div_self (hS x)

end DiscCover

end CompactSurface
