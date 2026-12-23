import MathlibExt.QuantumSL2.NaturalEnd
import Mathlib.Algebra.GroupWithZero.NonZeroDivisors
import Mathlib.Algebra.Module.LinearMap.Basic
import Mathlib.Algebra.Module.Submodule.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Module
import Mathlib.Tactic.Ring

/-!
# Equivariant maps between tensor powers are planar

Let `M m` be the `m`-th tensor power of a free module over a commutative ring `R` with basis `e₀`, `e₁`, given by the last factor
(`TensorTower`). The torus, the raising and the lowering operator of quantum `SL₂` act on it (`torus`, `raise`, `lower`), and the
cup `e₀ ⊗ e₁ - q⁻¹ e₁ ⊗ e₀` and its form generate the planar maps (`Planar`).

* `mem_of_raise`, `mem_planarImage_of_raise`: every highest-weight vector is the image of `e₀ ⊗ ⋯ ⊗ e₀` under a planar map.
* `Equivariant.planar`: a linear map `M a → M b` with `a + b = 2n` that commutes with the three operators is planar, if
  `q²ʲ - 1` is not a zero divisor for `1 ≤ j < n`.
* `Equivariant.eq_zero`: the case of odd `a + b`.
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

/-- The commutation relation of the raising and the lowering operator. -/
theorem raise_lower : ∀ (m : ℕ) (k : ℤ) (v : M m), T.proj m k v = v →
    ((q : R) - ((q⁻¹ : Rˣ) : R)) • (T.raise q m (T.lower q m v) - T.lower q m (T.raise q m v)) =
      (((q ^ k : Rˣ) : R) - ((q ^ (-k) : Rˣ) : R)) • v
  | 0, k, v, h => by
    by_cases hk : k = 0
    · simp [hk, raise, lower]
    · have : v = 0 := by rw [← h]; simp [proj, hk]
      simp [this]
  | m + 1, k, v, h => by
    have hq : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
    have h0 : T.proj m (k - 1) (T.p₀ m v) = T.p₀ m v := by rw [← p₀_proj, h]
    have h1 : T.proj m (k + 1) (T.p₁ m v) = T.p₁ m v := by rw [← p₁_proj, h]
    have r0 := raise_lower m _ _ h0
    have r1 := raise_lower m _ _ h1
    have t0 : T.torus q⁻¹ m (T.p₀ m v) = ((q ^ (-(k - 1)) : Rˣ) : R) • T.p₀ m v := by
      conv_lhs => rw [← h0]
      rw [torus_proj, h0, inv_zpow, zpow_neg]
    have t1 : T.torus q⁻¹ m (T.p₁ m v) = ((q ^ (-(k + 1)) : Rˣ) : R) • T.p₁ m v := by
      conv_lhs => rw [← h1]
      rw [torus_proj, h1, inv_zpow, zpow_neg]
    have t2 : T.torus q⁻¹ m (T.raise q m (T.p₀ m v)) = ((q ^ (-(k + 1)) : Rˣ) : R) • T.raise q m (T.p₀ m v) := by
      have : T.proj m (k + 1) (T.raise q m (T.p₀ m v)) = T.raise q m (T.p₀ m v) := by
        rw [show k + 1 = k - 1 + 2 by ring, proj_raise, h0]
      conv_lhs => rw [← this]
      rw [torus_proj, this, inv_zpow, zpow_neg]
    obtain ⟨A, hA⟩ : ∃ A : R, A = ((q ^ k : Rˣ) : R) := ⟨_, rfl⟩
    obtain ⟨B, hB⟩ : ∃ B : R, B = ((q ^ (-k) : Rˣ) : R) := ⟨_, rfl⟩
    have a1 : ((q ^ (k - 1) : Rˣ) : R) = A * ((q⁻¹ : Rˣ) : R) := by rw [hA, zpow_sub_one, Units.val_mul]
    have a2 : ((q ^ (k + 1) : Rˣ) : R) = A * q := by rw [hA, zpow_add_one, Units.val_mul]
    have b1 : ((q ^ (-(k - 1)) : Rˣ) : R) = B * q := by rw [hB, show -(k - 1) = -k + 1 by ring, zpow_add_one, Units.val_mul]
    have b2 : ((q ^ (-(k + 1)) : Rˣ) : R) = B * ((q⁻¹ : Rˣ) : R) := by
      rw [hB, show -(k + 1) = -k - 1 by ring, zpow_sub_one, Units.val_mul]
    rw [b1] at t0
    rw [b2] at t1 t2
    rw [a1, b1] at r0
    rw [a2, b2] at r1
    rw [← hA, ← hB]
    refine T.ext_iff'.2 ⟨?_, ?_⟩
    · simp only [map_smul, map_sub, map_add, p₀_raise, p₀_lower, p₁_lower, t0]
      linear_combination (norm := module) (q : R) • r0 + (A - B) • (hq • T.p₀ m v)
    · simp only [map_smul, map_sub, map_add, p₀_raise, p₁_raise, p₁_lower, t0, t1, t2]
      linear_combination (norm := module) ((q⁻¹ : Rˣ) : R) • r1 + (A - B) • (hq • T.p₁ m v)

