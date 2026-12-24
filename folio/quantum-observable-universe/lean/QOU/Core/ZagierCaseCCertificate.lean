import Mathlib.Algebra.Polynomial.Derivative
import Mathlib.Data.Real.Basic
import Mathlib.Order.Interval.Set.UnorderedInterval
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Zagier's case-C family: the algebraic certificate

The algebraic half of `QOU.Transcendental.MassTheory.ZagierCaseCDifferentialEquation`
(per-theorem strangler, shard S2).

* Over any commutative ring `R`: `u = st + s²t²`, `c = 9st(1−s³)(1−t³)`,
  `Q = (1+u)² − c·x`, the certificate polynomials `a, b, ∂ₛa, ∂ₜb, ∂ₛQ, ∂ₜQ`, the
  creative-telescoping identity `certificate` (checked by `ring`), and the one-variable
  polynomials whose `eval` / `derivative.eval` give `a, Q, b` and their partials.
* Over any ordered commutative ring: `0 ≤ c ≤ 9`, `0 ≤ u ≤ 2` on `[0,1]²`, and `Q > 0`
  when `9x < 1` (`QF_pos_of`), `Q ≥ 9δ` when `9x ≤ 1 − 9δ` (`QF_ge_of`).
* Over `ℝ` (rational functions, no limit): `R, ∂ₓR, ∂ₓ²R, 𝒟ₓR, A, B, ∂ₛA, ∂ₜB`, the split
  `𝒟ₓR = ∂ₛA + ∂ₜB` (`DxR_eq`), the boundary values of `A, B`, and the rational
  antiderivative `G` with `G(1) − G(0) = −2`.

The integrals, derivatives and continuity stay in the Transcendental module.
-/

namespace QOU.Transcendental.Volumes.ZagierC

open Polynomial Set

section Ring

variable {R : Type*} [CommRing R]

def uF (s t : R) : R := s * t + s ^ 2 * t ^ 2
def cF (s t : R) : R := 9 * s * t * (1 - s ^ 3) * (1 - t ^ 3)
def QF (s t x : R) : R := (1 + uF s t) ^ 2 - cF s t * x
def aF (s t x : R) : R := 54*s^8*t^4*x - 54*s^8*t^4 - 216*s^7*t^6*x - 72*s^7*t^6 + 324*s^7*t^3*x - 108*s^7*t^3 - 216*s^6*t^5 + 162*s^6*t^2*x - 90*s^6*t^2 - 234*s^5*t^4 + 108*s^5*t*x - 36*s^5*t + 405*s^4*t^6*x + 79*s^4*t^6 - 378*s^4*t^3*x - 132*s^4*t^3 + 18*s^4 + 228*s^3*t^5 - 162*s^3*t^2*x - 18*s^3*t^2 - 54*s^2*t^4*x + 291*s^2*t^4 - 108*s^2*t*x - 189*s*t^6*x + 54*s*t^3*x + 212*s*t^3 - 30*s + 63*t^2
def bF (s t x : R) : R := 72*s^5*t^6 - 72*s^5*t^3 + 96*s^4*t^8 - 18*s^4*t^5 - 72*s^4*t^2 + 176*s^3*t^7 - 84*s^3*t^4 - 72*s^3*t + 162*s^2*t^6*x + 186*s^2*t^6 - 162*s^2*t^3*x - 162*s^2*t^3 + 108*s*t^5*x + 90*s*t^5 - 108*s*t^2*x - 72*s*t^2 + 189*t^7*x - 297*t^4*x + 10*t^4 + 108*t*x - 6*t
def asF (s t x : R) : R := 432*s^7*t^4*x - 432*s^7*t^4 - 1512*s^6*t^6*x - 504*s^6*t^6 + 2268*s^6*t^3*x - 756*s^6*t^3 - 1296*s^5*t^5 + 972*s^5*t^2*x - 540*s^5*t^2 - 1170*s^4*t^4 + 540*s^4*t*x - 180*s^4*t + 1620*s^3*t^6*x + 316*s^3*t^6 - 1512*s^3*t^3*x - 528*s^3*t^3 + 72*s^3 + 684*s^2*t^5 - 486*s^2*t^2*x - 54*s^2*t^2 - 108*s*t^4*x + 582*s*t^4 - 216*s*t*x - 189*t^6*x + 54*t^3*x + 212*t^3 - 30
def btF (s t x : R) : R := 432*s^5*t^5 - 216*s^5*t^2 + 768*s^4*t^7 - 90*s^4*t^4 - 144*s^4*t + 1232*s^3*t^6 - 336*s^3*t^3 - 72*s^3 + 972*s^2*t^5*x + 1116*s^2*t^5 - 486*s^2*t^2*x - 486*s^2*t^2 + 540*s*t^4*x + 450*s*t^4 - 216*s*t*x - 144*s*t + 1323*t^6*x - 1188*t^3*x + 40*t^3 + 108*x - 6
def QsF (s t x : R) : R := -36*s^3*t^4*x + 4*s^3*t^4 + 36*s^3*t*x + 6*s^2*t^3 + 6*s*t^2 + 9*t^4*x - 9*t*x + 2*t
def QtF (s t x : R) : R := -36*s^4*t^3*x + 4*s^4*t^3 + 9*s^4*x + 6*s^3*t^2 + 6*s^2*t + 36*s*t^3*x - 9*s*x + 2*s


