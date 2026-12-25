import MathlibExt.QuantumSL2.NaturalEnd
import Mathlib.Algebra.GroupWithZero.NonZeroDivisors
import Mathlib.Algebra.Ring.GeomSum
import Mathlib.Algebra.Module.LinearMap.Basic
import Mathlib.Algebra.Module.Submodule.Basic
import Mathlib.Dynamics.PeriodicPts.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Module
import Mathlib.Tactic.Ring

/-!
# Equivariant maps between tensor powers are planar

Let `M m` be the `m`-th tensor power of a free module over a commutative ring `R` with basis `e₀`, `e₁`, given by the last factor
(`TensorTower`). The torus, the raising and the lowering operator of quantum `SL₂` act on it (`torus`, `raise`, `lower`), and the
cup `e₀ ⊗ e₁ - q⁻¹ e₁ ⊗ e₀` and its form generate the planar maps (`Planar`).

* `divRaise`: the divided powers `E⁽ʲ⁾` of the raising operator, defined over any commutative ring.
* `mem_of_divRaise`, `mem_planarImage_of_divRaise`: every tensor of weight `k ≥ 0` that all `E⁽ʲ⁾`, `j ≥ 1`, kill is the image of
  `e₀ ⊗ ⋯ ⊗ e₀` under a planar map. This holds for every ring and every unit `q`.
* `eq_zero_of_lower_iterate`: the lowering operator is injective on positive weights, if enough `q²ⁱ - 1` are not zero divisors.
* `of_invariant`: a tensor that the torus fixes and that the raising and the lowering operator kill has weight `0`, and all
  `E⁽ʲ⁾` kill it.
* `Equivariant.planar`: a linear map `M a → M b` with `a + b = 2n` that commutes with the three operators is planar, if
  `q²ʲ - 1` is not a zero divisor for `j = 1` and for `j ≥ 2` with `2j ≤ n + 1`.
* `Equivariant.eq_zero`: such a map is zero if `a + b` is odd and `qʲ - 1` is not a zero divisor for `j = 2` and for the odd
  `j ≥ 3` with `3j ≤ a + b + 2`.
* `equivariant_of_isPass`: a map that commutes with the operators given by a further strand, for the braiding and for its
  inverse, commutes with the three operators.
-/

set_option autoImplicit false

namespace MathlibExt.QuantumSL2

variable {R : Type*} [CommRing R] {M : ℕ → Type*} [∀ m, AddCommGroup (M m)] [∀ m, Module R (M m)]

/-- The tensor powers `M m` of a free module with two basis vectors `e₀`, `e₁`. The map `i₀` is `x ↦ x ⊗ e₀`, the map `i₁` is
`x ↦ x ⊗ e₁`, and `p₀`, `p₁` are the two coordinates of the last factor. -/
structure TensorTower (R : Type*) [CommRing R] (M : ℕ → Type*) [∀ m, AddCommGroup (M m)] [∀ m, Module R (M m)] where
  i₀ : ∀ m, M m →ₗ[R] M (m + 1)
  i₁ : ∀ m, M m →ₗ[R] M (m + 1)
  p₀ : ∀ m, M (m + 1) →ₗ[R] M m
  p₁ : ∀ m, M (m + 1) →ₗ[R] M m
  p₀_i₀ : ∀ m x, p₀ m (i₀ m x) = x
  p₀_i₁ : ∀ m x, p₀ m (i₁ m x) = 0
  p₁_i₀ : ∀ m x, p₁ m (i₀ m x) = 0
  p₁_i₁ : ∀ m x, p₁ m (i₁ m x) = x
  sum_eq : ∀ m v, i₀ m (p₀ m v) + i₁ m (p₁ m v) = v
  u : M 0
  exists_smul : ∀ v : M 0, ∃ r : R, v = r • u
  smul_u : ∀ r : R, r • u = 0 → r = 0

namespace TensorTower

attribute [simp] p₀_i₀ p₀_i₁ p₁_i₀ p₁_i₁

variable (T : TensorTower R M) (q : Rˣ)

theorem ext_iff' {m : ℕ} {v w : M (m + 1)} : v = w ↔ T.p₀ m v = T.p₀ m w ∧ T.p₁ m v = T.p₁ m w :=
  ⟨fun h => by rw [h]; exact ⟨rfl, rfl⟩, fun h => by rw [← T.sum_eq m v, ← T.sum_eq m w, h.1, h.2]⟩

