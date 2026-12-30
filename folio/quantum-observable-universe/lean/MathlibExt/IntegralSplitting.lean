/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import Mathlib.RepresentationTheory.Basic
import Mathlib.LinearAlgebra.StdBasis
import Mathlib.RingTheory.OrzechProperty
import Mathlib.LinearAlgebra.Dimension.Finrank
import Mathlib.Tactic

set_option autoImplicit false

/-!
# Representations of a finite group that splits over the integers

An `IntegralSplitting` of a finite group `G` is a finite family of representations `W_r = ℤ^(d r)` by integer matrices `c r g`, such
that `∑ d_r χ_r(g)` is the order of `G` for `g = 1` and `0` for `g ≠ 1`. No orthogonality is assumed.

Let `R` be a commutative ring in which the order of `G` is a unit.

* `orth`: the orthogonality relations of the matrix coefficients, over `R`.
* `decomposition`: every `R`-module `E` with a linear action of `G`, of any size, is the direct sum of the modules `W_r ⊗ M_r`, where
  `M_r` is the module of equivariant maps `W_r → E`.
* `mult_model`: the modules `M_r` are unique.

*Proof.* The matrices `A (g, (r, i, j)) = d_r c r g i j / |G|` and `B ((r, i, j), g) = c r g⁻¹ j i` satisfy `A B = 1` by the condition on
the characters. Both index sets have `|G| = ∑ d_r ^ 2` elements, so `B A = 1`: a surjective endomorphism of a finite module is injective.
This is the orthogonality. The operators `e_ij = ∑ g, (d_r / |G|) c r g⁻¹ j i • g` on `E` then multiply like elementary matrices. ∎
-/

namespace MathlibExt

/-- A finite family of representations by integer matrices with `∑ d_r χ_r = |G| δ_1`. -/
structure IntegralSplitting (G : Type*) [Group G] [Fintype G] (ι : Type*) [Fintype ι] where
  /-- the ranks -/
  d : ι → ℕ
  /-- the matrix coefficients -/
  c : ∀ r, G → Fin (d r) → Fin (d r) → ℤ
  c_one : ∀ r i j, c r 1 i j = if i = j then 1 else 0
  c_mul : ∀ r g h i k, c r (g * h) i k = ∑ j, c r g i j * c r h j k
  sum_sq : ∑ r, d r * d r = Fintype.card G
  char_eq_zero : ∀ g, g ≠ 1 → ∑ r, (d r : ℤ) * ∑ i, c r g i i = 0

variable {G : Type*} [Group G] [Fintype G] {ι : Type*} [Fintype ι] [DecidableEq ι] (S : IntegralSplitting G ι)

namespace IntegralSplitting

/-- The set of the matrix coefficients. -/
abbrev Idx : Type _ := Σ r, Fin (S.d r) × Fin (S.d r)

theorem card_idx : Fintype.card S.Idx = Fintype.card G := by
  rw [← S.sum_sq, Fintype.card_sigma]
  simp

/-- The character. -/
def chi (r : ι) (g : G) : ℤ := ∑ i, S.c r g i i

variable {R : Type*} [CommRing R]

