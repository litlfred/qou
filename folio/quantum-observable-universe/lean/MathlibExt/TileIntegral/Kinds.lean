import MathlibExt.TileIntegral.Exchange
import Mathlib.Algebra.Algebra.Subalgebra.Lattice
import Mathlib.LinearAlgebra.Basis.Defs
import Mathlib.RingTheory.TensorProduct.Basic
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Data.Fintype.BigOperators

/-!
# Several kinds of quanta in one crossing

In `MathlibExt.TileIntegral.Exchange` the quanta that pass in a crossing are of one kind. Here there are `m` kinds, in an order.

* **The setting** (`Kinds`). The quanta `x a` that leave the one strand generate an algebra whose ordered monomials `x₀^n₀ x₁^n₁ ⋯` are a
  basis, and so do the quanta `f a` that reach the other. If the first strand is two strands side by side, `D a` is the part in
  which one quantum of kind `a` leaves the second of them. It is a twisted derivation on the quanta of the kinds up to `a`, it takes
  `x a` to `1`, and it kills `x b` for `b < a`: **an earlier kind does not release a later one**. A later kind may release an earlier one.
* **The hexagon** (`Hexagon`) for one quantum on the second strand, in coefficients. `hexagon_of_tensor` reads it off the equation
  `∑ c n D_a (x^n) ⊗ f^n = ∑ c k c_a x^k ⊗ f^k f_a`.
* `weight_eq_prod`: **the weight of a crossing is the product of the weights of its kinds**, and each of these obeys the
  step rule of one kind, `weight_step`. So each is a tile up to a power, `weight_eq_tiles`.
* `crossing_eq_prod`: the crossing is the ordered product of crossings with one kind of quantum each. `several_kinds` puts the two together.
* `reorder_of_primitive`: if no kind releases another one, then `f b * f a` is a multiple of `f a * f b`. So quanta that do not reorder up to a
  factor cannot be the only kinds: some kind is composite.
-/

set_option autoImplicit false

open Finset Module

namespace MathlibExt.TileIntegral

/-! ## Ordered products -/

section Ordered

variable {M : Type*} [Monoid M]

/-- The ordered product `y 0 * y 1 * ⋯`. -/
def oprod {m : ℕ} (y : Fin m → M) : M := (List.ofFn y).prod

theorem oprod_succ {m : ℕ} (y : Fin (m + 1) → M) : oprod y = y 0 * oprod fun i => y i.succ := by simp [oprod, List.ofFn_succ]

theorem oprod_one {m : ℕ} : oprod (fun _ : Fin m => (1 : M)) = 1 := by
  induction m with
  | zero => simp [oprod]
  | succ m ih => rw [oprod_succ, ih, one_mul]