/-- A tensor of weight `-1` that the raising operator kills is zero, if `q²ʲ - 1` is not a zero divisor for `2j ≤ m + 1`. -/
theorem eq_zero_of_raise {m : ℕ} (hq : ∀ j : ℕ, 1 ≤ j → 2 * j ≤ m + 1 → (q : R) ^ (2 * j) - 1 ∈ nonZeroDivisors R) {v : M m}
    (hv : T.proj m (-1) v = v) (hE : T.raise q m v = 0) : v = 0 := by
  let F : ℕ → M m := fun j => (T.lower q m)^[j] v
  have F1 : ∀ j, F (j + 1) = T.lower q m (F j) := fun j => Function.iterate_succ_apply' _ _ _
  have hF : ∀ j : ℕ, T.proj m (-1 - 2 * j) (F j) = F j := fun j => by
    induction j with
    | zero => simpa [F] using hv
    | succ j ih => rw [F1, show (-1 - 2 * ((j + 1 : ℕ) : ℤ)) = -1 - 2 * j - 2 by push_cast; ring, proj_lower, ih]
  let d : R := (q : R) - ((q⁻¹ : Rˣ) : R)
  let c : ℕ → R := fun j => (q : R) ^ j - ((q⁻¹ : Rˣ) : R) ^ j
  have hqq : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  have hc : ∀ j : ℕ, 1 ≤ j → 2 * j ≤ m + 1 → c j ∈ nonZeroDivisors R := fun j h1 h2 => by
    have h : (q : R) ^ (2 * j) - 1 = q ^ j * c j := by
      have : (q : R) ^ j * ((q⁻¹ : Rˣ) : R) ^ j = 1 := by rw [← mul_pow, hqq, one_pow]
      simp only [c]; linear_combination this
    have := hq j h1 h2
    rw [h] at this
    exact (mul_mem_nonZeroDivisors.1 this).2
  -- `d² E Fʲ⁺¹ v = -(qʲ⁺¹ - q⁻ʲ⁻¹)² Fʲ v`
  have key : ∀ j, (d * d) • T.raise q m (F (j + 1)) = -(c (j + 1) * c (j + 1)) • F j := fun j => by
    induction j with
    | zero =>
      have h := T.raise_lower q m _ v hv
      rw [hE, map_zero, sub_zero, neg_neg, zpow_one, zpow_neg_one] at h
      have F0 : F 0 = v := rfl
      rw [F1, F0, zero_add]
      simp only [c, d, pow_one]
      linear_combination (norm := module) ((q : R) - ((q⁻¹ : Rˣ) : R)) • h
    | succ j ih =>
      have h := T.raise_lower q m _ _ (hF (j + 1))
      have ih' := congrArg (T.lower q m) ih
      rw [map_smul, map_smul, ← F1] at ih'
      rw [← F1] at h
      have e1 : ((q ^ (-1 - 2 * ((j + 1 : ℕ) : ℤ)) : Rˣ) : R) =
          ((q⁻¹ : Rˣ) : R) ^ (j + 1) * ((q⁻¹ : Rˣ) : R) ^ (j + 1) * ((q⁻¹ : Rˣ) : R) := by
        rw [show (-1 - 2 * ((j + 1 : ℕ) : ℤ)) = -((2 * (j + 1) + 1 : ℕ) : ℤ) by push_cast; ring, zpow_neg, zpow_natCast,
          ← inv_pow, Units.val_pow_eq_pow_val]
        ring
      have e2 : ((q ^ (-(-1 - 2 * ((j + 1 : ℕ) : ℤ))) : Rˣ) : R) = (q : R) ^ (j + 1) * (q : R) ^ (j + 1) * q := by
        rw [show -(-1 - 2 * ((j + 1 : ℕ) : ℤ)) = ((2 * (j + 1) + 1 : ℕ) : ℤ) by push_cast; ring, zpow_natCast,
          Units.val_pow_eq_pow_val]
        ring
      have e3 : c (j + 1 + 1) * c (j + 1 + 1) = c (j + 1) * c (j + 1) +
          d * ((q : R) ^ (j + 1) * (q : R) ^ (j + 1) * q -
            ((q⁻¹ : Rˣ) : R) ^ (j + 1) * ((q⁻¹ : Rˣ) : R) ^ (j + 1) * ((q⁻¹ : Rˣ) : R)) := by
        have e4 : (q : R) ^ (j + 1) * ((q⁻¹ : Rˣ) : R) ^ (j + 1) = 1 := by rw [← mul_pow, hqq, one_pow]
        simp only [c, d, pow_succ _ (j + 1)]
        generalize (q : R) ^ (j + 1) = x at *
        generalize ((q⁻¹ : Rˣ) : R) ^ (j + 1) = y at *
        linear_combination (x - y) ^ 2 * hqq
      rw [e1, e2] at h
      rw [e3]
      linear_combination (norm := module) d • h + ih'
  have hz : ∀ j, m ≤ 2 * j → F j = 0 := fun j hj => by
    rw [← hF j]; exact T.proj_eq_zero _ (by omega)
  have hs : ∀ n j, m ≤ 2 * (j + n) → F j = 0 := fun n => by
    induction n with
    | zero => exact fun j hj => hz j (by omega)
    | succ n ih =>
      intro j hj
      by_cases h2 : m ≤ 2 * j
      · exact hz j (by omega)
      · have h3 := ih (j + 1) (by omega)
        have h4 := key j
        rw [h3, map_zero, smul_zero, neg_smul] at h4
        have h5 := hc (j + 1) (by omega) (by omega)
        exact T.smul_eq_zero_of_nzd (mul_mem h5 h5) (neg_eq_zero.1 h4.symm)
  exact hs m 0 (by omega)

