import QOU.BraidsAndKnots.FuchsianFormal
import Mathlib.RingTheory.PowerSeries.Basic

/-!
# Formal shift of KZ gauge solutions

The algebraic half of the KZ shift invariance (bean `qou-zoyv`, stage S2), over any ring.
Write `H` for the coefficient sequence of a formal solution as a power series. The gauge equation
`k H_k + H_k M₀ = ∑_{j ≤ k} M_{k-j} H_j` reads `Θ H + H M₀ = M H` with the Euler operator
`Θ = w d/dw` (`isFormalGauge_iff_euler`), and `Θ` is a derivation (`euler_mul`). So if `H` solves
`kzM0 A B`, `E` solves `kzM0 0 z` and `z` commutes with everything in sight, then the Cauchy
product `H E` solves `kzM0 A (B + z)` (`isFormalGauge_conv`).

Moved out of `QOU/Transcendental/BraidsAndKnots/KZShift.lean` (names kept); the summed series
`(1 − t)^z` and the associator identities stay there.

Base: generic ring. Sorry-free.

-- Ref: [leitner2026] beans/defs/qou-zoyv (stage S2, shift invariance)
-/

noncomputable section

namespace QOU.KZ.KZShift

open QOU.KZ.FuchsianFormal PowerSeries

section Formal

variable {R : Type*} [Ring R]

/-- The Euler operator `Θ = w d/dw` on power series. -/
def euler (f : PowerSeries R) : PowerSeries R := mk fun k => (k : R) * coeff k f

theorem coeff_euler (f : PowerSeries R) (k : ℕ) : coeff k (euler f) = (k : R) * coeff k f :=
  coeff_mk _ _

