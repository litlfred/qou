/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.PLBarycentric

set_option autoImplicit false

/-!
# Regular neighbourhoods over an ordered field (issue #8902, Moise build A, `qou-dk7p`)

Combinatorial existence and inclusion properties of second-derived regular neighbourhoods over any
strict ordered field `[Field 𝕜] [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜]`.

The Euclidean neighbourhood filter property (`simplicialNbhd_mem_nhdsWithin`,
`IsRegularNbhd.mem_nhdsWithin`) lives in
`QOU/Transcendental/BraidKnotOctonion/PLMapsTopology.lean`.
-/

namespace QOU.MathlibExt.PL

open Set Geometry Finset

variable {𝕜 : Type*} [Field 𝕜] [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜]
variable {E : Type*} [AddCommGroup E] [Module 𝕜 E]

omit [IsStrictOrderedRing 𝕜] in
theorem IsDerived.faces_finite {K' K : SimplicialComplex 𝕜 E} (h : IsDerived K' K)
    (hK : K.faces.Finite) : K'.faces.Finite := by
  classical
  obtain ⟨a, -, hfaces⟩ := h
  refine ((hK.toFinset.powerset : Finset (Finset (Finset E))).finite_toSet.image
    (fun C => C.image a)).subset ?_
  intro s hs
  rw [hfaces] at hs
  obtain ⟨C, -, hKC, -, hsC⟩ := hs
  refine ⟨C, mem_coe.mpr (mem_powerset.mpr fun σ hσ => hK.mem_toFinset.mpr (hKC σ hσ)), ?_⟩
  exact coe_injective (by rw [coe_image, hsC])

omit [IsStrictOrderedRing 𝕜] in
theorem subset_simplicialNbhd {L K : SimplicialComplex 𝕜 E} (hL : IsSubcomplex L K) :
    L.space ⊆ simplicialNbhd K L := by
  intro x hx
  obtain ⟨s, hs, hxs⟩ := SimplicialComplex.mem_space_iff.mp hx
  exact Set.mem_biUnion (x := s) ⟨hL hs, x, hxs, hx⟩ hxs

omit [IsStrictOrderedRing 𝕜] in
theorem simplicialNbhd_subset (K L : SimplicialComplex 𝕜 E) : simplicialNbhd K L ⊆ K.space :=
  iUnion₂_subset fun s hs => fun _ hx => SimplicialComplex.mem_space_iff.mpr ⟨s, hs.1, hx⟩

theorem isSubcomplex_baryComplex [DecidableEq E] {L K : SimplicialComplex 𝕜 E}
    (h : IsSubcomplex L K) : IsSubcomplex (baryComplex L) (baryComplex K) := by
  rintro s ⟨C, ⟨hne, hL, hch⟩, rfl⟩
  exact ⟨C, ⟨hne, fun σ hσ => h (hL σ hσ), hch⟩, rfl⟩

/-- **Regular neighbourhoods exist** over any strict ordered field `𝕜`. -/
theorem exists_isRegularNbhd {K L : SimplicialComplex 𝕜 E} {M P : Set E} (hK : Triangulates K M)
    (hL : IsSubcomplex L K) (hLP : L.space = P) : ∃ N, IsRegularNbhd 𝕜 N P M := by
  classical
  refine ⟨_, K, baryComplex K, baryComplex (baryComplex K), baryComplex (baryComplex L), hK,
    ⟨L, hL, hLP⟩, isDerived_baryComplex K, subdivides_baryComplex K,
    isDerived_baryComplex _, subdivides_baryComplex _,
    isSubcomplex_baryComplex (isSubcomplex_baryComplex hL), ?_, rfl⟩
  rw [baryComplex_space, baryComplex_space, hLP]

theorem IsRegularNbhd.subset {N P M : Set E} (h : IsRegularNbhd 𝕜 N P M) : N ⊆ M := by
  obtain ⟨K, K', K'', L'', hK, -, -, hK', -, hK'', -, -, rfl⟩ := h
  rw [← hK.2, ← hK'.1, ← hK''.1]
  exact simplicialNbhd_subset _ _

theorem IsRegularNbhd.superset {N P M : Set E} (h : IsRegularNbhd 𝕜 N P M) : P ⊆ N := by
  obtain ⟨K, K', K'', L'', -, -, -, -, -, -, hL'', hP, rfl⟩ := h
  rw [← hP]
  exact subset_simplicialNbhd hL''

end QOU.MathlibExt.PL