/-- **The orthogonality of the matrix coefficients** over every commutative ring in which the order `|G|` has the inverse `u`. -/
theorem orth (u : R) (hu : u * Fintype.card G = 1) (x y : S.Idx) :
    ∑ g : G, (S.c x.1 g⁻¹ x.2.2 x.2.1 : R) * (u * S.d y.1 * S.c y.1 g y.2.1 y.2.2) = if x = y then 1 else 0 := by
  let f : (S.Idx → R) →ₗ[R] (G → R) :=
    { toFun := fun v g => ∑ y : S.Idx, (u * S.d y.1 * S.c y.1 g y.2.1 y.2.2) * v y
      map_add' := fun v w => funext fun g => by simp [mul_add, Finset.sum_add_distrib]
      map_smul' := fun a v => funext fun g => by
        simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply, Finset.mul_sum]
        exact Finset.sum_congr rfl fun _ _ => by ring }
  let k : (G → R) →ₗ[R] (S.Idx → R) :=
    { toFun := fun v x => ∑ g : G, (S.c x.1 g⁻¹ x.2.2 x.2.1 : R) * v g
      map_add' := fun v w => funext fun g => by simp [mul_add, Finset.sum_add_distrib]
      map_smul' := fun a v => funext fun g => by
        simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply, Finset.mul_sum]
        exact Finset.sum_congr rfl fun _ _ => by ring }
  have hfk : ∀ v, f (k v) = v := fun v => funext fun g => by
    have h1 : ∀ h : G, ∑ y : S.Idx, (u * S.d y.1 * S.c y.1 g y.2.1 y.2.2) * (S.c y.1 h⁻¹ y.2.2 y.2.1 : R) =
        u * ((∑ r, (S.d r : ℤ) * ∑ i, S.c r (g * h⁻¹) i i : ℤ) : R) := fun h => by
      rw [Fintype.sum_sigma]
      push_cast
      rw [Finset.mul_sum]
      refine Finset.sum_congr rfl fun r _ => ?_
      rw [Fintype.sum_prod_type]
      simp only [S.c_mul r g h⁻¹, Int.cast_sum, Int.cast_mul, Finset.mul_sum]
      exact Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => by ring
    change ∑ y : S.Idx, (u * S.d y.1 * S.c y.1 g y.2.1 y.2.2) * ∑ h : G, (S.c y.1 h⁻¹ y.2.2 y.2.1 : R) * v h = v g
    simp only [Finset.mul_sum, ← mul_assoc]
    rw [Finset.sum_comm]
    simp only [← Finset.sum_mul]
    rw [Finset.sum_eq_single g]
    · rw [h1, mul_inv_cancel]
      have h2 : ∑ r, (S.d r : ℤ) * ∑ i, S.c r 1 i i = (Fintype.card G : ℤ) := by
        rw [← S.sum_sq]
        push_cast
        exact Finset.sum_congr rfl fun r _ => by simp [S.c_one]
      rw [h2]
      push_cast
      rw [hu, one_mul]
    · intro h _ hne
      rw [h1, S.char_eq_zero _ (fun e => hne (mul_inv_eq_one.1 e).symm)]
      simp
    · simp
  let e : (G → R) ≃ₗ[R] (S.Idx → R) := LinearEquiv.funCongrLeft R R (Fintype.equivOfCardEq S.card_idx)
  have hinj : Function.Injective f := by
    have hs : Function.Surjective (e.toLinearMap ∘ₗ f) := e.surjective.comp fun v => ⟨k v, hfk v⟩
    exact fun a b h => OrzechProperty.injective_of_surjective_endomorphism _ hs (congrArg e h)
  have h3 : k (f (Pi.single y 1)) = Pi.single y 1 := hinj (hfk _)
  have h4 := congrFun h3 x
  rw [Pi.single_apply] at h4
  rw [← h4]
  refine Finset.sum_congr rfl fun g _ => ?_
  congr 1
  change _ = ∑ z : S.Idx, (u * S.d z.1 * S.c z.1 g z.2.1 z.2.2) * (Pi.single y (1 : R) : S.Idx → R) z
  rw [Finset.sum_eq_single y (fun z _ hz => by rw [Pi.single_eq_of_ne hz, mul_zero]) (by simp), Pi.single_eq_same, mul_one]

/-! ## The modules of equivariant maps -/

variable {E : Type*} [AddCommGroup E] [Module R E] (ρ : Representation R G E)

/-- The equivariant maps `W_r → E`, each given by the images `v i` of the basis vectors. -/
def Mult (r : ι) : Submodule R (Fin (S.d r) → E) where
  carrier := {v | ∀ g i, ρ g (v i) = ∑ k, (S.c r g k i : R) • v k}
  add_mem' := fun {v w} hv hw g i => by simp only [Pi.add_apply, map_add, hv g i, hw g i, smul_add, Finset.sum_add_distrib]
  zero_mem' := fun g i => by simp
  smul_mem' := fun a v hv g i => by
    simp only [Pi.smul_apply, map_smul, hv g i, Finset.smul_sum]
    exact Finset.sum_congr rfl fun k _ => smul_comm _ _ _

