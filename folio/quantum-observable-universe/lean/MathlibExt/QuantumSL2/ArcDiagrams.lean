import MathlibExt.QuantumSL2.TensorTower
import Mathlib.Combinatorics.Enumerative.Catalan
import Mathlib.RingTheory.AdjoinRoot
import Mathlib.RingTheory.Finiteness.Nakayama
import Mathlib.RingTheory.Finiteness.Prod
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
* `exists_dual_of_isotropic`, `exists_dual_of_isUnit`: dual forms if a diagonal entry of `c` is zero or a unit.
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

instance : Unique (Arc 0 0) := ⟨⟨.nil⟩, fun | .nil => rfl⟩

instance (k : ℕ) : IsEmpty (Arc 0 (k + 1)) := ⟨fun D => nomatch D⟩

/-- There are finitely many noncrossing diagrams. -/
def fintype : ∀ m k, Fintype (Arc m k)
  | 0, 0 => Unique.fintype
  | 0, _ + 1 => Fintype.ofIsEmpty
  | m + 1, 0 => letI := fintype m 1; .ofEquiv _ (equivZero m).symm
  | m + 1, k + 1 => letI := fintype m k; letI := fintype m (k + 2); .ofEquiv _ (equivSucc m k).symm

instance (m k : ℕ) : Fintype (Arc m k) := fintype m k

/-- Two noncrossing diagrams can be compared. -/
def decidableEq : ∀ m k, DecidableEq (Arc m k)
  | 0, 0 => inferInstance
  | 0, _ + 1 => fun D => nomatch D
  | m + 1, 0 => letI := decidableEq m 1; (equivZero m).decidableEq
  | m + 1, k + 1 => letI := decidableEq m k; letI := decidableEq m (k + 2); (equivSucc m k).decidableEq

instance (m k : ℕ) : DecidableEq (Arc m k) := decidableEq m k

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