include T in
theorem smul_eq_zero_of_nzd {r : R} (hr : r ∈ nonZeroDivisors R) : ∀ {m : ℕ} {v : M m}, r • v = 0 → v = 0
  | 0, v, h => by
    obtain ⟨s, rfl⟩ := T.exists_smul v
    rw [smul_smul] at h
    rw [(mul_left_mem_nonZeroDivisors_eq_zero_iff hr).1 (T.smul_u _ h), zero_smul]
  | m + 1, v, h => by
    refine (T.ext_iff').2 ⟨?_, ?_⟩
    · rw [map_zero]; exact smul_eq_zero_of_nzd hr (by rw [← map_smul, h, map_zero])
    · rw [map_zero]; exact smul_eq_zero_of_nzd hr (by rw [← map_smul, h, map_zero])

/-- The operator that multiplies a tensor of weight `k` by `qᵏ`. -/
def torus (q : Rˣ) : ∀ m, M m →ₗ[R] M m
  | 0 => LinearMap.id
  | m + 1 => (q : R) • (T.i₀ m ∘ₗ torus q m ∘ₗ T.p₀ m) + ((q⁻¹ : Rˣ) : R) • (T.i₁ m ∘ₗ torus q m ∘ₗ T.p₁ m)

/-- The raising operator. -/
def raise : ∀ m, M m →ₗ[R] M m
  | 0 => 0
  | m + 1 => (q : R) • (T.i₀ m ∘ₗ raise m ∘ₗ T.p₀ m) + T.i₀ m ∘ₗ T.p₁ m + ((q⁻¹ : Rˣ) : R) • (T.i₁ m ∘ₗ raise m ∘ₗ T.p₁ m)

/-- The lowering operator. -/
def lower : ∀ m, M m →ₗ[R] M m
  | 0 => 0
  | m + 1 => T.i₀ m ∘ₗ lower m ∘ₗ T.p₀ m + T.i₁ m ∘ₗ T.torus q⁻¹ m ∘ₗ T.p₀ m + T.i₁ m ∘ₗ lower m ∘ₗ T.p₁ m

/-- The projection to the tensors of weight `k`. -/
def proj : ∀ m, ℤ → M m →ₗ[R] M m
  | 0, k => if k = 0 then LinearMap.id else 0
  | m + 1, k => T.i₀ m ∘ₗ proj m (k - 1) ∘ₗ T.p₀ m + T.i₁ m ∘ₗ proj m (k + 1) ∘ₗ T.p₁ m

variable {m : ℕ}

@[simp] theorem p₀_torus (v : M (m + 1)) : T.p₀ m (T.torus q (m + 1) v) = (q : R) • T.torus q m (T.p₀ m v) := by simp [torus]
@[simp] theorem p₁_torus (v : M (m + 1)) : T.p₁ m (T.torus q (m + 1) v) = ((q⁻¹ : Rˣ) : R) • T.torus q m (T.p₁ m v) := by
  simp [torus]
@[simp] theorem p₀_raise (v : M (m + 1)) : T.p₀ m (T.raise q (m + 1) v) = (q : R) • T.raise q m (T.p₀ m v) + T.p₁ m v := by
  simp [raise]
@[simp] theorem p₁_raise (v : M (m + 1)) : T.p₁ m (T.raise q (m + 1) v) = ((q⁻¹ : Rˣ) : R) • T.raise q m (T.p₁ m v) := by
  simp [raise]
@[simp] theorem p₀_lower (v : M (m + 1)) : T.p₀ m (T.lower q (m + 1) v) = T.lower q m (T.p₀ m v) := by simp [lower]
@[simp] theorem p₁_lower (v : M (m + 1)) :
    T.p₁ m (T.lower q (m + 1) v) = T.torus q⁻¹ m (T.p₀ m v) + T.lower q m (T.p₁ m v) := by simp [lower]
@[simp] theorem p₀_proj (k : ℤ) (v : M (m + 1)) : T.p₀ m (T.proj (m + 1) k v) = T.proj m (k - 1) (T.p₀ m v) := by simp [proj]
@[simp] theorem p₁_proj (k : ℤ) (v : M (m + 1)) : T.p₁ m (T.proj (m + 1) k v) = T.proj m (k + 1) (T.p₁ m v) := by simp [proj]

theorem torus_proj : ∀ (m : ℕ) (k : ℤ) (v : M m), T.torus q m (T.proj m k v) = ((q ^ k : Rˣ) : R) • T.proj m k v
  | 0, k, v => by by_cases h : k = 0 <;> simp [proj, torus, h]
  | m + 1, k, v => T.ext_iff'.2 ⟨by
      rw [p₀_torus, p₀_proj, torus_proj m, map_smul, p₀_proj, smul_smul, ← Units.val_mul, ← zpow_one_add, add_sub_cancel], by
      rw [p₁_torus, p₁_proj, torus_proj m, map_smul, p₁_proj, smul_smul, ← Units.val_mul, ← zpow_neg_one, ← zpow_add,
        neg_add_cancel_comm_assoc]⟩

theorem proj_torus : ∀ (m : ℕ) (k : ℤ) (v : M m), T.proj m k (T.torus q m v) = ((q ^ k : Rˣ) : R) • T.proj m k v
  | 0, k, v => by by_cases h : k = 0 <;> simp [proj, torus, h]
  | m + 1, k, v => T.ext_iff'.2 ⟨by
      rw [p₀_proj, p₀_torus, map_smul, proj_torus m, map_smul, p₀_proj, smul_smul, ← Units.val_mul, ← zpow_one_add,
        add_sub_cancel], by
      rw [p₁_proj, p₁_torus, map_smul, proj_torus m, map_smul, p₁_proj, smul_smul, ← Units.val_mul, ← zpow_neg_one,
        ← zpow_add, neg_add_cancel_comm_assoc]⟩

theorem proj_raise : ∀ (m : ℕ) (k : ℤ) (v : M m), T.proj m (k + 2) (T.raise q m v) = T.raise q m (T.proj m k v)
  | 0, k, v => by simp [raise]
  | m + 1, k, v => T.ext_iff'.2 ⟨by
      rw [p₀_proj, p₀_raise, p₀_raise, p₀_proj, p₁_proj, map_add, map_smul, show k + 2 - 1 = k - 1 + 2 by ring, proj_raise m,
        show k - 1 + 2 = k + 1 by ring], by
      rw [p₁_proj, p₁_raise, p₁_raise, p₁_proj, map_smul, show k + 2 + 1 = k + 1 + 2 by ring, proj_raise m]⟩

theorem proj_lower : ∀ (m : ℕ) (k : ℤ) (v : M m), T.proj m (k - 2) (T.lower q m v) = T.lower q m (T.proj m k v)
  | 0, k, v => by simp [lower]
  | m + 1, k, v => T.ext_iff'.2 ⟨by
      rw [p₀_proj, p₀_lower, p₀_lower, p₀_proj, show k - 2 - 1 = k - 1 - 2 by ring, proj_lower m], by
      rw [p₁_proj, p₁_lower, p₁_lower, p₁_proj, p₀_proj, map_add, show k - 2 + 1 = k - 1 by ring, proj_torus, torus_proj,
        show k - 1 = k + 1 - 2 by ring, proj_lower m]⟩

theorem proj_proj : ∀ (m : ℕ) (k l : ℤ) (v : M m), T.proj m k (T.proj m l v) = if k = l then T.proj m l v else 0
  | 0, k, l, v => by
    by_cases h : k = l
    · subst h; by_cases h : k = 0 <;> simp [proj, h]
    · by_cases h1 : k = 0
      · subst h1; simp [proj, h, Ne.symm h]
      · simp [proj, h, h1]
  | m + 1, k, l, v => T.ext_iff'.2 ⟨by
      rw [p₀_proj, p₀_proj, proj_proj m, apply_ite (T.p₀ m), p₀_proj, map_zero]; simp, by
      rw [p₁_proj, p₁_proj, proj_proj m, apply_ite (T.p₁ m), p₁_proj, map_zero]; simp⟩

/-- A tensor with no component of any weight is zero. -/
theorem eq_zero_of_proj : ∀ {m : ℕ} {v : M m}, (∀ k, T.proj m k v = 0) → v = 0
  | 0, v, h => by simpa [proj] using h 0
  | m + 1, v, h => T.ext_iff'.2 ⟨by
      rw [map_zero]; exact eq_zero_of_proj fun k => by
        have := congrArg (T.p₀ m) (h (k + 1)); rwa [p₀_proj, map_zero, add_sub_cancel_right] at this, by
      rw [map_zero]; exact eq_zero_of_proj fun k => by
        have := congrArg (T.p₁ m) (h (k - 1)); rwa [p₁_proj, map_zero, sub_add_cancel] at this⟩

/-- The weights of tensors with `m` factors are the integers `k` with `|k| ≤ m` and the parity of `m`. -/
theorem proj_eq_zero : ∀ {m : ℕ} {k : ℤ} (v : M m), ((m : ℤ) < k ∨ k < -(m : ℤ) ∨ (m + k) % 2 = 1) → T.proj m k v = 0
  | 0, k, v, h => by
    have : k ≠ 0 := by rintro rfl; simp at h
    simp [proj, this]
  | m + 1, k, v, h => T.ext_iff'.2 ⟨by
      rw [p₀_proj, map_zero]; exact proj_eq_zero _ (by push_cast at h; omega), by
      rw [p₁_proj, map_zero]; exact proj_eq_zero _ (by push_cast at h; omega)⟩

theorem eq_zero_of_unit_smul {N : Type*} [AddCommGroup N] [Module R N] (u : Rˣ) {x : N} (h : (u : R) • x = 0) : x = 0 := by
  rw [← one_smul R x, ← u.inv_mul, mul_smul, h, smul_zero]

/-- The divided power `E⁽ʲ⁾` of the raising operator, defined over any commutative ring. -/
def divRaise : ∀ m, ℕ → (M m →ₗ[R] M m)
  | _, 0 => LinearMap.id
  | 0, _ + 1 => 0
  | m + 1, j + 1 => (q : R) ^ (j + 1) • (T.i₀ m ∘ₗ divRaise m (j + 1) ∘ₗ T.p₀ m) + T.i₀ m ∘ₗ divRaise m j ∘ₗ T.p₁ m +
      ((q⁻¹ : Rˣ) : R) ^ (j + 1) • (T.i₁ m ∘ₗ divRaise m (j + 1) ∘ₗ T.p₁ m)

@[simp] theorem divRaise_zero (m : ℕ) (v : M m) : T.divRaise q m 0 v = v := by cases m <;> rfl
@[simp] theorem p₀_divRaise (j : ℕ) (v : M (m + 1)) : T.p₀ m (T.divRaise q (m + 1) (j + 1) v) =
    (q : R) ^ (j + 1) • T.divRaise q m (j + 1) (T.p₀ m v) + T.divRaise q m j (T.p₁ m v) := by simp [divRaise]
theorem p₁_divRaise : ∀ (j : ℕ) (v : M (m + 1)), T.p₁ m (T.divRaise q (m + 1) j v) =
    ((q⁻¹ : Rˣ) : R) ^ j • T.divRaise q m j (T.p₁ m v)
  | 0, v => by simp
  | j + 1, v => by simp [divRaise]

theorem proj_divRaise : ∀ (m j : ℕ) (k : ℤ) (v : M m), T.proj m (k + 2 * j) (T.divRaise q m j v) = T.divRaise q m j (T.proj m k v)
  | m, 0, k, v => by simp
  | 0, j + 1, k, v => by simp [divRaise]
  | m + 1, j + 1, k, v => T.ext_iff'.2 ⟨by
      have h := proj_divRaise m j (k + 1) (T.p₁ m v)
      rw [show k + 1 + 2 * (j : ℤ) = k + 2 * ((j + 1 : ℕ) : ℤ) - 1 by push_cast; ring] at h
      rw [p₀_proj, p₀_divRaise, p₀_divRaise, p₀_proj, p₁_proj, map_add, map_smul, h,
        show k + 2 * ((j + 1 : ℕ) : ℤ) - 1 = k - 1 + 2 * ((j + 1 : ℕ) : ℤ) by ring, proj_divRaise m (j + 1)], by
      rw [p₁_proj, p₁_divRaise, p₁_divRaise, p₁_proj, map_smul,
        show k + 2 * ((j + 1 : ℕ) : ℤ) + 1 = k + 1 + 2 * ((j + 1 : ℕ) : ℤ) by ring, proj_divRaise m (j + 1)]⟩

/-- `(q - q⁻¹) E E⁽ʲ⁾ = (qʲ⁺¹ - q⁻ʲ⁻¹) E⁽ʲ⁺¹⁾`. -/
theorem raise_divRaise : ∀ (m j : ℕ) (v : M m), ((q : R) - ((q⁻¹ : Rˣ) : R)) • T.raise q m (T.divRaise q m j v) =
    ((q : R) ^ (j + 1) - ((q⁻¹ : Rˣ) : R) ^ (j + 1)) • T.divRaise q m (j + 1) v
  | 0, j, v => by simp [raise, divRaise]
  | m + 1, j, v => by
    have hq : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
    have hj : (q : R) ^ j * ((q⁻¹ : Rˣ) : R) ^ j = 1 := by rw [← mul_pow, hq, one_pow]
    have r1 := raise_divRaise m j (T.p₁ m v)
    have r0 := raise_divRaise m j (T.p₀ m v)
    refine T.ext_iff'.2 ⟨?_, ?_⟩
    · rcases j with _ | j
      · simp only [divRaise_zero, zero_add, pow_one, map_smul, p₀_raise, p₀_divRaise] at r0 ⊢
        linear_combination (norm := module) (q : R) • r0
      · have r2 := raise_divRaise m j (T.p₁ m v)
        simp only [map_smul, map_add, p₀_raise, p₀_divRaise, p₁_divRaise]
        linear_combination (norm := (simp only [pow_succ]; module)) (q : R) ^ (j + 1 + 1) • r0 + (q : R) • r2
    · simp only [map_smul, p₁_raise, p₁_divRaise]
      linear_combination (norm := (simp only [pow_succ]; module)) ((q⁻¹ : Rˣ) : R) ^ (j + 1) • r1

/-- The commutator of `E⁽ʲ⁺¹⁾` with the lowering operator on a tensor of weight `k`. -/
theorem divRaise_lower : ∀ (m j : ℕ) (k : ℤ) (v : M m), T.proj m k v = v →
    ((q : R) - ((q⁻¹ : Rˣ) : R)) • (T.divRaise q m (j + 1) (T.lower q m v) - T.lower q m (T.divRaise q m (j + 1) v)) =
      (((q ^ (k + j) : Rˣ) : R) - ((q ^ (-(k + j)) : Rˣ) : R)) • T.divRaise q m j v
  | 0, j, k, v, h => by
    by_cases hk : k = 0
    · rcases j with _ | j <;> simp [hk, divRaise, lower]
    · have : v = 0 := by rw [← h]; simp [proj, hk]
      simp [this]
  | m + 1, j, k, v, h => by
    have h0 : T.proj m (k - 1) (T.p₀ m v) = T.p₀ m v := by rw [← p₀_proj, h]
    have h1 : T.proj m (k + 1) (T.p₁ m v) = T.p₁ m v := by rw [← p₁_proj, h]
    have tor : ∀ (l : ℤ) (w : M m), T.proj m l w = w → T.torus q⁻¹ m w = ((q ^ (-l) : Rˣ) : R) • w := fun l w hw => by
      conv_lhs => rw [← hw]
      rw [torus_proj, hw, inv_zpow, zpow_neg]
    have t0 := tor _ _ h0
    have t1 : T.torus q⁻¹ m (T.divRaise q m (j + 1) (T.p₀ m v)) = _ :=
      tor (k - 1 + 2 * ((j + 1 : ℕ) : ℤ)) _ (by rw [proj_divRaise, h0])
    have t2 : T.torus q⁻¹ m (T.divRaise q m j (T.p₁ m v)) = _ := tor (k + 1 + 2 * (j : ℤ)) _ (by rw [proj_divRaise, h1])
    have r0 := divRaise_lower m j _ _ h0
    have r1 := divRaise_lower m j _ _ h1
    obtain ⟨A, hA⟩ : ∃ A : R, A = ((q ^ k : Rˣ) : R) := ⟨_, rfl⟩
    obtain ⟨B, hB⟩ : ∃ B : R, B = ((q ^ (-k) : Rˣ) : R) := ⟨_, rfl⟩
    obtain ⟨x, hx⟩ : ∃ x : R, x = (q : R) := ⟨_, rfl⟩
    obtain ⟨y, hy⟩ : ∃ y : R, y = ((q⁻¹ : Rˣ) : R) := ⟨_, rfl⟩
    obtain ⟨X, hX⟩ : ∃ X : R, X = (q : R) ^ j := ⟨_, rfl⟩
    obtain ⟨Y, hY⟩ : ∃ Y : R, Y = ((q⁻¹ : Rˣ) : R) ^ j := ⟨_, rfl⟩
    have hq : x * y = 1 := by rw [hx, hy]; exact q.mul_inv
    have hj : X * Y = 1 := by rw [hX, hY, ← mul_pow, ← hx, ← hy, hq, one_pow]
    have up : ((q ^ (j : ℤ) : Rˣ) : R) = X := by rw [hX, zpow_natCast, Units.val_pow_eq_pow_val]
    have dn : ((q ^ (-(j : ℤ)) : Rˣ) : R) = Y := by
      rw [hY, zpow_neg, zpow_natCast, ← inv_pow, Units.val_pow_eq_pow_val]
    have e1 : ((q ^ (1 : ℤ) : Rˣ) : R) = x := by rw [zpow_one, hx]
    have e2 : ((q ^ (-1 : ℤ) : Rˣ) : R) = y := by rw [zpow_neg_one, hy]
    rw [show -(k - 1) = -k + 1 by ring, zpow_add, Units.val_mul, ← hB, e1] at t0
    rw [show -(k - 1 + 2 * ((j + 1 : ℕ) : ℤ)) = -k + -j + -j + -1 by push_cast; ring, zpow_add, zpow_add, zpow_add,
      Units.val_mul, Units.val_mul, Units.val_mul, ← hB, dn, e2] at t1
    rw [show -(k + 1 + 2 * (j : ℤ)) = -k + -j + -j + -1 by ring, zpow_add, zpow_add, zpow_add,
      Units.val_mul, Units.val_mul, Units.val_mul, ← hB, dn, e2] at t2
    rw [show k - 1 + (j : ℤ) = k + j + -1 by ring, show -(k + (j : ℤ) + -1) = -k + -j + 1 by ring, zpow_add, zpow_add,
      zpow_add, zpow_add, Units.val_mul, Units.val_mul, Units.val_mul, Units.val_mul, ← hA, ← hB, up, dn, e1, e2,
      ← hx, ← hy] at r0
    rw [show k + 1 + (j : ℤ) = k + j + 1 by ring, show -(k + (j : ℤ) + 1) = -k + -j + -1 by ring, zpow_add, zpow_add,
      zpow_add, zpow_add, Units.val_mul, Units.val_mul, Units.val_mul, Units.val_mul, ← hA, ← hB, up, dn, e1, e2,
      ← hx, ← hy] at r1
    rw [show -(k + (j : ℤ)) = -k + -j by ring, zpow_add, zpow_add, Units.val_mul, Units.val_mul, ← hA, ← hB, up, dn]
    refine T.ext_iff'.2 ⟨?_, ?_⟩
    · rcases j with _ | j
      · have X1 : X = 1 := by rw [hX, pow_zero]
        have Y1 : Y = 1 := by rw [hY, pow_zero]
        simp only [map_smul, map_sub, map_add, p₀_divRaise, p₀_lower, p₁_lower, t0, divRaise_zero, zero_add, pow_one, ← hx,
          ← hy, X1, Y1] at r0 ⊢
        linear_combination (norm := module) x • r0 + (A - B) • (hq • T.p₀ m v)
      · have r2 := divRaise_lower m j _ _ h1
        have Xs : X = x ^ (j + 1) := by rw [hX, hx]
        rw [show k + 1 + (j : ℤ) = k + ((j + 1 : ℕ) : ℤ) by push_cast; ring, show -(k + ((j + 1 : ℕ) : ℤ)) =
          -k + -((j + 1 : ℕ) : ℤ) by ring, zpow_add, zpow_add, Units.val_mul, Units.val_mul, ← hA, ← hB, up, dn, ← hx,
          ← hy] at r2
        simp only [map_smul, map_sub, map_add, p₀_divRaise, p₀_lower, p₁_lower, t0, ← hx, ← hy, pow_succ x (j + 1), ← Xs]
        linear_combination (norm := module) (X * x) • r0 + r2 +
          (A * X * X - B) • (hq • T.divRaise q m (j + 1) (T.p₀ m v)) -
          (B * x * x - B) • (hj • T.divRaise q m (j + 1) (T.p₀ m v))
    · have Xs : X = x ^ j := by rw [hX, hx]
      have Ys : Y = y ^ j := by rw [hY, hy]
      simp only [map_smul, map_sub, map_add, p₁_divRaise, p₀_divRaise, p₁_lower, t0, t1, t2, ← hx, ← hy, pow_succ x j,
        pow_succ y j, ← Xs, ← Ys]
      linear_combination (norm := module) (Y * y) • r1 + (A * X * Y - B * Y * Y) • (hq • T.divRaise q m j (T.p₁ m v)) -
        (B * Y * y * x * (x - y)) • (hj • T.divRaise q m (j + 1) (T.p₀ m v))

/-- A tensor of weight `-w < 0` that all `E⁽ʲ⁾` with `j ≥ w` kill is zero. There is no condition on `q`. -/
theorem eq_zero_of_divRaise : ∀ {m w : ℕ}, 1 ≤ w → ∀ {v : M m}, T.proj m (-w) v = v → (∀ j, w ≤ j → T.divRaise q m j v = 0) →
    v = 0
  | 0, w, hw, v, hv, _ => by rw [← hv]; exact T.proj_eq_zero _ (by push_cast; omega)
  | m + 1, w, hw, v, hv, h => by
    have w0 : T.proj m (-((w + 1 : ℕ) : ℤ)) (T.p₀ m v) = T.p₀ m v := by
      rw [show -((w + 1 : ℕ) : ℤ) = -w - 1 by push_cast; ring, ← p₀_proj, hv]
    have w1 : T.proj m (-w + 1) (T.p₁ m v) = T.p₁ m v := by rw [← p₁_proj, hv]
    have y0 : ∀ j, w ≤ j → T.divRaise q m j (T.p₁ m v) = 0 := fun j hj => by
      have := congrArg (T.p₁ m) (h j hj)
      rw [p₁_divRaise, map_zero, ← Units.val_pow_eq_pow_val] at this
      exact eq_zero_of_unit_smul _ this
    have x1 : ∀ j, w ≤ j + 1 → (q : R) ^ (j + 1) • T.divRaise q m (j + 1) (T.p₀ m v) + T.divRaise q m j (T.p₁ m v) = 0 :=
      fun j hj => by rw [← p₀_divRaise, h _ hj, map_zero]
    have x0 : T.p₀ m v = 0 := eq_zero_of_divRaise (Nat.le_add_left 1 w) w0 fun j hj => by
      obtain ⟨j, rfl⟩ : ∃ i, j = i + 1 := ⟨j - 1, by omega⟩
      have := x1 j (by omega)
      rw [y0 j (by omega), add_zero, ← Units.val_pow_eq_pow_val] at this
      exact eq_zero_of_unit_smul _ this
    have y1 : ∀ j, w ≤ j + 1 → T.divRaise q m j (T.p₁ m v) = 0 := fun j hj => by
      have := x1 j hj
      rwa [x0, map_zero, smul_zero, zero_add] at this
    refine T.ext_iff'.2 ⟨by rw [x0, map_zero], ?_⟩
    rw [map_zero]
    obtain ⟨w, rfl⟩ : ∃ i, w = i + 1 := ⟨w - 1, by omega⟩
    rcases w with _ | w
    · simpa using y1 0 le_rfl
    · exact eq_zero_of_divRaise (Nat.le_add_left 1 w)
        (by rwa [show -((w + 1 + 1 : ℕ) : ℤ) + 1 = -((w + 1 : ℕ) : ℤ) by push_cast; ring] at w1) fun j hj => y1 j (by omega)

/-- **Highest-weight vectors.** Let `P m k` be submodules of `M m` that contain `u` for `m = k = 0`, are kept by `x ↦ x ⊗ e₀`,
and in which every `y` in `P m (k + 1)` is the second coordinate of a highest-weight vector in `P (m + 1) k`. Then every tensor
of weight `k ≥ 0` that all divided powers of the raising operator kill is in `P m k`. -/
theorem mem_of_divRaise {P : ∀ m : ℕ, ℕ → Submodule R (M m)} (hu : T.u ∈ P 0 0) (h0 : ∀ m k x, x ∈ P m k → T.i₀ m x ∈ P (m + 1) (k + 1))
    (h1 : ∀ m k y, y ∈ P m (k + 1) →
      ∃ z ∈ P (m + 1) k, T.p₁ m z = y ∧ T.proj (m + 1) k z = z ∧ ∀ j, T.divRaise q (m + 1) (j + 1) z = 0) :
    ∀ {m k : ℕ} {v : M m}, T.proj m k v = v → (∀ j, T.divRaise q m (j + 1) v = 0) → v ∈ P m k
  | 0, k, v, hv, _ => by
    obtain ⟨r, rfl⟩ := T.exists_smul v
    rcases k with _ | k
    · exact (P 0 0).smul_mem r hu
    · rw [← hv, T.proj_eq_zero _ (by push_cast; omega)]; exact Submodule.zero_mem _
  | m + 1, k, v, hv, hE => by
    have w1 : T.proj m (k + 1 : ℕ) (T.p₁ m v) = T.p₁ m v := by rw [Nat.cast_succ, ← p₁_proj, hv]
    have e1 : ∀ j, T.divRaise q m (j + 1) (T.p₁ m v) = 0 := fun j => by
      have := congrArg (T.p₁ m) (hE j)
      rw [p₁_divRaise, map_zero, ← Units.val_pow_eq_pow_val] at this
      exact eq_zero_of_unit_smul _ this
    obtain ⟨z, hz, z1, z2, z3⟩ := h1 m k _ (mem_of_divRaise hu h0 h1 w1 e1)
    have w2 : T.proj (m + 1) k (v - z) = v - z := by rw [map_sub, hv, z2]
    have p1 : T.p₁ m (v - z) = 0 := by rw [map_sub, z1, sub_self]
    have p2 : ∀ j, T.divRaise q m (j + 1) (T.p₀ m (v - z)) = 0 := fun j => by
      have := congrArg (T.p₀ m) (show T.divRaise q (m + 1) (j + 1) (v - z) = 0 by rw [map_sub, hE, z3, sub_zero])
      rw [p₀_divRaise, map_zero, p1, map_zero, add_zero, ← Units.val_pow_eq_pow_val] at this
      exact eq_zero_of_unit_smul _ this
    have p3 : T.proj m (k - 1) (T.p₀ m (v - z)) = T.p₀ m (v - z) := by rw [← p₀_proj, w2]
    have : v - z ∈ P (m + 1) k := by
      rw [← T.sum_eq m (v - z), p1, map_zero, add_zero]
      rcases k with _ | k
      · have p4 : T.proj m (-(1 : ℕ)) (T.p₀ m (v - z)) = T.p₀ m (v - z) := by rwa [Nat.cast_zero, zero_sub] at p3
        rw [T.eq_zero_of_divRaise q le_rfl p4 fun j hj => by
          obtain ⟨j, rfl⟩ : ∃ i, j = i + 1 := ⟨j - 1, by omega⟩
          exact p2 j, map_zero]
        exact Submodule.zero_mem _
      · exact h0 m k _ (mem_of_divRaise hu h0 h1 (by rwa [Nat.cast_succ, add_sub_cancel_right] at p3) p2)
    simpa using Submodule.add_mem _ this hz

include T in
theorem eq_zero_of_smul_smul {c d : R} (h : ∀ z : R, c * z = 0 → d * z = 0 → z = 0) : ∀ {m : ℕ} {v : M m}, c • v = 0 → d • v = 0 → v = 0
  | 0, v, h1, h2 => by
    obtain ⟨s, rfl⟩ := T.exists_smul v
    rw [smul_smul] at h1 h2
    rw [h s (T.smul_u _ h1) (T.smul_u _ h2), zero_smul]
  | m + 1, v, h1, h2 => by
    refine (T.ext_iff').2 ⟨?_, ?_⟩ <;> rw [map_zero]
    · exact eq_zero_of_smul_smul h (by rw [← map_smul, h1, map_zero]) (by rw [← map_smul, h2, map_zero])
    · exact eq_zero_of_smul_smul h (by rw [← map_smul, h1, map_zero]) (by rw [← map_smul, h2, map_zero])

theorem lower_iterate_succ (s : ℕ) (v : M m) : (T.lower q m)^[s + 1] v = T.lower q m ((T.lower q m)^[s] v) :=
  Function.iterate_succ_apply' _ _ _

theorem lower_iterate_smul (c : R) (s : ℕ) (v : M m) : (T.lower q m)^[s] (c • v) = c • (T.lower q m)^[s] v := by
  induction s with
  | zero => rfl
  | succ s ih => rw [lower_iterate_succ, ih, map_smul, lower_iterate_succ]

theorem lower_iterate_zero (s : ℕ) : (T.lower q m)^[s] 0 = 0 := by
  simpa only [zero_smul] using T.lower_iterate_smul q 0 s 0

theorem p₀_lower_iterate (s : ℕ) (v : M (m + 1)) : T.p₀ m ((T.lower q (m + 1))^[s] v) = (T.lower q m)^[s] (T.p₀ m v) := by
  induction s with
  | zero => rfl
  | succ s ih => rw [lower_iterate_succ, p₀_lower, ih, lower_iterate_succ]

theorem proj_lower_iterate {k : ℤ} {v : M m} (h : T.proj m k v = v) (s : ℕ) :
    T.proj m (k - 2 * s) ((T.lower q m)^[s] v) = (T.lower q m)^[s] v := by
  induction s with
  | zero => simpa using h
  | succ s ih => rw [lower_iterate_succ, show k - 2 * ((s + 1 : ℕ) : ℤ) = k - 2 * s - 2 by push_cast; ring, proj_lower, ih]

theorem p₁_lower_iterate {k : ℤ} {v : M (m + 1)} (h : T.proj m k (T.p₀ m v) = T.p₀ m v) (s : ℕ) :
    T.p₁ m ((T.lower q (m + 1))^[s + 1] v) = (T.lower q m)^[s + 1] (T.p₁ m v) +
      (((q ^ (-k) : Rˣ) : R) * ∑ i ∈ Finset.range (s + 1), ((q : R) ^ 2) ^ i) • (T.lower q m)^[s] (T.p₀ m v) := by
  have ht : ∀ s : ℕ, T.torus q⁻¹ m ((T.lower q m)^[s] (T.p₀ m v)) =
      (((q ^ (-k) : Rˣ) : R) * ((q : R) ^ 2) ^ s) • (T.lower q m)^[s] (T.p₀ m v) := fun s => by
    conv_lhs => rw [← T.proj_lower_iterate q h s]
    rw [torus_proj, T.proj_lower_iterate q h s, inv_zpow, ← zpow_neg, show -(k - 2 * (s : ℤ)) = -k + ((2 * s : ℕ) : ℤ) by
      push_cast; ring, zpow_add, Units.val_mul, zpow_natCast, Units.val_pow_eq_pow_val, pow_mul]
  induction s with
  | zero =>
    have := ht 0
    simp only [Function.iterate_zero, id_eq, pow_zero, mul_one] at this
    simp [this, add_comm]
  | succ s ih =>
    rw [lower_iterate_succ, p₁_lower, ih, p₀_lower_iterate, ht, map_add, map_smul, ← lower_iterate_succ,
      ← lower_iterate_succ, Finset.sum_range_succ _ (s + 1)]
    module

/-- **The lowering operator is injective on positive weights.** Let `v` have `a` factors `e₁` in each term, with `2a + s ≤ m`,
and let the `s`-th power of the lowering operator kill `v`. If `c v = 0` and no nonzero scalar is killed by `c` and some
`q²ⁱ - 1` with `1 ≤ i ≤ a + s`, then `v = 0`. -/
theorem eq_zero_of_lower_iterate {c : R} : ∀ {m a s : ℕ}, 2 * a + s ≤ m →
    (∀ i : ℕ, 1 ≤ i → i ≤ a + s → ∀ z : R, c * z = 0 → ((q : R) ^ (2 * i) - 1) * z = 0 → z = 0) → ∀ {v : M m}, c • v = 0 →
      T.proj m (m - 2 * a) v = v → (T.lower q m)^[s] v = 0 → v = 0
  | _, _, 0, _, _, _, _, _, h => h
  | 0, _, s + 1, hm, _, _, _, _, _ => by omega
  | m + 1, a, s + 1, hm, H, v, hc, hv, h => by
    have w0 : T.proj m (m - 2 * a) (T.p₀ m v) = T.p₀ m v := by
      rw [show (m : ℤ) - 2 * a = ((m + 1 : ℕ) : ℤ) - 2 * a - 1 by push_cast; ring, ← p₀_proj, hv]
    have w1 : T.proj m (((m + 1 : ℕ) : ℤ) - 2 * a + 1) (T.p₁ m v) = T.p₁ m v := by rw [← p₁_proj, hv]
    have c0 : c • T.p₀ m v = 0 := by rw [← map_smul, hc, map_zero]
    have c1 : c • T.p₁ m v = 0 := by rw [← map_smul, hc, map_zero]
    have x0 : (T.lower q m)^[s + 1] (T.p₀ m v) = 0 := by rw [← p₀_lower_iterate, h, map_zero]
    have y0 := T.p₁_lower_iterate q w0 s
    rw [h, map_zero] at y0
    have y : T.p₁ m v = 0 := by
      rcases a with _ | a
      · rw [← w1]; exact T.proj_eq_zero _ (by push_cast; omega)
      · refine eq_zero_of_lower_iterate (a := a) (s := s + 1 + 1) (by omega) (fun i i1 i2 => H i i1 (by omega)) c1 ?_ ?_
        · rwa [show ((m + 1 : ℕ) : ℤ) - 2 * ((a + 1 : ℕ) : ℤ) + 1 = m - 2 * a by push_cast; ring] at w1
        · have := congrArg (T.lower q m) y0
          rw [map_zero, map_add, map_smul, ← lower_iterate_succ, ← lower_iterate_succ, x0, smul_zero, add_zero] at this
          exact this.symm
    have x1 : (T.lower q m)^[s] (T.p₀ m v) = 0 := by
      refine T.eq_zero_of_smul_smul (H (s + 1) (by omega) (by omega)) ?_ ?_
      · rw [← lower_iterate_smul, c0, lower_iterate_zero]
      · rw [y, lower_iterate_zero, zero_add, mul_smul] at y0
        replace y0 := eq_zero_of_unit_smul _ y0.symm
        rw [pow_mul, ← geom_sum_mul, mul_comm, mul_smul, y0, smul_zero]
    refine T.ext_iff'.2 ⟨?_, by rw [y, map_zero]⟩
    rw [map_zero]
    exact eq_zero_of_lower_iterate (by omega) (fun i i1 i2 => H i i1 (by omega)) c0 w0 x1

/-- The map `x ↦ x ⊗ (e₀ ⊗ e₁ - q⁻¹ e₁ ⊗ e₀)`. -/
def cupLast (m : ℕ) : M m →ₗ[R] M (m + 1 + 1) :=
  T.i₁ (m + 1) ∘ₗ T.i₀ m - ((q⁻¹ : Rˣ) : R) • (T.i₀ (m + 1) ∘ₗ T.i₁ m)

/-- The contraction of the last two factors with the form that is `1` at `e₀ ⊗ e₁`, `-q⁻¹` at `e₁ ⊗ e₀` and `0` at `e₀ ⊗ e₀` and
`e₁ ⊗ e₁`. -/
def capLast (m : ℕ) : M (m + 1 + 1) →ₗ[R] M m :=
  T.p₀ m ∘ₗ T.p₁ (m + 1) - ((q⁻¹ : Rˣ) : R) • (T.p₁ m ∘ₗ T.p₀ (m + 1))

/-- The map `f ⊗ 1`. -/
def whisker {a b : ℕ} (f : M a →ₗ[R] M b) : M (a + 1) →ₗ[R] M (b + 1) := T.i₀ b ∘ₗ f ∘ₗ T.p₀ a + T.i₁ b ∘ₗ f ∘ₗ T.p₁ a

/-- The planar maps: the linear combinations of composites of the maps `1 ⊗ cup ⊗ 1` and `1 ⊗ cap ⊗ 1`. -/
inductive Planar : ∀ {a b : ℕ}, (M a →ₗ[R] M b) → Prop
  | zero (a b : ℕ) : Planar (0 : M a →ₗ[R] M b)
  | id (a : ℕ) : Planar (LinearMap.id : M a →ₗ[R] M a)
  | cup (a : ℕ) : Planar (T.cupLast q a)
  | cap (a : ℕ) : Planar (T.capLast q a)
  | whisker {a b : ℕ} {f : M a →ₗ[R] M b} : Planar f → Planar (T.whisker f)
  | comp {a b c : ℕ} {f : M a →ₗ[R] M b} {g : M b →ₗ[R] M c} : Planar f → Planar g → Planar (g ∘ₗ f)
  | add {a b : ℕ} {f g : M a →ₗ[R] M b} : Planar f → Planar g → Planar (f + g)
  | smul {a b : ℕ} (r : R) {f : M a →ₗ[R] M b} : Planar f → Planar (r • f)

/-- A map that commutes with the torus, the raising and the lowering operator. -/
structure Equivariant {a b : ℕ} (f : M a →ₗ[R] M b) : Prop where
  torus : ∀ v, T.torus q b (f v) = f (T.torus q a v)
  raise : ∀ v, T.raise q b (f v) = f (T.raise q a v)
  lower : ∀ v, T.lower q b (f v) = f (T.lower q a v)

variable {T q}

@[simp] theorem p₀_whisker {a b : ℕ} (f : M a →ₗ[R] M b) (v : M (a + 1)) : T.p₀ b (T.whisker f v) = f (T.p₀ a v) := by
  simp [whisker]
@[simp] theorem p₁_whisker {a b : ℕ} (f : M a →ₗ[R] M b) (v : M (a + 1)) : T.p₁ b (T.whisker f v) = f (T.p₁ a v) := by
  simp [whisker]

theorem torus_inv_torus : ∀ (m : ℕ) (v : M m), T.torus q⁻¹ m (T.torus q m v) = v
  | 0, v => rfl
  | m + 1, v => T.ext_iff'.2 ⟨by
      rw [p₀_torus, p₀_torus, map_smul, torus_inv_torus m, smul_smul, q.inv_mul, one_smul], by
      rw [p₁_torus, p₁_torus, map_smul, torus_inv_torus m, smul_smul, inv_inv, q.mul_inv, one_smul]⟩

theorem Equivariant.torus_inv {a b : ℕ} {f : M a →ₗ[R] M b} (hf : T.Equivariant q f) (v : M a) :
    T.torus q⁻¹ b (f v) = f (T.torus q⁻¹ a v) := by
  have h : T.torus q a (T.torus q⁻¹ a v) = v := by
    have := torus_inv_torus (T := T) (q := q⁻¹) a v
    rwa [inv_inv] at this
  conv_lhs => rw [← h]
  rw [← hf.torus, torus_inv_torus]

theorem Equivariant.whisker {a b : ℕ} {f : M a →ₗ[R] M b} (hf : T.Equivariant q f) : T.Equivariant q (T.whisker f) where
  torus v := T.ext_iff'.2 ⟨by simp [hf.torus], by simp [hf.torus]⟩
  raise v := T.ext_iff'.2 ⟨by simp [hf.raise], by simp [hf.raise]⟩
  lower v := T.ext_iff'.2 ⟨by simp [hf.lower], by simp [hf.lower, hf.torus_inv]⟩

theorem Equivariant.comp {a b c : ℕ} {f : M a →ₗ[R] M b} {g : M b →ₗ[R] M c} (hf : T.Equivariant q f) (hg : T.Equivariant q g) :
    T.Equivariant q (g ∘ₗ f) where
  torus v := by simp [hf.torus, hg.torus]
  raise v := by simp [hf.raise, hg.raise]
  lower v := by simp [hf.lower, hg.lower]

theorem equivariant_cupLast (m : ℕ) : T.Equivariant q (T.cupLast q m) where
  torus v := by
    refine T.ext_iff'.2 ⟨T.ext_iff'.2 ⟨?_, ?_⟩, T.ext_iff'.2 ⟨?_, ?_⟩⟩ <;> simp [cupLast, smul_smul]
  raise v := by
    refine T.ext_iff'.2 ⟨T.ext_iff'.2 ⟨?_, ?_⟩, T.ext_iff'.2 ⟨?_, ?_⟩⟩ <;> simp [cupLast, smul_smul]
  lower v := by
    refine T.ext_iff'.2 ⟨T.ext_iff'.2 ⟨?_, ?_⟩, T.ext_iff'.2 ⟨?_, ?_⟩⟩ <;> simp [cupLast, smul_smul]

theorem equivariant_capLast (m : ℕ) : T.Equivariant q (T.capLast q m) where
  torus v := by simp [capLast, smul_smul, mul_comm]
  raise v := by simp [capLast, smul_smul]
  lower v := by simp [capLast]

theorem Planar.equivariant {a b : ℕ} {f : M a →ₗ[R] M b} (hf : T.Planar q f) : T.Equivariant q f := by
  induction hf with
  | zero a b => exact ⟨fun _ => by simp, fun _ => by simp, fun _ => by simp⟩
  | id a => exact ⟨fun _ => rfl, fun _ => rfl, fun _ => rfl⟩
  | cup a => exact equivariant_cupLast a
  | cap a => exact equivariant_capLast a
  | whisker _ ih => exact ih.whisker
  | comp _ _ ih ih' => exact ih.comp ih'
  | add _ _ ih ih' => exact ⟨fun v => by simp [ih.torus, ih'.torus], fun v => by simp [ih.raise, ih'.raise], fun v => by
      simp [ih.lower, ih'.lower]⟩
  | smul r _ ih => exact ⟨fun v => by simp [ih.torus], fun v => by simp [ih.raise], fun v => by simp [ih.lower]⟩

theorem proj_whisker {a b : ℕ} {f : M a →ₗ[R] M b} (hf : ∀ k v, T.proj b k (f v) = f (T.proj a k v)) (k : ℤ) (v : M (a + 1)) :
    T.proj (b + 1) k (T.whisker f v) = T.whisker f (T.proj (a + 1) k v) := T.ext_iff'.2 ⟨by simp [hf], by simp [hf]⟩

/-- Planar maps keep the weight. -/
theorem Planar.proj {a b : ℕ} {f : M a →ₗ[R] M b} (hf : T.Planar q f) :
    ∀ k v, T.proj b k (f v) = f (T.proj a k v) := by
  induction hf with
  | zero a b => exact fun _ _ => by simp
  | id a => exact fun _ _ => rfl
  | cup a => exact fun k v => T.ext_iff'.2 ⟨T.ext_iff'.2 ⟨by simp [cupLast], by simp [cupLast]⟩,
      T.ext_iff'.2 ⟨by simp [cupLast], by simp [cupLast]⟩⟩
  | cap a => exact fun k v => by simp [capLast]
  | whisker _ ih => exact proj_whisker ih
  | comp _ _ ih ih' => exact fun k v => by simp [ih, ih']
  | add _ _ ih ih' => exact fun k v => by simp [ih, ih']
  | smul r _ ih => exact fun k v => by simp [ih]

/-- Planar maps commute with the divided powers of the raising operator. -/
theorem Planar.divRaise {a b : ℕ} {f : M a →ₗ[R] M b} (hf : T.Planar q f) :
    ∀ j v, T.divRaise q b j (f v) = f (T.divRaise q a j v) := by
  have hq : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  have hj : ∀ j : ℕ, (q : R) ^ j * ((q⁻¹ : Rˣ) : R) ^ j = 1 := fun j => by rw [← mul_pow, hq, one_pow]
  induction hf with
  | zero a b => exact fun _ _ => by simp
  | id a => exact fun _ _ => rfl
  | cup a =>
    intro j v
    rcases j with _ | _ | j
    · simp
    · refine T.ext_iff'.2 ⟨T.ext_iff'.2 ⟨?_, ?_⟩, T.ext_iff'.2 ⟨?_, ?_⟩⟩ <;>
        simp [cupLast, p₁_divRaise, smul_smul]
    · refine T.ext_iff'.2 ⟨T.ext_iff'.2 ⟨?_, ?_⟩, T.ext_iff'.2 ⟨?_, ?_⟩⟩ <;>
        simp [cupLast, p₁_divRaise, smul_smul]
      · linear_combination (norm := (simp only [pow_succ]; module)) (-(q : R) ^ (j + 1)) • (hq • T.divRaise q a (j + 1) v)
      · linear_combination (norm := module) ((q⁻¹ : Rˣ) : R) • (hj (j + 1 + 1) • T.divRaise q a (j + 1 + 1) v)
      · linear_combination (norm := module) hj (j + 1 + 1) • T.divRaise q a (j + 1 + 1) v
  | cap a =>
    intro j v
    rcases j with _ | j
    · simp
    · simp [capLast, p₁_divRaise, smul_smul]
      linear_combination (norm := (simp only [pow_succ]; module)) (-1 : R) • (hj (j + 1) • T.divRaise q a (j + 1) (T.p₀ a (T.p₁ (a + 1) v))) +
        ((q⁻¹ : Rˣ) : R) • (hj (j + 1) • T.divRaise q a (j + 1) (T.p₁ a (T.p₀ (a + 1) v)))
  | whisker _ ih => exact fun j v => T.ext_iff'.2 ⟨by cases j <;> simp [ih], by simp [p₁_divRaise, ih]⟩
  | comp _ _ ih ih' => exact fun k v => by simp [ih, ih']
  | add _ _ ih ih' => exact fun k v => by simp [ih, ih']
  | smul r _ ih => exact fun k v => by simp [ih]