/-- **The certificate**, as a polynomial identity. -/
theorem certificate (s t x : R) :
    12 * (x * (1 - x) * (1 - 9 * x) * (2 * (1 + uF s t) * cF s t ^ 2) +
      (1 - 20 * x + 27 * x ^ 2) * ((1 + uF s t) * cF s t * QF s t x) +
      (9 * x - 3) * ((1 + uF s t) * QF s t x ^ 2)) =
    asF s t x * QF s t x - 2 * aF s t x * QsF s t x +
      (btF s t x * QF s t x - 2 * bF s t x * QtF s t x) := by
  simp only [uF, cF, QF, aF, bF, asF, btF, QsF, QtF]
  ring

noncomputable def aPolyS (t x : R) : R[X] := C (54*t^4*x - 54*t^4) * X ^ 8 + C (-216*t^6*x - 72*t^6 + 324*t^3*x - 108*t^3) * X ^ 7 + C (-216*t^5 + 162*t^2*x - 90*t^2) * X ^ 6 + C (-234*t^4 + 108*t*x - 36*t) * X ^ 5 + C (405*t^6*x + 79*t^6 - 378*t^3*x - 132*t^3 + 18) * X ^ 4 + C (228*t^5 - 162*t^2*x - 18*t^2) * X ^ 3 + C (-54*t^4*x + 291*t^4 - 108*t*x) * X ^ 2 + C (-189*t^6*x + 54*t^3*x + 212*t^3 - 30) * X ^ 1 + C (63*t^2) * X ^ 0
noncomputable def QPolyS (t x : R) : R[X] := C (-9*t^4*x + t^4 + 9*t*x) * X ^ 4 + C (2*t^3) * X ^ 3 + C (3*t^2) * X ^ 2 + C (9*t^4*x - 9*t*x + 2*t) * X ^ 1 + C (1) * X ^ 0
noncomputable def bPolyT (s x : R) : R[X] := C (96*s^4) * X ^ 8 + C (176*s^3 + 189*x) * X ^ 7 + C (72*s^5 + 162*s^2*x + 186*s^2) * X ^ 6 + C (-18*s^4 + 108*s*x + 90*s) * X ^ 5 + C (-84*s^3 - 297*x + 10) * X ^ 4 + C (-72*s^5 - 162*s^2*x - 162*s^2) * X ^ 3 + C (-72*s^4 - 108*s*x - 72*s) * X ^ 2 + C (-72*s^3 + 108*x - 6) * X ^ 1
noncomputable def QPolyT (s x : R) : R[X] := C (-9*s^4*x + s^4 + 9*s*x) * X ^ 4 + C (2*s^3) * X ^ 3 + C (3*s^2) * X ^ 2 + C (9*s^4*x - 9*s*x + 2*s) * X ^ 1 + C (1) * X ^ 0

lemma aPolyS_eval (s t x : R) : (aPolyS t x).eval s = aF s t x := by
  simp only [aPolyS, aF, eval_add, eval_mul, eval_C, eval_pow, eval_X]; ring
lemma aPolyS_deriv (s t x : R) : (aPolyS t x).derivative.eval s = asF s t x := by
  simp only [aPolyS, asF, derivative_add, derivative_C_mul_X_pow, eval_add, eval_mul, eval_C, eval_pow, eval_X]; ring
