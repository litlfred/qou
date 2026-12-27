import Mathlib.RingTheory.TensorProduct.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Module

/-!
# The defining relations of `U_q(𝔤)` pass to tensor products

Let `(ι, p, m)` be a Cartan datum: `p i j = (α_i, α_j)` is a symmetric integral form and
`m i j = 1 - a_ij`, `a_ij = 2 (α_i, α_j) / (α_i, α_i)` (`CartanDatum`). Let `s` be a unit of `K`,
`q = s²` and `q_i = s^{(α_i, α_i)}`. `IsUq s C e f k k'` says that elements `e_i`, `f_i`, `k_i` and
`k'_i = k_i⁻¹` of a `K`-algebra satisfy the relations of Jimbo's form of `U_q(𝔤)`:

* the `k_i` commute, `k_i e_j = s^{(α_i, α_j)} e_j k_i` and `k_i f_j = s^{-(α_i, α_j)} f_j k_i`;
* `(q_i - q_i⁻¹) (e_i f_i - f_i e_i) = k_i² - k_i⁻²`, and `e_i f_j = f_j e_i` for `i ≠ j`;
* the q-Serre relations `qSerre q_i (m i j) e_i e_j = 0` and the same for `f`, for `i ≠ j`.

`IsUq.tensor`: if `(e, f, k)` in `A` and `(e', f', k')` in `B` satisfy them, so do
`k_i ⊗ e'_i + e_i ⊗ k'_i⁻¹`, `k_i ⊗ f'_i + f_i ⊗ k'_i⁻¹`, `k_i ⊗ k'_i` in `A ⊗ B`.

## The q-Serre relation

`qSerre u m x y = ∏_{t < m} (L_x - u^{m-1-2t} R_x) y`, with `L_x`, `R_x` the left and right
multiplications, which commute. Expanded, this is `Σ_r (-1)^r [m, r]_u x^{m-r} y x^r`
(`qSerre_one`, `qSerre_two`, `qSerre_three` for the values of `m` of the classical types).

**Proof for a tensor product.** Let `X = X₁ + X₂` with `X₂ X₁ = w X₁ X₂` and `X₂ Y = c₀ Y X₂`. The
factors `L_X - c₀ w^t R_X`, applied in the order `t = 0, 1, …`, do not see `X₂`
(`qProd_add_left`). For `Y₁ = k ⊗ e_j` this is the order of `qSerre`, for `Y₂ = e_j ⊗ k⁻¹` with
`X₁`, `X₂` exchanged it is the reversed order, and both orders give the same product. So
`qSerre u m X (Y₁ + Y₂)` is the sum of the q-Serre elements of the two factors, tensored with
products of the `k_i`.

## Base ring (§7c)

Any commutative ring and any unit `s`; `q_i - q_i⁻¹` need not be invertible.
-/

set_option autoImplicit false

namespace QOU.QuantumSerre

open TensorProduct

/-! ### The q-Serre element -/

section Serre

variable {K A : Type*} [CommRing K] [Ring A] [Algebra K A]

/-- `x z - c z x`. -/
def qComm (c : K) (x z : A) : A := x * z - c • (z * x)

/-- `∏_{t < n} (L_x - c_t R_x) z`. -/
def qProd (x : A) (c : ℕ → K) : ℕ → A → A
  | 0, z => z
  | n + 1, z => qComm (c n) x (qProd x c n z)

/-- The q-Serre element `∏_{t < m} (L_x - u^{m-1-2t} R_x) y`. -/
def qSerre (u : Kˣ) (m : ℕ) (x y : A) : A :=
  qProd x (fun t => ((u ^ ((m : ℤ) - 1 - 2 * t) : Kˣ) : K)) m y

lemma qComm_comm (c c' : K) (x z : A) : qComm c x (qComm c' x z) = qComm c' x (qComm c x z) := by
  simp only [qComm, mul_sub, sub_mul, mul_smul_comm, smul_mul_assoc, mul_assoc]
  module