/-- If the factors after `a` are `1`, the factor `a` is the last one. -/
theorem oprod_top {m : ℕ} (y : Fin m → M) (a : Fin m) (h : ∀ b, a < b → y b = 1) :
    oprod y = oprod (Function.update y a 1) * y a := by
  induction m with
  | zero => exact a.elim0
  | succ m ih =>
    rw [oprod_succ, oprod_succ]
    induction a using Fin.cases with
    | zero =>
      have e : (fun i : Fin m => y i.succ) = fun _ => 1 := funext fun i => h _ (Fin.succ_pos i)
      have e' : (fun i : Fin m => Function.update y 0 1 i.succ) = fun _ => 1 := funext fun i => by
        rw [Function.update_of_ne (Fin.succ_ne_zero i)]; exact h _ (Fin.succ_pos i)
      rw [e, e', oprod_one]; simp
    | succ a =>
      have e : (fun i : Fin m => Function.update y a.succ 1 i.succ) = Function.update (fun i => y i.succ) a 1 := funext fun i => by
        by_cases hi : i = a
        · subst hi; simp
        · rw [Function.update_of_ne hi, Function.update_of_ne (fun h => hi (Fin.succ_injective _ h))]
      rw [e, ih (fun i => y i.succ) a fun b hb => h _ (Fin.succ_lt_succ_iff.2 hb), Function.update_of_ne (Fin.succ_ne_zero a).symm, mul_assoc]

theorem oprod_mem {m : ℕ} {S : Type*} [SetLike S M] [SubmonoidClass S M] (s : S) (y : Fin m → M) (h : ∀ b, y b ∈ s) : oprod y ∈ s :=
  list_prod_mem fun z hz => by obtain ⟨i, rfl⟩ := (List.mem_ofFn' _ _).1 hz; exact h i

/-- An ordered product of sums is the sum of the ordered products. -/
theorem oprod_sum {H : Type*} [Semiring H] {m : ℕ} (N : ℕ) (y : Fin m → ℕ → H) :
    oprod (fun a => ∑ k ∈ range N, y a k) = ∑ n ∈ Fintype.piFinset fun _ : Fin m => range N, oprod fun a => y a (n a) := by
  induction m with
  | zero => simp [oprod]
  | succ m ih =>
    rw [oprod_succ, ih fun i => y i.succ, sum_mul_sum, ← sum_product']
    refine sum_nbij' (fun z => Fin.cons z.1 z.2) (fun n => (n 0, fun i => n i.succ)) ?_ ?_ ?_ ?_ ?_
    · rintro ⟨k, n⟩ h
      simp only [mem_product, Fintype.mem_piFinset] at h ⊢
      exact Fin.cases h.1 h.2
    · intro n h
      simp only [mem_product, Fintype.mem_piFinset] at h ⊢
      exact ⟨h 0, fun i => h _⟩
    · rintro ⟨k, n⟩ -; rfl
    · intro n _; exact Fin.cons_self_tail n
    · rintro ⟨k, n⟩ -; simp [oprod_succ]

end Ordered

/-! ## The setting -/

variable {R : Type*} [CommRing R] {A B : Type*} [Ring A] [Algebra R A] [Ring B] [Algebra R B] {m : ℕ}

/-- **Several kinds of quanta**, in an order. -/
structure Kinds (R : Type*) [CommRing R] (A B : Type*) [Ring A] [Algebra R A] [Ring B] [Algebra R B] (m : ℕ) where
  /-- a quantum that leaves the one strand -/
  x : Fin m → A
  /-- a quantum that reaches the other strand -/
  f : Fin m → B
  /-- the ordered monomials are a basis, on both sides -/
  left : Basis (Fin m → ℕ) R A
  right : Basis (Fin m → ℕ) R B
  left_eq : ∀ n, left n = oprod fun a => x a ^ n a
  right_eq : ∀ n, right n = oprod fun a => f a ^ n a
  /-- one quantum of kind `a` leaves the second of two strands -/
  D : Fin m → A →ₗ[R] A
  /-- the twist -/
  σ : Fin m → A →ₗ[R] A
  /-- the parameter of a kind -/
  p : Fin m → R
  leibniz : ∀ a, ∀ u ∈ Algebra.adjoin R (x '' Set.Iic a), ∀ v ∈ Algebra.adjoin R (x '' Set.Iic a), D a (u * v) = u * D a v + D a u * σ a v
  D_one : ∀ a, D a 1 = 0
  D_self : ∀ a, D a (x a) = 1
  /-- an earlier kind does not release a later one -/
  D_lt : ∀ a b, b < a → D a (x b) = 0
  twist : ∀ a, σ a (x a) = p a • x a

namespace Kinds

variable (K : Kinds R A B m)

/-- `n` quanta of the kind `a` and no others. -/
abbrev only (a : Fin m) (n : ℕ) : Fin m → ℕ := Pi.single a n

theorem mem_adjoin {a b : Fin m} (h : b ≤ a) : K.x b ∈ Algebra.adjoin R (K.x '' Set.Iic a) := Algebra.subset_adjoin ⟨b, h, rfl⟩

/-- `D a` counts the quanta of its own kind. -/
theorem D_pow (a : Fin m) (n : ℕ) : K.D a (K.x a ^ (n + 1)) = gauss (K.p a) n 1 • K.x a ^ n := by
  induction n with
  | zero => simp [K.D_self]
  | succ n ih =>
    rw [pow_succ, K.leibniz a _ (pow_mem (K.mem_adjoin le_rfl) _) _ (K.mem_adjoin le_rfl), ih, K.D_self, K.twist, mul_one, smul_mul_smul_comm,
      ← pow_succ, gauss, gauss_zero_right, zero_add, pow_one, add_smul, one_smul, mul_comm, add_comm]

/-- `D a` kills the monomials in earlier kinds. -/
theorem D_earlier (a : Fin m) {l : List A} (h : ∀ z ∈ l, z ∈ Algebra.adjoin R (K.x '' Set.Iic a) ∧ K.D a z = 0) :
    l.prod ∈ Algebra.adjoin R (K.x '' Set.Iic a) ∧ K.D a l.prod = 0 := by
  induction l with
  | nil => exact ⟨one_mem _, K.D_one a⟩
  | cons z l ih =>
    have hz := h z (by simp)
    have hl := ih fun w hw => h w (by simp [hw])
    rw [List.prod_cons]
    exact ⟨mul_mem hz.1 hl.1, by rw [K.leibniz a _ hz.1 _ hl.1, hz.2, hl.2, mul_zero, zero_mul, add_zero]⟩

theorem D_pow_lt {a b : Fin m} (h : b < a) (n : ℕ) : K.D a (K.x b ^ n) = 0 := by
  have := (K.D_earlier a (l := List.replicate n (K.x b)) fun z hz => by
    rw [List.eq_of_mem_replicate hz]; exact ⟨K.mem_adjoin h.le, K.D_lt a b h⟩).2
  rwa [List.prod_replicate] at this

theorem update_pow {H : Type*} [Monoid H] (y : Fin m → H) (n : Fin m → ℕ) (a : Fin m) (k : ℕ) :
    (fun b => y b ^ Function.update n a k b) = Function.update (fun b => y b ^ n b) a (y a ^ k) := by
  ext b; by_cases h : b = a
  · subst h; simp
  · simp [h]

/-- **The last kind in a monomial.** If no kind after `a` occurs, `D a` takes one quantum `a` away and counts them. -/
theorem D_monomial {a : Fin m} {n : Fin m → ℕ} (h : ∀ b, a < b → n b = 0) {k : ℕ} (hk : n a = k + 1) :
    K.D a (K.left n) = gauss (K.p a) k 1 • K.left (Function.update n a k) := by
  have top : ∀ n : Fin m → ℕ, (∀ b, a < b → n b = 0) →
      K.left n = oprod (Function.update (fun b => K.x b ^ n b) a 1) * K.x a ^ n a := fun n h => by
    rw [K.left_eq, oprod_top _ a fun b hb => by rw [h b hb, pow_zero]]
  have hu : oprod (Function.update (fun b => K.x b ^ n b) a 1) ∈ Algebra.adjoin R (K.x '' Set.Iic a) ∧
      K.D a (oprod (Function.update (fun b => K.x b ^ n b) a 1)) = 0 := K.D_earlier a (l := List.ofFn (Function.update (fun b => K.x b ^ n b) a 1)) fun z hz => by
    obtain ⟨b, rfl⟩ := (List.mem_ofFn' _ _).1 hz
    rcases lt_trichotomy b a with hb | rfl | hb
    · rw [Function.update_of_ne hb.ne]; exact ⟨pow_mem (K.mem_adjoin hb.le) _, K.D_pow_lt hb _⟩
    · rw [Function.update_self]; exact ⟨one_mem _, K.D_one _⟩
    · rw [Function.update_of_ne hb.ne', h b hb, pow_zero]; exact ⟨one_mem _, K.D_one _⟩
  rw [top n h, hk, K.leibniz a _ hu.1 _ (pow_mem (K.mem_adjoin le_rfl) _), K.D_pow, hu.2, zero_mul, add_zero,
    mul_smul_comm, top _ fun b hb => by rw [Function.update_of_ne hb.ne', h b hb], update_pow, Function.update_idem, Function.update_self]

/-- A quantum after the last kind of a monomial makes a monomial. -/
theorem right_mul {a : Fin m} {n : Fin m → ℕ} (h : ∀ b, a < b → n b = 0) {k : ℕ} (hk : n a = k + 1) :
    K.right (Function.update n a k) * K.f a = K.right n := by
  have top : ∀ n : Fin m → ℕ, (∀ b, a < b → n b = 0) →
      K.right n = oprod (Function.update (fun b => K.f b ^ n b) a 1) * K.f a ^ n a := fun n h => by
    rw [K.right_eq, oprod_top _ a fun b hb => by rw [h b hb, pow_zero]]
  rw [top _ fun b hb => by rw [Function.update_of_ne hb.ne', h b hb], update_pow, Function.update_idem, Function.update_self, top n h, hk, pow_succ,
    mul_assoc]

/-! ## The hexagon and the weights -/

/-- **The hexagon, for one quantum on the second strand**: the coefficients of `x^k ⊗ f^n`. -/
def Hexagon (c : (Fin m → ℕ) → R) : Prop :=
  ∀ a n k, c n * K.left.repr (K.D a (K.left n)) k = c k * c (only a 1) * K.right.repr (K.right k * K.f a) n

open TensorProduct in
/-- The coefficients of the equation of tensors. `S` and `T` are finite sets of monomials, for example all those of one weight. -/
theorem hexagon_of_tensor {c : (Fin m → ℕ) → R} {a : Fin m} {S T : Finset (Fin m → ℕ)}
    (h : ∑ n ∈ S, c n • (K.D a (K.left n) ⊗ₜ[R] K.right n) = ∑ k ∈ T, (c k * c (only a 1)) • (K.left k ⊗ₜ[R] (K.right k * K.f a)))
    {n k : Fin m → ℕ} (hn : n ∈ S) (hk : k ∈ T) :
    c n * K.left.repr (K.D a (K.left n)) k = c k * c (only a 1) * K.right.repr (K.right k * K.f a) n := by
  have e := congrArg ((TensorProduct.lid R R).toLinearMap ∘ₗ TensorProduct.map (K.left.coord k) (K.right.coord n)) h
  simp only [map_sum, map_smul, LinearMap.comp_apply, TensorProduct.map_tmul, LinearEquiv.coe_coe, TensorProduct.lid_tmul, Basis.coord_apply,
    Basis.repr_self, smul_eq_mul, Finsupp.single_apply, mul_ite, ite_mul, mul_one, one_mul, mul_zero, zero_mul, sum_ite_eq', ite_eq_left hn, ite_eq_left hk] at e
  exact e

variable {K} {c : (Fin m → ℕ) → R}

/-- One quantum of the last kind. -/
theorem Hexagon.step (h : K.Hexagon c) {a : Fin m} {n : Fin m → ℕ} (hn : ∀ b, a < b → n b = 0) {k : ℕ} (hk : n a = k + 1) :
    gauss (K.p a) k 1 * c n = c (Function.update n a k) * c (only a 1) := by
  have e := h a n (Function.update n a k)
  rw [K.D_monomial hn hk, K.right_mul hn hk] at e
  simpa [mul_comm] using e

/-- **Each kind obeys the step rule of one kind.** -/
theorem Hexagon.weight_step (h : K.Hexagon c) (a : Fin m) (k : ℕ) :
    gauss (K.p a) k 1 * c (only a (k + 1)) = c (only a k) * c (only a 1) := by
  have e := h.step (a := a) (n := only a (k + 1)) (k := k) (fun b hb => by simp [only, hb.ne']) (by simp [only])
  rwa [show Function.update (only a (k + 1)) a k = only a k by simp [only, Pi.single]] at e

/-- **The weight is the product of the weights of the kinds.** -/
theorem Hexagon.weight_eq_prod (h : K.Hexagon c) (h0 : c 0 = 1) (hu : ∀ a k, IsUnit (gauss (K.p a) k 1)) (n : Fin m → ℕ) :
    c n = ∏ a, c (only a (n a)) := by
  induction hN : ∑ a, n a generalizing n with
  | zero =>
    have : n = 0 := funext fun a => by simpa using (sum_eq_zero_iff.1 hN) a (mem_univ a)
    subst this; simp [only, h0]
  | succ N ih =>
    have hne : (univ.filter fun a => n a ≠ 0).Nonempty := by
      by_contra hc
      rw [not_nonempty_iff_eq_empty, filter_eq_empty_iff] at hc
      rw [sum_eq_zero fun a _ => not_not.1 (hc (mem_univ a))] at hN
      omega
    set a := (univ.filter fun a => n a ≠ 0).max' hne with ha
    have h1 : n a ≠ 0 := (mem_filter.1 (max'_mem _ hne)).2
    have h2 : ∀ b, a < b → n b = 0 := fun b hb => by
      by_contra hc
      exact absurd (le_max' _ b (mem_filter.2 ⟨mem_univ b, hc⟩)) (not_le.2 hb)
    obtain ⟨k, hk⟩ := Nat.exists_eq_succ_of_ne_zero h1
    have hs : ∑ b, Function.update n a k b = N := by
      rw [sum_update_of_mem (mem_univ a)]
      rw [← add_sum_erase _ _ (mem_univ a), ← sdiff_singleton_eq_erase, hk] at hN
      omega
    refine (hu a k).mul_left_cancel ?_
    rw [h.step h2 hk, ih _ hs, ← mul_prod_erase _ _ (mem_univ a), ← mul_prod_erase _ (fun a => c (only a (n a))) (mem_univ a), hk,
      Function.update_self, prod_congr rfl fun b hb => by rw [Function.update_of_ne (ne_of_mem_erase hb)]]
    linear_combination (-∏ b ∈ univ.erase a, c (only b (n b))) * h.weight_step a k

/-- If a kind has a tile, its counts are units. -/
theorem Hexagon.isUnit_count (_ : K.Hexagon c) {p : Fin m → Rˣ} (hp : ∀ a, K.p a = p a) {g : Fin m → ℤ → R}
    (hg : ∀ a, IsTile (p a) (g a)) (g0 : ∀ a, g a 0 = 1) (a : Fin m) (k : ℕ) : IsUnit (gauss (K.p a) k 1) := by
  have e := num_mul_tile (hg a) (g0 a) (k + 1)
  have e1 : ((p a ^ ((k : ℤ) + 1) : Rˣ) : R) = (p a : R) ^ (k + 1) := by rw [← Nat.cast_succ, zpow_natCast, Units.val_pow_eq_pow_val]
  rw [Nat.cast_add, Nat.cast_one, num_natCast_succ, e1, ← one_sub_mul_gauss_one] at e
  rw [hp]
  exact IsUnit.of_mul_eq_one ((1 - (p a : R)) * num (p a) k * g a (k + 1)) (by linear_combination e)

/-- **The weight is a product of tiles**, one for each kind, up to powers. -/
theorem Hexagon.weight_eq_tiles (h : K.Hexagon c) (h0 : c 0 = 1) {p : Fin m → Rˣ} (hp : ∀ a, K.p a = p a) {g : Fin m → ℤ → R}
    (hg : ∀ a, IsTile (p a) (g a)) (g0 : ∀ a, g a 0 = 1) (n : Fin m → ℕ) :
    c n = ∏ a, ((1 - (p a : R)) * c (only a 1)) ^ n a * g a (n a) := by
  rw [h.weight_eq_prod h0 (h.isUnit_count hp hg g0)]
  refine prod_congr rfl fun a _ => coeff_eq_tile (hg a) (g0 a) (c := fun k => c (only a k)) (by simp [only, h0]) (fun k => ?_) _
  have e := h.weight_step a k
  rw [hp] at e
  linear_combination (1 - (p a : R)) * e - c (only a (k + 1)) * one_sub_mul_gauss_one (p a : R) k

open TensorProduct in
/-- **The crossing is an ordered product of crossings with one kind of quantum each**, up to fewer than `N` quanta of each kind. -/
theorem Hexagon.crossing_eq_prod (h : K.Hexagon c) (h0 : c 0 = 1) (hu : ∀ a k, IsUnit (gauss (K.p a) k 1)) (N : ℕ) :
    ∑ n ∈ Fintype.piFinset fun _ : Fin m => range N, c n • (K.left n ⊗ₜ[R] K.right n) =
      oprod fun a => ∑ k ∈ range N, c (only a k) • (K.x a ⊗ₜ[R] K.f a) ^ k := by
  have key : ∀ (m : ℕ) (x : Fin m → A) (f : Fin m → B) (d : Fin m → R) (n : Fin m → ℕ),
      (∏ a, d a) • ((oprod fun a => x a ^ n a) ⊗ₜ[R] oprod fun a => f a ^ n a) = oprod fun a => d a • (x a ⊗ₜ[R] f a) ^ n a := by
    intro m x f d n
    induction m with
    | zero => simp [oprod, Algebra.TensorProduct.one_def]
    | succ m ih =>
      rw [oprod_succ, oprod_succ, oprod_succ (fun a => d a • _), ← ih (fun i => x i.succ) (fun i => f i.succ) (fun i => d i.succ) fun i => n i.succ,
        Fin.prod_univ_succ, smul_mul_smul_comm, Algebra.TensorProduct.tmul_pow, Algebra.TensorProduct.tmul_mul_tmul]
  rw [oprod_sum N fun a k => c (only a k) • (K.x a ⊗ₜ[R] K.f a) ^ k]
  refine sum_congr rfl fun n _ => ?_
  rw [h.weight_eq_prod h0 hu, K.left_eq, K.right_eq, key m K.x K.f (fun a => c (only a (n a))) n]

open TensorProduct in
/-- **Several kinds of quanta in one crossing.** The weight of the quanta `n` is the product over the kinds `a` of `g a ^ n a` and a tile, with
`g a = (1 - p a) c_a`, and the crossing is the ordered product of crossings with one kind each. -/
theorem Hexagon.several_kinds (h : K.Hexagon c) (h0 : c 0 = 1) {p : Fin m → Rˣ} (hp : ∀ a, K.p a = p a) {g : Fin m → ℤ → R}
    (hg : ∀ a, IsTile (p a) (g a)) (g0 : ∀ a, g a 0 = 1) :
    (∀ n, c n = ∏ a, ((1 - (p a : R)) * c (only a 1)) ^ n a * g a (n a)) ∧
    ∀ N, ∑ n ∈ Fintype.piFinset fun _ : Fin m => range N, c n • (K.left n ⊗ₜ[R] K.right n) =
      oprod fun a => ∑ k ∈ range N, (((1 - (p a : R)) * c (only a 1)) ^ k * g a k) • (K.x a ⊗ₜ[R] K.f a) ^ k := by
  have e := h.weight_eq_tiles h0 hp hg g0
  refine ⟨e, fun N => ?_⟩
  rw [h.crossing_eq_prod h0 (h.isUnit_count hp hg g0)]
  congr 1; funext a
  refine sum_congr rfl fun k _ => ?_
  rw [e, prod_eq_single a (fun b _ hb => by simp [only, hb, g0]) (by simp)]; simp [only]

/-- **Quanta that release nothing reorder.** If `D a` only takes one quantum `a` away from every monomial, then `f b * f a` is a multiple
of `f a * f b`, after multiplication with the two weights. So if the weights are units and `f b * f a` is not such a multiple, one kind releases another. -/
theorem Hexagon.reorder_of_primitive (h : K.Hexagon c) {a b : Fin m} (hab : a < b)
    (hD : ∀ n k, k + only a 1 ≠ n → K.left.repr (K.D a (K.left n)) k = 0) :
    ∃ s : R, (c (only b 1) * c (only a 1)) • (K.f b * K.f a) = s • (K.f a * K.f b) := by
  have hb : K.right (only b 1) = K.f b := by
    rw [← K.right_mul (a := b) (n := only b 1) (k := 0) (fun z hz => by simp [only, hz.ne']) (by simp [only])]
    rw [show Function.update (only b 1) b 0 = 0 by simp [only, Pi.single], K.right_eq]; simp [oprod_one]
  have ha : K.right (only a 1) = K.f a := by
    rw [← K.right_mul (a := a) (n := only a 1) (k := 0) (fun z hz => by simp [only, hz.ne']) (by simp [only])]
    rw [show Function.update (only a 1) a 0 = 0 by simp [only, Pi.single], K.right_eq]; simp [oprod_one]
  have hab' : K.right (only b 1 + only a 1) = K.f a * K.f b := by
    rw [← K.right_mul (a := b) (n := only b 1 + only a 1) (k := 0) (fun z hz => by simp [only, hz.ne', (hab.trans hz).ne']) (by simp [only, hab.ne'])]
    rw [show Function.update (only b 1 + only a 1) b 0 = only a 1 from ?_, ha]
    ext z; by_cases hz : z = b
    · subst hz; simp [only, hab.ne']
    · simp [only, hz]
  refine ⟨c (only b 1 + only a 1) * K.left.repr (K.D a (K.left (only b 1 + only a 1))) (only b 1), ?_⟩
  refine K.right.repr.injective (Finsupp.ext fun n => ?_)
  rw [map_smul, map_smul, ← hab', Basis.repr_self, Finsupp.smul_apply, Finsupp.smul_apply, smul_eq_mul, smul_eq_mul, ← hb, ← h a n (only b 1)]
  by_cases hn : only b 1 + only a 1 = n
  · subst hn; simp
  · rw [hD n _ hn, Finsupp.single_eq_of_ne (Ne.symm hn), mul_zero, mul_zero]

end Kinds

end MathlibExt.TileIntegral