/-- **Highest-weight vectors.** Let `P m k` be submodules of `M m` that contain `u` for `m = k = 0`, are kept by `x ↦ x ⊗ e₀`,
and in which every `y` in `P m (k + 1)` is the second coordinate of a highest-weight vector in `P (m + 1) k`. Then every tensor
of weight `k ≥ 0` that the raising operator kills is in `P m k`. -/
theorem mem_of_raise {P : ∀ m : ℕ, ℕ → Submodule R (M m)} (hu : T.u ∈ P 0 0) (h0 : ∀ m k x, x ∈ P m k → T.i₀ m x ∈ P (m + 1) (k + 1))
    (h1 : ∀ m k y, y ∈ P m (k + 1) → ∃ z ∈ P (m + 1) k, T.p₁ m z = y ∧ T.proj (m + 1) k z = z ∧ T.raise q (m + 1) z = 0) :
    ∀ {m k : ℕ}, (∀ j : ℕ, 1 ≤ j → 2 * j ≤ m → (q : R) ^ (2 * j) - 1 ∈ nonZeroDivisors R) → ∀ {v : M m},
      T.proj m k v = v → T.raise q m v = 0 → v ∈ P m k
  | 0, k, _, v, hv, _ => by
    obtain ⟨r, rfl⟩ := T.exists_smul v
    rcases k with _ | k
    · exact (P 0 0).smul_mem r hu
    · rw [← hv, T.proj_eq_zero _ (by push_cast; omega)]; exact Submodule.zero_mem _
  | m + 1, k, hq, v, hv, hE => by
    have w1 : T.proj m (k + 1 : ℕ) (T.p₁ m v) = T.p₁ m v := by rw [Nat.cast_succ, ← p₁_proj, hv]
    have e1 : T.raise q m (T.p₁ m v) = 0 := by
      have := congrArg (T.p₁ m) hE
      rw [p₁_raise, map_zero] at this
      rw [← one_smul R (T.raise q m _), ← q.mul_inv, mul_smul, this, smul_zero]
    obtain ⟨z, hz, z1, z2, z3⟩ := h1 m k _ (mem_of_raise hu h0 h1 (fun j a b => hq j a (by omega)) w1 e1)
    have w2 : T.proj (m + 1) k (v - z) = v - z := by rw [map_sub, hv, z2]
    have e2 : T.raise q (m + 1) (v - z) = 0 := by rw [map_sub, hE, z3, sub_zero]
    have p1 : T.p₁ m (v - z) = 0 := by rw [map_sub, z1, sub_self]
    have p2 : T.raise q m (T.p₀ m (v - z)) = 0 := by
      have := congrArg (T.p₀ m) e2
      rw [p₀_raise, map_zero, p1, add_zero] at this
      rw [← one_smul R (T.raise q m _), ← q.inv_mul, mul_smul, this, smul_zero]
    have p3 : T.proj m (k - 1) (T.p₀ m (v - z)) = T.p₀ m (v - z) := by rw [← p₀_proj, w2]
    have : v - z ∈ P (m + 1) k := by
      rw [← T.sum_eq m (v - z), p1, map_zero, add_zero]
      rcases k with _ | k
      · rw [T.eq_zero_of_raise q (fun j a b => hq j a b) (by simpa using p3) p2, map_zero]; exact Submodule.zero_mem _
      · exact h0 m k _ (mem_of_raise hu h0 h1 (fun j a b => hq j a (by omega)) (by simpa using p3) p2)
    simpa using Submodule.add_mem _ this hz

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