/-- The operators that multiply like elementary matrices. -/
def elem (u : R) (r : ι) (i j : Fin (S.d r)) : E →ₗ[R] E := ∑ g : G, (u * S.d r * S.c r g⁻¹ j i : R) • ρ g

theorem elem_apply (u : R) (r : ι) (i j : Fin (S.d r)) (a : E) :
    S.elem ρ u r i j a = ∑ g : G, (u * S.d r * S.c r g⁻¹ j i : R) • ρ g a := by
  simp [elem]

theorem elem_mem (u : R) (r : ι) (j : Fin (S.d r)) (a : E) : (fun i => S.elem ρ u r i j a) ∈ S.Mult ρ r := fun h i => by
  simp only [elem_apply, map_sum, map_smul]
  rw [← Equiv.sum_comp (Equiv.mulLeft h⁻¹)]
  simp only [Finset.smul_sum]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun g _ => ?_
  have e1 : ρ h (ρ ((Equiv.mulLeft h⁻¹) g) a) = ρ g a := by
    rw [← Module.End.mul_apply, ← map_mul, Equiv.coe_mulLeft, mul_inv_cancel_left]
  rw [e1, Equiv.coe_mulLeft, mul_inv_rev, inv_inv, S.c_mul]
  simp only [smul_smul, ← Finset.sum_smul]
  congr 1
  push_cast
  rw [Finset.mul_sum]
  exact Finset.sum_congr rfl fun k _ => by ring

theorem elem_mult (u : R) (hu : u * Fintype.card G = 1) (r s : ι) (i j : Fin (S.d r)) {v : Fin (S.d s) → E} (hv : v ∈ S.Mult ρ s)
    (l : Fin (S.d s)) :
    S.elem ρ u r i j (v l) = ∑ k, (if (⟨r, i, j⟩ : S.Idx) = ⟨s, k, l⟩ then (1 : R) else 0) • v k := by
  rw [elem_apply]
  simp only [hv _ l, Finset.smul_sum]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun k _ => ?_
  simp only [smul_smul, ← Finset.sum_smul]
  congr 1
  have h1 := S.orth u hu ⟨s, l, k⟩ ⟨r, j, i⟩
  rw [← Equiv.sum_comp (Equiv.inv G)] at h1
  simp only [Equiv.inv_apply, inv_inv] at h1
  have h2 : (⟨s, l, k⟩ : S.Idx) = ⟨r, j, i⟩ ↔ (⟨r, i, j⟩ : S.Idx) = ⟨s, k, l⟩ := by
    constructor <;> intro h <;> cases h <;> rfl
  simp only [h2] at h1
  rw [← h1]
  exact Finset.sum_congr rfl fun g _ => by ring

theorem sum_elem (u : R) (hu : u * Fintype.card G = 1) (a : E) : ∑ r, ∑ i, S.elem ρ u r i i a = a := by
  simp only [elem_apply]
  have h0 : ∀ r, ∑ i, ∑ g : G, (u * S.d r * S.c r g⁻¹ i i : R) • ρ g a = ∑ g : G, (u * ((S.d r : ℤ) * ∑ i,
      S.c r g⁻¹ i i : ℤ) : R) • ρ g a :=
    fun r => by
      rw [Finset.sum_comm]
      refine Finset.sum_congr rfl fun g _ => ?_
      rw [← Finset.sum_smul]
      congr 1
      push_cast
      rw [Finset.mul_sum, Finset.mul_sum]
      exact Finset.sum_congr rfl fun i _ => by ring
  simp only [h0]
  rw [Finset.sum_comm]
  simp only [← Finset.sum_smul, ← Finset.mul_sum, ← Int.cast_sum]
  rw [Finset.sum_eq_single 1]
  · have h2 : ∑ r, (S.d r : ℤ) * ∑ i, S.c r 1⁻¹ i i = (Fintype.card G : ℤ) := by
      rw [← S.sum_sq]
      push_cast
      exact Finset.sum_congr rfl fun r _ => by simp [S.c_one]
    rw [h2]
    push_cast
    rw [hu, map_one, Module.End.one_apply, one_smul]
  · intro g _ hg
    rw [S.char_eq_zero _ (inv_ne_one.2 hg), Int.cast_zero, mul_zero, zero_smul]
  · simp