lemma QPolyS_eval (s t x : R) : (QPolyS t x).eval s = QF s t x := by
  simp only [QPolyS, QF, uF, cF, eval_add, eval_mul, eval_C, eval_pow, eval_X]; ring
lemma QPolyS_deriv (s t x : R) : (QPolyS t x).derivative.eval s = QsF s t x := by
  simp only [QPolyS, QsF, derivative_add, derivative_C_mul_X_pow, eval_add, eval_mul, eval_C, eval_pow, eval_X]; ring
lemma bPolyT_eval (s t x : R) : (bPolyT s x).eval t = bF s t x := by
  simp only [bPolyT, bF, eval_add, eval_mul, eval_C, eval_pow, eval_X]; ring
lemma bPolyT_deriv (s t x : R) : (bPolyT s x).derivative.eval t = btF s t x := by
  simp only [bPolyT, btF, derivative_add, derivative_C_mul_X_pow, eval_add, eval_mul, eval_C, eval_pow, eval_X]; ring
lemma QPolyT_eval (s t x : R) : (QPolyT s x).eval t = QF s t x := by
  simp only [QPolyT, QF, uF, cF, eval_add, eval_mul, eval_C, eval_pow, eval_X]; ring
lemma QPolyT_deriv (s t x : R) : (QPolyT s x).derivative.eval t = QtF s t x := by
  simp only [QPolyT, QtF, derivative_add, derivative_C_mul_X_pow, eval_add, eval_mul, eval_C, eval_pow, eval_X]; ring

end Ring

section Ordered

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

lemma cF_nonneg {s t : R} (hs : s ∈ Icc (0 : R) 1) (ht : t ∈ Icc (0 : R) 1) : 0 ≤ cF s t := by
  obtain ⟨hs0, hs1⟩ := hs; obtain ⟨ht0, ht1⟩ := ht
  have : 0 ≤ 1 - s ^ 3 := by nlinarith [pow_le_one₀ hs0 hs1 (n := 3)]
  have : 0 ≤ 1 - t ^ 3 := by nlinarith [pow_le_one₀ ht0 ht1 (n := 3)]
  unfold cF; positivity

lemma cF_le {s t : R} (hs : s ∈ Icc (0 : R) 1) (ht : t ∈ Icc (0 : R) 1) : cF s t ≤ 9 := by
  obtain ⟨hs0, hs1⟩ := hs; obtain ⟨ht0, ht1⟩ := ht
  have h3s : 0 ≤ s ^ 3 := pow_nonneg hs0 3
  have h3t : 0 ≤ t ^ 3 := pow_nonneg ht0 3
  have a1 : 1 - s ^ 3 ≤ 1 := by linarith
  have a2 : 1 - t ^ 3 ≤ 1 := by linarith
  have a0 : 0 ≤ 1 - s ^ 3 := by nlinarith [pow_le_one₀ hs0 hs1 (n := 3)]
  have b0 : 0 ≤ 1 - t ^ 3 := by nlinarith [pow_le_one₀ ht0 ht1 (n := 3)]
  have p1 : s * t ≤ 1 := mul_le_one₀ hs1 ht0 ht1
  have p2 : s * t * (1 - s ^ 3) ≤ 1 := mul_le_one₀ p1 a0 a1
  have p3 : s * t * (1 - s ^ 3) * (1 - t ^ 3) ≤ 1 := mul_le_one₀ p2 b0 a2
  unfold cF; nlinarith


lemma uF_bounds {s t : R} (hs : s ∈ Icc (0 : R) 1) (ht : t ∈ Icc (0 : R) 1) :
    0 ≤ uF s t ∧ uF s t ≤ 2 := by
  obtain ⟨hs0, hs1⟩ := hs; obtain ⟨ht0, ht1⟩ := ht
  have h1 : s * t ≤ 1 := mul_le_one₀ hs1 ht0 ht1
  have h0 : 0 ≤ s * t := mul_nonneg hs0 ht0
  constructor
  · unfold uF; positivity
  · unfold uF; nlinarith

/-- **`Q > 0` on the unit square whenever `9x < 1`** (closed-form bound). -/
theorem QF_pos_of {s t x : R} (hs : s ∈ Icc (0 : R) 1) (ht : t ∈ Icc (0 : R) 1) (hx : 9 * x < 1) :
    0 < QF s t x := by
  have hc0 := cF_nonneg hs ht
  have hc9 := cF_le hs ht
  have hu := (uF_bounds hs ht).1
  have h1 : 1 ≤ (1 + uF s t) ^ 2 := by nlinarith
  unfold QF
  rcases le_or_gt x 0 with hx0 | hx0
  · nlinarith
  · nlinarith

