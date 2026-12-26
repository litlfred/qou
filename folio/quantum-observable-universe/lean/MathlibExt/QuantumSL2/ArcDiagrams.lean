import MathlibExt.QuantumSL2.TensorTower
import Mathlib.Combinatorics.Enumerative.Catalan
import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
import Mathlib.RingTheory.Finiteness.Prod
import Mathlib.LinearAlgebra.Matrix.Adjugate
import Mathlib.LinearAlgebra.TensorProduct.Tower
import Mathlib.RingTheory.Ideal.Quotient.Operations
import Mathlib.RingTheory.TensorProduct.Free

/-!
# Noncrossing diagrams are independent for every nondegenerate form

Let `M m` be the `m`-th tensor power of a free module of rank two over a commutative ring `R` (`TensorTower`), and let the matrix
`c` of a coform be invertible. A noncrossing diagram with `m` ends and `k` strands that pass (`Arc m k`) gives a map
`M k → M m` (`arcMap`).

* `Arc.card_eq_catalan`: the number of diagrams that join `2 l` ends in pairs is the Catalan number.
* `rebase`, `baseChange`: the tensor powers in another basis, and over another ring. `arcMap` is compatible with both.
* `exists_dual`: there are linear forms on `M m` that are dual to the vectors of the diagrams without passing strands. So these
  vectors are independent, and they span a direct summand. This holds for every commutative ring and every invertible `c`.
-/

set_option autoImplicit false

open TensorProduct

namespace MathlibExt.QuantumSL2

/-- The noncrossing diagrams with `m` ends, of which `k` strands pass and the others are joined in pairs. The last end is on a
strand that passes (`keep`), or it closes an arc (`close`). -/
inductive Arc : ℕ → ℕ → Type
  | nil : Arc 0 0
  | keep {m k : ℕ} : Arc m k → Arc (m + 1) (k + 1)
  | close {m k : ℕ} : Arc m (k + 1) → Arc (m + 1) k

namespace Arc

/-- The first case of the recursion: no passing strand. -/
def equivZero (m : ℕ) : Arc (m + 1) 0 ≃ Arc m 1 where
  toFun | close D => D
  invFun := close
  left_inv | close _ => rfl
  right_inv _ := rfl

/-- The second case of the recursion. -/
def equivSucc (m k : ℕ) : Arc (m + 1) (k + 1) ≃ Arc m k ⊕ Arc m (k + 2) where
  toFun | keep D => .inl D | close D => .inr D
  invFun | .inl D => keep D | .inr D => close D
  left_inv | keep _ => rfl | close _ => rfl
  right_inv | .inl _ => rfl | .inr _ => rfl

theorem finite : ∀ m k, Finite (Arc m k)
  | 0, 0 => @Finite.of_subsingleton _ ⟨fun | nil, nil => rfl⟩
  | 0, _ + 1 => @Finite.of_subsingleton _ ⟨fun a => nomatch a⟩
  | m + 1, 0 => have := finite m 1; Finite.of_equiv _ (equivZero m).symm
  | m + 1, k + 1 => have := finite m k; have := finite m (k + 2); Finite.of_equiv _ (equivSucc m k).symm

noncomputable instance (m k : ℕ) : Fintype (Arc m k) := have := finite m k; Fintype.ofFinite _

noncomputable instance (m k : ℕ) : DecidableEq (Arc m k) := Classical.decEq _

/-- The recursion for the number of noncrossing diagrams. -/
theorem card_zero (m : ℕ) : Fintype.card (Arc (m + 1) 0) = Fintype.card (Arc m 1) := Fintype.card_congr (equivZero m)

theorem card_succ (m k : ℕ) : Fintype.card (Arc (m + 1) (k + 1)) = Fintype.card (Arc m k) + Fintype.card (Arc m (k + 2)) := by
  rw [Fintype.card_congr (equivSucc m k), Fintype.card_sum]

theorem isEmpty_of_lt : ∀ {m k : ℕ}, m < k → IsEmpty (Arc m k)
  | 0, _ + 1, _ => ⟨fun D => nomatch D⟩
  | m + 1, k + 1, h => ⟨fun
    | .keep D => (isEmpty_of_lt (Nat.lt_of_succ_lt_succ h)).false D
    | .close D => (isEmpty_of_lt (by omega)).false D⟩

theorem isEmpty_of_odd : ∀ {m k : ℕ}, (m + k) % 2 = 1 → IsEmpty (Arc m k)
  | 0, 0, h => by omega
  | 0, _ + 1, _ => ⟨fun D => nomatch D⟩
  | m + 1, k, h => ⟨fun
    | .keep D => (isEmpty_of_odd (by omega)).false D
    | .close D => (isEmpty_of_odd (by omega)).false D⟩

