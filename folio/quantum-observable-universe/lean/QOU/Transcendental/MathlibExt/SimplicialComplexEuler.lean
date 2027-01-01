import QOU.Transcendental.MathlibExt.SimplicialPieceEuler
import QOU.Transcendental.MathlibExt.EulerInclusionExclusion
import QOU.Transcendental.BraidKnotOctonion.CechPLComplex.StarsCover

/-!
# The Euler characteristic of a realised simplicial complex

For a finite simplicial complex with faces `F` on a finite vertex type `V`, realised as
`CentralExtension.Cech.PL.PSpace F`, and singular homology over a commutative Artinian ring `k`
(for instance a field), the homology is finite and the Euler characteristic is `ℓ(k)`, the length
of `k`, times the alternating count of faces (`euler_simplicial`):

  `χ(|F|) = ℓ(k) · Σ_{∅ ≠ T, T ⊆ some face} (-1)^{|T|+1}`,

that is, `#vertices − #edges + #triangles − ⋯` when `F` is closed under subsets. For a
triangulated surface this is `V − E + F`.

**Why.** The open stars of the vertices cover `|F|` (`CentralExtension.Cech.PL.stars_cover`),
the stars of `T` meet in the piece `piece F T ∅`, and that piece has the homology of a point when
`T` lies in a face and is empty otherwise
(`MathlibExt.SimplicialPieceEuler.piece_euler`). Inclusion–exclusion
(`MathlibExt.EulerInclusionExclusion.euler_inclusionExclusion`) gives the sum.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.SimplicialComplexEuler

open Set CentralExtension.Cech.PL MathlibExt.EulerCharFinite MathlibExt.SingularOpenMayerVietoris
  MathlibExt.MayerVietorisChains MathlibExt.SingularAffine MathlibExt.SingularChainsBridge
  MathlibExt.EulerInclusionExclusion MathlibExt.SimplicialPieceEuler

variable (k : Type) [CommRing k] {V : Type} [Fintype V] [DecidableEq V] (F : Finset (Finset V))

local notation "χ" => EulerCharExactSequence.eulerChar

/-- **`χ` of a realised simplicial complex is the alternating count of its faces.** -/
theorem euler_simplicial [IsArtinianRing k] :
    FinLen (fullCpx k (singular (PSpace F))) ∧ ∃ M, Bdd (fullCpx k (singular (PSpace F))) M ∧
      ∀ M', M ≤ M' → χ (fullCpx k (singular (PSpace F))) M' =
        EulerCharExactSequence.len (k := k) k * ∑ T ∈ (Finset.univ : Finset V).powerset,
          if T.Nonempty ∧ ∃ f ∈ F, T ⊆ f then (-1) ^ (T.card + 1) else 0 := by
  let 𝒢 : Set (Set (PSpace F)) := {A | ∃ S : Finset V, S.Nonempty ∧ A = piece F S ∅}
  have hpiece_open : ∀ S : Finset V, IsOpen (piece F S (∅ : Set (V → ℝ))) := fun S => by
    have : piece F S (∅ : Set (V → ℝ)) = ⋂ v ∈ S, {x : PSpace F | 0 < x.1 v} := by
      ext x
      simp [piece]
    rw [this]
    exact isOpen_biInter_finset fun v _ =>
      isOpen_lt continuous_const ((continuous_apply v).comp continuous_subtype_val)
  have hopen : ∀ W ∈ 𝒢, IsOpen W := by
    rintro W ⟨S, -, rfl⟩
    exact hpiece_open S
  have hinter : ∀ W ∈ 𝒢, ∀ W' ∈ 𝒢, W ∩ W' ∈ 𝒢 := by
    rintro W ⟨S, hS, rfl⟩ W' ⟨S', -, rfl⟩
    refine ⟨S ∪ S', hS.mono Finset.subset_union_left, ?_⟩
    rw [piece_inter, union_empty]
  have hfin : ∀ W ∈ 𝒢, FinLen (cpx k W) ∧ Bdd (cpx k W) 0 := by
    rintro W ⟨S, hS, rfl⟩
    exact ⟨(piece_euler k F hS).1, (piece_euler k F hS).2.1⟩
  let W : V → Set (PSpace F) := fun v => piece F {v} ∅
  have hW : ∀ v ∈ (Finset.univ : Finset V), W v ∈ 𝒢 := fun v _ =>
    ⟨{v}, Finset.singleton_nonempty v, rfl⟩
  obtain ⟨f, b, hχ⟩ := euler_inclusionExclusion k 𝒢 hopen hinter hfin Finset.univ W hW
  have hcover : (⋃ v ∈ (Finset.univ : Finset V), W v) = univ := by
    refine eq_univ_of_forall fun x => ?_
    obtain ⟨v, hv⟩ := stars_cover F x
    exact mem_biUnion (Finset.mem_univ v) (by simpa [W, piece, CentralExtension.Cech.PL.star] using hv)
  rw [hcover] at f b hχ
  let e := chainHomotopyEquiv k (Homeomorph.Set.univ (PSpace F)).toHomotopyEquiv
  refine ⟨f.of_homotopyEquiv e, _, b.of_homotopyEquiv e, fun M' hM' => ?_⟩
  rw [← eulerChar_eq e, hχ M' (by simpa using hM'), ieSum, Finset.mul_sum]
  refine Finset.sum_congr rfl fun T _ => ?_
  rcases T.eq_empty_or_nonempty with rfl | hT
  · simp
  · have hI : (⋂ i ∈ T, W i) = piece F T ∅ := by
      ext x
      simp [W, piece]
    rw [if_pos hT, hI, (piece_euler k F hT).2.2]
    by_cases h : ∃ f ∈ F, T ⊆ f
    · rw [if_pos h, if_pos ⟨hT, h⟩, mul_comm]
    · rw [if_neg h, if_neg fun h' => h h'.2, mul_zero, mul_zero]

end MathlibExt.SimplicialComplexEuler

end
