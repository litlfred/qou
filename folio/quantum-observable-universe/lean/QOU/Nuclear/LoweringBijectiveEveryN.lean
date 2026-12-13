/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Nuclear.JimboEveryNMinPoly

/-!
# Lowering is bijective between opposite weights on `V^{⊗n}`, and weight traces are even

Bean `qou-i9et`, hypothesis (H2) of `conj:strong-charge-symmetric`.
-/

set_option autoImplicit false

universe u

namespace QOU.Nuclear.LoweringBijective

open Polynomial QOU.Nuclear.TwoRowSpinDuality QOU.Nuclear.JimboEveryN

variable {R : Type u} [CommRing R] {q : Rˣ}
variable {A : Type*} [Ring A] [Algebra R A]

/-- `F^k` lowers the weight by `2k`. -/
theorem F_pow_weight (ρ : UqRep q A) {v : A} {μ : ℤ} (hv : ρ.K * v = qp q μ • v) :
    ∀ k : ℕ, ρ.K * (ρ.F ^ k * v) = qp q (μ - 2 * k) • (ρ.F ^ k * v)
  | 0 => by simpa using hv
  | k + 1 => by
    rw [pow_succ', mul_assoc, ← mul_assoc ρ.K, ρ.K_F, smul_mul_assoc, mul_assoc,
      F_pow_weight ρ hv k, mul_smul_comm, smul_smul, ← qp_add]
    congr 2; push_cast; ring

/-- `E^k` raises the weight by `2k`. -/
theorem E_pow_weight (ρ : UqRep q A) {v : A} {μ : ℤ} (hv : ρ.K * v = qp q μ • v) :
    ∀ k : ℕ, ρ.K * (ρ.E ^ k * v) = qp q (μ + 2 * k) • (ρ.E ^ k * v)
  | 0 => by simpa using hv
  | k + 1 => by
    rw [pow_succ', mul_assoc, ← mul_assoc ρ.K, ρ.K_E, smul_mul_assoc, mul_assoc,
      E_pow_weight ρ hv k, mul_smul_comm, smul_smul, ← qp_add]
    congr 2; push_cast; ring

/-- On a weight-`μ` vector, `h²·EF` acts as `C − cas(μ − 2)`. -/
theorem EF_weight (ρ : UqRep q A) (hEF : ρ.EFrel) {w : A} {μ : ℤ} (hw : ρ.K * w = qp q μ • w) :
    hq q ^ 2 • (ρ.E * (ρ.F * w)) = ρ.cas * w - casZ q (μ - 2) • w := by
  have hKi := ρ.Ki_of_K hw
  unfold UqRep.EFrel at hEF
  have h1 : hq q ^ 2 • (ρ.E * ρ.F * w) =
      hq q ^ 2 • (ρ.F * ρ.E * w) + hq q • (ρ.K * w - ρ.Ki * w) := by
    have := congrArg (fun x => hq q • (x * w)) hEF
    simp only [smul_mul_assoc, sub_mul, smul_sub, smul_smul] at this
    rw [pow_two]
    linear_combination (norm := module) this
  have key : hq q * (qp q μ - qp q (-μ)) =
      qp q 1 * qp q μ + qp q (-1) * qp q (-μ) - casZ q (μ - 2) := by
    have a : qp q (μ - 2 + 1) = qp q (-1) * qp q μ := by rw [← qp_add]; congr 1; ring
    have b : qp q (-(μ - 2 + 1)) = qp q 1 * qp q (-μ) := by rw [← qp_add]; congr 1; ring
    rw [casZ, hq, a, b]; ring
  rw [← mul_assoc, h1, UqRep.cas, add_mul, add_mul, smul_mul_assoc, smul_mul_assoc, smul_mul_assoc,
    hw, hKi]
  linear_combination (norm := module) key • w

/-- The Casimir polynomial `∏_{j<k} (X − cas(μ − 2 − 2j))`. -/
noncomputable def Qpoly (q : Rˣ) (μ : ℤ) (k : ℕ) : R[X] :=
  ∏ j ∈ Finset.range k, (X - C (casZ q (μ - 2 - 2 * (j : ℤ))))

/-- **Product formula.** On a weight-`μ` vector, `h^{2k}·E^k F^k` acts as a polynomial in the
Casimir: `∏_{j<k} (C − cas(μ − 2 − 2j))`. -/
theorem EkFk_weight (ρ : UqRep q A) (hEF : ρ.EFrel) {v : A} {μ : ℤ}
    (hv : ρ.K * v = qp q μ • v) :
    ∀ k : ℕ, hq q ^ (2 * k) • (ρ.E ^ k * (ρ.F ^ k * v)) = aeval ρ.cas (Qpoly q μ k) * v
  | 0 => by simp [Qpoly]
  | k + 1 => by
    have hw := F_pow_weight ρ hv k
    have hc : Commute ρ.cas (ρ.E ^ k) := (Commute.pow_right (ρ.cas_E hEF) k)
    have step := EF_weight ρ hEF hw
    have ih := EkFk_weight ρ hEF hv k
    have hz : casZ q (μ - 2 * (k : ℕ) - 2) = casZ q (μ - 2 - 2 * (k : ℤ)) := by
      congr 1; ring
    rw [hz] at step
    calc hq q ^ (2 * (k + 1)) • (ρ.E ^ (k + 1) * (ρ.F ^ (k + 1) * v))
        = hq q ^ (2 * k) • (ρ.E ^ k * (hq q ^ 2 • (ρ.E * (ρ.F * (ρ.F ^ k * v))))) := by
          rw [pow_succ, pow_succ', mul_smul_comm, smul_smul, ← pow_add]
          simp only [mul_assoc]; congr 2
      _ = hq q ^ (2 * k) • (ρ.E ^ k * (ρ.cas * (ρ.F ^ k * v)
            - casZ q (μ - 2 - 2 * (k : ℤ)) • (ρ.F ^ k * v))) := by rw [step]
      _ = (ρ.cas - algebraMap R A (casZ q (μ - 2 - 2 * (k : ℤ)))) *
            (hq q ^ (2 * k) • (ρ.E ^ k * (ρ.F ^ k * v))) := by
          rw [mul_sub, ← mul_assoc, ← hc.eq, mul_assoc, mul_smul_comm, sub_mul,
            Algebra.algebraMap_eq_smul_one, smul_mul_assoc, one_mul, smul_sub, mul_smul_comm,
            smul_comm (hq q ^ (2 * k))]
      _ = aeval ρ.cas (Qpoly q μ (k + 1)) * v := by
          rw [ih, ← mul_assoc]
          refine congrArg (· * v) ?_
          rw [Qpoly, Qpoly, Finset.prod_range_succ, mul_comm _ (X - C _), map_mul]
          simp

end QOU.Nuclear.LoweringBijective
