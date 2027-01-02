import MathlibExt.UqMinus
import MathlibExt.PBWCrystal.Lattice

/-!
# Quantum integers near `q = 0`, and divided powers

* `qn q n = 1 + q² + ⋯ + q^{2(n−1)} = q^{n−1}[n]`. It lies in `S`, is `≡ 1` modulo `qS`, and is a unit of `S`
  (`AtZero`), so every quantum integer `[n+1]` is a unit of `K` (`isUnit_qInt`).
* `dp q x n = xⁿ/[n]!`, the divided power in a `K`-algebra, with `[n+1] x^{(n+1)} = x x^{(n)}`, and
  `dpp q x n = x^{(n−1)}` with `x^{(−1)} = 0`.
* `dp_comm_of`: if `y x = λ x y`, then `y x^{(n)} = λⁿ x^{(n)} y`.
-/

namespace QuantumWeight.PBWCrystal

open UqSl2Mod

variable {K : Type*} [CommRing K] (q : Kˣ)

local notation "𝐪" => ((q : Kˣ) : K)
local notation "𝐩" => (((q⁻¹ : Kˣ)) : K)

theorem qp : 𝐪 * 𝐩 = 1 := by simp
theorem pq : 𝐩 * 𝐪 = 1 := by simp

/-- `[m+n] = qⁿ[m] + q⁻ᵐ[n]`. -/
theorem qInt_add (m n : ℕ) : qInt q (m + n) = 𝐪 ^ n * qInt q m + 𝐩 ^ m * qInt q n := by
  induction n with
  | zero => simp
  | succ n ih =>
    have h : 𝐪 ^ n * 𝐩 ^ n = 1 := by rw [← mul_pow, qp, one_pow]
    rw [← add_assoc, qInt_succ' q (m + n), ih, qInt_succ' q n, pow_add]; ring

/-- `[2n]_q = [2]_q [n]_{q²}`. -/
theorem qInt_two_mul (n : ℕ) : qInt q (2 * n) = qInt q 2 * qInt (q ^ 2) n := by
  induction n with
  | zero => simp
  | succ n ih =>
    have : (((q ^ 2)⁻¹ : Kˣ) : K) = 𝐩 ^ 2 := by simp
    rw [mul_add, mul_one, qInt_add, ih, qInt_succ' (q ^ 2), this, Units.val_pow_eq_pow_val,
      ← pow_mul]
    ring

/-- `1 + q² + ⋯ + q^{2(n−1)}`. -/
def qn : ℕ → K
  | 0 => 0
  | n + 1 => 1 + 𝐪 ^ 2 * qn n

@[simp] theorem qn_zero : qn q 0 = 0 := rfl
theorem qn_succ (n : ℕ) : qn q (n + 1) = 1 + 𝐪 ^ 2 * qn q n := rfl

