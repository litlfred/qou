import QOU.Transcendental.MathlibExt.CutoffExistence.IsOpenSaturation

/-!
# A properly discontinuous action has a cutoff function, step 4 of 5: `IsProperlyDiscontinuous.isOpen_diff_saturation`

The overview is in `QOU.Transcendental.MathlibExt.CutoffExistence`.

Archimedean step: T3 `SmoothForms.SmoothAction.IsProperlyDiscontinuous.isOpen_diff_saturation`
-/

namespace MathlibExt.SmoothForms

open Set TopologicalSpace
open scoped Topology ContDiff

variable {Γ E : Type} [Group Γ] [NormedAddCommGroup E] [NormedSpace ℝ E] {U : Opens E}
  (A : SmoothAction Γ U)

namespace SmoothAction

variable {A}

theorem IsProperlyDiscontinuous.isOpen_diff_saturation [FiniteDimensional ℝ E]
    (hA : A.IsProperlyDiscontinuous) {K : Set E} (hK : IsCompact K) (hKU : K ⊆ U) :
    IsOpen ((U : Set E) \ A.saturation K) := by
  haveI := FiniteDimensional.proper_real E
  rw [isOpen_iff_mem_nhds]
  rintro x ⟨hx, hxK⟩
  obtain ⟨N, hN, hxN, hNU⟩ := exists_compact_subset U.isOpen hx
  have hfin := hA (N ∪ K) (hN.union hK) (union_subset hNU hKU)
  have hopen : IsOpen (⋂ g ∈ hfin.toFinset, (U : Set E) ∩ A.act g ⁻¹' Kᶜ) :=
    isOpen_biInter_finset fun g _ =>
      (A.contDiffOn g).continuousOn.isOpen_inter_preimage U.isOpen hK.isClosed.isOpen_compl
  have hmem : x ∈ ⋂ g ∈ hfin.toFinset, (U : Set E) ∩ A.act g ⁻¹' Kᶜ :=
    mem_iInter₂.2 fun g _ => ⟨hx, fun h => hxK ⟨hx, g, h⟩⟩
  filter_upwards [hopen.mem_nhds hmem, isOpen_interior.mem_nhds hxN] with y hy hyN
  refine ⟨hNU (interior_subset hyN), ?_⟩
  rintro ⟨-, g, hg⟩
  exact (mem_iInter₂.1 hy g (hfin.mem_toFinset.2
    ⟨y, Or.inl (interior_subset hyN), Or.inr hg⟩)).2 hg

end SmoothAction

end MathlibExt.SmoothForms
