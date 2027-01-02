import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.FinCases

/-!
# Cap and cup energies away from `q = 1`

Companion to `QOU.MassTheory.ClosingArcEnergy`, which treats `q = 1`.

On the two-dimensional strand `V` a closing arc (one cup and one cap) with the
paper's label `a ∈ {1, 2}` weighs `q^(2a - 3)`, that is `q⁻¹` or `q`
(`thm:braid-closure-quantum-trace`). Here the index `a : Fin 2` is the label
minus one, so it weighs `q^(2a - 1)`. Give an arc the energy `f a` by its label.

* `two_mul_arc_energy`: on two labels every arc energy is a label-free part
  plus a multiple of the label weight `w a = ±1`. So a reading that gives the
  two labels the same energy (for instance any function of the arc's turn that
  does not change under `q ↦ q⁻¹`) adds `n` times one number to every state of
  every closure on `n` strands.
* The rest of the file is about the weight part. Its mean over the states of a
  closure, with the state-sum weights (which can be negative) and where `Z ≠ 0`,
  is `dZ / Z`, where `Z(t) = Tr(t^H ρ(β))` on `V^⊗3` and `dZ = t ∂_t Z`,
  both at `t = q`. By quantum Schur–Weyl duality (Jimbo 1986; checked exactly for
  the four words by `computations/probes/cap_cup_energy_generic_q/arc.py`, not
  proved here) `Z = A s₃ + B s₂₁`, where `s₃ = t³ + t + t⁻¹ + t⁻³`,
  `s₂₁ = t + t⁻¹`, `A = q^(exponent sum)` and `B` is the trace of the word in the
  two-dimensional representation of `H₃` below.
* `mean_cross`: two words have the same mean weight exactly when
  `(A₁B₂ - A₂B₁)(s₃' s₂₁ - s₃ s₂₁') = 0`, and `W_eq` computes the second factor:
  `q⁴ (s₃' s₂₁ - s₃ s₂₁') = 2 (q² - 1)(q² + 1)³`.
* `trace_*`: `B` for the electron `σ₀σ₁σ₀`, muon `σ₀⁴σ₁⁻¹`, tau `σ₀⁶σ₁⁻¹` and
  the proton `(σ₀σ₁⁻¹)³`.
* `proton_differs_*`: for `q² ≠ 1` and `q² ≠ -1`, `dZ_p Z_l ≠ dZ_l Z_p` unless
  `q` is a root of an explicit polynomial `P`.
  `P_at_one` shows `P(1) = -2`, so `P` is not the zero polynomial.

The ring is any commutative ring; `qi` stands for `q⁻¹` through `q * qi = 1`.
-/

namespace QOU.MassTheory.ArcEnergyGenericQ

open Finset

variable {R : Type*} [CommRing R]

/-- Label weight of an arc: `-1` for the label of weight `q⁻¹`, `+1` for `q`. -/
def w (a : Fin 2) : R := if a = 0 then -1 else 1

/-- Every arc energy on two labels is a label-free part plus a multiple of
the label weight. -/
theorem two_mul_arc_energy (f : Fin 2 → R) (a : Fin 2) :
    2 * f a = (f 0 + f 1) + (f 1 - f 0) * w a := by
  fin_cases a <;> simp [w] <;> ring

/-- Summed over the `n` arcs of a state. -/
theorem two_mul_state_energy {n : ℕ} (f : Fin 2 → R) (s : Fin n → Fin 2) :
    2 * ∑ i, f (s i) = n * (f 0 + f 1) + (f 1 - f 0) * ∑ i, w (s i) := by
  rw [Finset.mul_sum, Finset.mul_sum]
  simp_rw [two_mul_arc_energy f]
  rw [Finset.sum_add_distrib, Finset.sum_const, Finset.card_univ, Fintype.card_fin,
    nsmul_eq_mul]

