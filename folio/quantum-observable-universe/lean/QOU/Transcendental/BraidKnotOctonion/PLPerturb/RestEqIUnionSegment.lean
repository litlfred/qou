import QOU.Transcendental.BraidKnotOctonion.PLPerturb
import QOU.Transcendental.BraidKnotOctonion.PLMoveVertexGlue.EventuallyReachesPolyOf

/-!
# `PLPerturb`, step 2 of 5: `rest_eq_iUnion_segment`

Split from `QOU.Transcendental.BraidKnotOctonion.PLPerturb` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 rest_eq_iUnion_segment
-/

set_option autoImplicit false


namespace QOU.MathlibExt.PL

open Set Topology
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

namespace PolygonalLink

variable {L₀ : PolygonalLink ℝ E} {N : Fin L₀.k → ℕ}


/-- **The rest as a union of segments.** -/
theorem rest_eq_iUnion_segment (L : PolygonalLink ℝ E) (hk : L₀.k = L.k)
    (W : (i : Fin L₀.k) → Fin (N i + 3) → E) (hc : ∀ i, L.comp (Fin.cast hk i) = polyOf ℝ (W i))
    (c : Fin L₀.k) :
    L.rest (Fin.cast hk c) = ⋃ j : OtherEdges N c,
      segment ℝ (W j.1.1 j.2) (W j.1.1 (finRotate _ j.2)) := by
  ext z
  simp only [rest, mem_iUnion, exists_prop]
  constructor
  · rintro ⟨i', hi', hz⟩
    obtain ⟨i, rfl⟩ : ∃ i, Fin.cast hk i = i' := ⟨Fin.cast hk.symm i', by simp⟩
    rw [hc, Polygon.carrier] at hz
    simp only [mem_iUnion] at hz
    obtain ⟨e, he⟩ := hz
    exact ⟨⟨⟨i, fun h => hi' (by rw [h])⟩, e⟩, he⟩
  · rintro ⟨⟨⟨i, hi⟩, e⟩, hz⟩
    refine ⟨Fin.cast hk i, fun h => hi (Fin.cast_injective _ h), ?_⟩
    rw [hc, Polygon.carrier]
    exact mem_iUnion.mpr ⟨e, hz⟩

variable {X : Type*} [TopologicalSpace X] {x₀ : X}

/-- Components `i < c` at `x`, the others at `x₀`. -/
def hybridL (V : X → (i : Fin L₀.k) → Fin (N i + 3) → E) (x₀ : X) (c : ℕ) (x : X) :
    (i : Fin L₀.k) → Fin (N i + 3) → E :=
  fun i => if i.val < c then V x i else V x₀ i


end PolygonalLink
end QOU.MathlibExt.PL