variable (T) in
/-- The tensor `e₀ ⊗ ⋯ ⊗ e₀`. -/
def top : ∀ m, M m
  | 0 => T.u
  | m + 1 => T.i₀ m (top m)

theorem raise_top : ∀ m, T.raise q m (T.top m) = 0
  | 0 => rfl
  | m + 1 => T.ext_iff'.2 ⟨by simp [top, raise_top m], by simp [top]⟩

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

/-- **Highest-weight vectors come from planar maps**, if `q²ʲ - 1` is not a zero divisor for `2 ≤ 2j ≤ m`. -/
theorem mem_planarImage_of_raise {m k : ℕ} (hq : ∀ j : ℕ, 1 ≤ j → 2 * j ≤ m → (q : R) ^ (2 * j) - 1 ∈ nonZeroDivisors R)
    {v : M m} (hv : T.proj m k v = v) (hE : T.raise q m v = 0) : v ∈ T.planarImage q m k := by
  refine T.mem_of_raise q (P := T.planarImage q) ⟨_, .id 0, rfl⟩ ?_ ?_ hq hv hE
  · rintro m k _ ⟨f, hf, rfl⟩
    exact ⟨T.whisker f, hf.whisker, T.ext_iff'.2 ⟨by simp [top], by simp [top]⟩⟩
  · rintro m k _ ⟨f, hf, rfl⟩
    have hg : T.Planar q (T.whisker f ∘ₗ T.cupLast q k) := (Planar.cup k).comp hf.whisker
    refine ⟨_, ⟨_, hg, rfl⟩, by simp [cupLast, top], ?_, ?_⟩
    · rw [hg.proj, proj_top]
    · rw [hg.equivariant.raise, raise_top, map_zero]