/-- **Closed-form lower bound:** `Q ≥ 9δ` when `9x ≤ 1 − 9δ`, `9δ ≤ 1`. -/
lemma QF_ge_of {s t x δ : R} (hs : s ∈ Icc (0 : R) 1) (ht : t ∈ Icc (0 : R) 1)
    (hδ : 9 * δ ≤ 1) (hx : 9 * x ≤ 1 - 9 * δ) : 9 * δ ≤ QF s t x := by
  have hc0 := cF_nonneg hs ht
  have hc9 := cF_le hs ht
  have hu := (uF_bounds hs ht).1
  have h1 : 1 ≤ (1 + uF s t) ^ 2 := by nlinarith
  unfold QF
  rcases le_or_gt x 0 with hx0 | hx0
  · nlinarith
  · nlinarith

lemma tq_pos (y : R) : 0 < y ^ 2 + y + 1 := by nlinarith [sq_nonneg (2 * y + 1)]

lemma mem_Icc_of_uIcc {y : R} (hy : y ∈ uIcc (0 : R) 1) : y ∈ Icc (0 : R) 1 := by
  rwa [uIcc_of_le zero_le_one] at hy

end Ordered

/-! ## Over `ℝ`: the rational functions of the certificate -/

noncomputable section

def RF (s t x : ℝ) : ℝ := (1 + uF s t) / QF s t x
/-- `∂ₓR` in closed form. -/
def RxF (s t x : ℝ) : ℝ := (1 + uF s t) * cF s t / QF s t x ^ 2
/-- `∂ₓ²R` in closed form. -/
def RxxF (s t x : ℝ) : ℝ := 2 * (1 + uF s t) * cF s t ^ 2 / QF s t x ^ 3
/-- `𝒟ₓR`. -/
def DxR (s t x : ℝ) : ℝ :=
  x * (1 - x) * (1 - 9 * x) * RxxF s t x + (1 - 20 * x + 27 * x ^ 2) * RxF s t x +
    (9 * x - 3) * RF s t x
def AF (s t x : ℝ) : ℝ := aF s t x / (12 * QF s t x ^ 2)
def BF (s t x : ℝ) : ℝ := bF s t x / (12 * QF s t x ^ 2)
def dAF (s t x : ℝ) : ℝ := (asF s t x * QF s t x - 2 * aF s t x * QsF s t x) / (12 * QF s t x ^ 3)
def dBF (s t x : ℝ) : ℝ := (btF s t x * QF s t x - 2 * bF s t x * QtF s t x) / (12 * QF s t x ^ 3)

/-- **`Q > 0` on the unit square for every `x < 1/9`** (closed-form bound). -/
theorem QF_pos {s t x : ℝ} (hs : s ∈ Icc (0 : ℝ) 1) (ht : t ∈ Icc (0 : ℝ) 1) (hx : x < 1 / 9) :
    0 < QF s t x := QF_pos_of hs ht (by linarith)

/-- **Closed-form lower bound:** `Q ≥ 9δ` when `x ≤ 1/9 − δ`, `0 < δ ≤ 1/9`. -/
lemma QF_ge {s t x δ : ℝ} (hs : s ∈ Icc (0 : ℝ) 1) (ht : t ∈ Icc (0 : ℝ) 1)
    (hδ : δ ≤ 1 / 9) (hx : x ≤ 1 / 9 - δ) : 9 * δ ≤ QF s t x :=
  QF_ge_of hs ht (by linarith) (by linarith)

