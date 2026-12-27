import QOU.Transcendental.MathlibExt.KhesinClosed.Fill.AeAvoid

/-!
# Filling a loop by small cells: `dense_offCurves`

One step towards `exists_cells`; see `Fill.lean`.

Archimedean step: T2 dense_offCurves
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M]

/-- The points off finitely many curves. -/
def offCurves {J : Type*} (c : J → ℝ → M) : Set M := {x | ∀ j, ∀ t ∈ Icc (0 : ℝ) 1, x ≠ c j t}

section

variable [IsManifold I ∞ M] (hI : ∀ x : M, extChartAt I x x ∈ interior (range I))
  {J : Type*} [Finite J] {c : J → ℝ → M} (hc : ∀ j, PiecewiseC1 I (c j) 1)

include hI hc

lemma dense_offCurves : Dense (offCurves c) := by
  intro x
  refine mem_closure_iff_nhds.2 fun O hO => ?_
  obtain ⟨k, hk, -, hkO⟩ := exists_smoothChart (hI x) hO
  have h1 : ∀ j, ∀ᵐ m : R3, ∀ t ∈ Icc (0 : ℝ) 1, k.symm m ≠ c j t := fun j => by
    obtain ⟨C, hC, hCd⟩ := exists_countable_mdiff (hc j)
    have h2 := volume_cone 0 (γ := fun t => k (c j t))
      (S := {t | t ∈ Icc (0 : ℝ) 1 ∧ c j t ∈ k.source}) hC fun t ht =>
        mdifferentiableAt_iff_differentiableAt.1
          ((hk.mdiff ht.1.2).comp t (hCd t ⟨ht.1.1, ht.2⟩))
    filter_upwards [measure_eq_zero_iff_ae_notMem.1 h2] with m hm t ht h
    refine hm ⟨t, ⟨ht, by rw [← h]; exact hk.symm_mem m⟩, 1, ?_⟩
    rw [← h, hk.right_inv]; simp
  obtain ⟨m, hm⟩ := (ae_all_iff.2 h1).exists
  exact ⟨k.symm m, hkO (hk.symm_mem m), hm⟩

end

end MathlibExt.KhesinClosed
