import MathlibExt.ThreeSymmetricIsotropy
import Mathlib.LinearAlgebra.BilinearForm.Orthogonal

/-!
# Large subalgebras of an 8-dimensional Lie algebra with an anisotropic invariant form

Butruille's Lemma 5.1 uses the list of the subalgebras of `𝔰𝔲(3)`. This file proves the bound on
their dimension from two properties of centralizers: a proper subalgebra has dimension at most 4
(`finrank_subalgebra_le`). The two properties are hypotheses here. They are not yet proved for
`𝔰𝔲(3)`.

## References

* J.-B. Butruille, *Homogeneous nearly Kähler manifolds*, Lemma 5.1.
-/

namespace MathlibExt.ThreeSymmetric

open Module

variable {k L : Type*} [Field k] [LieRing L] [LieAlgebra k L]

/-- The elements that commute with every element of `W`. -/
def centralizerOf (W : Submodule k L) : Submodule k L where
  carrier := {z | ∀ w ∈ W, ⁅z, w⁆ = 0}
  add_mem' ha hb w hw := by rw [add_lie, ha w hw, hb w hw, add_zero]
  zero_mem' w _ := zero_lie w
  smul_mem' c x hx w hw := by rw [smul_lie, hx w hw, smul_zero]

theorem mem_centralizerOf {W : Submodule k L} {z : L} :
    z ∈ centralizerOf W ↔ ∀ w ∈ W, ⁅z, w⁆ = 0 := Iff.rfl

variable [FiniteDimensional k L] {B : LinearMap.BilinForm k L}

