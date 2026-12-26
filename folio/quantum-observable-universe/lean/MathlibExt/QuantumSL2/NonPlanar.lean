import MathlibExt.QuantumSL2.TensorTower
import Mathlib.Algebra.BigOperators.Intervals

/-!
# Equivariant maps that are not planar

Let `N ≥ 1`, let `1 + q² + ⋯ + q²ᴺ = 0`, and let `q²ⁱ - 1` not be a zero divisor for `1 ≤ i ≤ N`. So `q²` has order `N + 1`. The map
`x ↦ ∑ⱼ β(Fʲ x) Fᴺ⁻ʲ(e₀ ⊗ ⋯ ⊗ e₀)`, where `β` is the coefficient of `e₁ ⊗ ⋯ ⊗ e₁` and `F` is the lowering operator, commutes with the
torus, the raising and the lowering operator for suitable numbers of factors (`equivariant_block`).

* `exists_equivariant_not_planar`: such a map with `2N + 1` factors on each side is not planar.
* `exists_equivariant_ne_zero`: if `qᴺ⁺¹ = 1`, such a map from `N` to `2N + 1` factors is not zero.

So the conditions in `Equivariant.planar` and `Equivariant.eq_zero` cannot be weakened.
-/

set_option autoImplicit false

namespace MathlibExt.QuantumSL2.TensorTower

variable {R : Type*} [CommRing R] {M : ℕ → Type*} [∀ m, AddCommGroup (M m)] [∀ m, Module R (M m)]
variable (T : TensorTower R M) (q : Rˣ)

theorem torus_inv_raise : ∀ (m : ℕ) (v : M m), T.torus q⁻¹ m (T.raise q m v) = ((q⁻¹ : Rˣ) : R) ^ 2 • T.raise q m (T.torus q⁻¹ m v)
  | 0, v => by simp [raise]
  | m + 1, v => T.ext_iff'.2 ⟨by
      simp only [p₀_torus, p₀_raise, map_add, map_smul, torus_inv_raise m, p₁_torus, inv_inv]
      linear_combination (norm := module) (-((q⁻¹ : Rˣ) : R)) • (q.mul_inv • T.torus q⁻¹ m (T.p₁ m v)), by
      simp only [p₁_torus, p₁_raise, map_smul, torus_inv_raise m, inv_inv]
      module⟩

theorem torus_inv_lower : ∀ (m : ℕ) (v : M m), T.torus q⁻¹ m (T.lower q m v) = (q : R) ^ 2 • T.lower q m (T.torus q⁻¹ m v)
  | 0, v => by simp [lower]
  | m + 1, v => T.ext_iff'.2 ⟨by
      simp only [p₀_torus, p₀_lower, map_smul, torus_inv_lower m]
      module, by
      simp only [p₀_torus, p₁_torus, p₁_lower, map_add, map_smul, torus_inv_lower m, inv_inv]
      linear_combination (norm := module) (-(q : R)) • (q.mul_inv • T.torus q⁻¹ m (T.torus q⁻¹ m (T.p₀ m v)))⟩

theorem torus_lower : ∀ (m : ℕ) (v : M m), T.torus q m (T.lower q m v) = ((q⁻¹ : Rˣ) : R) ^ 2 • T.lower q m (T.torus q m v)
  | 0, v => by simp [lower]
  | m + 1, v => T.ext_iff'.2 ⟨by
      simp only [p₀_torus, p₀_lower, map_smul, torus_lower m]
      module, by
      have h : T.torus q m (T.torus q⁻¹ m (T.p₀ m v)) = T.torus q⁻¹ m (T.torus q m (T.p₀ m v)) := by
        have := torus_inv_torus (T := T) (q := q⁻¹) m (T.p₀ m v)
        rw [inv_inv] at this
        rw [this, torus_inv_torus]
      simp only [p₀_torus, p₁_torus, p₁_lower, map_add, map_smul, torus_lower m, h]
      linear_combination (norm := module) (-((q⁻¹ : Rˣ) : R)) • (q.mul_inv • T.torus q⁻¹ m (T.torus q m (T.p₀ m v)))⟩

