import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Ring

/-!
# Premise N: superselection and the Schur–Weyl (charge-symmetry) pairing

Self-contained, Mathlib only, ring-first (explicit inverses, no `Field`, no `field_simp`).
No measured value. Prereg: `PREREGISTRATION.md` (P1, P2, P6).
-/

namespace QOU.Nuclear.NPPremiseNSuperselection

open Finset

section Superselection
variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]

/-- **P1 (superselection).** `K = Σ k_i P_i` on complete idempotents (`K * P i = k i • P i`,
`Σ P i = 1`). A linear functional with `ω (K x) = κ ω x` for all `x` vanishes on every `P ν x`
with `κ - k ν` a unit, so it factors through the single sector projection `P μ`. -/
theorem sector_support {ι : Type*} [Fintype ι] [DecidableEq ι] (ω : A →ₗ[R] R) (K : A)
    (P : ι → A) (k : ι → R) (hsum : ∑ i, P i = 1) (hKP : ∀ i, K * P i = k i • P i) (κ : R)
    (hcov : ∀ x, ω (K * x) = κ * ω x) (μ : ι) (hunit : ∀ ν, ν ≠ μ → IsUnit (κ - k ν))
    (x : A) : ω x = ω (P μ * x) := by
  have hz : ∀ ν, ν ≠ μ → ω (P ν * x) = 0 := by
    intro ν hν
    have h1 : ω (K * (P ν * x)) = k ν * ω (P ν * x) := by
      rw [← mul_assoc, hKP, smul_mul_assoc, map_smul, smul_eq_mul]
    have h2 : (κ - k ν) * ω (P ν * x) = 0 := by rw [sub_mul, ← hcov, h1, sub_self]
    exact (hunit ν hν).mul_right_eq_zero.mp h2
  calc ω x = ω ((∑ i, P i) * x) := by rw [hsum, one_mul]
    _ = ∑ i, ω (P i * x) := by rw [sum_mul, map_sum]
    _ = ω (P μ * x) := by
      rw [Finset.sum_eq_single μ (fun ν _ hν => hz ν hν) (by simp)]

/-- A charge-definite functional whose eigenvalue differs from every sector weight by a unit is 0. -/
theorem sector_support_zero {ι : Type*} [Fintype ι] (ω : A →ₗ[R] R) (K : A)
    (P : ι → A) (k : ι → R) (hsum : ∑ i, P i = 1) (hKP : ∀ i, K * P i = k i • P i) (κ : R)
    (hcov : ∀ x, ω (K * x) = κ * ω x) (hunit : ∀ ν, IsUnit (κ - k ν)) (x : A) : ω x = 0 := by
  have hz : ∀ ν, ω (P ν * x) = 0 := by
    intro ν
    have h1 : ω (K * (P ν * x)) = k ν * ω (P ν * x) := by
      rw [← mul_assoc, hKP, smul_mul_assoc, map_smul, smul_eq_mul]
    have h2 : (κ - k ν) * ω (P ν * x) = 0 := by rw [sub_mul, ← hcov, h1, sub_self]
    exact (hunit ν).mul_right_eq_zero.mp h2
  calc ω x = ω ((∑ i, P i) * x) := by rw [hsum, one_mul]
    _ = ∑ i, ω (P i * x) := by rw [sum_mul, map_sum]
    _ = 0 := Finset.sum_eq_zero (fun ν _ => hz ν)

end Superselection

section Theta
variable {M : Type*} [Monoid M]

/-- **P2, braid part.** `Δ = s0 s1 s0` swaps the generators by conjugation (braid relation). -/
theorem delta_s1 (s0 s1 : M) (hb : s0 * s1 * s0 = s1 * s0 * s1) :
    (s0 * s1 * s0) * s1 = s0 * (s0 * s1 * s0) :=
  calc (s0 * s1 * s0) * s1 = s0 * (s1 * s0 * s1) := by simp only [mul_assoc]
    _ = s0 * (s0 * s1 * s0) := by rw [← hb]

theorem delta_s0 (s0 s1 : M) (hb : s0 * s1 * s0 = s1 * s0 * s1) :
    (s0 * s1 * s0) * s0 = s1 * (s0 * s1 * s0) :=
  calc (s0 * s1 * s0) * s0 = (s1 * s0 * s1) * s0 := by rw [hb]
    _ = s1 * (s0 * s1 * s0) := by simp only [mul_assoc]