variable (T) in
/-- The tensor `e₀ ⊗ ⋯ ⊗ e₀`. -/
def top : ∀ m, M m
  | 0 => T.u
  | m + 1 => T.i₀ m (top m)

theorem divRaise_top : ∀ m j, T.divRaise q m (j + 1) (T.top m) = 0
  | 0, _ => rfl
  | m + 1, j => T.ext_iff'.2 ⟨by simp [top, divRaise_top m], by simp [top, p₁_divRaise]⟩

theorem proj_top : ∀ m, T.proj m m (T.top m) = T.top m
  | 0 => by simp [TensorTower.proj]
  | m + 1 => T.ext_iff'.2 ⟨by simp [top, proj_top m], by simp [top]⟩

variable (T q) in
/-- The images of `e₀ ⊗ ⋯ ⊗ e₀` under the planar maps. -/
def planarImage (m k : ℕ) : Submodule R (M m) where
  carrier := {v | ∃ f : M k →ₗ[R] M m, T.Planar q f ∧ f (T.top k) = v}
  add_mem' := fun ⟨f, hf, h1⟩ ⟨g, hg, h2⟩ => ⟨f + g, hf.add hg, by rw [LinearMap.add_apply, h1, h2]⟩
  zero_mem' := ⟨0, .zero _ _, rfl⟩
  smul_mem' := fun r _ ⟨f, hf, h1⟩ => ⟨r • f, hf.smul r, by rw [LinearMap.smul_apply, h1]⟩