theorem DxR_eq {s t x : ℝ} (hQ : QF s t x ≠ 0) :
    DxR s t x = dAF s t x + dBF s t x := by
  have h := certificate s t x
  have hd : (12 * QF s t x ^ 3) ≠ 0 := mul_ne_zero (by norm_num) (pow_ne_zero _ hQ)
  have hw : QF s t x * (QF s t x)⁻¹ = 1 := mul_inv_cancel₀ hQ
  have e : DxR s t x * (12 * QF s t x ^ 3) =
      12 * (x * (1 - x) * (1 - 9 * x) * (2 * (1 + uF s t) * cF s t ^ 2) +
        (1 - 20 * x + 27 * x ^ 2) * ((1 + uF s t) * cF s t * QF s t x) +
        (9 * x - 3) * ((1 + uF s t) * QF s t x ^ 2)) := by
    simp only [DxR, RxxF, RxF, RF, div_eq_mul_inv]
    linear_combination 12 * (x * (1 - x) * (1 - 9 * x) * (2 * (1 + uF s t) * cF s t ^ 2) *
        (QF s t x ^ 2 * (QF s t x)⁻¹ ^ 2 + QF s t x * (QF s t x)⁻¹ + 1) +
      (1 - 20 * x + 27 * x ^ 2) * ((1 + uF s t) * cF s t) * QF s t x *
        (QF s t x * (QF s t x)⁻¹ + 1) +
      (9 * x - 3) * (1 + uF s t) * QF s t x ^ 2) * hw
  rw [dAF, dBF, ← add_div, eq_div_iff hd, e, h]

lemma AF_one (t x : ℝ) : AF 1 t x =
    (7 * t ^ 4 + 5 * t ^ 3 - 9 * t ^ 2 - 24 * t - 12) / (12 * (t ^ 2 + t + 1) ^ 3) := by
  have h : t ^ 2 + t + 1 ≠ 0 := by nlinarith [sq_nonneg (t + 1 / 2)]
  unfold AF aF QF uF cF
  rw [div_eq_div_iff (by
    have : ((1 + (1 * t + 1 ^ 2 * t ^ 2)) ^ 2 - 9 * 1 * t * (1 - 1 ^ 3) * (1 - t ^ 3) * x) =
      (t ^ 2 + t + 1) ^ 2 := by ring
    rw [this]; positivity) (by positivity)]
  ring

lemma AF_zero (t x : ℝ) : AF 0 t x = 63 * t ^ 2 / 12 := by
  unfold AF aF QF uF cF; ring_nf

lemma BF_one (s x : ℝ) : BF s 1 x =
    2 * (s + 2) * (3 * s + 1) / (12 * (s ^ 2 + s + 1) ^ 3) := by
  have h : s ^ 2 + s + 1 ≠ 0 := by nlinarith [sq_nonneg (s + 1 / 2)]
  unfold BF bF QF uF cF
  rw [div_eq_div_iff (by
    have : ((1 + (s * 1 + s ^ 2 * 1 ^ 2)) ^ 2 - 9 * s * 1 * (1 - s ^ 3) * (1 - 1 ^ 3) * x) =
      (s ^ 2 + s + 1) ^ 2 := by ring
    rw [this]; positivity) (by positivity)]
  ring

lemma BF_zero (s x : ℝ) : BF s 0 x = 0 := by
  unfold BF bF; ring_nf

/-- The boundary integrand. -/
def hB (t : ℝ) : ℝ :=
  (7 * t ^ 4 + 5 * t ^ 3 - 9 * t ^ 2 - 24 * t - 12) / (12 * (t ^ 2 + t + 1) ^ 3) - 63 * t ^ 2 / 12 +
    2 * (t + 2) * (3 * t + 1) / (12 * (t ^ 2 + t + 1) ^ 3)

/-- Its rational antiderivative. -/
def GB (t : ℝ) : ℝ := (-21 * t ^ 3 * (t ^ 2 + t + 1) - 7 * t + 1) / (12 * (t ^ 2 + t + 1))


lemma GB_one_sub_zero : GB 1 - GB 0 = -2 := by unfold GB; norm_num

/-- The unit square, with points `p = (t, s)`. -/
def SQ : Set (ℝ × ℝ) := Icc (0 : ℝ) 1 ×ˢ Icc (0 : ℝ) 1

lemma mem_SQ {p : ℝ × ℝ} (hp : p ∈ SQ) : p.2 ∈ Icc (0 : ℝ) 1 ∧ p.1 ∈ Icc (0 : ℝ) 1 := ⟨hp.2, hp.1⟩

lemma eps_pos {x₀ : ℝ} (hx₀ : x₀ < 1 / 9) : 0 < min ((1 / 9 - x₀) / 2) (1 / 18) :=
  lt_min (by linarith) (by norm_num)

lemma eps_le {x₀ : ℝ} : min ((1 / 9 - x₀) / 2) (1 / 18) ≤ 1 / 9 :=
  (min_le_right _ _).trans (by norm_num)

end

end QOU.Transcendental.Volumes.ZagierC