/-- `(q - q⁻¹)(EF - FE) = K - K⁻¹`. -/
theorem raise_lower : ∀ (m : ℕ) (v : M m), ((q : R) - ((q⁻¹ : Rˣ) : R)) • (T.raise q m (T.lower q m v) - T.lower q m (T.raise q m v)) =
    T.torus q m v - T.torus q⁻¹ m v
  | 0, v => by simp [raise, lower, torus]
  | m + 1, v => T.ext_iff'.2 ⟨by
      simp only [map_smul, map_sub, map_add, p₀_raise, p₀_lower, p₁_lower, p₀_torus]
      linear_combination (norm := module) (q : R) • raise_lower m (T.p₀ m v), by
      simp only [map_smul, map_sub, map_add, p₀_raise, p₁_raise, p₁_lower, p₁_torus, torus_inv_raise, inv_inv]
      linear_combination (norm := module) ((q⁻¹ : Rˣ) : R) • raise_lower m (T.p₁ m v) -
        (((q : R) - ((q⁻¹ : Rˣ) : R)) * ((q⁻¹ : Rˣ) : R)) • (q.mul_inv • T.raise q m (T.torus q⁻¹ m (T.p₀ m v)))⟩

/-- The map `r ↦ r e₀ ⊗ ⋯ ⊗ e₀`. -/
def ofTop : ∀ m, M 0 →ₗ[R] M m
  | 0 => LinearMap.id
  | m + 1 => T.i₀ m ∘ₗ ofTop m

/-- The coefficient of `e₁ ⊗ ⋯ ⊗ e₁`. -/
def toBot : ∀ m, M m →ₗ[R] M 0
  | 0 => LinearMap.id
  | m + 1 => toBot m ∘ₗ T.p₁ m

/-- The tensor `e₁ ⊗ ⋯ ⊗ e₁`. -/
def bot : ∀ m, M m
  | 0 => T.u
  | m + 1 => T.i₁ m (bot m)

theorem raise_ofTop : ∀ m w, T.raise q m (T.ofTop m w) = 0
  | 0, _ => rfl
  | m + 1, w => T.ext_iff'.2 ⟨by simp [ofTop, raise_ofTop m], by simp [ofTop]⟩

theorem torus_ofTop : ∀ m w, T.torus q m (T.ofTop m w) = (q : R) ^ m • T.ofTop m w
  | 0, _ => by simp [torus]
  | m + 1, w => T.ext_iff'.2 ⟨by simp [ofTop, torus_ofTop m, smul_smul, pow_succ'], by simp [ofTop]⟩

theorem toBot_raise : ∀ m v, T.toBot m (T.raise q m v) = 0
  | 0, _ => rfl
  | m + 1, v => by simp [toBot, toBot_raise m]