/-- **Highest-weight vectors come from planar maps.** A tensor of weight `k ≥ 0` that all divided powers of the raising operator
kill is the image of `e₀ ⊗ ⋯ ⊗ e₀` under a planar map. There is no condition on the ring or on `q`. -/
theorem mem_planarImage_of_divRaise {m k : ℕ} {v : M m} (hv : T.proj m k v = v) (hE : ∀ j, T.divRaise q m (j + 1) v = 0) :
    v ∈ T.planarImage q m k := by
  refine T.mem_of_divRaise q (P := T.planarImage q) ⟨_, .id 0, rfl⟩ ?_ ?_ hv hE
  · rintro m k _ ⟨f, hf, rfl⟩
    exact ⟨T.whisker f, hf.whisker, T.ext_iff'.2 ⟨by simp [top], by simp [top]⟩⟩
  · rintro m k _ ⟨f, hf, rfl⟩
    have hg : T.Planar q (T.whisker f ∘ₗ T.cupLast q k) := (Planar.cup k).comp hf.whisker
    refine ⟨_, ⟨_, hg, rfl⟩, by simp [cupLast, top], ?_, fun j => ?_⟩
    · rw [hg.proj, proj_top]
    · rw [hg.divRaise, divRaise_top, map_zero]

/-- The tower with the two basis vectors exchanged. -/
def flip (T : TensorTower R M) : TensorTower R M where
  i₀ := T.i₁
  i₁ := T.i₀
  p₀ := T.p₁
  p₁ := T.p₀
  p₀_i₀ := T.p₁_i₁
  p₀_i₁ := T.p₁_i₀
  p₁_i₀ := T.p₀_i₁
  p₁_i₁ := T.p₀_i₀
  sum_eq m v := (add_comm _ _).trans (T.sum_eq m v)
  u := T.u
  exists_smul := T.exists_smul
  smul_u := T.smul_u