theorem card_self : ∀ k, Fintype.card (Arc k k) = 1
  | 0 => Fintype.card_eq_one_iff.2 ⟨.nil, fun | .nil => rfl⟩
  | k + 1 => by
    have := isEmpty_of_lt (show k < k + 2 by omega)
    rw [card_succ, card_self k, Fintype.card_eq_zero]

/-- The ballot numbers. -/
theorem card_add_choose : ∀ m k i, m = 2 * (i + 1) + k → Fintype.card (Arc m k) + m.choose i = m.choose (i + 1)
  | 0, _, _, h => by omega
  | m + 1, 0, 0, h => by
    obtain rfl : m = 1 := by omega
    rw [card_zero, card_self]; rfl
  | m + 1, 0, i + 1, h => by
    have h1 := card_add_choose m 1 i (by omega)
    have h2 : m.choose (i + 1 + 1) = m.choose (i + 1) := Nat.choose_symm_of_eq_add (by omega)
    rw [card_zero, Nat.choose_succ_succ' m i, Nat.choose_succ_succ' m (i + 1), h2]
    omega
  | m + 1, k + 1, 0, h => by
    have h1 := card_add_choose m k 0 (by omega)
    obtain rfl : m = k + 2 := by omega
    rw [card_succ, card_self, Nat.choose_succ_succ', Nat.choose_zero_right] at *
    simp at h1 ⊢
    omega
  | m + 1, k + 1, i + 1, h => by
    have h1 := card_add_choose m k (i + 1) (by omega)
    have h2 := card_add_choose m (k + 2) i (by omega)
    rw [card_succ, Nat.choose_succ_succ' m i, Nat.choose_succ_succ' m (i + 1)]
    omega

/-- There are as many noncrossing diagrams that join `2 l` ends in pairs as the Catalan number says. -/
theorem card_eq_catalan (l : ℕ) : Fintype.card (Arc (2 * l) 0) = catalan l := by
  rcases l with _ | l
  · rw [Nat.mul_zero, card_self, catalan_zero]
  · have h1 := card_add_choose (2 * (l + 1)) 0 l rfl
    have h2 := succ_mul_catalan_eq_centralBinom (l + 1)
    have h3 := Nat.choose_succ_right_eq (2 * (l + 1)) l
    rw [Nat.centralBinom_eq_two_mul_choose] at h2
    rw [show 2 * (l + 1) - l = l + 2 by omega] at h3
    refine Nat.eq_of_mul_eq_mul_left (show 0 < l + 1 + 1 by omega) ?_
    rw [h2]
    nlinarith

end Arc

namespace TensorTower

variable {R : Type*} [CommRing R] {M : ℕ → Type*} [∀ m, AddCommGroup (M m)] [∀ m, Module R (M m)] (T : TensorTower R M)

/-- The coform with the matrix `c`, placed after `m` strands. -/
def cupMap (c : Fin 2 × Fin 2 → R) (m : ℕ) : M m →ₗ[R] M (m + 1 + 1) :=
  c (0, 0) • (T.i₀ (m + 1) ∘ₗ T.i₀ m) + c (0, 1) • (T.i₁ (m + 1) ∘ₗ T.i₀ m) + c (1, 0) • (T.i₀ (m + 1) ∘ₗ T.i₁ m) +
    c (1, 1) • (T.i₁ (m + 1) ∘ₗ T.i₁ m)

/-- The form with the matrix `d`, applied to the last two of `m + 2` strands. -/
def capMap (d : Fin 2 × Fin 2 → R) (m : ℕ) : M (m + 1 + 1) →ₗ[R] M m :=
  d (0, 0) • (T.p₀ m ∘ₗ T.p₀ (m + 1)) + d (0, 1) • (T.p₀ m ∘ₗ T.p₁ (m + 1)) + d (1, 0) • (T.p₁ m ∘ₗ T.p₀ (m + 1)) +
    d (1, 1) • (T.p₁ m ∘ₗ T.p₁ (m + 1))

theorem cupMap_apply (c : Fin 2 × Fin 2 → R) (m : ℕ) (v : M m) : T.cupMap c m v =
    c (0, 0) • T.i₀ (m + 1) (T.i₀ m v) + c (0, 1) • T.i₁ (m + 1) (T.i₀ m v) + c (1, 0) • T.i₀ (m + 1) (T.i₁ m v) +
      c (1, 1) • T.i₁ (m + 1) (T.i₁ m v) := rfl

theorem capMap_apply (d : Fin 2 × Fin 2 → R) (m : ℕ) (v : M (m + 1 + 1)) : T.capMap d m v =
    d (0, 0) • T.p₀ m (T.p₀ (m + 1) v) + d (0, 1) • T.p₀ m (T.p₁ (m + 1) v) + d (1, 0) • T.p₁ m (T.p₀ (m + 1) v) +
      d (1, 1) • T.p₁ m (T.p₁ (m + 1) v) := rfl

theorem whisker_apply {a b : ℕ} (f : M a →ₗ[R] M b) (v : M (a + 1)) :
    T.whisker f v = T.i₀ b (f (T.p₀ a v)) + T.i₁ b (f (T.p₁ a v)) := rfl

/-- The map of a noncrossing diagram: the coform `c` at each arc. -/
def arcMap (c : Fin 2 × Fin 2 → R) : ∀ {m k : ℕ}, Arc m k → (M k →ₗ[R] M m)
  | _, _, .nil => LinearMap.id
  | _, _, .keep D => T.whisker (arcMap c D)
  | _, _, .close D => T.whisker (arcMap c D) ∘ₗ T.cupMap c _

section Rebase

/-- The tensor powers for another basis: `g` has the new basis vectors as columns, and `h` is its inverse. -/
def rebase (g h : Fin 2 → Fin 2 → R) (gh : ∀ a b, g a 0 * h 0 b + g a 1 * h 1 b = if a = b then 1 else 0)
    (hg : ∀ a b, h a 0 * g 0 b + h a 1 * g 1 b = if a = b then 1 else 0) : TensorTower R M where
  i₀ m := g 0 0 • T.i₀ m + g 1 0 • T.i₁ m
  i₁ m := g 0 1 • T.i₀ m + g 1 1 • T.i₁ m
  p₀ m := h 0 0 • T.p₀ m + h 0 1 • T.p₁ m
  p₁ m := h 1 0 • T.p₀ m + h 1 1 • T.p₁ m
  p₀_i₀ m x := by
    have := hg 0 0; simp only [if_true] at this
    simp [smul_smul, ← add_smul, this]
  p₀_i₁ m x := by
    have := hg 0 1; simp at this
    simp [smul_smul, ← add_smul, this]
  p₁_i₀ m x := by
    have := hg 1 0; simp at this
    simp [smul_smul, ← add_smul, this]
  p₁_i₁ m x := by
    have := hg 1 1; simp only [if_true] at this
    simp [smul_smul, ← add_smul, this]
  sum_eq m v := by
    have h00 := gh 0 0; have h01 := gh 0 1; have h10 := gh 1 0; have h11 := gh 1 1
    simp at h00 h01 h10 h11
    conv_rhs => rw [← T.sum_eq m v]
    simp only [LinearMap.add_apply, LinearMap.smul_apply, map_add, map_smul]
    linear_combination (norm := module) h00 • T.i₀ m (T.p₀ m v) + h01 • T.i₀ m (T.p₁ m v) + h10 • T.i₁ m (T.p₀ m v) +
      h11 • T.i₁ m (T.p₁ m v)
  u := T.u
  exists_smul := T.exists_smul
  smul_u := T.smul_u

variable {g h : Fin 2 → Fin 2 → R} {gh : ∀ a b, g a 0 * h 0 b + g a 1 * h 1 b = if a = b then 1 else 0}
  {hg : ∀ a b, h a 0 * g 0 b + h a 1 * g 1 b = if a = b then 1 else 0}

theorem rebase_whisker {a b : ℕ} (f : M a →ₗ[R] M b) : (T.rebase g h gh hg).whisker f = T.whisker f := by
  have h00 := gh 0 0; have h01 := gh 0 1; have h10 := gh 1 0; have h11 := gh 1 1
  simp at h00 h01 h10 h11
  refine LinearMap.ext fun v => ?_
  simp only [whisker_apply, rebase, LinearMap.add_apply, LinearMap.smul_apply, map_add, map_smul]
  linear_combination (norm := module) h00 • T.i₀ b (f (T.p₀ a v)) + h01 • T.i₀ b (f (T.p₁ a v)) +
    h10 • T.i₁ b (f (T.p₀ a v)) + h11 • T.i₁ b (f (T.p₁ a v))

/-- The matrix of the coform in the new basis. -/
def coformConj (h : Fin 2 → Fin 2 → R) (c : Fin 2 × Fin 2 → R) : Fin 2 × Fin 2 → R := fun x =>
  h x.1 0 * h x.2 0 * c (0, 0) + h x.1 0 * h x.2 1 * c (0, 1) + h x.1 1 * h x.2 0 * c (1, 0) + h x.1 1 * h x.2 1 * c (1, 1)

theorem coformConj_conj (gh : ∀ a b, g a 0 * h 0 b + g a 1 * h 1 b = if a = b then 1 else 0) (c : Fin 2 × Fin 2 → R) :
    coformConj g (coformConj h c) = c := by
  have h00 := gh 0 0; have h01 := gh 0 1; have h10 := gh 1 0; have h11 := gh 1 1
  simp at h00 h01 h10 h11
  have key : ∀ x y, coformConj g (coformConj h c) (x, y) =
      (g x 0 * h 0 0 + g x 1 * h 1 0) * (g y 0 * h 0 0 + g y 1 * h 1 0) * c (0, 0) +
      (g x 0 * h 0 0 + g x 1 * h 1 0) * (g y 0 * h 0 1 + g y 1 * h 1 1) * c (0, 1) +
      (g x 0 * h 0 1 + g x 1 * h 1 1) * (g y 0 * h 0 0 + g y 1 * h 1 0) * c (1, 0) +
      (g x 0 * h 0 1 + g x 1 * h 1 1) * (g y 0 * h 0 1 + g y 1 * h 1 1) * c (1, 1) := fun x y => by
    simp only [coformConj]; ring
  funext ⟨x, y⟩
  rw [key]
  fin_cases x <;> fin_cases y <;> simp [h00, h01, h10, h11]

theorem rebase_cupMap (c : Fin 2 × Fin 2 → R) (m : ℕ) : (T.rebase g h gh hg).cupMap (coformConj h c) m = T.cupMap c m := by
  have e := coformConj_conj gh c
  refine LinearMap.ext fun v => ?_
  conv_rhs => rw [← e]
  generalize coformConj h c = c'
  simp only [cupMap_apply, rebase, coformConj, LinearMap.add_apply, LinearMap.smul_apply, map_add, map_smul]
  module

theorem rebase_arcMap (c : Fin 2 × Fin 2 → R) : ∀ {m k : ℕ} (D : Arc m k),
    (T.rebase g h gh hg).arcMap (coformConj h c) D = T.arcMap c D
  | _, _, .nil => rfl
  | _, _, .keep D => by rw [arcMap, arcMap, rebase_arcMap c D, rebase_whisker]
  | _, _, .close D => by rw [arcMap, arcMap, rebase_arcMap c D, rebase_whisker, rebase_cupMap]

end Rebase

section BaseChange

variable (S : Type*) [CommRing S] [Algebra R S]

include T in
theorem eq_zero_of_one_tmul (hS : Function.Injective (algebraMap R S)) : ∀ {m : ℕ} {v : M m}, (1 : S) ⊗ₜ[R] v = 0 → v = 0
  | 0, v, h => by
    obtain ⟨r, rfl⟩ := T.exists_smul v
    let e : R ≃ₗ[R] M 0 := LinearEquiv.ofBijective (LinearMap.toSpanSingleton R _ T.u)
      ⟨(injective_iff_map_eq_zero _).2 T.smul_u, fun v => let ⟨r, h⟩ := T.exists_smul v; ⟨r, h.symm⟩⟩
    have h1 := congrArg (TensorProduct.rid R S ∘ LinearMap.lTensor S e.symm.toLinearMap) h
    have h2 : e.symm (r • T.u) = r := e.symm_apply_apply r
    simp only [Function.comp, LinearMap.lTensor_tmul, LinearEquiv.coe_coe, h2, TensorProduct.rid_tmul, map_zero,
      Algebra.smul_def, mul_one] at h1
    rw [(map_eq_zero_iff _ hS).1 h1, zero_smul]
  | m + 1, v, h => by
    refine T.ext_iff'.2 ⟨?_, ?_⟩ <;> rw [map_zero] <;> refine eq_zero_of_one_tmul hS ?_
    · simpa using congrArg ((T.p₀ m).lTensor S) h
    · simpa using congrArg ((T.p₁ m).lTensor S) h

/-- The tensor powers over another ring `S`. -/
noncomputable def baseChange : TensorTower S (fun m => S ⊗[R] M m) where
  i₀ m := (T.i₀ m).baseChange S
  i₁ m := (T.i₁ m).baseChange S
  p₀ m := (T.p₀ m).baseChange S
  p₁ m := (T.p₁ m).baseChange S
  p₀_i₀ m x := by induction x with
    | zero => simp
    | add x y hx hy => rw [map_add, map_add, hx, hy]
    | tmul s x => simp
  p₀_i₁ m x := by induction x with
    | zero => simp
    | add x y hx hy => rw [map_add, map_add, hx, hy, add_zero]
    | tmul s x => simp
  p₁_i₀ m x := by induction x with
    | zero => simp
    | add x y hx hy => rw [map_add, map_add, hx, hy, add_zero]
    | tmul s x => simp
  p₁_i₁ m x := by induction x with
    | zero => simp
    | add x y hx hy => rw [map_add, map_add, hx, hy]
    | tmul s x => simp
  sum_eq m x := by induction x with
    | zero => simp
    | add x y hx hy => conv_rhs => rw [← hx, ← hy]
                       simp only [map_add]; abel
    | tmul s x => simp [← TensorProduct.tmul_add, T.sum_eq]
  u := 1 ⊗ₜ T.u
  exists_smul x := by induction x with
    | zero => exact ⟨0, by simp⟩
    | add x y hx hy =>
      obtain ⟨r, rfl⟩ := hx
      obtain ⟨s, rfl⟩ := hy
      exact ⟨r + s, (add_smul _ _ _).symm⟩
    | tmul s x =>
      obtain ⟨r, rfl⟩ := T.exists_smul x
      exact ⟨r • s, by rw [TensorProduct.smul_tmul', TensorProduct.tmul_smul, TensorProduct.smul_tmul', smul_eq_mul, mul_one]⟩
  smul_u s h := by
    let e : R ≃ₗ[R] M 0 := LinearEquiv.ofBijective (LinearMap.toSpanSingleton R _ T.u)
      ⟨(injective_iff_map_eq_zero _).2 T.smul_u, fun v => let ⟨r, h⟩ := T.exists_smul v; ⟨r, h.symm⟩⟩
    have h2 : e.symm T.u = 1 := by
      rw [LinearEquiv.symm_apply_eq]; exact (one_smul R T.u).symm
    have h1 := congrArg (TensorProduct.rid R S ∘ LinearMap.lTensor S e.symm.toLinearMap) h
    simpa [TensorProduct.smul_tmul', h2] using h1

theorem baseChange_whisker {a b : ℕ} (f : M a →ₗ[R] M b) :
    (T.baseChange S).whisker (f.baseChange S) = (T.whisker f).baseChange S := by
  refine TensorProduct.AlgebraTensorModule.curry_injective (LinearMap.ext_ring (LinearMap.ext fun v => ?_))
  simp [whisker_apply, baseChange, TensorProduct.tmul_add]

theorem baseChange_cupMap (c : Fin 2 × Fin 2 → R) (m : ℕ) :
    (T.baseChange S).cupMap (fun x => algebraMap R S (c x)) m = (T.cupMap c m).baseChange S := by
  refine TensorProduct.AlgebraTensorModule.curry_injective (LinearMap.ext_ring (LinearMap.ext fun v => ?_))
  simp [cupMap_apply, baseChange, TensorProduct.tmul_add]

theorem baseChange_arcMap (c : Fin 2 × Fin 2 → R) : ∀ {m k : ℕ} (D : Arc m k),
    (T.baseChange S).arcMap (fun x => algebraMap R S (c x)) D = (T.arcMap c D).baseChange S
  | _, _, .nil => by rw [arcMap, arcMap, LinearMap.baseChange_id]
  | _, _, .keep D => by rw [arcMap, arcMap, baseChange_arcMap c D, baseChange_whisker]
  | _, _, .close D => by rw [arcMap, arcMap, baseChange_arcMap c D, baseChange_whisker, baseChange_cupMap, LinearMap.baseChange_comp]

end BaseChange

section Independent

/-- If the second coordinate form is isotropic for `c`, the vectors of the diagrams are independent. -/
theorem eq_zero_of_isotropic {c : Fin 2 × Fin 2 → R} (h1 : c (1, 1) = 0) (h0 : IsUnit (c (0, 1))) : ∀ {m k : ℕ}
    (t : Arc m k → R), ∑ D, t D • T.arcMap c D (T.top k) = 0 → ∀ D, t D = 0
  | 0, 0, t, h, .nil => by
    rw [Fintype.sum_eq_single Arc.nil (fun D hD => (hD (by cases D; rfl)).elim)] at h
    exact T.smul_u _ h
  | m + 1, k, t, h, D => by
    have close1 : ∀ D : Arc m (k + 1), T.p₁ m (T.arcMap c (.close D) (T.top k)) = c (0, 1) • T.arcMap c D (T.top (k + 1)) := fun D => by
      simp [arcMap, whisker_apply, cupMap_apply, top, h1]
    have h2 : ∀ t : Arc m (k + 1) → R, ∑ D, t D • c (0, 1) • T.arcMap c D (T.top (k + 1)) = 0 → ∀ D, t D = 0 := fun t h D => by
      refine eq_zero_of_isotropic h1 h0 t ((h0.smul_eq_zero).1 ?_) D
      rw [Finset.smul_sum, ← h]
      exact Finset.sum_congr rfl fun D _ => smul_comm _ _ _
    match k with
    | 0 =>
      rw [← (Arc.equivZero m).symm.sum_comp] at h
      have h := congrArg (T.p₁ m) h
      simp only [map_sum, map_smul, map_zero] at h
      match D with
      | .close D => exact h2 (fun D => t (.close D)) ((Finset.sum_congr rfl fun D _ => by rw [← close1]; rfl).trans h) D
    | k + 1 =>
      have keep0 : ∀ D : Arc m k, T.p₀ m (T.arcMap c (.keep D) (T.top (k + 1))) = T.arcMap c D (T.top k) := fun D => by
        simp [arcMap, whisker_apply, top]
      have keep1 : ∀ D : Arc m k, T.p₁ m (T.arcMap c (.keep D) (T.top (k + 1))) = 0 := fun D => by
        simp [arcMap, whisker_apply, top]
      rw [← (Arc.equivSucc m k).symm.sum_comp, Fintype.sum_sum_type] at h
      have e0 : ∀ D, (Arc.equivSucc m k).symm (.inl D) = .keep D := fun _ => rfl
      have e1 : ∀ D, (Arc.equivSucc m k).symm (.inr D) = .close D := fun _ => rfl
      simp only [e0, e1] at h
      have h3 := congrArg (T.p₁ m) h
      simp only [map_sum, map_smul, map_zero, map_add, keep1, close1, smul_zero, Finset.sum_const_zero, zero_add] at h3
      have h4 := h2 (fun D => t (.close D)) h3
      match D with
      | .close D => exact h4 D
      | .keep D =>
        simp only [h4, zero_smul, Finset.sum_const_zero, add_zero] at h
        have h5 := congrArg (T.p₀ m) h
        simp only [map_sum, map_smul, map_zero, keep0] at h5
        exact eq_zero_of_isotropic h1 h0 (fun D => t (.keep D)) h5 D

/-- Over an algebraically closed field, every invertible `c` has a nonzero isotropic linear form. -/
theorem eq_zero_of_isAlgClosed {K : Type*} [Field K] [IsAlgClosed K] {M : ℕ → Type*} [∀ m, AddCommGroup (M m)]
    [∀ m, Module K (M m)] (T : TensorTower K M) {c : Fin 2 × Fin 2 → K} (hc : c (0, 0) * c (1, 1) - c (0, 1) * c (1, 0) ≠ 0)
    {m : ℕ} (t : Arc m 0 → K) (h : ∑ D, t D • T.arcMap c D T.u = 0) (D : Arc m 0) : t D = 0 := by
  -- a zero `(x, y)` of the quadratic form of `c`
  obtain ⟨x, y, hxy, h0⟩ : ∃ x y : K, (x ≠ 0 ∨ y ≠ 0) ∧
      x * x * c (0, 0) + x * y * c (0, 1) + y * x * c (1, 0) + y * y * c (1, 1) = 0 := by
    by_cases h2 : c (1, 1) = 0
    · exact ⟨0, 1, .inr one_ne_zero, by simp [h2]⟩
    · obtain ⟨y, hy⟩ := IsAlgClosed.exists_root (Polynomial.C (c (1, 1)) * Polynomial.X ^ 2 +
        Polynomial.C (c (0, 1) + c (1, 0)) * Polynomial.X + Polynomial.C (c (0, 0))) (by
          rw [Polynomial.degree_quadratic h2]; decide)
      refine ⟨1, y, .inl one_ne_zero, ?_⟩
      simp [Polynomial.IsRoot] at hy
      linear_combination hy
  obtain ⟨z, w, hd⟩ : ∃ z w : K, z * y - w * x = 1 := by
    rcases hxy with hx | hy
    · exact ⟨0, -x⁻¹, by field_simp; ring⟩
    · exact ⟨y⁻¹, 0, by field_simp; ring⟩
  let h' : Fin 2 → Fin 2 → K := ![![z, w], ![x, y]]
  let g : Fin 2 → Fin 2 → K := ![![y, -w], ![-x, z]]
  have gh : ∀ a b, g a 0 * h' 0 b + g a 1 * h' 1 b = if a = b then 1 else 0 := fun a b => by
    fin_cases a <;> fin_cases b <;> simp [g, h'] <;> first | linear_combination hd | ring
  have hg : ∀ a b, h' a 0 * g 0 b + h' a 1 * g 1 b = if a = b then 1 else 0 := fun a b => by
    fin_cases a <;> fin_cases b <;> simp [g, h'] <;> first | linear_combination hd | ring
  have c1 : coformConj h' c (1, 1) = 0 := by simpa [coformConj, h'] using h0
  have cd : coformConj h' c (0, 0) * coformConj h' c (1, 1) - coformConj h' c (0, 1) * coformConj h' c (1, 0) =
      (z * y - w * x) ^ 2 * (c (0, 0) * c (1, 1) - c (0, 1) * c (1, 0)) := by
    simp [coformConj, h']; ring
  have c0 : IsUnit (coformConj h' c (0, 1)) := by
    refine isUnit_iff_ne_zero.2 fun h => hc ?_
    rw [c1, h, hd] at cd
    linear_combination -cd
  refine (T.rebase g h' gh hg).eq_zero_of_isotropic c1 c0 t ?_ D
  simpa only [rebase_arcMap] using h

theorem eq_zero_of_field {K : Type*} [Field K] {M : ℕ → Type*} [∀ m, AddCommGroup (M m)]
    [∀ m, Module K (M m)] (T : TensorTower K M) {c : Fin 2 × Fin 2 → K} (hc : c (0, 0) * c (1, 1) - c (0, 1) * c (1, 0) ≠ 0)
    {m : ℕ} (t : Arc m 0 → K) (h : ∑ D, t D • T.arcMap c D T.u = 0) (D : Arc m 0) : t D = 0 := by
  have hi := (algebraMap K (AlgebraicClosure K)).injective
  refine hi ((eq_zero_of_isAlgClosed (T.baseChange (AlgebraicClosure K)) (c := fun x => algebraMap K _ (c x)) ?_
    (fun D => algebraMap K _ (t D)) ?_ D).trans (map_zero _).symm)
  · rw [← map_mul, ← map_mul, ← map_sub]; exact (map_ne_zero_iff _ hi).2 hc
  · have h1 := congrArg (fun v => (1 : AlgebraicClosure K) ⊗ₜ[K] v) h
    simp only [TensorProduct.tmul_sum, TensorProduct.tmul_zero] at h1
    rw [← h1]
    refine Finset.sum_congr rfl fun D _ => ?_
    rw [baseChange_arcMap]
    simp [baseChange]

include T in
theorem free_finite : ∀ m, Module.Free R (M m) ∧ Module.Finite R (M m)
  | 0 => by
    let e : R ≃ₗ[R] M 0 := LinearEquiv.ofBijective (LinearMap.toSpanSingleton R _ T.u)
      ⟨(injective_iff_map_eq_zero _).2 T.smul_u, fun v => let ⟨r, h⟩ := T.exists_smul v; ⟨r, h.symm⟩⟩
    exact ⟨.of_equiv e, .equiv e⟩
  | m + 1 => by
    obtain ⟨_, _⟩ := free_finite m
    let e : (M m × M m) ≃ₗ[R] M (m + 1) :=
      { (T.i₀ m).coprod (T.i₁ m) with
        invFun := fun v => (T.p₀ m v, T.p₁ m v)
        left_inv := fun v => by simp
        right_inv := fun v => by simp [T.sum_eq] }
    exact ⟨.of_equiv e, .equiv e⟩

theorem exists_dual_of_linearIndependent {K V ι : Type*} [Field K] [AddCommGroup V] [Module K V] [Fintype ι] [DecidableEq ι]
    {v : ι → V} (h : LinearIndependent K v) : ∃ χ : ι → (V →ₗ[K] K), ∀ i j, χ i (v j) = if i = j then 1 else 0 := by
  obtain ⟨g, hg⟩ := (Fintype.linearCombination K v).exists_leftInverse_of_injective (LinearMap.ker_eq_bot.2 fun x y hxy => by
    rw [linearIndependent_iff_injective_fintypeLinearCombination] at h; exact h hxy)
  refine ⟨fun i => LinearMap.proj i ∘ₗ g, fun i j => ?_⟩
  have h1 := LinearMap.congr_fun hg (Pi.single j 1)
  rw [LinearMap.comp_apply, Fintype.linearCombination_apply_single, one_smul] at h1
  rw [LinearMap.comp_apply, h1, LinearMap.id_apply, LinearMap.proj_apply, Pi.single_apply]

/-- **The vectors of the noncrossing diagrams are part of a dual pair.** For every commutative ring and every invertible matrix
`c` of a coform there are linear forms that are dual to the vectors of the diagrams without passing strands. -/
theorem exists_dual {c : Fin 2 × Fin 2 → R} (hc : IsUnit (c (0, 0) * c (1, 1) - c (0, 1) * c (1, 0))) (m : ℕ) :
    ∃ ψ : Arc m 0 → (M m →ₗ[R] R), ∀ D D', ψ D (T.arcMap c D' T.u) = if D = D' then 1 else 0 := by
  let v : Arc m 0 → M m := fun D => T.arcMap c D T.u
  -- the scalars `r` with `r` times a dual family
  let I : Ideal R :=
    { carrier := {r | ∃ ψ : Arc m 0 → (M m →ₗ[R] R), ∀ D D', ψ D (v D') = if D = D' then r else 0}
      add_mem' := fun {r s} ⟨ψ, h⟩ ⟨χ, h'⟩ => ⟨fun D => ψ D + χ D, fun D D' => by
        rw [LinearMap.add_apply, h, h']; split_ifs <;> simp⟩
      zero_mem' := ⟨fun _ => 0, fun D D' => by simp⟩
      smul_mem' := fun r s ⟨ψ, h⟩ => ⟨fun D => r • ψ D, fun D D' => by
        rw [LinearMap.smul_apply, h]; split_ifs <;> simp⟩ }
  suffices h : I = ⊤ from (Ideal.eq_top_iff_one I).1 h
  by_contra hI
  obtain ⟨p, hp, hIp⟩ := Ideal.exists_le_maximal I hI
  letI : Field (R ⧸ p) := Ideal.Quotient.field p
  obtain ⟨_, _⟩ := T.free_finite m
  have li : LinearIndependent (R ⧸ p) fun D => (1 : R ⧸ p) ⊗ₜ[R] v D := by
    rw [Fintype.linearIndependent_iff]
    intro t h D
    refine eq_zero_of_field (T.baseChange (R ⧸ p)) (c := fun x => algebraMap R _ (c x)) ?_ t ?_ D
    · rw [← map_mul, ← map_mul, ← map_sub]; exact (hc.map (algebraMap R (R ⧸ p))).ne_zero
    · rw [← h]
      refine Finset.sum_congr rfl fun D _ => ?_
      rw [baseChange_arcMap]
      rfl
  -- a dual family over the residue field, and its lift
  obtain ⟨χ, hχ⟩ : ∃ χ : Arc m 0 → ((R ⧸ p) ⊗[R] M m →ₗ[R ⧸ p] (R ⧸ p)), ∀ D D', χ D (1 ⊗ₜ[R] v D') = if D = D' then 1 else 0 :=
    exists_dual_of_linearIndependent li
  have lift : ∀ D, ∃ ψ : M m →ₗ[R] R, ∀ x, Ideal.Quotient.mk p (ψ x) = χ D (1 ⊗ₜ x) := fun D => by
    obtain ⟨ψ, h⟩ := Module.projective_lifting_property (Algebra.linearMap R (R ⧸ p))
      ((χ D).restrictScalars R ∘ₗ TensorProduct.mk R (R ⧸ p) (M m) 1) Ideal.Quotient.mk_surjective
    exact ⟨ψ, fun x => LinearMap.congr_fun h x⟩
  choose ψ hψ using lift
  -- the matrix of the pairing is `1` modulo `p`, and the adjugate matrix gives a dual family for its determinant
  let A : Matrix (Arc m 0) (Arc m 0) R := .of fun D D' => ψ D (v D')
  have hA : (Ideal.Quotient.mk p).mapMatrix A = 1 := by
    ext D D'
    exact (hψ D (v D')).trans ((hχ D D').trans (Matrix.one_apply).symm)
  have h1 : A.det ∈ I := by
    refine ⟨fun D => ∑ E, A.adjugate D E • ψ E, fun D D' => ?_⟩
    have := congrFun (congrFun A.adjugate_mul D) D'
    rw [Matrix.mul_apply, Matrix.smul_apply, Matrix.one_apply] at this
    simpa [A] using this
  have h2 : Ideal.Quotient.mk p A.det = 1 := by rw [RingHom.map_det, hA, Matrix.det_one]
  exact one_ne_zero (h2.symm.trans (Ideal.Quotient.eq_zero_iff_mem.2 (hIp h1)))

end Independent

end TensorTower

end MathlibExt.QuantumSL2