/-- A reading that gives both labels the same energy adds `n * f 0` to every
state, whatever the braid and whatever `q`. -/
theorem state_energy_of_symmetric {n : ℕ} (f : Fin 2 → R) (hf : f 0 = f 1)
    (s : Fin n → Fin 2) : ∑ i, f (s i) = n * f 0 := by
  have : ∀ i, f (s i) = f 0 := fun i => by
    rcases Fin.exists_fin_two.mp ⟨s i, rfl⟩ with h | h <;> simp [h, hf]
  simp [this]

/-! ### The two-dimensional representation of `H₃` -/

/-- `2 × 2` operators as functions, composed by `comp`. -/
def comp (X Y : Fin 2 → Fin 2 → R) : Fin 2 → Fin 2 → R :=
  fun i j => ∑ k, X i k * Y k j

def tr (X : Fin 2 → Fin 2 → R) : R := X 0 0 + X 1 1

def one : Fin 2 → Fin 2 → R := fun i j => if i = j then 1 else 0

variable (q qi : R)

def S0 : Fin 2 → Fin 2 → R
  | 0, 0 => q | 0, 1 => 1 | 1, 0 => 0 | 1, 1 => -qi
def S1 : Fin 2 → Fin 2 → R
  | 0, 0 => -qi | 0, 1 => 0 | 1, 0 => 1 | 1, 1 => q
/-- The inverse of `S1` (see `S1_mul_S1inv`). -/
def S1inv : Fin 2 → Fin 2 → R
  | 0, 0 => -q | 0, 1 => 0 | 1, 0 => 1 | 1, 1 => qi

variable {q qi}

