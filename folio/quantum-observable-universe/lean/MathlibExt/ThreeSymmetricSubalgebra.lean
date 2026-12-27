import MathlibExt.ThreeSymmetricIsotropy
import Mathlib.LinearAlgebra.BilinearForm.Orthogonal
import Mathlib.LinearAlgebra.Dimension.Localization

/-!
# Large subalgebras of an Lie algebra of rank 8 with an anisotropic invariant form

Butruille's Lemma 5.1 uses the list of the subalgebras of `𝔰𝔲(3)`. This file proves the bound on
their rank from two properties of centralizers: a subalgebra of rank less than 8 has rank at most 4
(`finrank_subalgebra_le`). `ThreeSymmetricSu3` proves the two properties for `𝔰𝔲(3)`.

The base is an integral domain. Over a ring with zero divisors the rank of a module is not additive,
and the statement fails: over a product of two rings a subalgebra can be large over one factor and
small over the other.

## References

* J.-B. Butruille, *Homogeneous nearly Kähler manifolds*, Lemma 5.1.
-/

namespace MathlibExt.ThreeSymmetric

open Module

/-! ### Ranks over a domain -/

namespace Domain

open Cardinal

variable {k M N : Type*} [CommRing k] [IsDomain k] [AddCommGroup M] [Module k M]
  [AddCommGroup N] [Module k N]

omit [IsDomain k] in
theorem rank_submodule_lt (hM : Module.rank k M < ℵ₀) (W : Submodule k M) :
    Module.rank k W < ℵ₀ :=
  W.rank_le.trans_lt hM

theorem card_le (hM : Module.rank k M < ℵ₀) {n : ℕ} {v : Fin n → M}
    (hv : LinearIndependent k v) : n ≤ finrank k M := by
  have h := toNat_le_toNat hv.cardinal_lift_le_rank (by simpa using hM)
  rw [toNat_lift, toNat_lift, mk_fin, toNat_natCast] at h
  exact h