/-- `qⁿ[n+1] = 1 + q² + ⋯ + q^{2n}`. -/
theorem pow_mul_qInt (n : ℕ) : 𝐪 ^ n * qInt q (n + 1) = qn q (n + 1) := by
  induction n with
  | zero => simp [qn_succ]
  | succ n ih =>
    have h : 𝐪 ^ n * 𝐩 ^ n = 1 := by rw [← mul_pow, qp, one_pow]
    rw [qn_succ, ← ih, qInt_succ' q (n + 1)]
    linear_combination (𝐪 * 𝐩) * h + qp q

section Local

variable {q} {S : Subring K} (hS : AtZero S q)
include hS

theorem AtZero.pow_mem (n : ℕ) : 𝐪 ^ n ∈ S := S.pow_mem hS.mem n

theorem qn_mem (n : ℕ) : qn q n ∈ S := by
  induction n with
  | zero => exact S.zero_mem
  | succ n ih => exact S.add_mem S.one_mem (S.mul_mem (hS.pow_mem 2) ih)

/-- `q²` also satisfies the hypothesis. -/
theorem AtZero.sq : AtZero S (q ^ 2) where
  mem := by simpa using hS.pow_mem 2
  inv a ha := by
    obtain ⟨b, hb, h⟩ := hS.inv (𝐪 * a) (S.mul_mem hS.mem ha)
    exact ⟨b, hb, by push_cast; linear_combination h⟩

theorem isUnit_qInt (n : ℕ) : IsUnit (qInt q (n + 1)) := by
  obtain ⟨b, -, hb⟩ := hS.inv (𝐪 * qn q n) (S.mul_mem hS.mem (qn_mem hS n))
  refine IsUnit.of_mul_eq_one (a := _) (𝐪 ^ n * b) ?_
  have := pow_mul_qInt q n
  rw [qn_succ] at this
  linear_combination b * this + hb

end Local

/-! ### Divided powers -/

section dp

variable {U : Type*} [Ring U] [Algebra K U]

/-- `[n]!`. -/
def qFac : ℕ → K
  | 0 => 1
  | n + 1 => qInt q (n + 1) * qFac n

/-- The divided power `x^{(n)} = xⁿ/[n]!` (junk value `0` when `[n]!` is not a unit). -/
noncomputable def dp (x : U) (n : ℕ) : U := Ring.inverse (qFac q n) • x ^ n

/-- `x^{(n−1)}`, with `x^{(−1)} = 0`. -/
noncomputable def dpp (x : U) : ℕ → U
  | 0 => 0
  | n + 1 => dp q x n

@[simp] theorem dp_zero (x : U) : dp q x 0 = 1 := by simp [dp, qFac]
@[simp] theorem dpp_zero (x : U) : dpp q x 0 = 0 := rfl
@[simp] theorem dpp_succ (x : U) (n : ℕ) : dpp q x (n + 1) = dp q x n := rfl

theorem dp_map {U' : Type*} [Ring U'] [Algebra K U'] (φ : U →ₐ[K] U') (x : U) (n : ℕ) :
    φ (dp q x n) = dp q (φ x) n := by simp [dp]

theorem dp_op {U' : Type*} [Ring U'] [Algebra K U'] (φ : U →ₐ[K] U'ᵐᵒᵖ) (x : U) (n : ℕ) :
    (φ (dp q x n)).unop = dp q (φ x).unop n := by simp [dp]

variable {q} (hu : ∀ n, IsUnit (qInt q (n + 1)))
include hu

theorem isUnit_qFac (n : ℕ) : IsUnit (qFac q n) := by
  induction n with
  | zero => exact isUnit_one
  | succ n ih => exact (hu n).mul ih

theorem qInt_smul_dp (x : U) (n : ℕ) : qInt q (n + 1) • dp q x (n + 1) = x * dp q x n := by
  have h1 := Ring.mul_inverse_cancel _ (isUnit_qFac hu n)
  have h2 := Ring.mul_inverse_cancel _ (isUnit_qFac hu (n + 1))
  have : qInt q (n + 1) * Ring.inverse (qFac q (n + 1)) = Ring.inverse (qFac q n) := by
    rw [qFac] at h2
    calc _ = (qFac q n * Ring.inverse (qFac q n)) *
          (qInt q (n + 1) * Ring.inverse (qFac q (n + 1))) := by rw [h1, one_mul]
      _ = Ring.inverse (qFac q n) *
          (qInt q (n + 1) * qFac q n * Ring.inverse (qFac q (n + 1))) := by ring
      _ = _ := by simp only [qFac] at h2 ⊢; rw [h2, mul_one]
  rw [dp, dp, smul_smul, this, pow_succ', mul_smul_comm]

omit hu in
theorem dp_mul_self (x : U) (n : ℕ) : dp q x n * x = x * dp q x n := by
  rw [dp, smul_mul_assoc, mul_smul_comm, ← pow_succ, ← pow_succ']

theorem qInt_smul_dpp (x : U) (n : ℕ) : qInt q n • dp q x n = x * dpp q x n := by
  cases n with
  | zero => simp
  | succ n => exact qInt_smul_dp hu x n

omit hu in
/-- Moving `y` through a divided power of an element with which it `λ`-commutes. -/
theorem dp_comm_of {x y : U} {l : K} (h : y * x = l • (x * y)) (n : ℕ) :
    y * dp q x n = l ^ n • (dp q x n * y) := by
  have : ∀ n, y * x ^ n = l ^ n • (x ^ n * y) := by
    intro n
    induction n with
    | zero => simp
    | succ n ih =>
      rw [pow_succ, ← mul_assoc, ih, smul_mul_assoc, mul_assoc, h, mul_smul_comm, smul_smul,
        mul_assoc, pow_succ]
  rw [dp, mul_smul_comm, this, smul_mul_assoc, smul_comm]

end dp

end QuantumWeight.PBWCrystal