/-- **Dual forms, if the second coordinate form is isotropic for `c`.** The recursion for the diagrams gives linear forms on `M m`
that are dual to the vectors of the diagrams. -/
theorem exists_dual_of_isotropic {c : Fin 2 × Fin 2 → R} (h1 : c (1, 1) = 0) (h0 : IsUnit (c (0, 1))) : ∀ m k : ℕ,
    ∃ ψ : Arc m k → (M m →ₗ[R] R), ∀ D D', ψ D (T.arcMap c D' (T.top k)) = if D = D' then 1 else 0
  | 0, 0 => by
    let e : R ≃ₗ[R] M 0 := LinearEquiv.ofBijective (LinearMap.toSpanSingleton R _ T.u)
      ⟨(injective_iff_map_eq_zero _).2 T.smul_u, fun v => let ⟨r, h⟩ := T.exists_smul v; ⟨r, h.symm⟩⟩
    have h2 : e.symm T.u = 1 := by rw [LinearEquiv.symm_apply_eq]; exact (one_smul R T.u).symm
    exact ⟨fun _ => e.symm.toLinearMap, fun | .nil, .nil => h2⟩
  | 0, k + 1 => ⟨fun _ => 0, fun D => nomatch D⟩
  | m + 1, k => by
    obtain ⟨r, hr⟩ := h0.exists_left_inv
    obtain ⟨χ, hχ⟩ := exists_dual_of_isotropic h1 h0 m (k + 1)
    have close1 : ∀ D : Arc m (k + 1), T.p₁ m (T.arcMap c (.close D) (T.top k)) = c (0, 1) • T.arcMap c D (T.top (k + 1)) := fun D => by
      simp [arcMap, whisker_apply, cupMap_apply, top, h1]
    have hc : ∀ D D' : Arc m (k + 1), (r • χ D ∘ₗ T.p₁ m) (T.arcMap c (.close D') (T.top k)) = if D = D' then 1 else 0 :=
      fun D D' => by
        rw [LinearMap.smul_apply, LinearMap.comp_apply, close1, map_smul, hχ, smul_smul, hr, one_smul]
    match k with
    | 0 => exact ⟨fun | .close D => r • χ D ∘ₗ T.p₁ m, fun | .close D, .close D' => by simp [hc]⟩
    | k + 1 =>
      obtain ⟨φ, hφ⟩ := exists_dual_of_isotropic h1 h0 m k
      have keep0 : ∀ D : Arc m k, T.p₀ m (T.arcMap c (.keep D) (T.top (k + 1))) = T.arcMap c D (T.top k) := fun D => by
        simp [arcMap, whisker_apply, top]
      have keep1 : ∀ D : Arc m k, T.p₁ m (T.arcMap c (.keep D) (T.top (k + 1))) = 0 := fun D => by
        simp [arcMap, whisker_apply, top]
      -- correct the form for `keep D` so that it vanishes on the diagrams `close E`
      let ω : Arc m k → (M (m + 1) →ₗ[R] R) := fun D => φ D ∘ₗ T.p₀ m -
        ∑ E, φ D (T.p₀ m (T.arcMap c (.close E) (T.top (k + 1)))) • (r • χ E ∘ₗ T.p₁ m)
      have hω : ∀ D (D' : Arc m (k + 2)), ω D (T.arcMap c (.close D') (T.top (k + 1))) = 0 := fun D D' => by
        rw [LinearMap.sub_apply, LinearMap.sum_apply, sub_eq_zero, LinearMap.comp_apply]
        rw [Finset.sum_eq_single D' (fun E _ hE => by rw [LinearMap.smul_apply, hc, if_neg hE, smul_zero])
          fun h => (h (Finset.mem_univ _)).elim, LinearMap.smul_apply, hc, if_pos rfl, smul_eq_mul, mul_one]
      have hω' : ∀ D D' : Arc m k, ω D (T.arcMap c (.keep D') (T.top (k + 1))) = if D = D' then 1 else 0 := fun D D' => by
        simp [ω, keep0, keep1, hφ]
      refine ⟨fun
        | .close D => r • χ D ∘ₗ T.p₁ m
        | .keep D => ω D, fun
        | .close D, .close D' => by simp [hc]
        | .close D, .keep D' => by simp [keep1]
        | .keep D, .keep D' => by simp [hω']
        | .keep D, .close D' => by simp [hω]⟩

/-- Dual forms can be found in another basis. -/
theorem exists_dual_of_rebase {c : Fin 2 × Fin 2 → R} (hc : IsUnit (c (0, 0) * c (1, 1) - c (0, 1) * c (1, 0))) {x y z w : R}
    (hd : z * y - w * x = 1) (h0 : x * x * c (0, 0) + x * y * c (0, 1) + y * x * c (1, 0) + y * y * c (1, 1) = 0) (m : ℕ) :
    ∃ ψ : Arc m 0 → (M m →ₗ[R] R), ∀ D D', ψ D (T.arcMap c D' T.u) = if D = D' then 1 else 0 := by
  let h' : Fin 2 → Fin 2 → R := ![![z, w], ![x, y]]
  let g : Fin 2 → Fin 2 → R := ![![y, -w], ![-x, z]]
  have gh : ∀ a b, g a 0 * h' 0 b + g a 1 * h' 1 b = if a = b then 1 else 0 := fun a b => by
    fin_cases a <;> fin_cases b <;> simp [g, h'] <;> first | linear_combination hd | ring
  have hg : ∀ a b, h' a 0 * g 0 b + h' a 1 * g 1 b = if a = b then 1 else 0 := fun a b => by
    fin_cases a <;> fin_cases b <;> simp [g, h'] <;> first | linear_combination hd | ring
  have c1 : coformConj h' c (1, 1) = 0 := by simpa [coformConj, h'] using h0
  have cd : coformConj h' c (0, 0) * coformConj h' c (1, 1) - coformConj h' c (0, 1) * coformConj h' c (1, 0) =
      (z * y - w * x) ^ 2 * (c (0, 0) * c (1, 1) - c (0, 1) * c (1, 0)) := by
    simp [coformConj, h']; ring
  have c0 : IsUnit (coformConj h' c (0, 1)) := by
    rw [c1, hd, mul_zero, zero_sub, one_pow, one_mul] at cd
    rw [← cd, IsUnit.neg_iff] at hc
    exact isUnit_of_mul_isUnit_left hc
  obtain ⟨ψ, hψ⟩ := (T.rebase g h' gh hg).exists_dual_of_isotropic c1 c0 m 0
  exact ⟨ψ, fun D D' => by simpa only [rebase_arcMap] using hψ D D'⟩

/-- **Dual forms, if `c (1, 1)` is a unit.** After a root of a monic quadratic polynomial is adjoined there is an isotropic form.
The new ring is free over `R`, with `1` in a basis, so the dual forms can be projected back to `R`. -/
theorem exists_dual_of_isUnit {c : Fin 2 × Fin 2 → R} (hc : IsUnit (c (0, 0) * c (1, 1) - c (0, 1) * c (1, 0)))
    (h1 : IsUnit (c (1, 1))) (m : ℕ) :
    ∃ ψ : Arc m 0 → (M m →ₗ[R] R), ∀ D D', ψ D (T.arcMap c D' T.u) = if D = D' then 1 else 0 := by
  open Polynomial in
  nontriviality R
  obtain ⟨r, hr⟩ := h1.exists_left_inv
  let f : R[X] := X ^ 2 + (C (r * (c (0, 1) + c (1, 0))) * X + C (r * c (0, 0)))
  have hl : (C (r * (c (0, 1) + c (1, 0))) * X + C (r * c (0, 0))).degree < 2 := degree_linear_lt
  have hf : f.Monic := monic_X_pow_add hl
  have hn : f.natDegree = 2 := natDegree_eq_of_degree_eq_some (by
    rw [show f = X ^ 2 + _ from rfl, degree_add_eq_left_of_degree_lt (by rwa [degree_X_pow]), degree_X_pow])
  let A := AdjoinRoot f
  let t : A := AdjoinRoot.root f
  have ht : t ^ 2 + (algebraMap R A (r * (c (0, 1) + c (1, 0))) * t + algebraMap R A (r * c (0, 0))) = 0 := by
    have := AdjoinRoot.eval₂_root f
    simpa [f] using this
  let ρ : A →ₗ[R] R := (AdjoinRoot.powerBasis' hf).basis.coord ⟨0, by rw [AdjoinRoot.powerBasis'_dim, hn]; omega⟩
  have hρ : ρ 1 = 1 := by
    have e : (AdjoinRoot.powerBasis' hf).basis ⟨0, by rw [AdjoinRoot.powerBasis'_dim, hn]; omega⟩ = 1 := by
      rw [PowerBasis.basis_eq_pow, pow_zero]
    simp only [ρ]
    rw [← e, Module.Basis.coord_apply, Module.Basis.repr_self, Finsupp.single_eq_same]
  have hr' : algebraMap R A r * algebraMap R A (c (1, 1)) = 1 := by rw [← map_mul, hr, map_one]
  obtain ⟨ψ, hψ⟩ := (T.baseChange A).exists_dual_of_rebase (c := fun x => algebraMap R A (c x)) (x := 1) (y := t) (z := 0) (w := -1)
    (by rw [← map_mul, ← map_mul, ← map_sub]; exact hc.map _) (by ring) (by
      simp only [map_mul, map_add] at ht
      linear_combination algebraMap R A (c (1, 1)) * ht - (algebraMap R A (c (0, 0)) + t * algebraMap R A (c (0, 1)) +
        t * algebraMap R A (c (1, 0))) * hr') m
  refine ⟨fun D => ρ ∘ₗ (ψ D).restrictScalars R ∘ₗ TensorProduct.mk R A (M m) 1, fun D D' => ?_⟩
  have := hψ D D'
  rw [baseChange_arcMap] at this
  change ρ (ψ D (1 ⊗ₜ T.arcMap c D' T.u)) = _
  rw [show ψ D (1 ⊗ₜ T.arcMap c D' T.u) = if D = D' then 1 else 0 from this]
  split_ifs
  · exact hρ
  · exact map_zero _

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

/-- **The vectors of the noncrossing diagrams are part of a dual pair.** For every commutative ring and every invertible matrix
`c` of a coform there are linear forms that are dual to the vectors of the diagrams without passing strands. -/
theorem exists_dual {c : Fin 2 × Fin 2 → R} (hc : IsUnit (c (0, 0) * c (1, 1) - c (0, 1) * c (1, 0))) (m : ℕ) :
    ∃ ψ : Arc m 0 → (M m →ₗ[R] R), ∀ D D', ψ D (T.arcMap c D' T.u) = if D = D' then 1 else 0 := by
  let v : Arc m 0 → M m := fun D => T.arcMap c D T.u
  -- the values of a linear form at the vectors of the diagrams
  let Φ : (M m →ₗ[R] R) →ₗ[R] (Arc m 0 → R) := LinearMap.pi fun D => LinearMap.applyₗ (v D)
  suffices h : ⊤ ≤ LinearMap.range Φ by
    choose ψ hψ using fun D : Arc m 0 => h (Submodule.mem_top (x := Pi.single D 1))
    exact ⟨ψ, fun D D' => (congrFun (hψ D) D').trans (by rw [Pi.single_apply]; simp only [eq_comm])⟩
  -- the scalars that multiply everything into the range
  let I : Ideal R :=
    { carrier := {r | ∀ w, r • w ∈ LinearMap.range Φ}
      add_mem' := fun h h' w => by rw [add_smul]; exact add_mem (h w) (h' w)
      zero_mem' := fun w => by rw [zero_smul]; exact zero_mem _
      smul_mem' := fun r s h w => by rw [smul_assoc]; exact Submodule.smul_mem _ r (h w) }
  have hI : ∀ {r : R}, r ∈ I ↔ ∀ w, r • w ∈ LinearMap.range Φ := Iff.rfl
  suffices h : I = ⊤ from fun w _ => by simpa using hI.1 ((Ideal.eq_top_iff_one I).1 h) w
  by_contra hne
  obtain ⟨p, hp, hIp⟩ := Ideal.exists_le_maximal I hne
  obtain ⟨_, _⟩ := T.free_finite m
  -- dual forms over the quotient by the maximal ideal
  obtain ⟨χ, hχ⟩ : ∃ χ : Arc m 0 → ((R ⧸ p) ⊗[R] M m →ₗ[R ⧸ p] (R ⧸ p)), ∀ D D', χ D (1 ⊗ₜ[R] v D') = if D = D' then 1 else 0 := by
    have hc' : IsUnit (algebraMap R (R ⧸ p) (c (0, 0)) * algebraMap R (R ⧸ p) (c (1, 1)) -
        algebraMap R (R ⧸ p) (c (0, 1)) * algebraMap R (R ⧸ p) (c (1, 0))) := by
      rw [← map_mul, ← map_mul, ← map_sub]; exact hc.map _
    have : ∃ χ : Arc m 0 → ((R ⧸ p) ⊗[R] M m →ₗ[R ⧸ p] (R ⧸ p)), ∀ D D',
        χ D ((T.baseChange (R ⧸ p)).arcMap (fun x => algebraMap R (R ⧸ p) (c x)) D' (T.baseChange (R ⧸ p)).u) =
          if D = D' then 1 else 0 := by
      by_cases h1 : algebraMap R (R ⧸ p) (c (1, 1)) = 0
      · exact exists_dual_of_rebase (T.baseChange (R ⧸ p)) (c := fun x => algebraMap R (R ⧸ p) (c x)) hc' (x := 0) (y := 1) (z := 1)
          (w := 0) (by ring) (by linear_combination h1) m
      · exact exists_dual_of_isUnit (T.baseChange (R ⧸ p)) (c := fun x => algebraMap R (R ⧸ p) (c x)) hc' (isUnit_iff_exists_inv.2 (Ideal.Quotient.exists_inv h1)) m
    obtain ⟨χ, hχ⟩ := this
    refine ⟨χ, fun D D' => ?_⟩
    rw [← hχ D D', baseChange_arcMap]
    rfl
  -- they lift to forms over `R`, so the range is everything modulo `p`
  have hsup : (⊤ : Submodule R (Arc m 0 → R)) ≤ LinearMap.range Φ ⊔ p • ⊤ := by
    intro w _
    have lift : ∀ D, ∃ ψ : M m →ₗ[R] R, ∀ x, Ideal.Quotient.mk p (ψ x) = χ D (1 ⊗ₜ x) := fun D => by
      obtain ⟨ψ, h⟩ := Module.projective_lifting_property (Algebra.linearMap R (R ⧸ p))
        ((χ D).restrictScalars R ∘ₗ TensorProduct.mk R (R ⧸ p) (M m) 1) Ideal.Quotient.mk_surjective
      exact ⟨ψ, fun x => LinearMap.congr_fun h x⟩
    choose ψ hψ using lift
    rw [← sub_add_cancel w (Φ (∑ D, w D • ψ D)), add_comm]
    refine Submodule.add_mem_sup ⟨_, rfl⟩ ?_
    rw [pi_eq_sum_univ' (w - Φ (∑ D, w D • ψ D))]
    refine Submodule.sum_mem _ fun D' _ => Submodule.smul_mem_smul ?_ Submodule.mem_top
    rw [← Ideal.Quotient.eq_zero_iff_mem]
    have : (Φ (∑ D, w D • ψ D)) D' = ∑ D, w D * ψ D (v D') := by
      simp [Φ]
    rw [Pi.sub_apply, this, map_sub, map_sum]
    simp [hψ, hχ]
  -- by Nakayama's lemma some `r` in `1 + p` multiplies everything into the range
  obtain ⟨r, h1, hr⟩ := Submodule.exists_sub_one_mem_and_smul_eq_zero_of_fg_of_le_smul p
    (⊤ : Submodule R ((Arc m 0 → R) ⧸ LinearMap.range Φ)) Module.Finite.fg_top (by
      intro x _
      obtain ⟨w, rfl⟩ := Submodule.mkQ_surjective _ x
      obtain ⟨y, hy, z, hz, rfl⟩ := Submodule.mem_sup.1 (hsup (Submodule.mem_top (x := w)))
      rw [map_add, show (LinearMap.range Φ).mkQ y = 0 from (Submodule.Quotient.mk_eq_zero _).2 hy, zero_add]
      have := Submodule.mem_map_of_mem (f := (LinearMap.range Φ).mkQ) hz
      rw [Submodule.map_smul''] at this
      exact smul_mono_right p (le_top (a := (⊤ : Submodule R _).map (LinearMap.range Φ).mkQ)) this)
  refine hp.ne_top ((Ideal.eq_top_iff_one p).2 ?_)
  have hrI : r ∈ I := hI.2 fun w => (Submodule.Quotient.mk_eq_zero _).1 (hr (Submodule.Quotient.mk w) Submodule.mem_top)
  simpa using sub_mem (hIp hrI) h1

end Independent

end TensorTower

end MathlibExt.QuantumSL2