/-- A tensor that the torus fixes and the raising and lowering operators kill has weight `0`, if `qʲ - 1` is not a zero
divisor for `1 ≤ j < m` with the parity of `m`. -/
theorem proj_zero_of_invariant {m : ℕ} (hq : ∀ j : ℕ, 1 ≤ j → j < m → (m + j) % 2 = 0 → (q : R) ^ j - 1 ∈ nonZeroDivisors R)
    {v : M m} (hK : T.torus q m v = v) (hE : T.raise q m v = 0) (hF : T.lower q m v = 0) : T.proj m 0 v = v := by
  have key : ∀ k : ℤ, k ≠ 0 → T.proj m k v = 0 := fun k hk => by
    by_cases h : (m : ℤ) < k ∨ k < -(m : ℤ) ∨ ((m : ℤ) + k) % 2 = 1
    · exact T.proj_eq_zero v h
    rcases m with _ | m
    · exact T.proj_eq_zero v (by push_cast at h ⊢; omega)
    have h0 : (((q ^ k : Rˣ) : R) - 1) • T.proj (m + 1) k v = 0 := by
      rw [sub_smul, one_smul, ← proj_torus, hK, sub_self]
    by_cases h1 : k = (m + 1 : ℕ)
    · have h2 : T.lower q (m + 1) (T.proj (m + 1) k v) = 0 := by rw [← proj_lower, hF, map_zero]
      have h3 : T.p₁ m (T.proj (m + 1) k v) = 0 := by rw [p₁_proj]; exact T.proj_eq_zero _ (by rw [h1]; push_cast; omega)
      have h4 := congrArg (T.p₁ m) h2
      rw [p₁_lower, h3, map_zero, add_zero, map_zero] at h4
      refine T.ext_iff'.2 ⟨?_, by rw [h3, map_zero]⟩
      have h5 := torus_inv_torus (T := T) (q := q⁻¹) m (T.p₀ m (T.proj (m + 1) k v))
      rw [h4, map_zero] at h5
      rw [← h5, map_zero]
    by_cases h1' : k = -(m + 1 : ℕ)
    · have h2 : T.raise q (m + 1) (T.proj (m + 1) k v) = 0 := by rw [← proj_raise, hE, map_zero]
      have h3 : T.p₀ m (T.proj (m + 1) k v) = 0 := by rw [p₀_proj]; exact T.proj_eq_zero _ (by rw [h1']; push_cast; omega)
      have h4 := congrArg (T.p₀ m) h2
      rw [p₀_raise, h3, map_zero, smul_zero, zero_add, map_zero] at h4
      exact T.ext_iff'.2 ⟨by rw [h3, map_zero], by rw [h4, map_zero]⟩
    push_cast at h h1 h1'
    rcases Int.eq_nat_or_neg k with ⟨j, rfl | rfl⟩
    · rw [zpow_natCast, Units.val_pow_eq_pow_val] at h0
      exact T.smul_eq_zero_of_nzd (hq j (by omega) (by omega) (by omega)) h0
    · refine T.smul_eq_zero_of_nzd (hq j (by omega) (by omega) (by omega)) ?_
      have h2 : (q : R) ^ j - 1 = -(q : R) ^ j * (((q ^ (-(j : ℤ)) : Rˣ) : R) - 1) := by
        have : (q : R) ^ j * ((q ^ (-(j : ℤ)) : Rˣ) : R) = 1 := by
          rw [zpow_neg, zpow_natCast, ← Units.val_pow_eq_pow_val, Units.mul_inv]
        linear_combination this
      rw [h2, mul_smul, h0, smul_zero]
  refine sub_eq_zero.1 (T.eq_zero_of_proj fun k => ?_)
  rw [map_sub, proj_proj]
  by_cases hk : k = 0
  · simp [hk]
  · rw [if_neg hk, key k hk, sub_zero]

/-- If also `m` is even, such a tensor is the image of `1` under a planar map. -/
theorem mem_planarImage_of_invariant {m : ℕ} (hm : m % 2 = 0)
    (hq : ∀ j : ℕ, 1 ≤ j → 2 * j < m → (q : R) ^ (2 * j) - 1 ∈ nonZeroDivisors R) {v : M m} (hK : T.torus q _ v = v) (hE : T.raise q _ v = 0) (hF : T.lower q _ v = 0) :
    v ∈ T.planarImage q m 0 := by
  have hv : T.proj m 0 v = v := T.proj_zero_of_invariant (fun j a b c => by
    obtain ⟨i, rfl⟩ : ∃ i, j = 2 * i := ⟨j / 2, by omega⟩
    exact hq i (by omega) (by omega)) hK hE hF
  rcases m with _ | l
  · exact mem_planarImage_of_raise (fun j a b => by omega) hv hE
  -- the second coordinate `y` of `v` has weight `1` and is killed by the raising operator
  have w1 : T.proj l (1 : ℕ) (T.p₁ l v) = T.p₁ l v := by
    have := congrArg (T.p₁ l) hv
    rwa [p₁_proj, zero_add] at this
  have e1 : T.raise q l (T.p₁ l v) = 0 := by
    have := congrArg (T.p₁ l) hE
    rw [p₁_raise, map_zero] at this
    rw [← one_smul R (T.raise q l _), ← q.mul_inv, mul_smul, this, smul_zero]
  obtain ⟨f, hf, h1⟩ := mem_planarImage_of_raise (fun j a b => hq j a (by omega)) w1 e1
  have hg : T.Planar q (T.whisker f ∘ₗ T.cupLast q 0) := (Planar.cup 0).comp hf.whisker
  refine ⟨_, hg, sub_eq_zero.1 ?_⟩
  obtain ⟨z, hz⟩ : ∃ z, z = (T.whisker f ∘ₗ T.cupLast q 0) (T.top 0) - v := ⟨_, rfl⟩
  rw [← hz]
  have z1 : T.p₁ l z = 0 := by rw [hz, map_sub, ← h1]; simp [cupLast, top]
  have z2 : T.lower q (l + 1) z = 0 := by rw [hz, map_sub, hF, hg.equivariant.lower]; simp [lower]
  have z3 := congrArg (T.p₁ l) z2
  rw [p₁_lower, z1, map_zero, add_zero, map_zero] at z3
  refine T.ext_iff'.2 ⟨?_, by rw [z1, map_zero]⟩
  have h5 := torus_inv_torus (T := T) (q := q⁻¹) l (T.p₀ l z)
  rw [z3, map_zero] at h5
  rw [← h5, map_zero]

/-- **Equivariant maps are planar.** Let `a + b = 2n` and let `q²ʲ - 1` not be a zero divisor for `1 ≤ j < n`. A linear map from
`a` to `b` tensor factors that commutes with the torus, the raising and the lowering operator is planar. -/
theorem Equivariant.planar : ∀ {a b n : ℕ}, a + b = 2 * n →
    (∀ j : ℕ, 1 ≤ j → j < n → (q : R) ^ (2 * j) - 1 ∈ nonZeroDivisors R) → ∀ {f : M a →ₗ[R] M b}, T.Equivariant q f →
      T.Planar q f
  | 0, b, n, h, hq, f, hf => by
    obtain ⟨g, hg, h1⟩ := mem_planarImage_of_invariant (v := f T.u) (by omega) (fun j x y => hq j x (by omega)) (by rw [hf.torus]; rfl)
      (by rw [hf.raise]; simp [TensorTower.raise]) (by rw [hf.lower]; simp [TensorTower.lower])
    have : g = f := LinearMap.ext fun v => by
      obtain ⟨r, rfl⟩ := T.exists_smul v
      rw [map_smul, map_smul]; exact congrArg _ h1
    exact this ▸ hg
  | a + 1, b, n, h, hq, f, hf => by
    have h1 : T.Planar q (T.whisker f ∘ₗ T.cupLast q a) :=
      Equivariant.planar (n := n) (by omega) hq ((equivariant_cupLast a).comp hf.whisker)
    have h2 : f = (-(q : R)) • (T.capLast q b ∘ₗ T.whisker (T.whisker f ∘ₗ T.cupLast q a)) := LinearMap.ext fun v => by
      have hv := congrArg f (T.sum_eq a v)
      rw [map_add] at hv
      have hq' : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
      simp [capLast, cupLast, ← hv]
      linear_combination (norm := module) -(hq' • f (T.i₀ a (T.p₀ a v))) - (hq' • f (T.i₁ a (T.p₁ a v)))
    rw [h2]
    exact (h1.whisker.comp (Planar.cap b)).smul _

/-- If `a + b` is odd and `qʲ - 1` is not a zero divisor for the odd `j < a + b`, an equivariant map is zero. -/
theorem Equivariant.eq_zero : ∀ {a b : ℕ}, (a + b) % 2 = 1 →
    (∀ j : ℕ, j % 2 = 1 → j < a + b → (q : R) ^ j - 1 ∈ nonZeroDivisors R) → ∀ {f : M a →ₗ[R] M b}, T.Equivariant q f → f = 0
  | 0, b, h, hq, f, hf => by
    have h1 : f T.u = 0 := by
      rw [← T.proj_zero_of_invariant (v := f T.u) (fun j a c d => hq j (by omega) (by omega)) (by rw [hf.torus]; rfl)
        (by rw [hf.raise]; simp [TensorTower.raise]) (by rw [hf.lower]; simp [TensorTower.lower])]
      exact T.proj_eq_zero _ (by omega)
    refine LinearMap.ext fun v => ?_
    obtain ⟨r, rfl⟩ := T.exists_smul v
    rw [map_smul, h1, smul_zero, LinearMap.zero_apply]
  | a + 1, b, h, hq, f, hf => by
    have h1 : T.whisker f ∘ₗ T.cupLast q a = 0 := Equivariant.eq_zero (by omega) (fun j x y => hq j x (by omega))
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