theorem flip_torus : ∀ (m : ℕ) (v : M m), T.flip.torus q⁻¹ m v = T.torus q m v
  | 0, v => rfl
  | m + 1, v => T.ext_iff'.2 ⟨by
      rw [show T.p₀ m (T.flip.torus q⁻¹ (m + 1) v) = _ from T.flip.p₁_torus q⁻¹ v, flip_torus m, p₀_torus, inv_inv]; rfl, by
      rw [show T.p₁ m (T.flip.torus q⁻¹ (m + 1) v) = _ from T.flip.p₀_torus q⁻¹ v, flip_torus m, p₁_torus]; rfl⟩

theorem flip_proj : ∀ (m : ℕ) (k : ℤ) (v : M m), T.flip.proj m (-k) v = T.proj m k v
  | 0, k, v => by simp [TensorTower.proj]
  | m + 1, k, v => T.ext_iff'.2 ⟨by
      rw [show T.p₀ m (T.flip.proj (m + 1) (-k) v) = _ from T.flip.p₁_proj (-k) v, show -k + 1 = -(k - 1) by ring,
        flip_proj m, p₀_proj]; rfl, by
      rw [show T.p₁ m (T.flip.proj (m + 1) (-k) v) = _ from T.flip.p₀_proj (-k) v, show -k - 1 = -(k + 1) by ring,
        flip_proj m, p₁_proj]; rfl⟩