/-- Closes the entrywise goals below: each is a ring identity modulo `q * qi = 1`. -/
local macro "hclose " h:ident : tactic => `(tactic| first
  | ring1 | linear_combination $h:ident | linear_combination -$h:ident
  | linear_combination (q + qi) * $h:ident | linear_combination (-(q + qi)) * $h:ident
  | linear_combination q * $h:ident | linear_combination (-q) * $h:ident
  | linear_combination qi * $h:ident | linear_combination (-qi) * $h:ident)

theorem S1_mul_S1inv (h : q * qi = 1) : comp (S1 q qi) (S1inv q qi) = one := by
  funext i j
  fin_cases i <;> fin_cases j <;>
    simp [comp, S1, S1inv, one, Fin.sum_univ_two] <;> hclose h

/-- The Hecke relation `σ² = (q - q⁻¹)σ + 1` for both generators. -/
theorem S0_hecke (h : q * qi = 1) :
    comp (S0 q qi) (S0 q qi) = fun i j => (q - qi) * S0 q qi i j + one i j := by
  funext i j
  fin_cases i <;> fin_cases j <;>
    simp [comp, S0, one, Fin.sum_univ_two] <;> hclose h

theorem S1_hecke (h : q * qi = 1) :
    comp (S1 q qi) (S1 q qi) = fun i j => (q - qi) * S1 q qi i j + one i j := by
  funext i j
  fin_cases i <;> fin_cases j <;>
    simp [comp, S1, one, Fin.sum_univ_two] <;> hclose h

/-- The braid relation. -/
theorem braid (h : q * qi = 1) : comp (comp (S0 q qi) (S1 q qi)) (S0 q qi) =
    comp (comp (S1 q qi) (S0 q qi)) (S1 q qi) := by
  funext i j
  fin_cases i <;> fin_cases j <;>
    simp [comp, S0, S1, Fin.sum_univ_two] <;> hclose h

/-- Trace of the electron `σ₀σ₁σ₀` in the two-dimensional representation. -/
theorem trace_e (h : q * qi = 1) :
    q ^ 0 * tr (comp (comp (S0 q qi) (S1 q qi)) (S0 q qi)) = 0 := by
  simp only [tr, comp, S0, S1, Fin.sum_univ_two]
  linear_combination (-q + qi) * h

/-- Trace of the muon `σ₀⁴σ₁⁻¹` in the two-dimensional representation. -/
theorem trace_mu (h : q * qi = 1) :
    q ^ 5 * tr (comp (comp (comp (comp (S0 q qi) (S0 q qi)) (S0 q qi)) (S0 q qi)) (S1inv q qi)) = -q^10 + q^8 - q^6 + q^4 - q^2 + 1 := by
  simp only [tr, comp, S0, S1inv, Fin.sum_univ_two]
  linear_combination (-q^6 + q^5*qi + q^4*qi^4 - q^4*qi^2 + q^4 + q^3*qi^3 - q^3*qi + q^2*qi^2 - q^2 + q*qi + 1) * h

/-- Trace of the tau `σ₀⁶σ₁⁻¹` in the two-dimensional representation. -/
theorem trace_tau (h : q * qi = 1) :
    q ^ 7 * tr (comp (comp (comp (comp (comp (comp (S0 q qi) (S0 q qi)) (S0 q qi)) (S0 q qi)) (S0 q qi)) (S0 q qi)) (S1inv q qi)) = -q^14 + q^12 - q^10 + q^8 - q^6 + q^4 - q^2 + 1 := by
  simp only [tr, comp, S0, S1inv, Fin.sum_univ_two]
  linear_combination (-q^10 + q^9*qi - q^8*qi^2 + q^8 + q^7*qi^3 - q^7*qi + q^6*qi^6 - q^6*qi^4 + q^6*qi^2 - q^6 + q^5*qi^5 - q^5*qi^3 + q^5*qi + q^4*qi^4 - q^4*qi^2 + q^4 + q^3*qi^3 - q^3*qi + q^2*qi^2 - q^2 + q*qi + 1) * h

/-- Trace of the proton `(σ₀σ₁⁻¹)³` in the two-dimensional representation. -/
theorem trace_p (h : q * qi = 1) :
    q ^ 6 * tr (comp (comp (comp (comp (comp (S0 q qi) (S1inv q qi)) (S0 q qi)) (S1inv q qi)) (S0 q qi)) (S1inv q qi)) = -q^12 + 3*q^10 - 3*q^8 + 4*q^6 - 3*q^4 + 3*q^2 - 1 := by
  simp only [tr, comp, S0, S1inv, Fin.sum_univ_two]
  linear_combination (3*q^7*qi + 3*q^6 - q^5*qi^5 + 3*q^5*qi^3 - 3*q^5*qi - q^4*qi^4 + 3*q^4*qi^2 - 3*q^4 - q^3*qi^3 + 3*q^3*qi - q^2*qi^2 + 3*q^2 - q*qi - 1) * h

/-! ### Mean weight of two words -/

def s3 : R := q ^ 3 + q + qi + qi ^ 3
def s21 : R := q + qi
def s3d : R := 3 * q ^ 3 + q - qi - 3 * qi ^ 3
def s21d : R := q - qi

/-- Two words with Schur–Weyl coefficients `(A₁, B₁)` and `(A₂, B₂)` (so, where
both `Z` are nonzero, equal mean weights exactly when the right side is zero) have
`dZ₁ Z₂ - dZ₂ Z₁ = (A₁B₂ - A₂B₁)(s₃' s₂₁ - s₃ s₂₁')`. -/
theorem mean_cross (A1 B1 A2 B2 : R) :
    (A1 * s3d (q := q) (qi := qi) + B1 * s21d (q := q) (qi := qi)) *
        (A2 * s3 (q := q) (qi := qi) + B2 * s21 (q := q) (qi := qi)) -
      (A2 * s3d (q := q) (qi := qi) + B2 * s21d (q := q) (qi := qi)) *
        (A1 * s3 (q := q) (qi := qi) + B1 * s21 (q := q) (qi := qi)) =
      (A1 * B2 - A2 * B1) *
        (s3d (q := q) (qi := qi) * s21 (q := q) (qi := qi) -
          s3 (q := q) (qi := qi) * s21d (q := q) (qi := qi)) := by
  ring

theorem W_eq (h : q * qi = 1) :
    q ^ 4 * (s3d (q := q) (qi := qi) * s21 (q := q) (qi := qi) -
        s3 (q := q) (qi := qi) * s21d (q := q) (qi := qi)) =
      2 * (q ^ 2 - 1) * (q ^ 2 + 1) ^ 3 := by
  simp only [s3, s21, s3d, s21d]
  linear_combination (4*q^6 - 4*q^4*qi^2 - 2*q^3*qi^3 - 4*q^3*qi - 2*q^2*qi^2 - 4*q^2 - 2*q*qi - 2) * h

/-- The polynomials whose roots are the only `q` at which the proton's mean
weight can equal a lepton's. -/
def Pe : R := (q ^ 4 - q ^ 2 + 1) * (q ^ 8 - 2 * q ^ 6 - 2 * q ^ 2 + 1)
def Pmu : R := (q ^ 4 - q ^ 2 + 1) * (q ^ 10 - 2 * q ^ 8 - q ^ 6 - 2 * q ^ 4 + q ^ 2 + 1)
def Ptau : R := q ^ 18 - 3 * q ^ 16 + 2 * q ^ 14 - 3 * q ^ 12 + 2 * q ^ 10 - 2 * q ^ 8 +
  q ^ 4 - q ^ 2 + 1

variable (q qi) in
/-- Trace of the proton word, the `B` of the proton. -/
def Bp : R := tr (comp (comp (comp (comp (comp (S0 q qi) (S1inv q qi)) (S0 q qi)) (S1inv q qi)) (S0 q qi)) (S1inv q qi))
variable (q qi) in
def Be : R := tr (comp (comp (S0 q qi) (S1 q qi)) (S0 q qi))
variable (q qi) in
def Bmu : R := tr (comp (comp (comp (comp (S0 q qi) (S0 q qi)) (S0 q qi)) (S0 q qi)) (S1inv q qi))
variable (q qi) in
def Btau : R := tr (comp (comp (comp (comp (comp (comp (S0 q qi) (S0 q qi)) (S0 q qi)) (S0 q qi)) (S0 q qi)) (S0 q qi)) (S1inv q qi))

/-- Proton (`A = 1`) against the electron (`A = q³`). -/
theorem cross_e (h : q * qi = 1) :
    q ^ 3 * (1 * Be q qi - q ^ 3 * Bp q qi) = Pe (q := q) := by
  have he := trace_e h
  have hp := trace_p h
  simp only [Be, Bp, Pe] at *
  linear_combination q ^ 3 * he - hp

/-- Proton against the muon (`A = q³`). -/
theorem cross_mu (h : q * qi = 1) :
    q ^ 5 * (1 * Bmu q qi - q ^ 3 * Bp q qi) = Pmu (q := q) := by
  have hm := trace_mu h
  have hp := trace_p h
  simp only [Bmu, Bp, Pmu] at *
  linear_combination hm - q ^ 2 * hp

/-- Proton against the tau (`A = q⁵`). -/
theorem cross_tau (h : q * qi = 1) :
    q ^ 7 * (1 * Btau q qi - q ^ 5 * Bp q qi) = Ptau (q := q) := by
  have ht := trace_tau h
  have hp := trace_p h
  simp only [Btau, Bp, Ptau] at *
  linear_combination ht - q ^ 6 * hp

/-- None of the three polynomials is zero: each is `-2` at `q = 1`. -/
theorem P_at_one : Pe (q := (1 : R)) = -2 ∧ Pmu (q := (1 : R)) = -2 ∧
    Ptau (q := (1 : R)) = -2 := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [Pe, Pmu, Ptau] <;> norm_num

/-- **The proton can differ.** Over a domain with `2 ≠ 0`, with `q² ≠ 1` and `q² ≠ -1`, if
`q` is not a root of `P` then the mean label weight of the proton's closure is
not that of the lepton's: the theorem proves `dZ_p Z_l ≠ dZ_l Z_p`, which means
the mean weights differ wherever both `Z` are nonzero. The electron and tau
versions follow. -/
theorem proton_differs_mu [IsDomain R] (h : q * qi = 1) (h0' : (2 : R) ≠ 0)
    (h1 : q ^ 2 - 1 ≠ 0) (h2 : q ^ 2 + 1 ≠ 0) (hP : Pmu (q := q) ≠ 0) :
    (1 * s3d (q := q) (qi := qi) + Bp q qi * s21d (q := q) (qi := qi)) *
        (q ^ 3 * s3 (q := q) (qi := qi) + Bmu q qi * s21 (q := q) (qi := qi)) -
      (q ^ 3 * s3d (q := q) (qi := qi) + Bmu q qi * s21d (q := q) (qi := qi)) *
        (1 * s3 (q := q) (qi := qi) + Bp q qi * s21 (q := q) (qi := qi)) ≠ 0 := by
  rw [mean_cross]
  intro h0
  have hW := W_eq (q := q) (qi := qi) h
  have hc := cross_mu h
  have key : Pmu (q := q) * (2 * (q ^ 2 - 1) * (q ^ 2 + 1) ^ 3) = 0 := by
    rw [← hW, ← hc]; linear_combination q ^ 9 * h0
  exact mul_ne_zero hP (mul_ne_zero (mul_ne_zero h0' h1) (pow_ne_zero 3 h2)) key

theorem proton_differs_e [IsDomain R] (h : q * qi = 1) (h0' : (2 : R) ≠ 0)
    (h1 : q ^ 2 - 1 ≠ 0) (h2 : q ^ 2 + 1 ≠ 0) (hP : Pe (q := q) ≠ 0) :
    (1 * s3d (q := q) (qi := qi) + Bp q qi * s21d (q := q) (qi := qi)) *
        (q ^ 3 * s3 (q := q) (qi := qi) + Be q qi * s21 (q := q) (qi := qi)) -
      (q ^ 3 * s3d (q := q) (qi := qi) + Be q qi * s21d (q := q) (qi := qi)) *
        (1 * s3 (q := q) (qi := qi) + Bp q qi * s21 (q := q) (qi := qi)) ≠ 0 := by
  rw [mean_cross]
  intro h0
  have hW := W_eq (q := q) (qi := qi) h
  have hc := cross_e h
  have key : Pe (q := q) * (2 * (q ^ 2 - 1) * (q ^ 2 + 1) ^ 3) = 0 := by
    rw [← hW, ← hc]; linear_combination q ^ 7 * h0
  exact mul_ne_zero hP (mul_ne_zero (mul_ne_zero h0' h1) (pow_ne_zero 3 h2)) key

theorem proton_differs_tau [IsDomain R] (h : q * qi = 1) (h0' : (2 : R) ≠ 0)
    (h1 : q ^ 2 - 1 ≠ 0) (h2 : q ^ 2 + 1 ≠ 0) (hP : Ptau (q := q) ≠ 0) :
    (1 * s3d (q := q) (qi := qi) + Bp q qi * s21d (q := q) (qi := qi)) *
        (q ^ 5 * s3 (q := q) (qi := qi) + Btau q qi * s21 (q := q) (qi := qi)) -
      (q ^ 5 * s3d (q := q) (qi := qi) + Btau q qi * s21d (q := q) (qi := qi)) *
        (1 * s3 (q := q) (qi := qi) + Bp q qi * s21 (q := q) (qi := qi)) ≠ 0 := by
  rw [mean_cross]
  intro h0
  have hW := W_eq (q := q) (qi := qi) h
  have hc := cross_tau h
  have key : Ptau (q := q) * (2 * (q ^ 2 - 1) * (q ^ 2 + 1) ^ 3) = 0 := by
    rw [← hW, ← hc]; linear_combination q ^ 11 * h0
  exact mul_ne_zero hP (mul_ne_zero (mul_ne_zero h0' h1) (pow_ne_zero 3 h2)) key

end QOU.MassTheory.ArcEnergyGenericQ