lemma qComm_qProd (x : A) (c : ℕ → K) (c' : K) (z : A) :
    ∀ n, qComm c' x (qProd x c n z) = qProd x c n (qComm c' x z)
  | 0 => rfl
  | n + 1 => by rw [qProd, qProd, qComm_comm, qComm_qProd x c c' z n]

lemma qProd_succ' (x : A) (c : ℕ → K) (z : A) :
    ∀ n, qProd x c (n + 1) z = qProd x (fun t => c (t + 1)) n (qComm (c 0) x z)
  | 0 => rfl
  | n + 1 => by rw [qProd, qProd_succ' x c z n, qProd]

lemma qProd_congr (x : A) {c c' : ℕ → K} (z : A) :
    ∀ n, (∀ t < n, c t = c' t) → qProd x c n z = qProd x c' n z
  | 0, _ => rfl
  | n + 1, h => by
    rw [qProd, qProd, h n n.lt_succ_self,
      qProd_congr x z n fun t ht => h t (ht.trans n.lt_succ_self)]

/-- The factors may be taken in the reversed order. -/
lemma qProd_reflect (x : A) (z : A) :
    ∀ (n : ℕ) (c : ℕ → K), qProd x c n z = qProd x (fun t => c (n - 1 - t)) n z
  | 0, _ => rfl
  | n + 1, c => by
    rw [qProd_succ' x (fun t => c (n + 1 - 1 - t)), qProd, qProd_reflect x z n c, qComm_qProd]
    refine qProd_congr x _ n fun t ht => congrArg c ?_
    omega

lemma qComm_add (c : K) (x z z' : A) : qComm c x (z + z') = qComm c x z + qComm c x z' := by
  simp only [qComm, mul_add, add_mul, smul_add]; abel

lemma qProd_add (x : A) (c : ℕ → K) (z z' : A) :
    ∀ n, qProd x c n (z + z') = qProd x c n z + qProd x c n z'
  | 0 => rfl
  | n + 1 => by rw [qProd, qProd_add x c z z' n, qComm_add]; rfl

/-- The q-Serre element with its factors in the reversed order. -/
lemma qSerre_reverse (u : Kˣ) (m : ℕ) (x y : A) :
    qSerre u m x y = qProd x (fun t => ((u ^ (1 - (m : ℤ) + 2 * t) : Kˣ) : K)) m y := by
  rw [qSerre, qProd_reflect]
  refine qProd_congr x y m fun t ht => ?_
  dsimp only
  congr 2
  omega

/-- `qSerre` is symmetric in `u` and `u⁻¹`. -/
lemma qSerre_inv (u : Kˣ) (m : ℕ) (x y : A) : qSerre u⁻¹ m x y = qSerre u m x y := by
  rw [qSerre_reverse u, qSerre]
  refine qProd_congr x y m fun t _ => ?_
  rw [inv_zpow, ← zpow_neg]
  congr 2
  ring

lemma qSerre_one (u : Kˣ) (x y : A) : qSerre u 1 x y = x * y - y * x := by
  simp [qSerre, qProd, qComm]

lemma qSerre_two (u : Kˣ) (x y : A) :
    qSerre u 2 x y = x * x * y - ((u : K) + (u⁻¹ : Kˣ)) • (x * y * x) + y * x * x := by
  simp only [qSerre, qProd, qComm, mul_sub, sub_mul, mul_smul_comm, smul_mul_assoc, mul_assoc]
  norm_num
  rw [smul_sub, smul_smul, Units.inv_mul]
  module

/-- `[3] = u² + 1 + u⁻²`. -/
lemma qSerre_three (u : Kˣ) (x y : A) :
    qSerre u 3 x y = x * x * x * y - ((u : K) ^ 2 + 1 + (u⁻¹ : Kˣ) ^ 2) • (x * x * y * x) +
      ((u : K) ^ 2 + 1 + (u⁻¹ : Kˣ) ^ 2) • (x * y * x * x) - y * x * x * x := by
  have h : (u : K) * (u⁻¹ : Kˣ) = 1 := u.mul_inv
  have h2 : ((u⁻¹ : Kˣ) : K) ^ 2 * (u : K) ^ 2 = 1 := by
    rw [← mul_pow, mul_comm, h, one_pow]
  have e0 : ((u ^ (((3 : ℕ) : ℤ) - 1 - 2 * ((0 : ℕ) : ℤ)) : Kˣ) : K) = (u : K) ^ 2 := by
    norm_num; norm_cast
  have e1 : ((u ^ (((3 : ℕ) : ℤ) - 1 - 2 * ((1 : ℕ) : ℤ)) : Kˣ) : K) = 1 := by norm_num
  have e2 : ((u ^ (((3 : ℕ) : ℤ) - 1 - 2 * ((2 : ℕ) : ℤ)) : Kˣ) : K) =
      ((u⁻¹ : Kˣ) : K) ^ 2 := by
    rw [show (((3 : ℕ) : ℤ) - 1 - 2 * ((2 : ℕ) : ℤ)) = -2 by norm_num, zpow_neg, ← inv_zpow]
    norm_cast
  simp only [qSerre, qProd, e0, e1, e2, qComm, mul_sub, sub_mul, mul_smul_comm, smul_mul_assoc,
    mul_assoc, smul_sub, smul_smul, one_smul]
  match_scalars <;> first | ring1 | linear_combination h2 | linear_combination (-1 : K) * h2

/-- **The summand `X₂` drops out**: if `X₂ X₁ = w X₁ X₂` and `X₂ Y = c₀ Y X₂`, the factors
`L - c₀ w^t R` for `X₁ + X₂` and for `X₁` agree on `Y`. -/
lemma qProd_add_left {x₁ x₂ y : A} {w : K} {c : ℕ → K} (hx : x₂ * x₁ = w • (x₁ * x₂))
    (hy : x₂ * y = c 0 • (y * x₂)) (hc : ∀ t, c (t + 1) = w * c t) :
    ∀ n, qProd (x₁ + x₂) c n y = qProd x₁ c n y ∧
      x₂ * qProd x₁ c n y = c n • (qProd x₁ c n y * x₂)
  | 0 => ⟨rfl, hy⟩
  | n + 1 => by
    obtain ⟨h1, h2⟩ := qProd_add_left hx hy hc n
    have h3 (z : A) : x₂ * (x₁ * z) = w • (x₁ * (x₂ * z)) := by
      rw [← mul_assoc, hx, smul_mul_assoc, mul_assoc]
    refine ⟨?_, ?_⟩
    · rw [qProd, h1, qProd, qComm, qComm, add_mul, mul_add, h2]; module
    · rw [qProd, qComm, hc, mul_sub, h3, h2, mul_smul_comm (c n) x₂, ← mul_assoc x₂, h2,
        smul_mul_assoc, mul_assoc _ x₂, hx]
      simp only [mul_smul_comm, sub_mul, smul_mul_assoc, mul_assoc]
      module

end Serre

/-! ### Cartan data and the relations -/

/-- A Cartan datum: `p i j = (α_i, α_j)` and `m i j = 1 - 2 (α_i, α_j) / (α_i, α_i)`. -/
structure CartanDatum (ι : Type*) where
  p : ι → ι → ℤ
  m : ι → ι → ℕ
  symm : ∀ i j, p i j = p j i
  cartan : ∀ i j, i ≠ j → 2 * p i j = p i i * (1 - m i j)

variable {ι K A B : Type*} [CommRing K] [Ring A] [Algebra K A] [Ring B] [Algebra K B]

/-- The defining relations of `U_q(𝔤)`, `q = s²`, for the elements `e i`, `f i`, `k i`, and
`k' i = (k i)⁻¹`. -/
structure IsUq (s : Kˣ) (C : CartanDatum ι) (e f k k' : ι → A) : Prop where
  kk' : ∀ i, k i * k' i = 1
  k'k : ∀ i, k' i * k i = 1
  kk : ∀ i j, k i * k j = k j * k i
  ke : ∀ i j, k i * e j = ((s ^ C.p i j : Kˣ) : K) • (e j * k i)
  kf : ∀ i j, k i * f j = ((s ^ (-C.p i j) : Kˣ) : K) • (f j * k i)
  ef : ∀ i, (((s ^ C.p i i : Kˣ) : K) - ((s ^ (-C.p i i) : Kˣ) : K)) • (e i * f i - f i * e i) =
    k i * k i - k' i * k' i
  ef_ne : ∀ i j, i ≠ j → e i * f j = f j * e i
  serre_e : ∀ i j, i ≠ j → qSerre (s ^ C.p i i) (C.m i j) (e i) (e j) = 0
  serre_f : ∀ i j, i ≠ j → qSerre (s ^ C.p i i) (C.m i j) (f i) (f j) = 0

/-- `k x = c x k` gives `x k⁻¹ = c k⁻¹ x`. -/
lemma mul_inv_of_mul {c : K} {k k' x : A} (h1 : k * k' = 1) (h2 : k' * k = 1)
    (h : k * x = c • (x * k)) : x * k' = c • (k' * x) := by
  have h3 : k' * (k * x) * k' = c • (k' * x) := by
    rw [h, mul_smul_comm, smul_mul_assoc, mul_assoc, mul_assoc, h1, mul_one]
  rw [← h3, ← mul_assoc, h2, one_mul]

section Tensor

variable {s : Kˣ} {C : CartanDatum ι} {e f k k' : ι → A} {e₂ f₂ k₂ k₂' : ι → B}

lemma qProd_tmul_left {k l : A} (h : k * l = l * k) (c : ℕ → K) (x y : B) :
    ∀ n, qProd (k ⊗ₜ[K] x) c n (l ⊗ₜ y) = (k ^ n * l) ⊗ₜ qProd x c n y
  | 0 => by rw [pow_zero, one_mul]; rfl
  | n + 1 => by
    have h1 : k ^ n * l * k = k ^ (n + 1) * l := by rw [mul_assoc, ← h, ← mul_assoc, pow_succ]
    rw [qProd, qProd_tmul_left h c x y n, qComm, Algebra.TensorProduct.tmul_mul_tmul,
      Algebra.TensorProduct.tmul_mul_tmul, h1, ← mul_assoc, ← pow_succ', ← tmul_smul, ← tmul_sub]
    rfl

lemma qProd_tmul_right {k l : B} (h : k * l = l * k) (c : ℕ → K) (x y : A) :
    ∀ n, qProd (x ⊗ₜ[K] k) c n (y ⊗ₜ l) = qProd x c n y ⊗ₜ (k ^ n * l)
  | 0 => by rw [pow_zero, one_mul]; rfl
  | n + 1 => by
    have h1 : k ^ n * l * k = k ^ (n + 1) * l := by rw [mul_assoc, ← h, ← mul_assoc, pow_succ]
    rw [qProd, qProd_tmul_right h c x y n, qComm, Algebra.TensorProduct.tmul_mul_tmul,
      Algebra.TensorProduct.tmul_mul_tmul, h1, ← mul_assoc, ← pow_succ', smul_tmul', ← sub_tmul]
    rfl

/-- **The q-Serre relation for a coproduct.** `a = (α_i, α_j)`, `d = (α_i, α_i)`; for `f` the signs
of `a` and `d` are reversed. -/
theorem qSerre_tensor {u : Kˣ} {m : ℕ} {k l x y : A} {k₂ l₂ x₂ y₂ : B} {v w : Kˣ}
    (hkl : k * l = l * k) (hkl₂ : k₂ * l₂ = l₂ * k₂)
    (hv : v * v = u ^ (2 : ℤ)) (hw : w * w = u ^ (1 - (m : ℤ)))
    (hkx : k * x = (v : K) • (x * k)) (hky : k * y = (w : K) • (y * k))
    (hlx : l * x = (w : K) • (x * l))
    (hxk : x₂ * k₂ = (v : K) • (k₂ * x₂)) (hyk : y₂ * k₂ = (w : K) • (k₂ * y₂))
    (hxl : x₂ * l₂ = (w : K) • (l₂ * x₂))
    (h1 : qSerre u m x y = 0) (h2 : qSerre u m x₂ y₂ = 0) :
    qSerre u m (k ⊗ₜ[K] x₂ + x ⊗ₜ k₂) (l ⊗ₜ y₂ + y ⊗ₜ l₂) = 0 := by
  have hvi : ((v⁻¹ : Kˣ) : K) * v = 1 := v.inv_mul
  have hwi : ((w⁻¹ : Kˣ) : K) * w = 1 := w.inv_mul
  have hz (a b : ℤ) : ((u ^ (a + b) : Kˣ) : K) = (u ^ a : Kˣ) * (u ^ b : Kˣ) := by
    rw [zpow_add, Units.val_mul]
  have hv' : ((u ^ (2 : ℤ) : Kˣ) : K) = v * v := by rw [← hv, Units.val_mul]
  have hw' : ((u ^ (1 - (m : ℤ)) : Kˣ) : K) = w * w := by rw [← hw, Units.val_mul]
  have hv'' : ((u ^ (-2 : ℤ) : Kˣ) : K) = (v⁻¹ : Kˣ) * (v⁻¹ : Kˣ) := by
    rw [← Units.val_mul, ← mul_inv, hv, zpow_neg]
  have hw'' : ((u ^ ((m : ℤ) - 1) : Kˣ) : K) = (w⁻¹ : Kˣ) * (w⁻¹ : Kˣ) := by
    rw [← Units.val_mul, ← mul_inv, hw, ← zpow_neg, neg_sub]
  have e1 : (k ⊗ₜ[K] x₂) * (x ⊗ₜ k₂) = ((v : K) * v) • ((x ⊗ₜ k₂) * (k ⊗ₜ[K] x₂)) := by
    rw [Algebra.TensorProduct.tmul_mul_tmul, Algebra.TensorProduct.tmul_mul_tmul, hkx, hxk,
      smul_tmul_smul]
  have e2 : (x ⊗ₜ k₂) * (k ⊗ₜ[K] x₂) =
      ((u ^ (-2 : ℤ) : Kˣ) : K) • ((k ⊗ₜ[K] x₂) * (x ⊗ₜ k₂)) := by
    rw [e1, smul_smul, hv'', mul_mul_mul_comm, hvi, one_mul, one_smul]
  have e3 : (x ⊗ₜ k₂) * (l ⊗ₜ[K] y₂) =
      ((u ^ ((m : ℤ) - 1) : Kˣ) : K) • ((l ⊗ₜ[K] y₂) * (x ⊗ₜ k₂)) := by
    rw [Algebra.TensorProduct.tmul_mul_tmul, Algebra.TensorProduct.tmul_mul_tmul, hlx, hyk,
      smul_tmul_smul, smul_smul, hw'', mul_mul_mul_comm, hwi, one_mul, one_smul]
  have e4 : (k ⊗ₜ[K] x₂) * (y ⊗ₜ l₂) =
      ((u ^ (1 - (m : ℤ)) : Kˣ) : K) • ((y ⊗ₜ l₂) * (k ⊗ₜ[K] x₂)) := by
    rw [Algebra.TensorProduct.tmul_mul_tmul, Algebra.TensorProduct.tmul_mul_tmul, hky, hxl,
      smul_tmul_smul, hw']
  have p1 := (qProd_add_left (y := l ⊗ₜ[K] y₂)
    (c := fun t : ℕ => ((u ^ ((m : ℤ) - 1 - 2 * t) : Kˣ) : K)) e2
    (by simpa only [Nat.cast_zero, mul_zero, sub_zero] using e3)
    (fun t => by rw [← hz]; push_cast; ring_nf) m).1
  have p2 := (qProd_add_left (y := y ⊗ₜ[K] l₂)
    (c := fun t : ℕ => ((u ^ (1 - (m : ℤ) + 2 * t) : Kˣ) : K))
    (e1.trans (by rw [← hv'])) (by simpa only [Nat.cast_zero, mul_zero, add_zero] using e4)
    (fun t => by rw [← hz]; push_cast; ring_nf) m).1
  have p3 : qSerre u m (k ⊗ₜ[K] x₂ + x ⊗ₜ k₂) (l ⊗ₜ y₂ + y ⊗ₜ l₂) =
      qSerre u m (k ⊗ₜ[K] x₂) (l ⊗ₜ y₂) + qSerre u m (x ⊗ₜ[K] k₂) (y ⊗ₜ l₂) := by
    rw [qSerre_reverse u m (x ⊗ₜ[K] k₂), ← p2, add_comm (x ⊗ₜ[K] k₂), ← qSerre_reverse, qSerre,
      qProd_add, p1]
    rfl
  have p4 : qSerre u m (k ⊗ₜ[K] x₂) (l ⊗ₜ y₂) = (k ^ m * l) ⊗ₜ qSerre u m x₂ y₂ :=
    qProd_tmul_left hkl _ _ _ m
  have p5 : qSerre u m (x ⊗ₜ[K] k₂) (y ⊗ₜ l₂) = qSerre u m x y ⊗ₜ (k₂ ^ m * l₂) :=
    qProd_tmul_right hkl₂ _ _ _ m
  rw [p3, p4, p5, h1, h2, tmul_zero, zero_tmul, add_zero]

namespace IsUq

lemma ke' (h : IsUq s C e f k k') (i j : ι) :
    e j * k' i = ((s ^ C.p i j : Kˣ) : K) • (k' i * e j) :=
  mul_inv_of_mul (h.kk' i) (h.k'k i) (h.ke i j)

lemma kf' (h : IsUq s C e f k k') (i j : ι) :
    f j * k' i = ((s ^ (-C.p i j) : Kˣ) : K) • (k' i * f j) :=
  mul_inv_of_mul (h.kk' i) (h.k'k i) (h.kf i j)

lemma kk'_comm (h : IsUq s C e f k k') (i j : ι) : k i * k' j = k' j * k i := by
  have := mul_inv_of_mul (c := (1 : K)) (h.kk' j) (h.k'k j) (x := k i) (by rw [one_smul, h.kk])
  rwa [one_smul] at this

lemma k'k' (h : IsUq s C e f k k') (i j : ι) : k' i * k' j = k' j * k' i := by
  have := mul_inv_of_mul (c := (1 : K)) (h.kk' j) (h.k'k j) (x := k' i)
    (by rw [one_smul, h.kk'_comm])
  rwa [one_smul] at this

/-- **The coproduct of `U_q(𝔤)`**: the relations hold for `k ⊗ e' + e ⊗ k'⁻¹`,
`k ⊗ f' + f ⊗ k'⁻¹` and `k ⊗ k'`. -/
theorem tensor (h : IsUq s C e f k k') (h₂ : IsUq s C e₂ f₂ k₂ k₂') :
    IsUq s C (fun i => k i ⊗ₜ[K] e₂ i + e i ⊗ₜ k₂' i) (fun i => k i ⊗ₜ f₂ i + f i ⊗ₜ k₂' i)
      (fun i => k i ⊗ₜ k₂ i) (fun i => k' i ⊗ₜ k₂' i) := by
  have hcancel (n : ℤ) : ((s ^ (-n) : Kˣ) : K) * (s ^ n : Kˣ) = 1 := by
    rw [← Units.val_mul, ← zpow_add, neg_add_cancel, zpow_zero, Units.val_one]
  have hcross (i j : ι) : (k i * f j) ⊗ₜ[K] (e₂ i * k₂' j) = (f j * k i) ⊗ₜ (k₂' j * e₂ i) := by
    rw [h.kf, h₂.ke', smul_tmul_smul, C.symm j i, hcancel, one_smul]
  have hcross' (i j : ι) : (e i * k j) ⊗ₜ[K] (k₂' i * f₂ j) = (k j * e i) ⊗ₜ (f₂ j * k₂' i) := by
    rw [h.ke, h₂.kf', smul_tmul_smul, C.symm j i, mul_comm, hcancel, one_smul]
  refine ⟨fun i => ?_, fun i => ?_, fun i j => ?_, fun i j => ?_, fun i j => ?_, fun i => ?_,
    fun i j hij => ?_, fun i j hij => ?_, fun i j hij => ?_⟩
  · rw [Algebra.TensorProduct.tmul_mul_tmul, h.kk', h₂.kk']; rfl
  · rw [Algebra.TensorProduct.tmul_mul_tmul, h.k'k, h₂.k'k]; rfl
  · rw [Algebra.TensorProduct.tmul_mul_tmul, Algebra.TensorProduct.tmul_mul_tmul, h.kk, h₂.kk]
  · simp only [mul_add, add_mul, Algebra.TensorProduct.tmul_mul_tmul, smul_add]
    rw [h.ke, h₂.ke, h.kk, h₂.kk'_comm, tmul_smul, smul_tmul', smul_tmul']
  · simp only [mul_add, add_mul, Algebra.TensorProduct.tmul_mul_tmul, smul_add]
    rw [h.kf, h₂.kf, h.kk, h₂.kk'_comm, tmul_smul, smul_tmul', smul_tmul']
  · have e1 : (k i ⊗ₜ[K] e₂ i + e i ⊗ₜ k₂' i) * (k i ⊗ₜ f₂ i + f i ⊗ₜ k₂' i) -
        (k i ⊗ₜ f₂ i + f i ⊗ₜ k₂' i) * (k i ⊗ₜ[K] e₂ i + e i ⊗ₜ k₂' i) =
        (k i * k i) ⊗ₜ (e₂ i * f₂ i - f₂ i * e₂ i) +
          (e i * f i - f i * e i) ⊗ₜ (k₂' i * k₂' i) := by
      simp only [mul_add, add_mul, Algebra.TensorProduct.tmul_mul_tmul, tmul_sub, sub_tmul]
      rw [hcross, hcross']; abel
    rw [e1, smul_add, ← tmul_smul, smul_tmul', h.ef, h₂.ef]
    simp only [Algebra.TensorProduct.tmul_mul_tmul, tmul_sub, sub_tmul]
    abel
  · simp only [mul_add, add_mul, Algebra.TensorProduct.tmul_mul_tmul]
    rw [hcross, hcross', h.ef_ne i j hij, h₂.ef_ne i j hij, h.kk i j, h₂.k'k' i j]; abel
  · have hw : s ^ C.p i j * s ^ C.p i j = (s ^ C.p i i) ^ (1 - (C.m i j : ℤ)) := by
      rw [← zpow_add, ← zpow_mul, ← C.cartan i j hij, two_mul]
    refine qSerre_tensor (h.kk i j) (h₂.k'k' i j) (zpow_two _).symm hw (h.ke i i) (h.ke i j) ?_
      (h₂.ke' i i) (h₂.ke' i j) ?_ (h.serre_e i j hij) (h₂.serre_e i j hij)
    · rw [C.symm i j]; exact h.ke j i
    · rw [C.symm i j]; exact h₂.ke' j i
  · have hw : s ^ (-C.p i j) * s ^ (-C.p i j) = (s ^ C.p i i)⁻¹ ^ (1 - (C.m i j : ℤ)) := by
      rw [← zpow_add, inv_zpow, ← zpow_mul, ← C.cartan i j hij, ← zpow_neg]; congr 1; ring
    have hv : s ^ (-C.p i i) * s ^ (-C.p i i) = (s ^ C.p i i)⁻¹ ^ (2 : ℤ) := by
      rw [zpow_two, zpow_neg]
    rw [← qSerre_inv]
    refine qSerre_tensor (h.kk i j) (h₂.k'k' i j) hv hw (h.kf i i) (h.kf i j) ?_
      (h₂.kf' i i) (h₂.kf' i j) ?_ ((qSerre_inv _ _ _ _).trans (h.serre_f i j hij))
      ((qSerre_inv _ _ _ _).trans (h₂.serre_f i j hij))
    · rw [C.symm i j]; exact h.kf j i
    · rw [C.symm i j]; exact h₂.kf' j i

end IsUq

end Tensor

end QOU.QuantumSerre