/-- The raising operator is, up to the torus, the lowering operator of the exchanged tower for `q⁻¹`. -/
theorem raise_torus_inv : ∀ (m : ℕ) (v : M m), T.raise q m (T.torus q⁻¹ m v) = (q : R) • T.flip.lower q⁻¹ m v
  | 0, v => by simp [TensorTower.raise, TensorTower.lower]
  | m + 1, v => T.ext_iff'.2 ⟨by
      rw [map_smul, show T.p₀ m (T.flip.lower q⁻¹ (m + 1) v) = _ from T.flip.p₁_lower q⁻¹ v, p₀_raise, p₀_torus, p₁_torus,
        map_smul, raise_torus_inv m, show T.flip.torus q⁻¹⁻¹ m = T.torus q⁻¹ m from LinearMap.ext (flip_torus (q := q⁻¹) m),
        inv_inv]
      change _ = (q : R) • (T.torus q⁻¹ m (T.p₁ m v) + T.flip.lower q⁻¹ m (T.p₀ m v))
      linear_combination (norm := module) (q : R) • (q.mul_inv • T.flip.lower q⁻¹ m (T.p₀ m v)), by
      rw [map_smul, show T.p₁ m (T.flip.lower q⁻¹ (m + 1) v) = _ from T.flip.p₀_lower q⁻¹ v, p₁_raise, p₁_torus,
        map_smul, raise_torus_inv m, inv_inv, smul_smul, q.inv_mul, one_smul]; rfl⟩

/-- A tensor that the torus fixes and the raising and lowering operators kill has weight `0`, and all divided powers of the raising
operator kill it. The condition is: no nonzero scalar is killed by `qᵏ - 1` and `q²ⁱ - 1` with `k, i ≥ 1`, `k + 2i ≤ m + 2` and
`k` of the parity of `m`. -/
theorem of_invariant {m : ℕ} (hd : (q : R) ^ 2 - 1 ∈ nonZeroDivisors R)
    (H : ∀ k i : ℕ, 1 ≤ k → 1 ≤ i → k + 2 * i ≤ m + 2 → (m + k) % 2 = 0 → ∀ z : R, ((q : R) ^ k - 1) * z = 0 →
      ((q : R) ^ (2 * i) - 1) * z = 0 → z = 0)
    {v : M m} (hK : T.torus q m v = v) (hE : T.raise q m v = 0) (hF : T.lower q m v = 0) :
    T.proj m 0 v = v ∧ ∀ j, T.divRaise q m (j + 1) v = 0 := by
  have hqq : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  -- the lowering operator is injective on the weights `k ≥ 1`, for tensors that `qᵏ - 1` kills
  have low : ∀ (T : TensorTower R M) (q : Rˣ), (∀ k i : ℕ, 1 ≤ k → 1 ≤ i → k + 2 * i ≤ m + 2 → (m + k) % 2 = 0 → ∀ z : R,
      ((q : R) ^ k - 1) * z = 0 → ((q : R) ^ (2 * i) - 1) * z = 0 → z = 0) → ∀ (k : ℕ), 1 ≤ k → ∀ (w : M m),
      ((q : R) ^ k - 1) • w = 0 → T.proj m k w = w → T.lower q m w = 0 → w = 0 := fun T q H k hk w h1 h2 h3 => by
    by_cases h : (m : ℤ) < k ∨ (k : ℤ) < -(m : ℤ) ∨ ((m : ℤ) + k) % 2 = 1
    · rw [← h2]; exact T.proj_eq_zero w h
    · obtain ⟨a, ha⟩ : ∃ a, m = k + 2 * a := ⟨(m - k) / 2, by omega⟩
      refine T.eq_zero_of_lower_iterate q (a := a) (s := 1) (by omega)
        (fun i i1 i2 z z1 z2 => H k i hk i1 (by omega) (by omega) z z1 z2) h1 ?_ h3
      rwa [show (m : ℤ) - 2 * a = k by omega]
  have key : ∀ k : ℤ, k ≠ 0 → T.proj m k v = 0 := fun k hk => by
    have h0 : (((q ^ k : Rˣ) : R) - 1) • T.proj m k v = 0 := by rw [sub_smul, one_smul, ← proj_torus, hK, sub_self]
    have hp : T.proj m k (T.proj m k v) = T.proj m k v := by rw [proj_proj, if_pos rfl]
    rcases Int.eq_nat_or_neg k with ⟨j, rfl | rfl⟩
    · rw [zpow_natCast, Units.val_pow_eq_pow_val] at h0
      exact low T q H j (by omega) _ h0 hp (by rw [← proj_lower, hF, map_zero])
    · refine low T.flip q⁻¹ (fun k i k1 i1 h2 h3 z z1 z2 => H k i k1 i1 h2 h3 z ?_ ?_) j (by omega) _ ?_ ?_ ?_
      · have := (hqq ▸ mul_pow (q : R) ((q⁻¹ : Rˣ) : R) k : _)
        rw [one_pow] at this
        linear_combination (-(q : R) ^ k) * z1 - z * this
      · have := (hqq ▸ mul_pow (q : R) ((q⁻¹ : Rˣ) : R) (2 * i) : _)
        rw [one_pow] at this
        linear_combination (-(q : R) ^ (2 * i)) * z2 - z * this
      · rwa [zpow_neg, zpow_natCast, ← inv_pow, Units.val_pow_eq_pow_val] at h0
      · have := flip_proj (T := T) m (-(j : ℤ)) (T.proj m (-(j : ℤ)) v)
        rw [neg_neg, hp] at this
        exact this
      · have h1 := raise_torus_inv (T := T) (q := q) m (T.proj m (-(j : ℤ)) v)
        have h2 : T.torus q⁻¹ m (T.proj m (-(j : ℤ)) v) = ((q⁻¹ ^ (-(j : ℤ)) : Rˣ) : R) • T.proj m (-(j : ℤ)) v :=
          T.torus_proj q⁻¹ m _ v
        rw [h2, map_smul, ← proj_raise, hE, map_zero, smul_zero] at h1
        exact eq_zero_of_unit_smul _ h1.symm
  have hv : T.proj m 0 v = v := by
    refine sub_eq_zero.1 (T.eq_zero_of_proj fun k => ?_)
    rw [map_sub, proj_proj]
    by_cases hk : k = 0
    · simp [hk]
    · rw [if_neg hk, key k hk, sub_zero]
  have hdd : (q : R) - ((q⁻¹ : Rˣ) : R) ∈ nonZeroDivisors R := by
    have h : (q : R) ^ 2 - 1 = q * ((q : R) - ((q⁻¹ : Rˣ) : R)) := by linear_combination hqq
    rw [h] at hd
    exact (mul_mem_nonZeroDivisors.1 hd).2
  -- `u = E⁽ʲ⁺¹⁾ v` has weight `2j + 2`, and `q²ʲ⁺² - 1` and the lowering operator kill it
  have step : ∀ j, T.raise q m (T.divRaise q m j v) = 0 → (j = 0 ∨ T.divRaise q m j v = 0) → T.divRaise q m (j + 1) v = 0 :=
    fun j h1 h2 => by
      refine low T q H (2 * (j + 1)) (by omega) _ ?_ ?_ ?_
      · have := T.raise_divRaise q m j v
        rw [h1, smul_zero] at this
        have e : (q : R) ^ (2 * (j + 1)) - 1 = q ^ (j + 1) * ((q : R) ^ (j + 1) - ((q⁻¹ : Rˣ) : R) ^ (j + 1)) := by
          have : (q : R) ^ (j + 1) * ((q⁻¹ : Rˣ) : R) ^ (j + 1) = 1 := by rw [← mul_pow, hqq, one_pow]
          linear_combination this
        rw [e, mul_smul, ← this, smul_zero]
      · have := T.proj_divRaise q m (j + 1) 0 v
        rwa [hv, zero_add, ← Nat.cast_ofNat, ← Nat.cast_mul] at this
      · have := T.divRaise_lower q m j 0 v hv
        rw [hF, map_zero, zero_sub, smul_neg] at this
        refine T.smul_eq_zero_of_nzd hdd (neg_eq_zero.1 (this.trans ?_))
        rcases h2 with rfl | h2
        · simp
        · rw [h2, smul_zero]
  refine ⟨hv, fun j => ?_⟩
  induction j with
  | zero => exact step 0 (by simpa using hE) (Or.inl rfl)
  | succ j ih => exact step (j + 1) (by rw [ih, map_zero]) (Or.inr ih)

