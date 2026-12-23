import Mathlib.LinearAlgebra.Quotient.Basic
import Mathlib.LinearAlgebra.BilinearMap
import Mathlib.Data.Set.Finite.Lattice
import Mathlib.Data.Fintype.Powerset

/-!
# Finitely many lattice transformations of bounded index, up to the lattice's own group

Let `L` be a submodule of an `R`-module `V` and `m` an element of `R` that acts bijectively on `V`
and has `L ⧸ m L` finite. Consider the automorphisms `X` of `V` that map `L` into itself with
image containing `m L`. Up to composition on the left with automorphisms that preserve `L`,
there are only finitely many of them: `exists_finite_cosets`.

The invariant is the preimage `P X = X⁻¹ L`. It does not change under `X ↦ γ ∘ X` when `γ L = L`,
and it determines `X` up to such a `γ` (`map_eq_of_comap_eq`). It lies between `L` and `m⁻¹ L`,
so `m P X` lies between `m L` and `L` (`lsmul_comap_le`), and there are finitely many such
submodules, since they correspond to submodules of the finite module `L ⧸ m L` (`finite_between`).

For `GL_N` of a ring of integers `𝓞`, with `V = K^N`, `L = 𝓞^N` and `m` a positive integer,
this is the finiteness of the cusps used in reduction theory: the matrices of `M_N(𝓞)` whose
image has index at most `m` fall into finitely many classes `GL_N(𝓞) X`.
-/

namespace Submodule

open LinearMap

variable {R V : Type*} [CommRing R] [AddCommGroup V] [Module R V]

