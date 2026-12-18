import Mathlib.Data.Matrix.Basic
import Mathlib.Data.Fin.VecNotation
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.LinearCombination

/-!
# Spin-orbit premise class (N43): what the algebra settles about the readings

Generic over a commutative ring, `q⁻¹` read as `Ring.inverse q` (AGENTS.md §7c, zero `ℝ`, no measured value, no `sorry`, no `class`
standing in for a proof). Scope (a)/(b) statements about the corpus integer program and the
orientation readings of the named choice N43; nothing is wired.

1. **Letters.** In any ring with `σ² = hσ + 1`, the backward letter `σ⁻¹` is `σ − h`
   (`inv_eq_sub`), so the `d = −1` letters of the integer program are exactly the inverses.
2. **Cost gap at length two** (`gap_two`). For a linear functional `τ` with `τ 1 = 1`,
   `τ σ² − τ σ⁻² = h (2 τ σ − h)`. With `τ σ = z_D = q³/(q²+1)` this is
   `(q²−1)(q⁴+1) / (q²(q²+1))` (`gap_two_zD`), which has the sign of `q − 1`
   (`gap_two_zD_pos_iff`): for every real `q > 0` the backward word is cheaper iff `q > 1`, and
   the preference flips at `q = 1/q₀`. So the cost preference is fixed by `sign(h)`, not selected.
3. **Two-dimensional block of `H₃`.** The Hecke and braid relations of the explicit `2×2`
   matrices (`s1_sq`, `s2_sq`, `braid`), and the trace of every product of dressed letters is
   unchanged under reversal of the word (`trace_reverse`). Reading-3 feasibility and the
   pair costs on this block are therefore blind to word reversal.
4. **Premise versus `tanh(λ/2)`.** `(q−1)/2 = tanh(λ/2) · (q+1)/2` exactly, with difference
   `(q−1)²/(2(q+1))`; the two are equal iff `q = 1`. The odd and even parts of the forward step
   under `q ↦ 1/q` are `(q²−1)/(2q)` and `(q−1)²/(2q)`, with ratio `(q−1)/(q+1)`.
5. **Orientation weight.** `P = (1+β)/2` with `β² = 1` is an idempotent with complement
   `Q = (1−β)/2`, `P + Q = 1`, `P Q = 0`: a coupling carried by the forward sector only has
   weight `1/2` on the identity of the two sectors. This is the content shared by readings (a)
   and (e) of N43.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace QOU.Nuclear.SpinOrbitReadingsReduction

/-! ## §1. Letters and the length-two cost gap -/

section Letters

variable {A : Type*} [Ring A]

/-- If `σ² = hσ + 1` then `σ (σ − h) = 1`: the backward letter is `σ − h`. -/
theorem inv_eq_sub {R : Type*} [CommRing R] [Ring A] [Algebra R A] (h : R) (σ : A)
    (hσ : σ * σ = h • σ + 1) : σ * (σ - h • (1 : A)) = 1 := by
  rw [mul_sub, hσ]; simp

/-- Length-two cost gap for any linear functional `τ` with `τ 1 = 1`:
`τ(σ²) − τ((σ − h)²) = h (2 τ σ − h)`. -/
theorem gap_two {F : Type*} [CommRing F] [Algebra F A] (τ : A →ₗ[F] F) (h : F) (σ : A)
    (hσ : σ * σ = h • σ + 1) (h1 : τ 1 = 1) :
    τ (σ * σ) - τ ((σ - h • (1 : A)) * (σ - h • (1 : A))) = h * (2 * τ σ - h) := by
  have e : (σ - h • (1 : A)) * (σ - h • (1 : A)) = (1 - h • σ) + (h * h) • (1 : A) := by
    have h2 : σ * (h • (1 : A)) = h • σ := by simp
    have h3 : (h • (1 : A)) * σ = h • σ := by simp
    have h4 : (h • (1 : A)) * (h • (1 : A)) = (h * h) • (1 : A) := by simp [smul_smul]
    calc (σ - h • (1 : A)) * (σ - h • (1 : A))
        = σ * σ - σ * (h • (1 : A)) - (h • (1 : A)) * σ + (h • (1 : A)) * (h • (1 : A)) := by
          rw [mul_sub, sub_mul, sub_mul]; abel
      _ = (h • σ + 1) - h • σ - h • σ + (h * h) • (1 : A) := by rw [hσ, h2, h3, h4]
      _ = (1 - h • σ) + (h * h) • (1 : A) := by abel
  rw [e, hσ]
  simp only [map_add, map_sub, map_smul, smul_eq_mul, h1]
  ring