/-- If also `m` is even, such a tensor is the image of `1` under a planar map. It is enough that `q²ʲ - 1` is not a zero divisor
for `2 ≤ 2j ≤ m / 2 + 1`. -/
theorem mem_planarImage_of_invariant {n : ℕ} (hq : ∀ j : ℕ, 1 ≤ j → 2 * j ≤ n + 1 → (q : R) ^ (2 * j) - 1 ∈ nonZeroDivisors R)
    (h1 : (q : R) ^ 2 - 1 ∈ nonZeroDivisors R) {v : M (2 * n)} (hK : T.torus q _ v = v) (hE : T.raise q _ v = 0)
    (hF : T.lower q _ v = 0) : v ∈ T.planarImage q (2 * n) 0 := by
  obtain ⟨hv, h⟩ := T.of_invariant h1 (fun k i k1 i1 h2 h3 z z1 z2 => by
    obtain ⟨j, rfl⟩ : ∃ j, k = 2 * j := ⟨k / 2, by omega⟩
    by_cases hj : 2 * j ≤ n + 1
    · exact (mul_left_mem_nonZeroDivisors_eq_zero_iff (hq j (by omega) hj)).1 z1
    · exact (mul_left_mem_nonZeroDivisors_eq_zero_iff (hq i i1 (by omega))).1 z2) hK hE hF
  exact mem_planarImage_of_divRaise hv h

/-- **Equivariant maps are planar.** Let `a + b = 2n`, and let `q²ʲ - 1` not be a zero divisor for `j = 1` and for
`2 ≤ 2j ≤ n + 1`. A linear map from `a` to `b` tensor factors that commutes with the torus, the raising and the lowering operator
is planar. -/
theorem Equivariant.planar (h1 : (q : R) ^ 2 - 1 ∈ nonZeroDivisors R) : ∀ {a b n : ℕ}, a + b = 2 * n →
    (∀ j : ℕ, 2 ≤ j → 2 * j ≤ n + 1 → (q : R) ^ (2 * j) - 1 ∈ nonZeroDivisors R) → ∀ {f : M a →ₗ[R] M b}, T.Equivariant q f →
      T.Planar q f
  | 0, b, n, h, hq, f, hf => by
    obtain rfl : b = 2 * n := by omega
    obtain ⟨g, hg, h2⟩ := mem_planarImage_of_invariant (v := f T.u) (fun j x y => by
        rcases Nat.lt_or_ge j 2 with hj | hj
        · obtain rfl : j = 1 := by omega
          exact h1
        · exact hq j hj y) h1 (by rw [hf.torus]; rfl)
      (by rw [hf.raise]; simp [TensorTower.raise]) (by rw [hf.lower]; simp [TensorTower.lower])
    have : g = f := LinearMap.ext fun v => by
      obtain ⟨r, rfl⟩ := T.exists_smul v
      rw [map_smul, map_smul]; exact congrArg _ h2
    exact this ▸ hg
  | a + 1, b, n, h, hq, f, hf => by
    have h3 : T.Planar q (T.whisker f ∘ₗ T.cupLast q a) :=
      Equivariant.planar h1 (n := n) (by omega) hq ((equivariant_cupLast a).comp hf.whisker)
    have h2 : f = (-(q : R)) • (T.capLast q b ∘ₗ T.whisker (T.whisker f ∘ₗ T.cupLast q a)) := LinearMap.ext fun v => by
      have hv := congrArg f (T.sum_eq a v)
      rw [map_add] at hv
      have hq' : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
      simp [capLast, cupLast, ← hv]
      linear_combination (norm := module) -(hq' • f (T.i₀ a (T.p₀ a v))) - (hq' • f (T.i₁ a (T.p₁ a v)))
    rw [h2]
    exact (h3.whisker.comp (Planar.cap b)).smul _