/-! ## The decomposition -/

theorem decomp_add (x y : ∀ r, Fin (S.d r) → S.Mult ρ r) :
    ∑ r, ∑ i, (((x + y) r i : S.Mult ρ r) : Fin (S.d r) → E) i =
      (∑ r, ∑ i, ((x r i : S.Mult ρ r) : Fin (S.d r) → E) i) + ∑ r, ∑ i, ((y r i : S.Mult ρ r) : Fin (S.d r) → E) i := by
  simp only [← Finset.sum_add_distrib]; rfl

/-- **Every module over `R` with an action of `G` is `⨁ W_r ⊗ M_r`.** The element `b_i ⊗ m` goes to `m i`. -/
def decomposition (u : R) (hu : u * Fintype.card G = 1) : (∀ r, Fin (S.d r) → S.Mult ρ r) ≃ₗ[R] E where
  toFun x := ∑ r, ∑ i, ((x r i : S.Mult ρ r) : Fin (S.d r) → E) i
  map_add' := S.decomp_add ρ
  map_smul' a x := by simp only [RingHom.id_apply, Finset.smul_sum]; rfl
  invFun a r i := ⟨fun k => S.elem ρ u r k i a, S.elem_mem ρ u r i a⟩
  left_inv x := funext fun r => funext fun i => Subtype.ext <| funext fun k => by
    change S.elem ρ u r k i (∑ s, ∑ l, ((x s l : S.Mult ρ s) : Fin (S.d s) → E) l) = ((x r i : S.Mult ρ r) : Fin (S.d r) → E) k
    simp only [map_sum]
    rw [Finset.sum_eq_single r, Finset.sum_eq_single i, S.elem_mult ρ u hu r r k i (x r i).2, Finset.sum_eq_single k]
    · simp
    · intro m _ hm
      rw [if_neg (by rintro ⟨⟩; exact hm rfl), zero_smul]
    · simp
    · intro l _ hl
      rw [S.elem_mult ρ u hu r r k i (x r l).2]
      exact Finset.sum_eq_zero fun m _ => by rw [if_neg (by rintro ⟨⟩; exact hl rfl), zero_smul]
    · simp
    · intro s _ hs
      refine Finset.sum_eq_zero fun l _ => ?_
      rw [S.elem_mult ρ u hu r s k i (x s l).2]
      exact Finset.sum_eq_zero fun m _ => by rw [if_neg (fun e => hs (congrArg Sigma.fst e).symm), zero_smul]
    · simp
  right_inv a := S.sum_elem ρ u hu a

/-- The decomposition is equivariant for the action of `G` on the factors `W_r`. -/
theorem decomposition_equivariant (u : R) (hu : u * Fintype.card G = 1) (h : G) (x : ∀ r, Fin (S.d r) → S.Mult ρ r) :
    S.decomposition ρ u hu (fun r k => ∑ i, (S.c r h k i : R) • x r i) = ρ h (S.decomposition ρ u hu x) := by
  change ∑ r, ∑ k, ((∑ i, (S.c r h k i : R) • x r i : S.Mult ρ r) : Fin (S.d r) → E) k =
    ρ h (∑ r, ∑ i, ((x r i : S.Mult ρ r) : Fin (S.d r) → E) i)
  simp only [map_sum]
  refine Finset.sum_congr rfl fun r _ => ?_
  have h1 : ∀ i, ρ h (((x r i : S.Mult ρ r) : Fin (S.d r) → E) i) = ∑ k, (S.c r h k i : R) • ((x r i : S.Mult ρ r) : Fin (S.d r) → E) k :=
    fun i => (x r i).2 h i
  simp only [h1]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun k _ => ?_
  rw [Submodule.coe_sum, Finset.sum_apply]
  rfl

