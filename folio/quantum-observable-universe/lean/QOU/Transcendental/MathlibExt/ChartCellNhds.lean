import QOU.Transcendental.MathlibExt.ChartCell
import Mathlib.Analysis.Normed.Module.FiniteDimension

/-!
# Small cells around a point

The cells of a chart `h : U ≃ₜ E` onto a finite-dimensional real normed space are the preimages of the
compact convex subsets of `E` (`chartCells`). Every point of `U` is interior to cells as small as one
likes (`exists_cell_nhds`), namely the preimages of small closed balls.
-/

set_option autoImplicit false

namespace MathlibExt.ChartCellNhds

open Set Metric MathlibExt.ChartCell

variable {X : Type*} [TopologicalSpace X] {U : Set X} {E : Type*} [NormedAddCommGroup E]
  [NormedSpace ℝ E]

/-- The preimages in `X` of the compact convex subsets of `E`. -/
def chartCells (h : U ≃ₜ E) : Set (Set X) :=
  {C | ∃ S : Set E, Convex ℝ S ∧ IsCompact S ∧ C = cell h S}

theorem chartCells_subset (h : U ≃ₜ E) (C : Set X) (hC : C ∈ chartCells h) : C ⊆ U := by
  obtain ⟨S, -, -, rfl⟩ := hC
  exact cell_subset h S

/-- **Every point of a chart is interior to a cell inside a given open set.** -/
theorem exists_cell_nhds [FiniteDimensional ℝ E] (hU : IsOpen U) (h : U ≃ₜ E) {x : X} (hx : x ∈ U)
    {W : Set X} (hW : IsOpen W) (hxW : x ∈ W) : ∃ C ∈ chartCells h, C ⊆ W ∧ x ∈ interior C := by
  haveI : ProperSpace E := FiniteDimensional.proper_real E
  have hWo : IsOpen (h.symm ⁻¹' (Subtype.val ⁻¹' W)) :=
    (hW.preimage continuous_subtype_val).preimage h.symm.continuous
  obtain ⟨r, hr, hball⟩ := nhds_basis_closedBall.mem_iff.1
    (hWo.mem_nhds (x := h ⟨x, hx⟩) (by simpa using hxW))
  refine ⟨cell h (closedBall (h ⟨x, hx⟩) r),
    ⟨_, convex_closedBall _ _, isCompact_closedBall _ _, rfl⟩, ?_, mem_interior_iff_mem_nhds.2 ?_⟩
  · rintro y ⟨hy, hyS⟩
    simpa using hball hyS
  · have : Subtype.val '' (h ⁻¹' closedBall (h ⟨x, hx⟩) r) ∈ nhds x :=
      hU.isOpenEmbedding_subtypeVal.isOpenMap.image_mem_nhds (x := ⟨x, hx⟩)
        (h.continuous.continuousAt.preimage_mem_nhds (closedBall_mem_nhds _ hr))
    refine Filter.mem_of_superset this ?_
    rintro _ ⟨y, hy, rfl⟩
    exact ⟨y.2, hy⟩

end MathlibExt.ChartCellNhds