theorem finrank_le (hN : Module.rank k N < ℵ₀) {f : M →ₗ[k] N} (hf : Function.Injective f) :
    finrank k M ≤ finrank k N := by
  obtain ⟨v, hv⟩ := exists_linearIndependent_of_le_finrank (R := k) (M := M) le_rfl
  exact card_le hN (hv.map' f (LinearMap.ker_eq_bot.2 hf))

theorem finrank_mono (hM : Module.rank k M < ℵ₀) {s t : Submodule k M} (h : s ≤ t) :
    finrank k s ≤ finrank k t :=
  finrank_le (rank_submodule_lt hM t) (Submodule.inclusion_injective h)

/-- Rank–nullity, as a bound. -/
theorem finrank_le_add (hM : Module.rank k M < ℵ₀) [Module.Finite k N] (f : M →ₗ[k] N) :
    finrank k M ≤ finrank k N + finrank k (LinearMap.ker f) := by
  have h := LinearMap.lift_rank_range_add_rank_ker f
  have h1 : Module.rank k (LinearMap.ker f) < ℵ₀ := (LinearMap.ker f).rank_le.trans_lt hM
  have h2 := rank_submodule_lt (rank_lt_aleph0 k N) (LinearMap.range f)
  have h3 := (LinearMap.range f).finrank_le
  have := congrArg toNat h
  rw [toNat_add (by simpa using h2) (by simpa using h1), toNat_lift, toNat_lift, toNat_lift] at this
  change finrank k (LinearMap.range f) + finrank k (LinearMap.ker f) = finrank k M at this
  omega

/-- The kernel of a non-zero map to a module without torsion has smaller rank. -/
theorem finrank_ker_lt (hM : Module.rank k M < ℵ₀) [NoZeroSMulDivisors k N] {f : M →ₗ[k] N}
    (hf : f ≠ 0) : finrank k (LinearMap.ker f) < finrank k M := by
  obtain ⟨x, hx⟩ : ∃ x, f x ≠ 0 := by
    by_contra! H
    exact hf (LinearMap.ext H)
  obtain ⟨v, hv⟩ := exists_linearIndependent_of_le_finrank (R := k) (M := LinearMap.ker f) le_rfl
  have hv' := hv.map' (LinearMap.ker f).subtype (Submodule.ker_subtype _)
  refine card_le hM (v := Fin.cons x fun i => (v i : M)) (Fintype.linearIndependent_iff.2 ?_)
  intro g hg
  rw [Fin.sum_univ_succ] at hg
  simp only [Fin.cons_zero, Fin.cons_succ] at hg
  have h0 := congrArg f hg
  have h1 : ∀ i, f (v i) = 0 := fun i => (v i).2
  simp only [map_add, map_smul, map_sum, h1, smul_zero, Finset.sum_const_zero, add_zero,
    map_zero] at h0
  have h2 : g 0 = 0 := (smul_eq_zero.1 h0).resolve_right hx
  rw [h2, zero_smul, zero_add] at hg
  exact Fin.cases h2 (Fintype.linearIndependent_iff.1 hv' _ hg)

/-- A non-zero multiple of each element is a combination of a maximal independent family. -/
theorem exists_smul_eq_sum (hM : Module.rank k M < ℵ₀) {n : ℕ} (hn : finrank k M = n)
    {v : Fin n → M} (hv : LinearIndependent k v) (y : M) :
    ∃ (d : k) (c : Fin n → k), d ≠ 0 ∧ d • y = ∑ i, c i • v i := by
  have h : ¬ LinearIndependent k (Fin.cons y v : Fin (n + 1) → M) := fun h => by
    have := card_le hM h
    omega
  rw [Fintype.not_linearIndependent_iff] at h
  obtain ⟨g, hg, j, hj⟩ := h
  rw [Fin.sum_univ_succ] at hg
  simp only [Fin.cons_zero, Fin.cons_succ] at hg
  refine ⟨g 0, fun i => -g i.succ, fun h0 => ?_, ?_⟩
  · rw [h0, zero_smul, zero_add] at hg
    exact hj (Fin.cases h0 (Fintype.linearIndependent_iff.1 hv _ hg) j)
  · simp only [neg_smul, Finset.sum_neg_distrib]
    exact eq_neg_of_add_eq_zero_left hg

/-- Two submodules that meet in zero have ranks with sum at most that of the module. -/
theorem finrank_add_le (hM : Module.rank k M < ℵ₀) {s t : Submodule k M}
    (h : Disjoint s t) :
    finrank k s + finrank k t ≤ finrank k M := by
  obtain ⟨v, hv⟩ := exists_linearIndependent_of_le_finrank (R := k) (M := s) le_rfl
  obtain ⟨w, hw⟩ := exists_linearIndependent_of_le_finrank (R := k) (M := t) le_rfl
  have hv' := hv.map' s.subtype s.ker_subtype
  have hw' := hw.map' t.subtype t.ker_subtype
  have := hv'.sum_type hw' (h.mono (Submodule.span_le.2 (by rintro _ ⟨i, rfl⟩; exact (v i).2))
    (Submodule.span_le.2 (by rintro _ ⟨i, rfl⟩; exact (w i).2)))
  have h1 := toNat_le_toNat this.cardinal_lift_le_rank (by simpa using hM)
  have e : #(Fin (finrank k s) ⊕ Fin (finrank k t)) =
      ((finrank k s + finrank k t : ℕ) : Cardinal) := by
    rw [mk_sum, mk_fin, mk_fin, lift_natCast, lift_natCast, Nat.cast_add]
  rw [toNat_lift, toNat_lift, e, toNat_natCast] at h1
  exact h1

end Domain

open Domain

variable {k L : Type*} [CommRing k] [LieRing L] [LieAlgebra k L]

/-- The elements that commute with every element of `W`. -/
def centralizerOf (W : Submodule k L) : Submodule k L where
  carrier := {z | ∀ w ∈ W, ⁅z, w⁆ = 0}
  add_mem' ha hb w hw := by rw [add_lie, ha w hw, hb w hw, add_zero]
  zero_mem' w _ := zero_lie w
  smul_mem' c x hx w hw := by rw [smul_lie, hx w hw, smul_zero]

theorem mem_centralizerOf {W : Submodule k L} {z : L} :
    z ∈ centralizerOf W ↔ ∀ w ∈ W, ⁅z, w⁆ = 0 := Iff.rfl

variable [IsDomain k] [NoZeroSMulDivisors k L] {B : LinearMap.BilinForm k L}

/-- The part of `H` that commutes with the orthogonal complement `W` of `H` has corank at most
`d (d - 1) / 2` in `H`, where `d` is the rank of `W`: the rest of `H` acts on `W` by skew
maps. -/
theorem finrank_le_centralizer (hL : Module.rank k L < Cardinal.aleph0) (h2 : (2 : k) ≠ 0)
    (hsymm : ∀ x y, B x y = B y x)
    (hinv : ∀ x y z : L, B ⁅x, y⁆ z = -B y ⁅x, z⁆) (han : ∀ x, B x x = 0 → x = 0)
    (H : LieSubalgebra k L) {d : ℕ}
    (hd : finrank k (LinearMap.BilinForm.orthogonal B H.toSubmodule) = d) :
    finrank k H ≤ finrank k (centralizerOf (LinearMap.BilinForm.orthogonal B H.toSubmodule)) +
      Fintype.card {p : Fin d × Fin d // p.1 < p.2} := by
  set W := LinearMap.BilinForm.orthogonal B H.toSubmodule with hW
  obtain ⟨w, hw⟩ := exists_linearIndependent_of_le_finrank (R := k) (M := W) hd.ge
  have hspan := exists_smul_eq_sum (rank_submodule_lt hL W) hd hw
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
  have hf : ∀ h ∈ LinearMap.ker f, (h : L) ∈ centralizerOf W := fun h' hh => by
    have h0 : ∀ i j, i < j → B ⁅(h' : L), (w i : L)⁆ (w j) = 0 := fun i j hij =>
      congrFun (LinearMap.mem_ker.1 hh) ⟨(i, j), hij⟩
    have hsk : ∀ x y, B ⁅(h' : L), x⁆ y = -B ⁅(h' : L), y⁆ x := fun x y => by
      rw [hinv, hsymm]
    have h1 : ∀ i j, B ⁅(h' : L), (w i : L)⁆ (w j) = 0 := fun i j => by
      rcases lt_trichotomy i j with hij | rfl | hij
      · exact h0 i j hij
      · refine (mul_eq_zero.1 (?_ : (2 : k) * _ = 0)).resolve_left h2
        linear_combination hsk (w i) (w i)
      · rw [hsk, h0 j i hij, neg_zero]
    have h3 : ∀ i, ∀ y ∈ W, B ⁅(h' : L), (w i : L)⁆ y = 0 := fun i y hy => by
      obtain ⟨e, c, he, h⟩ := hspan ⟨y, hy⟩
      have h4 : e • y = _ := congrArg Subtype.val h
      refine (smul_eq_zero.1 (?_ : e • B ⁅(h' : L), (w i : L)⁆ y = 0)).resolve_left he
      rw [← map_smul, h4]
      simp only [Submodule.coe_sum, Submodule.coe_smul, map_sum, map_smul, h1, smul_zero,
        Finset.sum_const_zero]
    have h5 : ∀ i, ⁅(h' : L), (w i : L)⁆ = 0 := fun i =>
      han _ (h3 i _ (hst h' h'.2 _ (w i).2))
    intro y hy
    obtain ⟨e, c, he, h⟩ := hspan ⟨y, hy⟩
    have h4 : e • y = _ := congrArg Subtype.val h
    refine (smul_eq_zero.1 (?_ : e • ⁅(h' : L), y⁆ = 0)).resolve_left he
    rw [← lie_smul, h4]
    simp only [Submodule.coe_sum, Submodule.coe_smul, lie_sum, lie_smul, h5, smul_zero,
      Finset.sum_const_zero]
  have h1 := finrank_le_add (rank_submodule_lt hL H.toSubmodule) f
  rw [finrank_pi] at h1
  have h4 : finrank k (LinearMap.ker f) ≤ finrank k (centralizerOf W) := by
    refine finrank_le (rank_submodule_lt hL _)
      (f := LinearMap.codRestrict (centralizerOf W)
        (H.toSubmodule.subtype ∘ₗ (LinearMap.ker f).subtype) fun h => hf h h.2) ?_
    intro x y hxy
    have h : ((x : H.toSubmodule) : L) = ((y : H.toSubmodule) : L) :=
      congrArg (fun z : centralizerOf W => (z : L)) hxy
    exact Subtype.ext (Subtype.ext h)
  change finrank k H.toSubmodule ≤ _
  omega

/-- **A subalgebra of rank less than 8 of an algebra like `𝔰𝔲(3)` has rank at most 4.** The algebra
has rank 8 and an invariant form without isotropic vectors, every element `z ≠ 0` commutes with a
submodule of rank at most 4, and what commutes with a submodule of rank 3 has rank at most 1. -/
theorem finrank_subalgebra_le (h2 : (2 : k) ≠ 0) (hsymm : ∀ x y, B x y = B y x)
    (hinv : ∀ x y z : L, B ⁅x, y⁆ z = -B y ⁅x, z⁆) (han : ∀ x, B x x = 0 → x = 0)
    (h8 : finrank k L = 8)
    (hc : ∀ z : L, z ≠ 0 → finrank k (centralizerOf (k ∙ z)) ≤ 4)
    (hc3 : ∀ W : Submodule k L, 3 ≤ finrank k W → finrank k (centralizerOf W) ≤ 1)
    (H : LieSubalgebra k L) (hH : finrank k H < 8) : finrank k H ≤ 4 := by
  have hL : Module.rank k L < Cardinal.aleph0 := by
    by_contra H
    have : finrank k L = 0 := Cardinal.toNat_apply_of_aleph0_le (not_lt.1 H)
    omega
  by_contra hlt
  set W := LinearMap.BilinForm.orthogonal B H.toSubmodule with hW
  have hsum : 8 ≤ finrank k H.toSubmodule + finrank k W := by
    obtain ⟨v, hv⟩ := exists_linearIndependent_of_le_finrank (R := k) (M := H.toSubmodule) le_rfl
    let g : L →ₗ[k] (Fin (finrank k H.toSubmodule) → k) := LinearMap.pi fun i => B (v i)
    have hg : LinearMap.ker g ≤ W := fun x hx h hh => by
      obtain ⟨e, c, he, h1⟩ := exists_smul_eq_sum (rank_submodule_lt hL _) rfl hv ⟨h, hh⟩
      have h4 : e • h = _ := congrArg Subtype.val h1
      have h5 : ∀ i, B (v i) x = 0 := fun i => congrFun (LinearMap.mem_ker.1 hx) i
      change B h x = 0
      refine (smul_eq_zero.1 (?_ : e • B h x = 0)).resolve_left he
      rw [← LinearMap.smul_apply, ← map_smul, h4]
      simp only [Submodule.coe_sum, Submodule.coe_smul, map_sum, map_smul, LinearMap.sum_apply,
        LinearMap.smul_apply, h5, smul_zero, Finset.sum_const_zero]
    have h1 := finrank_le_add hL g
    have h3 := finrank_mono hL hg
    rw [finrank_fin_fun, h8] at h1
    omega
  have hH8 : finrank k H.toSubmodule < 8 := hH
  have hlt' : 4 < finrank k H.toSubmodule := not_le.1 hlt
  have hbound := finrank_le_centralizer hL h2 hsymm hinv han H (d := finrank k W) rfl
  change finrank k H.toSubmodule ≤ _ at hbound
  obtain ⟨z, hz⟩ : ∃ z : W, z ≠ 0 := by
    by_contra! H
    have : Subsingleton W := ⟨fun a b => by rw [H a, H b]⟩
    have := finrank_zero_of_subsingleton (R := k) (M := W)
    omega
  have hz4 : finrank k (centralizerOf W) ≤ 4 :=
    (finrank_mono hL fun x hx => mem_centralizerOf.2 fun w hw => mem_centralizerOf.1 hx w
      ((Submodule.span_singleton_le_iff_mem _ _).2 z.2 hw)).trans
      (hc z fun h => hz (Subtype.ext h))
  have hW3 : finrank k W = 1 ∨ finrank k W = 2 ∨ finrank k W = 3 := by
    have hdisj : Disjoint H.toSubmodule W :=
      Submodule.disjoint_def.2 fun x hx hx' => han x (hx' x hx)
    have := finrank_add_le hL hdisj
    omega
  rcases hW3 with h | h | h
  · rw [← hW, h] at hbound
    have : Fintype.card {p : Fin 1 × Fin 1 // p.1 < p.2} = 0 := by decide
    omega
  · rw [← hW, h] at hbound
    have : Fintype.card {p : Fin 2 × Fin 2 // p.1 < p.2} = 1 := by decide
    omega
  · have h5 := hc3 W h.ge
    rw [← hW, h] at hbound
    have : Fintype.card {p : Fin 3 × Fin 3 // p.1 < p.2} = 3 := by decide
    omega

end MathlibExt.ThreeSymmetric