/-! ## The invariants of a subgroup -/

variable (H : Subgroup G)

/-- The elements fixed by a subgroup. -/
def fixed : Submodule R E where
  carrier := {a | ∀ h ∈ H, ρ h a = a}
  add_mem' := fun ha hb h hh => by rw [map_add, ha h hh, hb h hh]
  zero_mem' := fun h _ => map_zero _
  smul_mem' := fun r a ha h hh => by rw [map_smul, ha h hh]

/-- The integer vectors of `W_r` fixed by `H`. -/
def fixedInt (r : ι) : Submodule ℤ (Fin (S.d r) → ℤ) where
  carrier := {v | ∀ h ∈ H, ∀ k, ∑ i, S.c r h k i * v i = v k}
  add_mem' := fun {v w} hv hw h hh k => by simp only [Pi.add_apply, mul_add, Finset.sum_add_distrib, hv h hh k, hw h hh k]
  zero_mem' := fun h _ k => by simp
  smul_mem' := fun a v hv h hh k => by
    simp only [Pi.smul_apply, smul_eq_mul]
    rw [← hv h hh k, Finset.mul_sum]
    exact Finset.sum_congr rfl fun _ _ => by ring

theorem sum_H_mul [Fintype H] {r : ι} {h : G} (hh : h ∈ H) (k i : Fin (S.d r)) :
    ∑ g : H, S.c r (h * g) k i = ∑ g : H, S.c r (g : G) k i := by
  rw [← Equiv.sum_comp (Equiv.mulLeft (⟨h, hh⟩ : H)) fun g : H => S.c r (g : G) k i]
  rfl