theorem toBot_torus : ∀ m v, T.toBot m (T.torus q m v) = ((q⁻¹ : Rˣ) : R) ^ m • T.toBot m v
  | 0, _ => by simp [torus]
  | m + 1, v => by simp [toBot, toBot_torus m, smul_smul, pow_succ']

theorem toBot_bot : ∀ m, T.toBot m (T.bot m) = T.u
  | 0 => rfl
  | m + 1 => by simp [toBot, bot, toBot_bot m]

theorem lower_bot : ∀ m, T.lower q m (T.bot m) = 0
  | 0 => rfl
  | m + 1 => T.ext_iff'.2 ⟨by simp [bot], by simp [bot, lower_bot m]⟩

theorem proj_bot : ∀ m : ℕ, T.proj m (-m) (T.bot m) = T.bot m
  | 0 => by simp [proj, bot]
  | m + 1 => T.ext_iff'.2 ⟨by simp [bot], by
      rw [p₁_proj, show -((m + 1 : ℕ) : ℤ) + 1 = -m by push_cast; ring]; simp [bot, proj_bot m]⟩

theorem proj_ofTop : ∀ m w, T.proj m m (T.ofTop m w) = T.ofTop m w
  | 0, w => by simp [proj, ofTop]
  | m + 1, w => T.ext_iff'.2 ⟨by simp [ofTop, proj_ofTop m], by simp [ofTop]⟩

theorem torus_inv_iterate (m s : ℕ) (v : M m) :
    T.torus q⁻¹ m ((T.lower q m)^[s] v) = ((q : R) ^ 2) ^ s • (T.lower q m)^[s] (T.torus q⁻¹ m v) := by
  induction s with
  | zero => simp
  | succ s ih =>
    rw [lower_iterate_succ, torus_inv_lower, ih, map_smul, ← lower_iterate_succ, smul_smul, pow_succ' _ s]

theorem torus_iterate (m s : ℕ) (v : M m) :
    T.torus q m ((T.lower q m)^[s] v) = (((q⁻¹ : Rˣ) : R) ^ 2) ^ s • (T.lower q m)^[s] (T.torus q m v) := by
  induction s with
  | zero => simp
  | succ s ih =>
    rw [lower_iterate_succ, torus_lower, ih, map_smul, ← lower_iterate_succ, smul_smul, pow_succ' _ s]

/-- The second coordinate of a power of the lowering operator. -/
theorem p₁_iterate (m s : ℕ) (v : M (m + 1)) : T.p₁ m ((T.lower q (m + 1))^[s + 1] v) = (T.lower q m)^[s + 1] (T.p₁ m v) +
    (∑ i ∈ Finset.range (s + 1), ((q : R) ^ 2) ^ i) • (T.lower q m)^[s] (T.torus q⁻¹ m (T.p₀ m v)) := by
  induction s with
  | zero => simp [add_comm]
  | succ s ih =>
    rw [lower_iterate_succ, p₁_lower, ih, p₀_lower_iterate, torus_inv_iterate, map_add, map_smul, ← lower_iterate_succ,
      ← lower_iterate_succ, Finset.sum_range_succ _ (s + 1)]
    module

variable {q}

/-- If `1 + q² + ⋯ + q²ᴺ = 0`, then `Fᴺ⁺¹ = 0`. -/
theorem lower_iterate_eq_zero {N : ℕ} (hN : ∑ i ∈ Finset.range (N + 1), ((q : R) ^ 2) ^ i = 0) :
    ∀ (m : ℕ) (v : M m), (T.lower q m)^[N + 1] v = 0
  | 0, v => by rw [lower_iterate_succ]; rfl
  | m + 1, v => T.ext_iff'.2 ⟨by rw [p₀_lower_iterate, lower_iterate_eq_zero hN m, map_zero], by
      rw [p₁_iterate, hN, zero_smul, add_zero, lower_iterate_eq_zero hN m, map_zero]⟩

/-- `Fˢ(e₀ ⊗ ⋯ ⊗ e₀)` with `m ≥ s` factors is not zero, if `q²ⁱ - 1` is not a zero divisor for `1 ≤ i ≤ s`. -/
theorem eq_zero_of_iterate_ofTop : ∀ (s m : ℕ), s ≤ m → (∀ i : ℕ, 1 ≤ i → i ≤ s → (q : R) ^ (2 * i) - 1 ∈ nonZeroDivisors R) →
    ∀ w, (T.lower q m)^[s] (T.ofTop m w) = 0 → w = 0
  | 0, 0, _, _, _, h => h
  | 0, m + 1, _, hq, w, h => eq_zero_of_iterate_ofTop 0 m (Nat.zero_le _) hq w (by
      have := congrArg (T.p₀ m) h
      simpa [ofTop] using this)
  | s + 1, 0, hs, _, _, _ => by omega
  | s + 1, m + 1, hs, hq, w, h => by
    refine eq_zero_of_iterate_ofTop s m (by omega) (fun i i1 i2 => hq i i1 (by omega)) w ?_
    have h1 := congrArg (T.p₁ m) h
    have h2 : T.torus q⁻¹ m (T.ofTop m w) = ((q⁻¹ ^ m : Rˣ) : R) • T.ofTop m w := by
      rw [torus_ofTop, Units.val_pow_eq_pow_val]
    rw [p₁_iterate, map_zero, show T.p₁ m (T.ofTop (m + 1) w) = 0 by simp [ofTop],
      show T.p₀ m (T.ofTop (m + 1) w) = T.ofTop m w by simp [ofTop], lower_iterate_zero, zero_add, h2, lower_iterate_smul,
      smul_comm] at h1
    refine T.smul_eq_zero_of_nzd (hq (s + 1) (by omega) le_rfl) ?_
    rw [pow_mul, ← geom_sum_mul, mul_comm, mul_smul, eq_zero_of_unit_smul _ h1, smul_zero]

/-- The scalars in `(q - q⁻¹)² E Fⁱ⁺¹(e₀ ⊗ ⋯ ⊗ e₀)`, with `m` factors. -/
def blockCoeff (q : Rˣ) (m i : ℕ) : R := ((q : R) ^ (i + 1) - ((q⁻¹ : Rˣ) : R) ^ (i + 1)) *
  ((q : R) ^ m * ((q⁻¹ : Rˣ) : R) ^ i - ((q⁻¹ : Rˣ) : R) ^ m * (q : R) ^ i)

theorem blockCoeff_zero (m : ℕ) : blockCoeff q m 0 = ((q : R) - ((q⁻¹ : Rˣ) : R)) * ((q : R) ^ m - ((q⁻¹ : Rˣ) : R) ^ m) := by
  simp [blockCoeff]

theorem blockCoeff_succ (m i : ℕ) : blockCoeff q m (i + 1) = blockCoeff q m i + ((q : R) - ((q⁻¹ : Rˣ) : R)) *
    ((((q⁻¹ : Rˣ) : R) ^ 2) ^ (i + 1) * (q : R) ^ m - ((q : R) ^ 2) ^ (i + 1) * ((q⁻¹ : Rˣ) : R) ^ m) := by
  have hq : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  have hs : ∀ z : R, (z ^ 2) ^ (i + 1) = (z ^ i * z) ^ 2 := fun z => by ring
  simp only [blockCoeff, hs, pow_succ _ i, pow_succ _ (i + 1)]
  generalize (q : R) ^ i = X at *
  generalize ((q⁻¹ : Rˣ) : R) ^ i = Y at *
  generalize (q : R) ^ m = A at *
  generalize ((q⁻¹ : Rˣ) : R) ^ m = B at *
  generalize (q : R) = x at *
  generalize ((q⁻¹ : Rˣ) : R) = y at *
  linear_combination (A * X * Y * x + B * X * Y * y - B * X ^ 2 * x - A * Y ^ 2 * y) * hq

theorem raise_iterate_ofTop (m i : ℕ) (w : M 0) : (((q : R) - ((q⁻¹ : Rˣ) : R)) * ((q : R) - ((q⁻¹ : Rˣ) : R))) •
    T.raise q m ((T.lower q m)^[i + 1] (T.ofTop m w)) = blockCoeff q m i • (T.lower q m)^[i] (T.ofTop m w) := by
  have t := T.torus_ofTop q m w
  have t' := T.torus_ofTop q⁻¹ m w
  induction i with
  | zero =>
    have h := T.raise_lower q m (T.ofTop m w)
    rw [raise_ofTop, map_zero, sub_zero, t, t'] at h
    rw [blockCoeff_zero, mul_smul, lower_iterate_succ, Function.iterate_zero, id, h]
    module
  | succ i ih =>
    have h := T.raise_lower q m ((T.lower q m)^[i + 1] (T.ofTop m w))
    rw [torus_iterate, torus_inv_iterate, t, t', lower_iterate_smul, lower_iterate_smul, ← lower_iterate_succ] at h
    have ih' := congrArg (T.lower q m) ih
    rw [map_smul, map_smul, ← lower_iterate_succ] at ih'
    rw [blockCoeff_succ]
    linear_combination (norm := module) ((q : R) - ((q⁻¹ : Rˣ) : R)) • h + ih'

/-- The torus acts on the functional `v ↦ β(Fⁱ v)` by a scalar. -/
theorem toBot_iterate_torus (m i : ℕ) (v : M m) : T.toBot m ((T.lower q m)^[i] (T.torus q m v)) =
    (((q : R) ^ 2) ^ i * ((q⁻¹ : Rˣ) : R) ^ m) • T.toBot m ((T.lower q m)^[i] v) := by
  have h := congrArg (T.toBot m) (T.torus_iterate q m i v)
  rw [toBot_torus, map_smul] at h
  have hi : ((q : R) ^ 2) ^ i * (((q⁻¹ : Rˣ) : R) ^ 2) ^ i = 1 := by rw [← mul_pow, ← mul_pow, q.mul_inv, one_pow, one_pow]
  rw [mul_smul, h, smul_smul, hi, one_smul]

theorem toBot_iterate_torus_inv (m i : ℕ) (v : M m) : T.toBot m ((T.lower q m)^[i] (T.torus q⁻¹ m v)) =
    ((((q⁻¹ : Rˣ) : R) ^ 2) ^ i * (q : R) ^ m) • T.toBot m ((T.lower q m)^[i] v) := by
  have h := congrArg (T.toBot m) (T.torus_inv_iterate q m i v)
  rw [toBot_torus, map_smul, inv_inv] at h
  have hi : (((q⁻¹ : Rˣ) : R) ^ 2) ^ i * ((q : R) ^ 2) ^ i = 1 := by rw [← mul_pow, ← mul_pow, q.inv_mul, one_pow, one_pow]
  rw [mul_smul, h, smul_smul, hi, one_smul]

theorem toBot_iterate_raise (m i : ℕ) (v : M m) : (((q : R) - ((q⁻¹ : Rˣ) : R)) * ((q : R) - ((q⁻¹ : Rˣ) : R))) •
    T.toBot m ((T.lower q m)^[i + 1] (T.raise q m v)) = blockCoeff q m i • T.toBot m ((T.lower q m)^[i] v) := by
  induction i generalizing v with
  | zero =>
    have h := congrArg (T.toBot m) (T.raise_lower q m v)
    rw [map_smul, map_sub, map_sub, toBot_raise, toBot_torus, toBot_torus, inv_inv] at h
    rw [blockCoeff_zero, lower_iterate_succ, Function.iterate_zero, id, id]
    linear_combination (norm := module) (-((q : R) - ((q⁻¹ : Rˣ) : R))) • h
  | succ i ih =>
    have h := congrArg (fun x => T.toBot m ((T.lower q m)^[i + 1] x)) (T.raise_lower q m v)
    have sub : ∀ x y : M m, (T.lower q m)^[i + 1] (x - y) = (T.lower q m)^[i + 1] x - (T.lower q m)^[i + 1] y := fun x y => by
      rw [← Module.End.pow_apply, map_sub, Module.End.pow_apply, Module.End.pow_apply]
    simp only [lower_iterate_smul, sub, map_smul, map_sub, toBot_iterate_torus, toBot_iterate_torus_inv] at h
    have ih' := ih (T.lower q m v)
    rw [← Function.iterate_succ_apply] at ih'
    rw [Function.iterate_succ_apply, blockCoeff_succ]
    linear_combination (norm := module) ih' - ((q : R) - ((q⁻¹ : Rˣ) : R)) • h

variable (q) in
/-- The map `x ↦ ∑ⱼ β(Fʲ x) Fᴺ⁻ʲ(e₀ ⊗ ⋯ ⊗ e₀)` from `m` to `n` factors. -/
def block (N m n : ℕ) : M m →ₗ[R] M n :=
  ∑ j ∈ Finset.range (N + 1), (T.lower q n ^ (N - j)) ∘ₗ T.ofTop n ∘ₗ T.toBot m ∘ₗ (T.lower q m ^ j)

theorem block_apply (N m n : ℕ) (v : M m) : T.block q N m n v =
    ∑ j ∈ Finset.range (N + 1), (T.lower q n)^[N - j] (T.ofTop n (T.toBot m ((T.lower q m)^[j] v))) := by
  simp [block, Module.End.pow_apply]

/-- The map `block` commutes with the three operators. -/
theorem equivariant_block {N m n : ℕ} (h2 : (q : R) ^ 2 - 1 ∈ nonZeroDivisors R)
    (hN : ∑ i ∈ Finset.range (N + 1), ((q : R) ^ 2) ^ i = 0) (hn : (q : R) ^ (2 * (n + 1)) = 1) (hmn : (q : R) ^ (m + n + 2) = 1) :
    T.Equivariant q (T.block q N m n) := by
  have hq : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  have hp : ∀ i : ℕ, (q : R) ^ i * ((q⁻¹ : Rˣ) : R) ^ i = 1 := fun i => by rw [← mul_pow, hq, one_pow]
  have hM : (q : R) ^ (2 * (N + 1)) = 1 := by
    rw [← sub_eq_zero, pow_mul, ← geom_sum_mul, hN, zero_mul]
  have hz := T.lower_iterate_eq_zero hN
  refine ⟨fun v => ?_, fun v => ?_, fun v => ?_⟩
  · rw [block_apply, block_apply, map_sum]
    refine Finset.sum_congr rfl fun j hj => ?_
    have hj' := Finset.mem_range.1 hj
    obtain ⟨i, hi⟩ : ∃ i, N = i + j := ⟨N - j, by omega⟩
    rw [show N - j = i by omega, torus_iterate, torus_ofTop, lower_iterate_smul, smul_smul, toBot_iterate_torus, map_smul,
      lower_iterate_smul]
    congr 1
    have e1 : (q : R) ^ (2 * (i + j + 1)) = 1 := by rw [← hi]; exact hM
    have e2 := hp (2 * i)
    have e3 := hp m
    rw [← pow_mul, ← pow_mul]
    rw [show 2 * (i + j + 1) = 2 * i + 2 * j + 2 by ring, pow_add, pow_add] at e1
    rw [pow_add, pow_add] at hmn
    linear_combination (-((q⁻¹ : Rˣ) : R) ^ (2 * i) * (q : R) ^ n) * e1 + ((q : R) ^ n * (q : R) ^ (2 * j) * (q : R) ^ 2) * e2 +
      ((q : R) ^ (2 * j) * ((q⁻¹ : Rˣ) : R) ^ m) * hmn - ((q : R) ^ (2 * j) * (q : R) ^ n * (q : R) ^ 2) * e3
  · have hd : ((q : R) - ((q⁻¹ : Rˣ) : R)) * ((q : R) - ((q⁻¹ : Rˣ) : R)) ∈ nonZeroDivisors R := by
      have h : (q : R) ^ 2 - 1 = q * ((q : R) - ((q⁻¹ : Rˣ) : R)) := by linear_combination hq
      rw [h] at h2
      exact mul_mem (mul_mem_nonZeroDivisors.1 h2).2 (mul_mem_nonZeroDivisors.1 h2).2
    refine sub_eq_zero.1 (T.smul_eq_zero_of_nzd hd ?_)
    rw [smul_sub, sub_eq_zero, block_apply, block_apply, map_sum, Finset.smul_sum, Finset.smul_sum, Finset.sum_range_succ,
      Finset.sum_range_succ' _ N, Nat.sub_self, Function.iterate_zero, id, raise_ofTop, smul_zero, add_zero]
    rw [show T.toBot m ((T.lower q m)^[0] (T.raise q m v)) = 0 from T.toBot_raise q m v, map_zero, lower_iterate_zero,
      smul_zero, add_zero]
    refine Finset.sum_congr rfl fun j hj => ?_
    have hj' : j < N := Finset.mem_range.1 hj
    obtain ⟨i, hi⟩ : ∃ i, N = i + 1 + j := ⟨N - j - 1, by omega⟩
    rw [show N - j = i + 1 by omega, show N - (j + 1) = i by omega, raise_iterate_ofTop]
    have r := congrArg (fun x => (T.lower q n)^[i] (T.ofTop n x)) (T.toBot_iterate_raise (q := q) m j v)
    simp only [map_smul, lower_iterate_smul] at r
    rw [r]
    congr 1
    -- with `a = qⁿ⁺¹ = q⁻ⁿ⁻¹ = qᵐ⁺¹ = q⁻ᵐ⁻¹` and `c = qᴺ⁺¹ = q⁻ᴺ⁻¹`, both sides are `-a (qʲ⁺¹ - q⁻ʲ⁻¹)²`
    have flip : ∀ k : ℕ, (q : R) ^ (2 * k) = 1 → ((q⁻¹ : Rˣ) : R) ^ k = (q : R) ^ k := fun k hk => by
      rw [two_mul, pow_add] at hk
      linear_combination (q : R) ^ k * hp k - ((q⁻¹ : Rˣ) : R) ^ k * hk
    have co : ∀ m i : ℕ, (q : R) ^ (2 * (m + 1)) = 1 → blockCoeff q m i =
        -(q : R) ^ (m + 1) * ((q : R) ^ (i + 1) - ((q⁻¹ : Rˣ) : R) ^ (i + 1)) ^ 2 := fun m i hm => by
      have h1 := flip _ hm
      simp only [blockCoeff, pow_succ] at h1 ⊢
      generalize (q : R) ^ i = X at *
      generalize ((q⁻¹ : Rˣ) : R) ^ i = Y at *
      generalize (q : R) ^ m = A at *
      generalize ((q⁻¹ : Rˣ) : R) ^ m = B at *
      generalize (q : R) = x at *
      generalize ((q⁻¹ : Rˣ) : R) = y at *
      linear_combination (X * x - Y * y) * (B * X - A * Y) * hq - (X * x - Y * y) * (X * x) * h1
    have hm : (q : R) ^ (2 * (m + 1)) = 1 := by
      have : (q : R) ^ (2 * (m + 1)) * (q : R) ^ (2 * (n + 1)) = ((q : R) ^ (m + n + 2)) ^ 2 := by ring
      rwa [hn, hmn, mul_one, one_pow] at this
    have hc := flip _ hM
    have hnm : (q : R) ^ (n + 1) = (q : R) ^ (m + 1) := by
      have h3 : (q : R) ^ (m + 1) * (q : R) ^ (n + 1) = 1 := by rw [← pow_add, ← hmn]; ring_nf
      have h4 : (q : R) ^ (m + 1) * (q : R) ^ (m + 1) = 1 := by rw [← pow_add, ← two_mul, hm]
      linear_combination (q : R) ^ (m + 1) * h3 - (q : R) ^ (n + 1) * h4
    rw [co n i hn, co m j hm, hnm]
    have hs : (q : R) ^ (i + 1) = (q : R) ^ (N + 1) * ((q⁻¹ : Rˣ) : R) ^ (j + 1) := by
      rw [show N + 1 = i + 1 + (j + 1) by omega, pow_add _ (i + 1)]
      linear_combination -(q : R) ^ (i + 1) * hp (j + 1)
    have ht : ((q⁻¹ : Rˣ) : R) ^ (i + 1) = (q : R) ^ (N + 1) * (q : R) ^ (j + 1) := by
      rw [← hc, show N + 1 = i + 1 + (j + 1) by omega, pow_add _ (i + 1)]
      linear_combination -((q⁻¹ : Rˣ) : R) ^ (i + 1) * hp (j + 1)
    have hu : (q : R) ^ (N + 1) * (q : R) ^ (N + 1) = 1 := by rw [← pow_add, ← two_mul, hM]
    rw [hs, ht]
    linear_combination -(q : R) ^ (m + 1) * ((q : R) ^ (j + 1) - ((q⁻¹ : Rˣ) : R) ^ (j + 1)) ^ 2 * hu
  · rw [block_apply, block_apply, map_sum, Finset.sum_range_succ' _ N, Finset.sum_range_succ _ N,
      ← lower_iterate_succ, Nat.sub_zero, hz, add_zero, ← Function.iterate_succ_apply (T.lower q m) N, hz, map_zero, map_zero,
      lower_iterate_zero, add_zero]
    refine Finset.sum_congr rfl fun j hj => ?_
    have hj' : j < N := Finset.mem_range.1 hj
    rw [← lower_iterate_succ, show N - (j + 1) + 1 = N - j by omega, Function.iterate_succ_apply]

theorem block_bot (N m n : ℕ) : T.block q N m n (T.bot m) = (T.lower q n)^[N] (T.ofTop n T.u) := by
  rw [block_apply, Finset.sum_range_succ' _ N, Function.iterate_zero, id, toBot_bot, Nat.sub_zero, Finset.sum_eq_zero, zero_add]
  intro j _
  rw [Function.iterate_succ_apply, lower_bot, lower_iterate_zero, map_zero, map_zero, lower_iterate_zero]

theorem block_ne_zero [Nontrivial R] {N m n : ℕ} (hn : N ≤ n)
    (hq : ∀ i : ℕ, 1 ≤ i → i ≤ N → (q : R) ^ (2 * i) - 1 ∈ nonZeroDivisors R) : T.block q N m n (T.bot m) ≠ 0 := fun h => by
  rw [block_bot] at h
  have := T.eq_zero_of_iterate_ofTop N n hn hq _ h
  exact one_ne_zero (T.smul_u 1 (by rw [one_smul, this]))

/-- **The condition for planar maps is sharp.** Let `N ≥ 1`, let `1 + q² + ⋯ + q²ᴺ = 0`, and let `q²ⁱ - 1` not be a zero divisor for
`1 ≤ i ≤ N`. There is a linear map on `2N + 1` factors that commutes with the torus, the raising and the lowering operator and
is not planar. -/
theorem exists_equivariant_not_planar [Nontrivial R] {N : ℕ} (h1 : 1 ≤ N) (hN : ∑ i ∈ Finset.range (N + 1), ((q : R) ^ 2) ^ i = 0)
    (hq : ∀ i : ℕ, 1 ≤ i → i ≤ N → (q : R) ^ (2 * i) - 1 ∈ nonZeroDivisors R) :
    ∃ f : M (2 * N + 1) →ₗ[R] M (2 * N + 1), T.Equivariant q f ∧ ¬ T.Planar q f := by
  have hM : (q : R) ^ (2 * (N + 1)) = 1 := by
    rw [← sub_eq_zero, pow_mul, ← geom_sum_mul, hN, zero_mul]
  have e : ∀ k : ℕ, k = 2 * (N + 1) * 2 → (q : R) ^ k = 1 := fun k hk => by rw [hk, pow_mul, hM, one_pow]
  refine ⟨T.block q N _ _, T.equivariant_block (by simpa using hq 1 le_rfl h1) hN (e _ (by ring)) (e _ (by ring)), fun h => ?_⟩
  refine T.block_ne_zero (q := q) (N := N) (m := 2 * N + 1) (n := 2 * N + 1) (by omega) hq ?_
  have h3 := T.proj_lower_iterate q (T.proj_ofTop (2 * N + 1) T.u) N
  rw [← block_bot (m := 2 * N + 1), h.proj, ← T.proj_bot, proj_proj, if_neg (by push_cast; omega), map_zero, proj_bot] at h3
  exact h3.symm

/-- **The condition for an odd number of factors is sharp.** Let also `qᴺ⁺¹ = 1`. There is a nonzero linear map from `N` to
`2N + 1` factors that commutes with the torus, the raising and the lowering operator. -/
theorem exists_equivariant_ne_zero [Nontrivial R] {N : ℕ} (h1 : 1 ≤ N) (hN : ∑ i ∈ Finset.range (N + 1), ((q : R) ^ 2) ^ i = 0)
    (hq : ∀ i : ℕ, 1 ≤ i → i ≤ N → (q : R) ^ (2 * i) - 1 ∈ nonZeroDivisors R) (h : (q : R) ^ (N + 1) = 1) :
    ∃ f : M N →ₗ[R] M (2 * N + 1), T.Equivariant q f ∧ f ≠ 0 := by
  have e : ∀ k l : ℕ, k = (N + 1) * l → (q : R) ^ k = 1 := fun k l hk => by rw [hk, pow_mul, h, one_pow]
  refine ⟨T.block q N _ _, T.equivariant_block (by simpa using hq 1 le_rfl h1) hN (e _ 4 (by ring)) (e _ 3 (by ring)), fun h => ?_⟩
  exact T.block_ne_zero (q := q) (N := N) (m := N) (n := 2 * N + 1) (by omega) hq (by rw [h, LinearMap.zero_apply])

end MathlibExt.QuantumSL2.TensorTower