end Letters

section CostGap

/-! Over an ordered commutative ring, `q⁻¹` and `x / y` read as `Ring.inverse q` and
`x * Ring.inverse y`; the unit hypotheses are automatic over an ordered field (`0 < q`). -/

variable {F : Type*} [CommRing F] [LinearOrder F] [IsStrictOrderedRing F]

/-- `Ring.inverse a = b` from `a * b = 1`. -/
private theorem inverse_eq_of_mul_eq_one {a b : F} (h : a * b = 1) : Ring.inverse a = b := by
  have ha : IsUnit a := IsUnit.of_mul_eq_one (a := a) b h
  calc Ring.inverse a = Ring.inverse a * (a * b) := by rw [h, mul_one]
    _ = b := by rw [← mul_assoc, Ring.inverse_mul_cancel a ha, one_mul]

private theorem inv_q_mul (q : F) (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    Ring.inverse (q * (q ^ 2 + 1)) = Ring.inverse q * Ring.inverse (q ^ 2 + 1) := by
  have e := Ring.mul_inverse_cancel q hq
  have e2 := Ring.mul_inverse_cancel _ hq2
  apply inverse_eq_of_mul_eq_one
  · linear_combination (1) * e + (q*Ring.inverse q) * e2

private theorem inv_q2_mul (q : F) (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    Ring.inverse (q ^ 2 * (q ^ 2 + 1)) = Ring.inverse q ^ 2 * Ring.inverse (q ^ 2 + 1) := by
  have e := Ring.mul_inverse_cancel q hq
  have e2 := Ring.mul_inverse_cancel _ hq2
  apply inverse_eq_of_mul_eq_one
  · linear_combination (q*Ring.inverse q + 1) * e + (q^2*Ring.inverse q^2) * e2

/-- `h = q − q⁻¹` and `z_D = q³/(q²+1)`: `2 z_D − h = (q⁴+1)/(q(q²+1))`. -/
theorem two_zD_sub_h (q : F) (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    2 * (q ^ 3 * Ring.inverse (q ^ 2 + 1)) - (q - Ring.inverse q) =
      (q ^ 4 + 1) * Ring.inverse (q * (q ^ 2 + 1)) := by
  have e := Ring.mul_inverse_cancel q hq
  have e2 := Ring.mul_inverse_cancel _ hq2
  rw [inv_q_mul q hq hq2]
  · linear_combination (-2*q^3*Ring.inverse (q ^ 2 + 1) + q^2*Ring.inverse q*Ring.inverse (q ^ 2
      + 1) + q + Ring.inverse q*Ring.inverse (q ^ 2 + 1) - Ring.inverse q) * e
      + (q*Ring.inverse q*(q - Ring.inverse q)) * e2

/-- **Closed form of the length-two forward-minus-backward cost gap** at the convention-D Markov
parameter: `h (2 z_D − h) = (q²−1)(q⁴+1) / (q²(q²+1))`. -/
theorem gap_two_zD (q : F) (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    (q - Ring.inverse q) * (2 * (q ^ 3 * Ring.inverse (q ^ 2 + 1)) - (q - Ring.inverse q)) =
      (q ^ 2 - 1) * (q ^ 4 + 1) * Ring.inverse (q ^ 2 * (q ^ 2 + 1)) := by
  have e := Ring.mul_inverse_cancel q hq
  have e2 := Ring.mul_inverse_cancel _ hq2
  rw [two_zD_sub_h q hq hq2, inv_q_mul q hq hq2, inv_q2_mul q hq hq2]
  · linear_combination (-q*Ring.inverse q*Ring.inverse (q ^ 2 + 1)*(q^4 + 1)) * e

/-- The inverse of a positive unit is positive. -/
private theorem inverse_pos {d : F} (hd : 0 < d) (hu : IsUnit d) : 0 < Ring.inverse d := by
  have h1 : d * Ring.inverse d = 1 := Ring.mul_inverse_cancel d hu
  exact pos_of_mul_pos_right (h1 ▸ one_pos) hd.le

/-- The gap is positive iff `q > 1`, zero iff `q = 1`, negative iff `q < 1`: the length-two
preference between `σ²` and `σ⁻²` is fixed by the sign of `h`, for every `q > 0`. -/
theorem gap_two_zD_pos_iff (q : F) (hq : 0 < q) (hu : IsUnit (q ^ 2 * (q ^ 2 + 1))) :
    0 < (q ^ 2 - 1) * (q ^ 4 + 1) * Ring.inverse (q ^ 2 * (q ^ 2 + 1)) ↔ 1 < q := by
  have hd : 0 < Ring.inverse (q ^ 2 * (q ^ 2 + 1)) := inverse_pos (by positivity) hu
  have hn : 0 < q ^ 4 + 1 := by positivity
  rw [mul_pos_iff_of_pos_right hd, mul_pos_iff_of_pos_right hn]
  constructor
  · intro h
    by_contra hc
    push_neg at hc
    nlinarith
  · intro h
    nlinarith

theorem gap_two_zD_neg_iff (q : F) (hq : 0 < q) (hu : IsUnit (q ^ 2 * (q ^ 2 + 1))) :
    (q ^ 2 - 1) * (q ^ 4 + 1) * Ring.inverse (q ^ 2 * (q ^ 2 + 1)) < 0 ↔ q < 1 := by
  have hd : 0 < Ring.inverse (q ^ 2 * (q ^ 2 + 1)) := inverse_pos (by positivity) hu
  have hn : 0 < q ^ 4 + 1 := by positivity
  constructor
  · intro h
    by_contra hc
    push_neg at hc
    have : 0 ≤ (q ^ 2 - 1) * (q ^ 4 + 1) * Ring.inverse (q ^ 2 * (q ^ 2 + 1)) :=
      mul_nonneg (mul_nonneg (by nlinarith) hn.le) hd.le
    linarith
  · intro h
    exact mul_neg_of_neg_of_pos (mul_neg_of_neg_of_pos (by nlinarith) hn) hd

end CostGap

/-! ## §2. The two-dimensional block of `H₃` and reversal of words -/

section TwoDim

variable {F : Type*} [CommRing F]

/-- Generator `σ₁` on the `(2,1)` block: eigenvalues `q` and `−1/q`. -/
noncomputable def s1 (q : F) : Matrix (Fin 2) (Fin 2) F := !![q, 0; 0, -Ring.inverse q]

/-- Generator `σ₂` on the `(2,1)` block (seminormal form, off-diagonal `1`). -/
noncomputable def s2 (q : F) : Matrix (Fin 2) (Fin 2) F :=
  !![-(Ring.inverse q * Ring.inverse (q ^ 2 + 1)), 1;
     (q ^ 2 - q + 1) * (q ^ 2 + q + 1) * Ring.inverse (q ^ 2 + 1) ^ 2,
     q ^ 3 * Ring.inverse (q ^ 2 + 1)]

variable (q : F) (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1))
include hq hq2

theorem s1_sq : s1 q * s1 q = (q - Ring.inverse q) • s1 q + 1 := by
  have e := Ring.mul_inverse_cancel q hq
  have e2 := Ring.mul_inverse_cancel _ hq2
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [s1, Matrix.mul_apply, Fin.sum_univ_two]
  · linear_combination (1) * e
  · linear_combination (1) * e

theorem s2_sq : s2 q * s2 q = (q - Ring.inverse q) • s2 q + 1 := by
  have e := Ring.mul_inverse_cancel q hq
  have e2 := Ring.mul_inverse_cancel _ hq2
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [s2, Matrix.mul_apply, Fin.sum_univ_two]
  · linear_combination (-q^5*Ring.inverse q*Ring.inverse (q ^ 2 + 1)^2
      + q^4*Ring.inverse q^2*Ring.inverse (q ^ 2 + 1)^2 - q^4*Ring.inverse (q ^ 2
      + 1)^2 - q^3*Ring.inverse q^3*Ring.inverse (q ^ 2
      + 1)^2 - q^3*Ring.inverse q*Ring.inverse (q ^ 2
      + 1)^2 - q^2*Ring.inverse q^2*Ring.inverse (q ^ 2 + 1) - q^2*Ring.inverse (q ^ 2
      + 1)^2 - q*Ring.inverse q^3*Ring.inverse (q ^ 2 + 1)^2
      + q*Ring.inverse q^3*Ring.inverse (q ^ 2 + 1) - q*Ring.inverse q*Ring.inverse (q ^ 2
      + 1)^2 - q*Ring.inverse q*Ring.inverse (q ^ 2 + 1)
      + q*Ring.inverse q - Ring.inverse q^2*Ring.inverse (q ^ 2 + 1)^2
      + Ring.inverse q^2*Ring.inverse (q ^ 2 + 1) - Ring.inverse (q ^ 2 + 1)^2 + 1) * e
      + (q^2*Ring.inverse q^2*(q^2*Ring.inverse (q ^ 2
      + 1) - q*Ring.inverse q*Ring.inverse (q ^ 2 + 1) + Ring.inverse q^2*Ring.inverse (q ^ 2
      + 1) + Ring.inverse (q ^ 2 + 1) + 1)) * e2
  · linear_combination (-q^3*Ring.inverse (q ^ 2 + 1) + q^2*Ring.inverse q*Ring.inverse (q ^ 2
      + 1) + q + Ring.inverse q*Ring.inverse (q ^ 2 + 1) - Ring.inverse q) * e
      + (q*Ring.inverse q*(q - Ring.inverse q)) * e2
  · linear_combination (-Ring.inverse (q ^ 2 + 1)^2*(q^2 - q + 1)*(q^2 + q
      + 1)*(q^3*Ring.inverse (q ^ 2 + 1) - q^2*Ring.inverse q*Ring.inverse (q ^ 2
      + 1) - q - Ring.inverse q*Ring.inverse (q ^ 2 + 1) + Ring.inverse q)) * e
      + (q*Ring.inverse q*Ring.inverse (q ^ 2 + 1)^2*(q - Ring.inverse q)*(q^2 - q + 1)*(q^2 + q
      + 1)) * e2
  · linear_combination (-q^6*Ring.inverse (q ^ 2 + 1)^2 + q^5*Ring.inverse q*Ring.inverse (q ^ 2
      + 1)^2 - q^4*Ring.inverse (q ^ 2 + 1)^2 + q^4*Ring.inverse (q ^ 2 + 1)
      + q^3*Ring.inverse q*Ring.inverse (q ^ 2 + 1)^2 - q^3*Ring.inverse q*Ring.inverse (q ^ 2
      + 1) - q^2*Ring.inverse (q ^ 2 + 1)^2 - Ring.inverse (q ^ 2 + 1)^2 + 1) * e
      + (q*Ring.inverse q*(q^4*Ring.inverse (q ^ 2 + 1) - q^3*Ring.inverse q*Ring.inverse (q ^ 2
      + 1) + q^2*Ring.inverse (q ^ 2 + 1) + Ring.inverse (q ^ 2 + 1) + 1)) * e2

theorem braid : s1 q * s2 q * s1 q = s2 q * s1 q * s2 q := by
  have e := Ring.mul_inverse_cancel q hq
  have e2 := Ring.mul_inverse_cancel _ hq2
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [s1, s2, Matrix.mul_apply, Fin.sum_univ_two]
  · linear_combination (-Ring.inverse q*Ring.inverse (q ^ 2
      + 1)*(q^5*Ring.inverse q*Ring.inverse (q ^ 2 + 1) + q^4*Ring.inverse (q ^ 2 + 1)
      + q^3*Ring.inverse q*Ring.inverse (q ^ 2 + 1) - q^3*Ring.inverse q
      + q^2*Ring.inverse (q ^ 2 + 1) - q^2 + Ring.inverse (q ^ 2 + 1))) * e
      + (q^4*Ring.inverse q^3*Ring.inverse (q ^ 2 + 1)) * e2
  · linear_combination (-q*Ring.inverse q*(q^2*Ring.inverse (q ^ 2 + 1) + Ring.inverse (q ^ 2
      + 1) - 1)) * e + (q^2*Ring.inverse q^2) * e2
  · linear_combination (-q*Ring.inverse q*Ring.inverse (q ^ 2 + 1)^2*(q^2 - q + 1)*(q^2 + q
      + 1)*(q^2*Ring.inverse (q ^ 2 + 1) + Ring.inverse (q ^ 2 + 1) - 1)) * e
      + (q^2*Ring.inverse q^2*Ring.inverse (q ^ 2 + 1)^2*(q^2 - q + 1)*(q^2 + q + 1)) * e2
  · linear_combination (q*Ring.inverse (q ^ 2 + 1)*(q^5*Ring.inverse q^3*Ring.inverse (q ^ 2 + 1)
      + q^4*Ring.inverse q^2*Ring.inverse (q ^ 2 + 1) + q^4*Ring.inverse (q ^ 2 + 1)
      + q^3*Ring.inverse q^3*Ring.inverse (q ^ 2 + 1) - q^3*Ring.inverse q^3
      + q^3*Ring.inverse q*Ring.inverse (q ^ 2 + 1) + q^2*Ring.inverse q^2*Ring.inverse (q ^ 2
      + 1) - q^2*Ring.inverse q^2 + q^2*Ring.inverse (q ^ 2 + 1)
      + q*Ring.inverse q*Ring.inverse (q ^ 2 + 1) + Ring.inverse (q ^ 2 + 1))) * e
      + (-q^5*Ring.inverse q^4*Ring.inverse (q ^ 2 + 1)) * e2

end TwoDim

end QOU.Nuclear.SpinOrbitReadingsReduction