/-- **P2.** If `G` (= spin flip ∘ tensor reversal) swaps the generators, `Θ = Δ G` commutes
with both generators. -/
theorem theta_comm (s0 s1 G : M) (hb : s0 * s1 * s0 = s1 * s0 * s1)
    (hG0 : G * s0 = s1 * G) (hG1 : G * s1 = s0 * G) :
    (s0 * s1 * s0 * G) * s0 = s0 * (s0 * s1 * s0 * G) ∧
    (s0 * s1 * s0 * G) * s1 = s1 * (s0 * s1 * s0 * G) := by
  constructor
  · rw [mul_assoc, hG0, ← mul_assoc, delta_s1 s0 s1 hb, mul_assoc]
  · rw [mul_assoc, hG1, ← mul_assoc, delta_s0 s0 s1 hb, mul_assoc]

end Theta

section Pairing
variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]

/-- **P6.** `τ` tracial; `Θ` invertible (`Θ Θi = Θi Θ = 1`), commuting with the braid element
`b`, inverting the pivot (`K Θ = Θ Ki`) and carrying `Pp` to `Pn = Θ Pp Θi`. Then the
neutron-sector pivotal trace is the proton-sector trace with the inverse pivot. -/
theorem theta_pairing (τ : A →ₗ[R] R) (hτ : ∀ x y, τ (x * y) = τ (y * x))
    (Θ Θi K Ki Pp b : A) (hΘ : Θi * Θ = 1) (hb : b * Θ = Θ * b) (hK : K * Θ = Θ * Ki) :
    τ (K * (Θ * Pp * Θi) * b) = τ (Ki * Pp * b) := by
  have : K * (Θ * Pp * Θi) * b = Θ * (Ki * Pp * Θi * b) := by
    simp only [← mul_assoc]; rw [hK]
  rw [this, hτ]
  have : Ki * Pp * Θi * b * Θ = Ki * Pp * b := by
    rw [mul_assoc (Ki * Pp * Θi), hb, ← mul_assoc, mul_assoc (Ki * Pp), hΘ, mul_one]
  rw [this]

/-- **Split, forced form.** With `K Pp = q Pp`, `Ki Pp = qi Pp`, the split of pivotal sector traces
is `(qi − q)·τ(Pp b)`: the K-jump times one Hecke-side trace, equal on both sectors. -/
theorem split_forced (τ : A →ₗ[R] R) (hτ : ∀ x y, τ (x * y) = τ (y * x))
    (Θ Θi K Ki Pp b : A) (q qi : R) (hΘ : Θi * Θ = 1) (hb : b * Θ = Θ * b)
    (hK : K * Θ = Θ * Ki) (hq : K * Pp = q • Pp) (hqi : Ki * Pp = qi • Pp) :
    τ (K * (Θ * Pp * Θi) * b) - τ (K * Pp * b) = (qi - q) * τ (Pp * b) := by
  rw [theta_pairing τ hτ Θ Θi K Ki Pp b hΘ hb hK, hq, hqi, smul_mul_assoc, smul_mul_assoc,
    map_smul, map_smul, smul_eq_mul, smul_eq_mul, sub_mul]

/-- **P5, the residual bit.** Conditioning (dividing by the sector's own pivotal weight `k·τ(P)`)
removes the pivot: cleared, `τ(K P b)·τ(P) = τ(P b)·τ(K P)` when `K P = k P`. Hence the
conditional (grand-canonical → canonical) reading is K-blind and gives no split. -/
theorem conditional_blind (τ : A →ₗ[R] R) (K P b : A) (k : R) (hk : K * P = k • P) :
    τ (K * P * b) * τ P = τ (P * b) * τ (K * P) := by
  rw [hk, smul_mul_assoc, map_smul, map_smul, smul_eq_mul, smul_eq_mul]; ring

end Pairing

section TwoStrand
variable {R : Type*} [CommRing R]

/-- Jimbo braiding on `V ⊗ V`, basis `uu, ud, du, dd`, `h = q − qi` (corpus convention). -/
def Rj (q qi : R) : Matrix (Fin 4) (Fin 4) R :=
  !![q, 0, 0, 0; 0, 0, 1, 0; 0, 1, q - qi, 0; 0, 0, 0, q]
/-- Spin flip `F ⊗ F` and tensor swap `P`. -/
def FF : Matrix (Fin 4) (Fin 4) R := !![0, 0, 0, 1; 0, 0, 1, 0; 0, 1, 0, 0; 1, 0, 0, 0]
def Sw : Matrix (Fin 4) (Fin 4) R := !![1, 0, 0, 0; 0, 0, 1, 0; 0, 1, 0, 0; 0, 0, 0, 1]

/-- **P2, two-strand identity.** `(F⊗F) Ř (F⊗F) = P Ř P`. -/
theorem flip_eq_swap (q qi : R) : FF * Rj q qi * FF = Sw * Rj q qi * Sw := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [FF, Sw, Rj, Matrix.mul_apply, Fin.sum_univ_four]

end TwoStrand
end QOU.Nuclear.NPPremiseNSuperselection