/-- `Θ` is a derivation (no commutativity needed: the integer `k` is central). -/
theorem euler_mul (f g : PowerSeries R) : euler (f * g) = euler f * g + f * euler g := by
  ext k
  simp only [coeff_euler, map_add, coeff_mul, Finset.mul_sum]
  rw [← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun p hp => ?_
  rw [Finset.mem_antidiagonal] at hp
  rw [← hp, Nat.cast_add, add_mul, mul_assoc]
  congr 1
  rw [← mul_assoc, ← mul_assoc, (Nat.cast_commute p.2 (coeff p.1 f)).eq]

/-- The power series with coefficient sequence `H`. -/
abbrev ser (H : ℕ → R) : PowerSeries R := mk H

theorem coeff_gaugeLHS (M H : ℕ → R) (k : ℕ) :
    coeff k (euler (ser H) + ser H * C (M 0)) = (k : R) * H k + H k * M 0 := by
  simp only [map_add, coeff_euler, coeff_mul_C, ser, coeff_mk]

theorem coeff_ser_mul (M H : ℕ → R) (k : ℕ) :
    coeff k (ser M * ser H) = ∑ j ∈ Finset.range (k + 1), M (k - j) * H j := by
  rw [coeff_mul, ← Finset.Nat.sum_antidiagonal_swap]
  simp only [ser, coeff_mk, Prod.fst_swap, Prod.snd_swap]
  exact Finset.Nat.sum_antidiagonal_eq_sum_range_succ (fun i j => M j * H i) k

theorem isFormalGauge_iff_euler (M H : ℕ → R) :
    IsFormalGauge M H ↔ euler (ser H) + ser H * C (M 0) = ser M * ser H := by
  rw [PowerSeries.ext_iff]
  simp only [coeff_gaugeLHS, coeff_ser_mul]
  rfl

/-- Series whose coefficients commute pairwise commute. -/
theorem ser_mul_comm {f g : ℕ → R} (h : ∀ i j, Commute (f i) (g j)) :
    ser f * ser g = ser g * ser f := by
  ext k
  rw [coeff_mul, coeff_mul, ← Finset.Nat.sum_antidiagonal_swap]
  refine Finset.sum_congr rfl fun p _ => ?_
  simp only [ser, coeff_mk, Prod.fst_swap, Prod.snd_swap]
  exact (h p.2 p.1).eq

/-- The Cauchy product of coefficient sequences. -/
def conv (H E : ℕ → R) (k : ℕ) : R := ∑ p ∈ Finset.antidiagonal k, H p.1 * E p.2

theorem ser_conv (H E : ℕ → R) : ser (conv H E) = ser H * ser E := by
  ext k; simp [conv, coeff_mul]

theorem ser_kzM0_add (A B z : R) : ser (kzM0 A (B + z)) = ser (kzM0 A B) + ser (kzM0 0 z) := by
  ext k
  rcases k with _ | k <;> simp [kzM0, add_comm]

/-- **Formal shift.** If `H` solves `kzM0 A B` and `E` solves `kzM0 0 z` (so `E = (1 − w)^z`),
with `z` commuting with every `H_k` and every `E_k` commuting with `A`, then the Cauchy product
`H E` solves `kzM0 A (B + z)`. -/
theorem isFormalGauge_conv (A B z : R) (H E : ℕ → R) (hH : IsFormalGauge (kzM0 A B) H)
    (hE : IsFormalGauge (kzM0 0 z) E) (hzH : ∀ k, Commute z (H k))
    (hEA : ∀ k, Commute (E k) A) : IsFormalGauge (kzM0 A (B + z)) (conv H E) := by
  rw [isFormalGauge_iff_euler] at hH hE ⊢
  have hE' : euler (ser E) = ser (kzM0 0 z) * ser E := by
    rw [← hE]; simp [kzM0]
  have hNH : ser H * ser (kzM0 0 z) = ser (kzM0 0 z) * ser H := by
    refine ser_mul_comm fun i j => ?_
    rcases j with _ | j
    · exact Commute.zero_right _
    · exact ((hzH i).symm).neg_right
  have hEC : ser E * C (kzM0 A B 0) = C (kzM0 A B 0) * ser E := by
    ext k; rw [coeff_mul_C, coeff_C_mul]; simp only [ser, coeff_mk]; exact (hEA k).eq
  have h0 : kzM0 A (B + z) 0 = kzM0 A B 0 := rfl
  rw [ser_conv, euler_mul, hE', ser_kzM0_add, h0, mul_assoc (ser H) (ser E), hEC,
    ← mul_assoc (ser H) (ser (kzM0 0 z)), hNH, add_mul, ← mul_assoc (ser (kzM0 A B)), ← hH]
  noncomm_ring

/-- The coefficient sequence `1, 0, 0, …`. -/
def delta0 : ℕ → R := fun k => if k = 0 then 1 else 0

theorem isFormalGauge_delta0 (z : R) : IsFormalGauge (kzM0 z 0) (delta0 (R := R)) := by
  intro k
  rw [Finset.sum_eq_single 0 (fun j _ hj => by simp [delta0, hj]) (by simp)]
  rcases k with _ | k <;> simp [delta0, kzM0]

theorem conv_zero (H E : ℕ → R) (hH : H 0 = 1) (hE : E 0 = 1) : conv H E 0 = 1 := by
  simp [conv, hH, hE]

/-- If `z` commutes with every `H_k`, then `H` solves `kzM0 (B + z) A` iff it solves `kzM0 B A`. -/
theorem isFormalGauge_kzM0_add_left (A B z : R) (H : ℕ → R) (hz : ∀ k, Commute z (H k))
    (hH : IsFormalGauge (kzM0 B A) H) : IsFormalGauge (kzM0 (B + z) A) H := by
  rw [isFormalGauge_iff_euler] at hH ⊢
  have e : ser (kzM0 (B + z) A) = ser (kzM0 B A) + C z := by
    ext k; rcases k with _ | k <;> simp [kzM0]
  have hc : ser H * C z = C z * ser H := by
    ext k; rw [coeff_mul_C, coeff_C_mul]; simp only [ser, coeff_mk]; exact (hz k).eq.symm
  have h0 : kzM0 (B + z) A 0 = kzM0 B A 0 + z := rfl
  rw [e, h0, map_add, mul_add, add_mul, ← hH, hc]
  abel

end Formal

end QOU.KZ.KZShift

end