/-- The part of `H` that commutes with the orthogonal complement `W` of `H` has codimension at most
`d (d - 1) / 2` in `H`, where `d` is the dimension of `W`: the rest of `H` acts on `W` by skew
maps. -/
theorem finrank_le_centralizer (h2 : (2 : k) ≠ 0) (hsymm : ∀ x y, B x y = B y x)
    (hinv : ∀ x y z : L, B ⁅x, y⁆ z = -B y ⁅x, z⁆) (han : ∀ x, B x x = 0 → x = 0)
    (H : LieSubalgebra k L) {d : ℕ}
    (hd : finrank k (LinearMap.BilinForm.orthogonal B H.toSubmodule) = d) :
    finrank k H ≤ finrank k (centralizerOf (LinearMap.BilinForm.orthogonal B H.toSubmodule)) +
      Fintype.card {p : Fin d × Fin d // p.1 < p.2} := by
  set W := LinearMap.BilinForm.orthogonal B H.toSubmodule with hW
  let w := finBasisOfFinrankEq k W hd
  have hWmem : ∀ x, x ∈ W ↔ ∀ h ∈ H, B h x = 0 := fun x => Iff.rfl
  have hst : ∀ h ∈ H, ∀ x ∈ W, ⁅h, x⁆ ∈ W := fun h hh x hx => (hWmem _).2 fun h' hh' => by
    rw [hsymm, hinv, hsymm, (hWmem x).1 hx _ (H.lie_mem hh hh'), neg_zero]
  let f : H.toSubmodule →ₗ[k] ({p : Fin d × Fin d // p.1 < p.2} → k) :=
    { toFun := fun h p => B ⁅(h : L), (w p.1.1 : L)⁆ (w p.1.2)
      map_add' := fun x y => funext fun p => by
        simp only [Submodule.coe_add, add_lie, map_add, LinearMap.add_apply, Pi.add_apply]
      map_smul' := fun c x => funext fun p => by
        simp only [Submodule.coe_smul, smul_lie, map_smul, LinearMap.smul_apply, Pi.smul_apply,
          RingHom.id_apply] }
  have hf : ∀ h ∈ LinearMap.ker f, (h : L) ∈ centralizerOf W := fun h hh => by
    have h0 : ∀ i j, i < j → B ⁅(h : L), (w i : L)⁆ (w j) = 0 := fun i j hij =>
      congrFun (LinearMap.mem_ker.1 hh) ⟨(i, j), hij⟩
    have hsk : ∀ x y, B ⁅(h : L), x⁆ y = -B ⁅(h : L), y⁆ x := fun x y => by
      rw [hinv, hsymm]
    have h1 : ∀ i j, B ⁅(h : L), (w i : L)⁆ (w j) = 0 := fun i j => by
      rcases lt_trichotomy i j with hij | rfl | hij
      · exact h0 i j hij
      · refine (mul_eq_zero.1 (?_ : (2 : k) * _ = 0)).resolve_left h2
        linear_combination hsk (w i) (w i)
      · rw [hsk, h0 j i hij, neg_zero]
    have h3 : ∀ i, ∀ y ∈ W, B ⁅(h : L), (w i : L)⁆ y = 0 := fun i y hy => by
      have h4 := congrArg Subtype.val (w.sum_repr ⟨y, hy⟩)
      rw [← show _ = y from h4]
      simp only [Submodule.coe_sum, Submodule.coe_smul, map_sum, map_smul, h1, smul_zero,
        Finset.sum_const_zero]
    have h5 : ∀ i, ⁅(h : L), (w i : L)⁆ = 0 := fun i =>
      han _ (h3 i _ (hst h h.2 _ (w i).2))
    intro y hy
    have h4 := congrArg Subtype.val (w.sum_repr ⟨y, hy⟩)
    rw [← show _ = y from h4]
    simp only [Submodule.coe_sum, Submodule.coe_smul, lie_sum, lie_smul, h5, smul_zero,
      Finset.sum_const_zero]
  have h1 := LinearMap.finrank_range_add_finrank_ker f
  have h3 : finrank k (LinearMap.range f) ≤ Fintype.card {p : Fin d × Fin d // p.1 < p.2} :=
    (Submodule.finrank_le _).trans (finrank_pi k).le
  have h4 : finrank k (LinearMap.ker f) ≤ finrank k (centralizerOf W) := by
    refine LinearMap.finrank_le_finrank_of_injective
      (f := LinearMap.codRestrict (centralizerOf W)
        (H.toSubmodule.subtype ∘ₗ (LinearMap.ker f).subtype) fun h => hf h h.2) ?_
    intro x y hxy
    have h : ((x : H.toSubmodule) : L) = ((y : H.toSubmodule) : L) :=
      congrArg (fun z : centralizerOf W => (z : L)) hxy
    exact Subtype.ext (Subtype.ext h)
  change finrank k H.toSubmodule ≤ _
  omega

/-- **A proper subalgebra of an algebra like `𝔰𝔲(3)` has dimension at most 4.** The algebra has
dimension 8 and an invariant form without isotropic vectors, every element `z ≠ 0` commutes with a
subspace of dimension at most 4, and only a line commutes with a subspace of dimension 3. -/
theorem finrank_subalgebra_le (h2 : (2 : k) ≠ 0) (hsymm : ∀ x y, B x y = B y x)
    (hinv : ∀ x y z : L, B ⁅x, y⁆ z = -B y ⁅x, z⁆) (han : ∀ x, B x x = 0 → x = 0)
    (h8 : finrank k L = 8)
    (hc : ∀ z : L, z ≠ 0 → finrank k (centralizerOf (k ∙ z)) ≤ 4)
    (hc3 : ∀ W : Submodule k L, finrank k W = 3 → finrank k (centralizerOf W) ≤ 1)
    (H : LieSubalgebra k L) (hH : H ≠ ⊤) : finrank k H ≤ 4 := by
  by_contra hlt
  set W := LinearMap.BilinForm.orthogonal B H.toSubmodule with hW
  have hdisj : Disjoint H.toSubmodule W := Submodule.disjoint_def.2 fun x hx hx' => han x (hx' x hx)
  have hsum : finrank k H.toSubmodule + finrank k W = 8 := by
    rw [← h8]
    refine le_antisymm (Submodule.finrank_add_finrank_le_of_disjoint hdisj) ?_
    have h := LinearMap.BilinForm.finrank_add_finrank_orthogonal
      (B := B) (fun x y h => by rw [hsymm, h]) H.toSubmodule
    rw [← hW] at h
    omega
  have hH8 : finrank k H.toSubmodule ≠ 8 := fun h => hH (by
    rw [← LieSubalgebra.toSubmodule_inj, LieSubalgebra.top_toSubmodule]
    exact Submodule.eq_top_of_finrank_eq (by rw [h, h8]))
  have hlt' : 4 < finrank k H.toSubmodule := not_le.1 hlt
  have hbound := finrank_le_centralizer h2 hsymm hinv han H (d := finrank k W) rfl
  change finrank k H.toSubmodule ≤ _ at hbound
  have hW0 : 0 < finrank k W := by omega
  obtain ⟨z, hz⟩ := (finrank_pos_iff_exists_ne_zero (R := k) (M := W)).1 hW0
  have hz4 : finrank k (centralizerOf W) ≤ 4 :=
    (Submodule.finrank_mono fun x hx => mem_centralizerOf.2 fun w hw => mem_centralizerOf.1 hx w
      ((Submodule.span_singleton_le_iff_mem _ _).2 z.2 hw)).trans
      (hc z fun h => hz (Subtype.ext h))
  have hW3 : finrank k W = 1 ∨ finrank k W = 2 ∨ finrank k W = 3 := by omega
  rcases hW3 with h | h | h
  · rw [← hW, h] at hbound
    have : Fintype.card {p : Fin 1 × Fin 1 // p.1 < p.2} = 0 := by decide
    omega
  · rw [← hW, h] at hbound
    have : Fintype.card {p : Fin 2 × Fin 2 // p.1 < p.2} = 1 := by decide
    omega
  · have h5 := hc3 W h
    rw [← hW, h] at hbound
    have : Fintype.card {p : Fin 3 × Fin 3 // p.1 < p.2} = 3 := by decide
    omega

end MathlibExt.ThreeSymmetric