/-- An integer factorisation of `∑ h ∈ H, c r h` through the lattice of fixed vectors. -/
theorem exists_factorisation [Fintype H] (r : ι) :
    ∃ (U : Fin (S.d r) → Fin (Module.finrank ℤ (S.fixedInt H r)) → ℤ) (V : Fin (Module.finrank ℤ (S.fixedInt H r)) → Fin (S.d r) → ℤ),
      (∀ k j, ∑ l, U k l * V l j = ∑ h : H, S.c r (h : G) k j) ∧
      (∀ l m, ∑ j, V l j * U j m = if l = m then (Fintype.card H : ℤ) else 0) ∧
      ∀ h ∈ H, ∀ k l, ∑ i, S.c r h k i * U i l = U k l := by
  let b := Module.finBasis ℤ (S.fixedInt H r)
  let N : (Fin (S.d r) → ℤ) →ₗ[ℤ] S.fixedInt H r :=
    { toFun := fun v => ⟨fun k => ∑ j, (∑ h : H, S.c r (h : G) k j) * v j, fun h hh k => by
        simp only [Finset.mul_sum, ← mul_assoc]
        rw [Finset.sum_comm]
        refine Finset.sum_congr rfl fun j _ => ?_
        rw [← Finset.sum_mul, Finset.sum_comm, ← S.sum_H_mul H hh k j]
        simp only [S.c_mul]⟩
      map_add' := fun v w => Subtype.ext <| funext fun k => by simp [mul_add, Finset.sum_add_distrib]
      map_smul' := fun a v => Subtype.ext <| funext fun k => by
        change ∑ j, (∑ h : H, S.c r (h : G) k j) * (a * v j) = a * ∑ j, (∑ h : H, S.c r (h : G) k j) * v j
        rw [Finset.mul_sum]
        exact Finset.sum_congr rfl fun _ _ => by ring }
  have hN : ∀ v : S.fixedInt H r, N v = (Fintype.card H : ℤ) • v := fun v => Subtype.ext <| funext fun k => by
    change ∑ j, (∑ h : H, S.c r (h : G) k j) * (v : Fin (S.d r) → ℤ) j = (Fintype.card H : ℤ) * (v : Fin (S.d r) → ℤ) k
    simp only [Finset.sum_mul]
    rw [Finset.sum_comm]
    have h1 : ∀ h : H, ∑ j, S.c r (h : G) k j * (v : Fin (S.d r) → ℤ) j = (v : Fin (S.d r) → ℤ) k := fun h => v.2 h h.2 k
    simp only [h1]
    simp
  have hval : ∀ (w : S.fixedInt H r) k, ∑ l, (b l : Fin (S.d r) → ℤ) k * b.repr w l = (w : Fin (S.d r) → ℤ) k := fun w k => by
    have h1 := congrArg (fun z : S.fixedInt H r => (z : Fin (S.d r) → ℤ) k) (b.sum_repr w)
    simp only [Submodule.coe_sum, Finset.sum_apply] at h1
    rw [← h1]
    exact Finset.sum_congr rfl fun l _ => mul_comm _ _
  refine ⟨fun k l => (b l : Fin (S.d r) → ℤ) k, fun l j => b.repr (N (Pi.single j 1)) l, fun k j => ?_, fun l m => ?_,
    fun h hh k l => (b l).2 h hh k⟩
  · rw [hval]
    change ∑ i, (∑ h : H, S.c r (h : G) k i) * (Pi.single j (1 : ℤ) : Fin (S.d r) → ℤ) i = _
    rw [Finset.sum_eq_single j (fun i _ hi => by rw [Pi.single_eq_of_ne hi, mul_zero]) (by simp), Pi.single_eq_same, mul_one]
  · have h2 : b.repr (N (b m : Fin (S.d r) → ℤ)) l = if l = m then (Fintype.card H : ℤ) else 0 := by
      rw [hN, map_smul, b.repr_self, Finsupp.smul_apply, Finsupp.single_apply, smul_eq_mul]
      by_cases h : l = m
      · subst h; simp
      · rw [if_neg h, if_neg (Ne.symm h), mul_zero]
    rw [← h2]
    have h3 : (b m : Fin (S.d r) → ℤ) = ∑ j, (b m : Fin (S.d r) → ℤ) j • Pi.single j (1 : ℤ) := by
      funext i
      simp [Finset.sum_apply, Pi.single_apply]
    conv_rhs => rw [h3]
    simp only [map_sum, map_smul, Finsupp.coe_finset_sum, Finset.sum_apply, Finsupp.smul_apply, smul_eq_mul]
    exact Finset.sum_congr rfl fun j _ => mul_comm _ _