/-- The preimage `X⁻¹ L` determines `X` up to an automorphism preserving `L`. -/
theorem map_eq_of_comap_eq (L : Submodule R V) {X X' : V ≃ₗ[R] V}
    (h : L.comap (X : V →ₗ[R] V) = L.comap (X' : V →ₗ[R] V)) :
    L.map ((X'.symm.trans X : V ≃ₗ[R] V) : V →ₗ[R] V) = L := by
  ext v
  simp only [mem_map, LinearEquiv.coe_coe, LinearEquiv.trans_apply]
  constructor
  · rintro ⟨w, hw, rfl⟩
    have : X'.symm w ∈ L.comap (X' : V →ₗ[R] V) := by simpa using hw
    rw [← h] at this
    simpa using this
  · intro hv
    refine ⟨X' (X.symm v), ?_, by simp⟩
    have : X.symm v ∈ L.comap (X : V →ₗ[R] V) := by simpa using hv
    rw [h] at this
    simpa using this

/-- For `X` mapping `L` into itself with image containing `m L`, the scaled preimage
`m X⁻¹ L` lies between `m L` and `L`. -/
theorem lsmul_comap_le (L : Submodule R V) (m : R) {X : V ≃ₗ[R] V}
    (h1 : L.map (X : V →ₗ[R] V) ≤ L) (h2 : L.map (lsmul R V m) ≤ L.map (X : V →ₗ[R] V)) :
    L.map (lsmul R V m) ≤ (L.comap (X : V →ₗ[R] V)).map (lsmul R V m) ∧
      (L.comap (X : V →ₗ[R] V)).map (lsmul R V m) ≤ L := by
  refine ⟨map_mono fun v hv => h1 ⟨v, hv, rfl⟩, ?_⟩
  rintro _ ⟨v, hv, rfl⟩
  have hv' : X (m • v) ∈ L.map (lsmul R V m) := by
    rw [map_smul]
    exact ⟨X v, hv, rfl⟩
  obtain ⟨w, hw, hwe⟩ := h2 hv'
  have : w = m • v := X.injective (by simpa using hwe)
  rw [lsmul_apply, ← this]
  exact hw

/-- When `L ⧸ m L` is finite, only finitely many submodules lie between `m L` and `L`. -/
theorem finite_between (L : Submodule R V) (m : R)
    (hfin : Finite (L ⧸ range (lsmul R L m))) :
    {Q : Submodule R V | L.map (lsmul R V m) ≤ Q ∧ Q ≤ L}.Finite := by
  let N := range (lsmul R L m)
  let f : Submodule R V → Set (L ⧸ N) := fun Q => ((Q.comap L.subtype).map N.mkQ : Set _)
  haveI : Finite (L ⧸ N) := hfin
  refine Set.Finite.of_finite_image (f := f) (Set.finite_univ.subset (Set.subset_univ _))
    fun Q hQ Q' hQ' hf => ?_
  have hker (Q : Submodule R V) (hQ : L.map (lsmul R V m) ≤ Q) : N ≤ Q.comap L.subtype := by
    rintro _ ⟨w, rfl⟩
    exact hQ ⟨w, w.2, rfl⟩
  have hc : Q.comap L.subtype = Q'.comap L.subtype := by
    have hm : (Q.comap L.subtype).map N.mkQ = (Q'.comap L.subtype).map N.mkQ :=
      SetLike.coe_injective hf
    have := congrArg (comap N.mkQ) hm
    rwa [comap_map_mkQ, comap_map_mkQ, sup_eq_right.mpr (ker_mkQ N ▸ hker Q hQ.1),
      sup_eq_right.mpr (ker_mkQ N ▸ hker Q' hQ'.1)] at this
  have hQL (Q : Submodule R V) (hQ : Q ≤ L) : (Q.comap L.subtype).map L.subtype = Q := by
    rw [map_comap_subtype, inf_eq_right.mpr hQ]
  rw [← hQL Q hQ.2, ← hQL Q' hQ'.2, hc]

/-- **Finitely many cosets.** If `m` acts bijectively on `V` and `L ⧸ m L` is finite, the
automorphisms `X` of `V` with `m L ≤ X L ≤ L` lie in finitely many classes `γ ∘ X'`, with `γ`
preserving `L`. -/
theorem exists_finite_cosets (L : Submodule R V) (m : R)
    (hm : Function.Injective fun v : V => m • v)
    (hfin : Finite (L ⧸ range (lsmul R L m))) :
    ∃ F : Set (V ≃ₗ[R] V), F.Finite ∧ ∀ X : V ≃ₗ[R] V, L.map (X : V →ₗ[R] V) ≤ L →
      L.map (lsmul R V m) ≤ L.map (X : V →ₗ[R] V) →
      ∃ X' ∈ F, ∃ γ : V ≃ₗ[R] V, L.map (γ : V →ₗ[R] V) = L ∧ X = X'.trans γ := by
  -- the scaled preimage, and the admissible `X`
  let A : Set (V ≃ₗ[R] V) :=
    {X | L.map (X : V →ₗ[R] V) ≤ L ∧ L.map (lsmul R V m) ≤ L.map (X : V →ₗ[R] V)}
  let Φ : (V ≃ₗ[R] V) → Submodule R V := fun X => (L.comap (X : V →ₗ[R] V)).map (lsmul R V m)
  have hΦ : Φ '' A ⊆ {Q : Submodule R V | L.map (lsmul R V m) ≤ Q ∧ Q ≤ L} := by
    rintro _ ⟨X, hX, rfl⟩
    exact lsmul_comap_le L m hX.1 hX.2
  have hT : (Φ '' A).Finite := (finite_between L m hfin).subset hΦ
  -- a representative for each value of `Φ`
  have hrep : ∀ Q : Φ '' A, ∃ X ∈ A, Φ X = Q := fun Q => Q.2
  choose rep hrepA hrepΦ using hrep
  haveI : Finite (Φ '' A) := hT.to_subtype
  refine ⟨Set.range rep, Set.finite_range rep, fun X h1 h2 => ?_⟩
  let Q : Φ '' A := ⟨Φ X, X, ⟨h1, h2⟩, rfl⟩
  refine ⟨rep Q, Set.mem_range_self Q, (rep Q).symm.trans X, ?_, ?_⟩
  · -- multiplication by `m` is injective on submodules, so the preimages agree
    have key (P : Submodule R V) : P = (P.map (lsmul R V m)).comap (lsmul R V m) := by
      ext v
      simp only [mem_comap, lsmul_apply]
      constructor
      · intro hv
        exact ⟨v, hv, rfl⟩
      · rintro ⟨w, hw, hwe⟩
        rwa [← hm hwe]
    have hc : L.comap ((rep Q : V ≃ₗ[R] V) : V →ₗ[R] V) = L.comap (X : V →ₗ[R] V) := by
      rw [key (L.comap _), key (L.comap (X : V →ₗ[R] V))]
      exact congrArg _ (hrepΦ Q)
    exact map_eq_of_comap_eq L hc.symm
  · ext v
    simp

end Submodule