/-- If `a + b` is odd, and `qʲ - 1` is not a zero divisor for the odd `j ≥ 3` with `3j ≤ a + b + 2`, an equivariant map is
zero. -/
theorem Equivariant.eq_zero (h1 : (q : R) ^ 2 - 1 ∈ nonZeroDivisors R) : ∀ {a b : ℕ}, (a + b) % 2 = 1 →
    (∀ j : ℕ, j % 2 = 1 → 3 ≤ j → 3 * j ≤ a + b + 2 → (q : R) ^ j - 1 ∈ nonZeroDivisors R) → ∀ {f : M a →ₗ[R] M b},
      T.Equivariant q f → f = 0
  | 0, b, h, hq, f, hf => by
    have hq' : ∀ j : ℕ, j % 2 = 1 → 3 * j ≤ b + 2 → (q : R) ^ j - 1 ∈ nonZeroDivisors R := fun j x y => by
      rcases Nat.lt_or_ge j 3 with hj | hj
      · obtain rfl : j = 1 := by omega
        rw [show (q : R) ^ 2 - 1 = (q + 1) * ((q : R) ^ 1 - 1) by ring] at h1
        exact (mul_mem_nonZeroDivisors.1 h1).2
      · exact hq j x hj (by omega)
    have h2 : f T.u = 0 := by
      rw [← (T.of_invariant (v := f T.u) h1 (fun k i k1 i1 h2 h3 z z1 z2 => ?_) (by rw [hf.torus]; rfl)
        (by rw [hf.raise]; simp [TensorTower.raise]) (by rw [hf.lower]; simp [TensorTower.lower])).1]
      · exact T.proj_eq_zero _ (by omega)
      -- `qᵏ z = z` and `q²ⁱ z = z` give `qᵍ z = z` for the greatest common divisor `g`
      · have p : ∀ n : ℕ, Function.IsPeriodicPt (fun x : R => q * x) n z ↔ ((q : R) ^ n - 1) * z = 0 := fun n => by
          rw [Function.IsPeriodicPt, Function.IsFixedPt, mul_left_iterate, sub_mul, one_mul, sub_eq_zero]
        have hg := (p _).1 (((p _).2 z1).gcd ((p _).2 z2))
        have d1 : k.gcd (2 * i) % 2 = 1 := by
          have := Nat.gcd_dvd_left k (2 * i)
          obtain ⟨c, hc⟩ := this
          rcases Nat.mod_two_eq_zero_or_one (k.gcd (2 * i)) with h4 | h4
          · obtain ⟨e, he⟩ : ∃ e, k.gcd (2 * i) = 2 * e := ⟨_ / 2, (Nat.mul_div_cancel' (Nat.dvd_of_mod_eq_zero h4)).symm⟩
            rw [he, mul_assoc] at hc
            omega
          · exact h4
        have d2 : k.gcd (2 * i) ≤ k := Nat.le_of_dvd (by omega) (Nat.gcd_dvd_left _ _)
        have d3 : k.gcd (2 * i) ≤ i := Nat.le_of_dvd (by omega)
          (Nat.Coprime.dvd_of_dvd_mul_left
            (show Nat.gcd _ 2 = 1 by rw [Nat.gcd_comm, Nat.gcd_rec, d1, Nat.gcd_one_left]) (Nat.gcd_dvd_right _ _))
        exact (mul_left_mem_nonZeroDivisors_eq_zero_iff (hq' _ d1 (by omega))).1 hg
    refine LinearMap.ext fun v => ?_
    obtain ⟨r, rfl⟩ := T.exists_smul v
    rw [map_smul, h2, smul_zero, LinearMap.zero_apply]
  | a + 1, b, h, hq, f, hf => by
    have h1 : T.whisker f ∘ₗ T.cupLast q a = 0 := Equivariant.eq_zero h1 (by omega) (fun j x x' y => hq j x x' (by omega))
      ((equivariant_cupLast a).comp hf.whisker)
    have h2 : ∀ w, f (T.i₀ a w) = 0 ∧ f (T.i₁ a w) = 0 := fun w => by
      have h3 := LinearMap.congr_fun h1 w
      have h4 := congrArg (T.p₁ b) h3
      have h5 := congrArg (T.p₀ b) h3
      simp [cupLast] at h4 h5
      exact ⟨h4, h5⟩
    refine LinearMap.ext fun v => ?_
    rw [← T.sum_eq a v, map_add, (h2 _).1, (h2 _).2, add_zero, LinearMap.zero_apply]

variable (T) in
/-- The operator that multiplies a tensor of basis vectors by `x` for each `e₀` and by `y` for each `e₁`. -/
def diag (x y : Rˣ) : ∀ m, M m →ₗ[R] M m
  | 0 => LinearMap.id
  | m + 1 => (x : R) • (T.i₀ m ∘ₗ diag x y m ∘ₗ T.p₀ m) + (y : R) • (T.i₁ m ∘ₗ diag x y m ∘ₗ T.p₁ m)

@[simp] theorem p₀_diag {m : ℕ} (x y : Rˣ) (v : M (m + 1)) : T.p₀ m (T.diag x y (m + 1) v) = (x : R) • T.diag x y m (T.p₀ m v) := by
  simp [diag]
@[simp] theorem p₁_diag {m : ℕ} (x y : Rˣ) (v : M (m + 1)) : T.p₁ m (T.diag x y (m + 1) v) = (y : R) • T.diag x y m (T.p₁ m v) := by
  simp [diag]

theorem diag_diag (x y x' y' : Rˣ) : ∀ (m : ℕ) (v : M m), T.diag x y m (T.diag x' y' m v) = T.diag (x * x') (y * y') m v
  | 0, v => rfl
  | m + 1, v => T.ext_iff'.2 ⟨by simp [diag_diag x y x' y' m, smul_smul], by simp [diag_diag x y x' y' m, smul_smul]⟩

theorem diag_one : ∀ (m : ℕ) (v : M m), T.diag 1 1 m v = v
  | 0, v => rfl
  | m + 1, v => T.ext_iff'.2 ⟨by simp [diag_one m], by simp [diag_one m]⟩

theorem torus_eq_diag : ∀ (m : ℕ) (v : M m), T.torus q m v = T.diag q q⁻¹ m v
  | 0, v => rfl
  | m + 1, v => T.ext_iff'.2 ⟨by simp [torus_eq_diag m], by simp [torus_eq_diag m]⟩

theorem diag_injective (x y : Rˣ) {m : ℕ} {v w : M m} (h : T.diag x y m v = T.diag x y m w) : v = w := by
  have := congrArg (T.diag x⁻¹ y⁻¹ m) h
  rwa [diag_diag, diag_diag, inv_mul_cancel, inv_mul_cancel, diag_one, diag_one] at this

variable (T) in
/-- The map `x ↦ x ⊗ e_a`. -/
def put (a : Fin 2) (m : ℕ) : M m →ₗ[R] M (m + 1) := ![T.i₀ m, T.i₁ m] a

/-- A family of operators that a further strand gives with the crossing `C`, for its state `j` before and `i` after. -/
structure IsPass (T : TensorTower R M) (C : Fin 2 × Fin 2 → Fin 2 × Fin 2 → R) (L : ∀ m, Fin 2 → Fin 2 → M m →ₗ[R] M m) : Prop where
  zero : ∀ i j v, L 0 i j v = if i = j then v else 0
  succ : ∀ m i a j v, L (m + 1) i j (T.put a m v) = ∑ k, ∑ l, C (k, l) (a, j) • T.put l m (L m i k v)

theorem IsPass.apply {C : Fin 2 × Fin 2 → Fin 2 × Fin 2 → R} {L : ∀ m, Fin 2 → Fin 2 → M m →ₗ[R] M m} (h : T.IsPass C L)
    {m : ℕ} (i j : Fin 2) (v : M (m + 1)) :
    T.p₀ m (L (m + 1) i j v) = C (0, 0) (0, j) • L m i 0 (T.p₀ m v) + C (1, 0) (0, j) • L m i 1 (T.p₀ m v) +
        C (0, 0) (1, j) • L m i 0 (T.p₁ m v) + C (1, 0) (1, j) • L m i 1 (T.p₁ m v) ∧
      T.p₁ m (L (m + 1) i j v) = C (0, 1) (0, j) • L m i 0 (T.p₀ m v) + C (1, 1) (0, j) • L m i 1 (T.p₀ m v) +
        C (0, 1) (1, j) • L m i 0 (T.p₁ m v) + C (1, 1) (1, j) • L m i 1 (T.p₁ m v) := by
  have h0 := h.succ m i 0 j (T.p₀ m v)
  have h1 := h.succ m i 1 j (T.p₁ m v)
  have e0 : T.put 0 m = T.i₀ m := rfl
  have e1 : T.put 1 m = T.i₁ m := rfl
  simp only [Fin.sum_univ_two, e0, e1] at h0 h1
  conv_lhs => rw [← T.sum_eq m v]
  conv_rhs => rw [← T.sum_eq m v]
  rw [map_add, h0, h1]
  constructor <;> simp <;> abel

/-- For the crossing `r • braiding q`, the operators of a further strand are two diagonal ones and the raising operator. -/
theorem IsPass.braiding {r : Rˣ} {L : ∀ m, Fin 2 → Fin 2 → M m →ₗ[R] M m} (h : T.IsPass ((r : R) • braiding q) L) :
    ∀ (m : ℕ) (v : M m), L m 0 0 v = T.diag (r * q) r m v ∧ L m 0 1 v = 0 ∧ L m 1 1 v = T.diag r (r * q) m v ∧
      L m 1 0 v = ((q : R) - ((q⁻¹ : Rˣ) : R)) • T.diag r (r * q) m (T.raise q m v)
  | 0, v => by simp [h.zero, diag, raise]
  | m + 1, v => by
    have hq : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
    obtain ⟨a1, a2, a3, a4⟩ := h.braiding m (T.p₀ m v)
    obtain ⟨b1, b2, b3, b4⟩ := h.braiding m (T.p₁ m v)
    refine ⟨T.ext_iff'.2 ⟨?_, ?_⟩, T.ext_iff'.2 ⟨?_, ?_⟩, T.ext_iff'.2 ⟨?_, ?_⟩, T.ext_iff'.2 ⟨?_, ?_⟩⟩ <;>
      simp only [(h.apply _ _ v).1, (h.apply _ _ v).2, a1, a2, a3, a4, b1, b2, b3, b4, Pi.smul_apply, braiding_apply,
        p₀_diag, p₁_diag, p₀_raise, p₁_raise, map_smul, map_add, map_zero, Units.val_mul, smul_eq_mul] <;> simp
    · linear_combination (norm := module) (0 : R) • a1
    · linear_combination (norm := module)
        -(((q : R) - ((q⁻¹ : Rˣ) : R)) * r) • (hq • T.diag r (r * q) m (T.raise q m (T.p₁ m v)))

/-- For the inverse crossing `r • braidingInv q`, they are two diagonal ones and the lowering operator. -/
theorem IsPass.braidingInv {r : Rˣ} {L : ∀ m, Fin 2 → Fin 2 → M m →ₗ[R] M m} (h : T.IsPass ((r : R) • braidingInv q) L) :
    ∀ (m : ℕ) (v : M m), L m 0 0 v = T.diag (r * q⁻¹) r m v ∧ L m 1 0 v = 0 ∧ L m 1 1 v = T.diag r (r * q⁻¹) m v ∧
      L m 0 1 v = (-((q : R) - ((q⁻¹ : Rˣ) : R)) * q) • T.diag r (r * q⁻¹) m (T.lower q m v)
  | 0, v => by simp [h.zero, diag, lower]
  | m + 1, v => by
    have hq : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
    obtain ⟨a1, a2, a3, a4⟩ := h.braidingInv m (T.p₀ m v)
    obtain ⟨b1, b2, b3, b4⟩ := h.braidingInv m (T.p₁ m v)
    have t : T.diag r (r * q⁻¹) m (T.torus q⁻¹ m (T.p₀ m v)) = T.diag (r * q⁻¹) r m (T.p₀ m v) := by
      rw [torus_eq_diag, diag_diag, inv_inv, inv_mul_cancel_right]
    refine ⟨T.ext_iff'.2 ⟨?_, ?_⟩, T.ext_iff'.2 ⟨?_, ?_⟩, T.ext_iff'.2 ⟨?_, ?_⟩, T.ext_iff'.2 ⟨?_, ?_⟩⟩ <;>
      simp only [(h.apply _ _ v).1, (h.apply _ _ v).2, a1, a2, a3, a4, b1, b2, b3, b4, Pi.smul_apply, QuantumSL2.braidingInv,
        Pi.sub_apply, idEntry, braiding_apply, p₀_diag, p₁_diag, p₀_lower, p₁_lower, map_smul, map_add, map_zero, Units.val_mul,
        smul_eq_mul, t] <;> simp
    · module
    · linear_combination (norm := module) -((r : R) * (((q⁻¹ : Rˣ) : R) - q)) • (hq • T.diag (r * q⁻¹) r m (T.p₀ m v))

theorem diag_inv_comm {a b : ℕ} {f : M a →ₗ[R] M b} {x y : Rˣ} (h : ∀ v, T.diag x y b (f v) = f (T.diag x y a v)) (v : M a) :
    T.diag x⁻¹ y⁻¹ b (f v) = f (T.diag x⁻¹ y⁻¹ a v) := by
  refine diag_injective (T := T) x y ?_
  rw [h, diag_diag, diag_diag, mul_inv_cancel, mul_inv_cancel, diag_one, diag_one]

/-- A map that commutes with the operators of a further strand for `r • braiding q` and for the inverse crossing is
equivariant, if `q² - 1` is not a zero divisor. -/
theorem equivariant_of_isPass (h2 : (q : R) ^ 2 - 1 ∈ nonZeroDivisors R) {r r' : Rˣ} {L L' : ∀ m, Fin 2 → Fin 2 → M m →ₗ[R] M m}
    (h : T.IsPass ((r : R) • MathlibExt.QuantumSL2.braiding q) L)
    (h' : T.IsPass ((r' : R) • MathlibExt.QuantumSL2.braidingInv q) L') {a b : ℕ} {f : M a →ₗ[R] M b}
    (hf : ∀ i j v, L b i j (f v) = f (L a i j v)) (hf' : ∀ i j v, L' b i j (f v) = f (L' a i j v)) : T.Equivariant q f := by
  have hd : (q : R) - ((q⁻¹ : Rˣ) : R) ∈ nonZeroDivisors R := by
    have : (q : R) ^ 2 - 1 = q * ((q : R) - ((q⁻¹ : Rˣ) : R)) := by linear_combination q.mul_inv
    rw [this] at h2
    exact (mul_mem_nonZeroDivisors.1 h2).2
  have d0 : ∀ v, T.diag (r * q) r b (f v) = f (T.diag (r * q) r a v) := fun v => by
    rw [← (h.braiding b _).1, ← (h.braiding a _).1, hf]
  have d1 : ∀ v, T.diag r (r * q) b (f v) = f (T.diag r (r * q) a v) := fun v => by
    rw [← (h.braiding b _).2.2.1, ← (h.braiding a _).2.2.1, hf]
  have d1' : ∀ v, T.diag r' (r' * q⁻¹) b (f v) = f (T.diag r' (r' * q⁻¹) a v) := fun v => by
    rw [← (h'.braidingInv b _).2.2.1, ← (h'.braidingInv a _).2.2.1, hf']
  refine ⟨fun v => ?_, fun v => ?_, fun v => ?_⟩
  · have e : ∀ (m : ℕ) (w : M m), T.torus q m w = T.diag (r * q) r m (T.diag r⁻¹ (r * q)⁻¹ m w) := fun m w => by
      rw [torus_eq_diag, diag_diag, mul_inv_rev, mul_comm r q, mul_inv_cancel_right, mul_left_comm, mul_inv_cancel, mul_one]
    rw [e, e, diag_inv_comm d1, d0]
  · have e := hf 1 0 v
    rw [(h.braiding b _).2.2.2, (h.braiding a _).2.2.2, map_smul, ← d1, ← sub_eq_zero, ← smul_sub] at e
    exact diag_injective _ _ (sub_eq_zero.1 (T.smul_eq_zero_of_nzd hd e))
  · have e := hf' 0 1 v
    rw [(h'.braidingInv b _).2.2.2, (h'.braidingInv a _).2.2.2, map_smul, ← d1', ← sub_eq_zero, ← smul_sub] at e
    refine diag_injective _ _ (sub_eq_zero.1 (T.smul_eq_zero_of_nzd ?_ e))
    exact mul_mem (neg_one_mul ((q : R) - ((q⁻¹ : Rˣ) : R)) ▸ mul_mem isUnit_neg_one.mem_nonZeroDivisors hd) q.isUnit.mem_nonZeroDivisors

end TensorTower

end MathlibExt.QuantumSL2