/-- **The rank of the lattice of fixed vectors**: `|H| · rank = ∑ h ∈ H, χ_r(h)`. -/
theorem card_mul_rank [Fintype H] (r : ι) :
    (Fintype.card H : ℤ) * Module.finrank ℤ (S.fixedInt H r) = ∑ h : H, S.chi r (h : G) := by
  obtain ⟨U, V, h1, h2, -⟩ := S.exists_factorisation H r
  have h3 : ∑ l, ∑ j, V l j * U j l = (Fintype.card H : ℤ) * Module.finrank ℤ (S.fixedInt H r) := by
    simp only [h2, if_true, Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
    exact mul_comm _ _
  have h4 : ∑ j, ∑ l, V l j * U j l = ∑ j, ∑ h : H, S.c r (h : G) j j := Finset.sum_congr rfl fun j _ => by
    rw [← h1 j j]
    exact Finset.sum_congr rfl fun l _ => mul_comm _ _
  rw [← h3, Finset.sum_comm, h4, Finset.sum_comm]
  rfl

variable (R) in
/-- The tuples in a module `N` that are fixed by `H`: the invariants of `W_r ⊗ N`. -/
def fixedTuple (r : ι) (N : Type*) [AddCommGroup N] [Module R N] : Submodule R (Fin (S.d r) → N) where
  carrier := {y | ∀ h ∈ H, ∀ k, ∑ i, (S.c r h k i : R) • y i = y k}
  add_mem' := fun {v w} hv hw h hh k => by simp only [Pi.add_apply, smul_add, Finset.sum_add_distrib, hv h hh k, hw h hh k]
  zero_mem' := fun h _ k => by simp
  smul_mem' := fun a v hv h hh k => by
    simp only [Pi.smul_apply]
    rw [← hv h hh k, Finset.smul_sum]
    exact Finset.sum_congr rfl fun _ _ => smul_comm _ _ _

/-- **The invariants of `W_r ⊗ N` are free over `N`**, of the rank of the lattice of fixed vectors, if the order of `H` is a unit. -/
theorem fixedTuple_equiv [Fintype H] (w : R) (hw : w * Fintype.card H = 1) (r : ι) (N : Type*) [AddCommGroup N] [Module R N] :
    Nonempty (S.fixedTuple R H r N ≃ₗ[R] (Fin (Module.finrank ℤ (S.fixedInt H r)) → N)) := by
  obtain ⟨U, V, h1, h2, h3⟩ := S.exists_factorisation H r
  exact ⟨{
    toFun := fun y l => w • ∑ j, (V l j : R) • (y : Fin (S.d r) → N) j
    map_add' := fun y z => funext fun l => by simp [smul_add, Finset.sum_add_distrib]
    map_smul' := fun a y => funext fun l => by
      simp only [Submodule.coe_smul, Pi.smul_apply, RingHom.id_apply, Finset.smul_sum]
      exact Finset.sum_congr rfl fun j _ => by simp only [smul_smul]; congr 1; ring
    invFun := fun x => ⟨fun k => ∑ l, (U k l : R) • x l, fun h hh k => by
      simp only [Finset.smul_sum, smul_smul]
      rw [Finset.sum_comm]
      refine Finset.sum_congr rfl fun l _ => ?_
      rw [← Finset.sum_smul, ← h3 h hh k l]
      push_cast
      rfl⟩
    left_inv := fun y => Subtype.ext <| funext fun k => by
      change ∑ l, (U k l : R) • w • ∑ j, (V l j : R) • (y : Fin (S.d r) → N) j = (y : Fin (S.d r) → N) k
      simp only [Finset.smul_sum, smul_smul]
      rw [Finset.sum_comm]
      have h4 : ∀ j, ∑ l, ((U k l : R) * (w * V l j)) • (y : Fin (S.d r) → N) j =
          w • ∑ h : H, (S.c r (h : G) k j : R) • (y : Fin (S.d r) → N) j := fun j => by
        rw [← Finset.sum_smul, ← Finset.sum_smul, smul_smul]
        congr 1
        rw [← Int.cast_sum, ← h1 k j]
        push_cast
        rw [Finset.mul_sum]
        exact Finset.sum_congr rfl fun l _ => by ring
      simp only [h4, ← Finset.smul_sum]
      rw [Finset.sum_comm]
      have h5 : ∀ h : H, ∑ j, (S.c r (h : G) k j : R) • (y : Fin (S.d r) → N) j = (y : Fin (S.d r) → N) k := fun h => y.2 h h.2 k
      simp only [h5, Finset.sum_const, Finset.card_univ]
      rw [← Nat.cast_smul_eq_nsmul R, smul_smul, hw, one_smul]
    right_inv := fun x => funext fun l => by
      change w • ∑ j, (V l j : R) • ∑ m, (U j m : R) • x m = x l
      simp only [Finset.smul_sum, smul_smul]
      rw [Finset.sum_comm]
      have h4 : ∀ m, ∑ j, (w * ((V l j : R) * U j m)) • x m = (if l = m then (1 : R) else 0) • x m := fun m => by
        rw [← Finset.sum_smul, ← Finset.mul_sum]
        congr 1
        have h5 : ∑ j, (V l j : R) * U j m = ((∑ j, V l j * U j m : ℤ) : R) := by push_cast; rfl
        rw [h5, h2]
        split_ifs
        · push_cast; exact hw
        · simp
      simp only [h4]
      rw [Finset.sum_eq_single l (fun m _ hm => by rw [if_neg (Ne.symm hm), zero_smul]) (by simp), if_pos rfl, one_smul] }⟩

end IntegralSplitting

end MathlibExt
