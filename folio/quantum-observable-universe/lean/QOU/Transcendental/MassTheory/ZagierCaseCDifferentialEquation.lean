import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.Analysis.Calculus.Deriv.Polynomial
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.Analysis.Calculus.ParametricIntegral
import QOU.Transcendental.MassTheory.DirichletLChiMinus3DoubleIntegral

/-!
# Zagier's case-C family: the creative-telescoping certificate

`F(x) = ∫₀¹∫₀¹ R(s,t,x) ds dt`, `R = (1+u)/Q`, `u = st + s²t²`,
`c = 9st(1−s³)(1−t³)`, `Q = (1+u)² − c·x`.

**Proved here (no hypothesis), for every `x < 1/9`:**
* `Q > 0` on `[0,1]²` (closed-form bound: `0 ≤ c ≤ 9`, `(1+u)² ≥ 1`);
* the certificate identity `𝒟ₓR = ∂ₛA + ∂ₜB` with explicit polynomials
  `a, b ∈ ℤ[s,t,x]`, `A = a/(12Q²)`, `B = b/(12Q²)`, where
  `𝒟ₓ = x(1−x)(1−9x)∂ₓ² + (1−20x+27x²)∂ₓ + (9x−3)` is applied to `R` using
  its closed-form `x`-derivatives `∂ₓR = (1+u)c/Q²`, `∂ₓ²R = 2(1+u)c²/Q³`;
* `∫₀¹∫₀¹ 𝒟ₓR ds dt = −2`: the boundary terms have the rational
  antiderivative `G(t) = (−21t³(t²+t+1) − 7t + 1)/(12(t²+t+1))`, and
  `G(1) − G(0) = −2`.

The certificate was found by solving a linear system over `ℚ` (726 unknowns,
ansatz degrees ≤ 10 in `s,t`, ≤ 2 in `x`); Lean re-checks it by `ring`.
-/

namespace QOU.Transcendental.Volumes.ZagierC

open Polynomial MeasureTheory intervalIntegral Set

noncomputable section

def uF (s t : ℝ) : ℝ := s * t + s ^ 2 * t ^ 2
def cF (s t : ℝ) : ℝ := 9 * s * t * (1 - s ^ 3) * (1 - t ^ 3)
def QF (s t x : ℝ) : ℝ := (1 + uF s t) ^ 2 - cF s t * x
def RF (s t x : ℝ) : ℝ := (1 + uF s t) / QF s t x
/-- `∂ₓR` in closed form. -/
def RxF (s t x : ℝ) : ℝ := (1 + uF s t) * cF s t / QF s t x ^ 2
/-- `∂ₓ²R` in closed form. -/
def RxxF (s t x : ℝ) : ℝ := 2 * (1 + uF s t) * cF s t ^ 2 / QF s t x ^ 3
/-- `𝒟ₓR`. -/
def DxR (s t x : ℝ) : ℝ :=
  x * (1 - x) * (1 - 9 * x) * RxxF s t x + (1 - 20 * x + 27 * x ^ 2) * RxF s t x +
    (9 * x - 3) * RF s t x

def aF (s t x : ℝ) : ℝ := 54*s^8*t^4*x - 54*s^8*t^4 - 216*s^7*t^6*x - 72*s^7*t^6 + 324*s^7*t^3*x - 108*s^7*t^3 - 216*s^6*t^5 + 162*s^6*t^2*x - 90*s^6*t^2 - 234*s^5*t^4 + 108*s^5*t*x - 36*s^5*t + 405*s^4*t^6*x + 79*s^4*t^6 - 378*s^4*t^3*x - 132*s^4*t^3 + 18*s^4 + 228*s^3*t^5 - 162*s^3*t^2*x - 18*s^3*t^2 - 54*s^2*t^4*x + 291*s^2*t^4 - 108*s^2*t*x - 189*s*t^6*x + 54*s*t^3*x + 212*s*t^3 - 30*s + 63*t^2
def bF (s t x : ℝ) : ℝ := 72*s^5*t^6 - 72*s^5*t^3 + 96*s^4*t^8 - 18*s^4*t^5 - 72*s^4*t^2 + 176*s^3*t^7 - 84*s^3*t^4 - 72*s^3*t + 162*s^2*t^6*x + 186*s^2*t^6 - 162*s^2*t^3*x - 162*s^2*t^3 + 108*s*t^5*x + 90*s*t^5 - 108*s*t^2*x - 72*s*t^2 + 189*t^7*x - 297*t^4*x + 10*t^4 + 108*t*x - 6*t
def asF (s t x : ℝ) : ℝ := 432*s^7*t^4*x - 432*s^7*t^4 - 1512*s^6*t^6*x - 504*s^6*t^6 + 2268*s^6*t^3*x - 756*s^6*t^3 - 1296*s^5*t^5 + 972*s^5*t^2*x - 540*s^5*t^2 - 1170*s^4*t^4 + 540*s^4*t*x - 180*s^4*t + 1620*s^3*t^6*x + 316*s^3*t^6 - 1512*s^3*t^3*x - 528*s^3*t^3 + 72*s^3 + 684*s^2*t^5 - 486*s^2*t^2*x - 54*s^2*t^2 - 108*s*t^4*x + 582*s*t^4 - 216*s*t*x - 189*t^6*x + 54*t^3*x + 212*t^3 - 30
def btF (s t x : ℝ) : ℝ := 432*s^5*t^5 - 216*s^5*t^2 + 768*s^4*t^7 - 90*s^4*t^4 - 144*s^4*t + 1232*s^3*t^6 - 336*s^3*t^3 - 72*s^3 + 972*s^2*t^5*x + 1116*s^2*t^5 - 486*s^2*t^2*x - 486*s^2*t^2 + 540*s*t^4*x + 450*s*t^4 - 216*s*t*x - 144*s*t + 1323*t^6*x - 1188*t^3*x + 40*t^3 + 108*x - 6
def QsF (s t x : ℝ) : ℝ := -36*s^3*t^4*x + 4*s^3*t^4 + 36*s^3*t*x + 6*s^2*t^3 + 6*s*t^2 + 9*t^4*x - 9*t*x + 2*t
def QtF (s t x : ℝ) : ℝ := -36*s^4*t^3*x + 4*s^4*t^3 + 9*s^4*x + 6*s^3*t^2 + 6*s^2*t + 36*s*t^3*x - 9*s*x + 2*s

def AF (s t x : ℝ) : ℝ := aF s t x / (12 * QF s t x ^ 2)
def BF (s t x : ℝ) : ℝ := bF s t x / (12 * QF s t x ^ 2)
def dAF (s t x : ℝ) : ℝ := (asF s t x * QF s t x - 2 * aF s t x * QsF s t x) / (12 * QF s t x ^ 3)
def dBF (s t x : ℝ) : ℝ := (btF s t x * QF s t x - 2 * bF s t x * QtF s t x) / (12 * QF s t x ^ 3)

/-- **The certificate**, as a polynomial identity. -/
theorem certificate (s t x : ℝ) :
    12 * (x * (1 - x) * (1 - 9 * x) * (2 * (1 + uF s t) * cF s t ^ 2) +
      (1 - 20 * x + 27 * x ^ 2) * ((1 + uF s t) * cF s t * QF s t x) +
      (9 * x - 3) * ((1 + uF s t) * QF s t x ^ 2)) =
    asF s t x * QF s t x - 2 * aF s t x * QsF s t x +
      (btF s t x * QF s t x - 2 * bF s t x * QtF s t x) := by
  simp only [uF, cF, QF, aF, bF, asF, btF, QsF, QtF]
  ring

theorem DxR_eq {s t x : ℝ} (hQ : QF s t x ≠ 0) :
    DxR s t x = dAF s t x + dBF s t x := by
  have h := certificate s t x
  have hd : (12 * QF s t x ^ 3) ≠ 0 := mul_ne_zero (by norm_num) (pow_ne_zero _ hQ)
  have e : DxR s t x * (12 * QF s t x ^ 3) =
      12 * (x * (1 - x) * (1 - 9 * x) * (2 * (1 + uF s t) * cF s t ^ 2) +
        (1 - 20 * x + 27 * x ^ 2) * ((1 + uF s t) * cF s t * QF s t x) +
        (9 * x - 3) * ((1 + uF s t) * QF s t x ^ 2)) := by
    simp only [DxR, RxxF, RxF, RF]
    field_simp
  rw [dAF, dBF, ← add_div, eq_div_iff hd, e, h]


/-! ## Closed-form positivity of `Q` for `x < 1/9` -/

lemma cF_nonneg {s t : ℝ} (hs : s ∈ Icc (0 : ℝ) 1) (ht : t ∈ Icc (0 : ℝ) 1) : 0 ≤ cF s t := by
  obtain ⟨hs0, hs1⟩ := hs; obtain ⟨ht0, ht1⟩ := ht
  have : 0 ≤ 1 - s ^ 3 := by nlinarith [pow_le_one₀ hs0 hs1 (n := 3)]
  have : 0 ≤ 1 - t ^ 3 := by nlinarith [pow_le_one₀ ht0 ht1 (n := 3)]
  unfold cF; positivity

lemma cF_le {s t : ℝ} (hs : s ∈ Icc (0 : ℝ) 1) (ht : t ∈ Icc (0 : ℝ) 1) : cF s t ≤ 9 := by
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

/-- **`Q > 0` on the unit square for every `x < 1/9`** (closed-form bound). -/
theorem QF_pos {s t x : ℝ} (hs : s ∈ Icc (0 : ℝ) 1) (ht : t ∈ Icc (0 : ℝ) 1) (hx : x < 1 / 9) :
    0 < QF s t x := by
  have hc0 := cF_nonneg hs ht
  have hc9 := cF_le hs ht
  have hu : 0 ≤ uF s t := by
    obtain ⟨hs0, _⟩ := hs; obtain ⟨ht0, _⟩ := ht; unfold uF; positivity
  have h1 : 1 ≤ (1 + uF s t) ^ 2 := by nlinarith
  unfold QF
  rcases le_or_gt x 0 with hx0 | hx0
  · nlinarith
  · nlinarith

/-! ## Derivatives in `s` and `t` via explicit polynomials -/

def aPolyS (t x : ℝ) : ℝ[X] := C (54*t^4*x - 54*t^4) * X ^ 8 + C (-216*t^6*x - 72*t^6 + 324*t^3*x - 108*t^3) * X ^ 7 + C (-216*t^5 + 162*t^2*x - 90*t^2) * X ^ 6 + C (-234*t^4 + 108*t*x - 36*t) * X ^ 5 + C (405*t^6*x + 79*t^6 - 378*t^3*x - 132*t^3 + 18) * X ^ 4 + C (228*t^5 - 162*t^2*x - 18*t^2) * X ^ 3 + C (-54*t^4*x + 291*t^4 - 108*t*x) * X ^ 2 + C (-189*t^6*x + 54*t^3*x + 212*t^3 - 30) * X ^ 1 + C (63*t^2) * X ^ 0
def QPolyS (t x : ℝ) : ℝ[X] := C (-9*t^4*x + t^4 + 9*t*x) * X ^ 4 + C (2*t^3) * X ^ 3 + C (3*t^2) * X ^ 2 + C (9*t^4*x - 9*t*x + 2*t) * X ^ 1 + C (1) * X ^ 0
def bPolyT (s x : ℝ) : ℝ[X] := C (96*s^4) * X ^ 8 + C (176*s^3 + 189*x) * X ^ 7 + C (72*s^5 + 162*s^2*x + 186*s^2) * X ^ 6 + C (-18*s^4 + 108*s*x + 90*s) * X ^ 5 + C (-84*s^3 - 297*x + 10) * X ^ 4 + C (-72*s^5 - 162*s^2*x - 162*s^2) * X ^ 3 + C (-72*s^4 - 108*s*x - 72*s) * X ^ 2 + C (-72*s^3 + 108*x - 6) * X ^ 1
def QPolyT (s x : ℝ) : ℝ[X] := C (-9*s^4*x + s^4 + 9*s*x) * X ^ 4 + C (2*s^3) * X ^ 3 + C (3*s^2) * X ^ 2 + C (9*s^4*x - 9*s*x + 2*s) * X ^ 1 + C (1) * X ^ 0

lemma aPolyS_eval (s t x : ℝ) : (aPolyS t x).eval s = aF s t x := by
  simp only [aPolyS, aF, eval_add, eval_mul, eval_C, eval_pow, eval_X]; ring
lemma aPolyS_deriv (s t x : ℝ) : (aPolyS t x).derivative.eval s = asF s t x := by
  simp only [aPolyS, asF, derivative_add, derivative_C_mul_X_pow, eval_add, eval_mul, eval_C, eval_pow, eval_X]; ring
lemma QPolyS_eval (s t x : ℝ) : (QPolyS t x).eval s = QF s t x := by
  simp only [QPolyS, QF, uF, cF, eval_add, eval_mul, eval_C, eval_pow, eval_X]; ring
lemma QPolyS_deriv (s t x : ℝ) : (QPolyS t x).derivative.eval s = QsF s t x := by
  simp only [QPolyS, QsF, derivative_add, derivative_C_mul_X_pow, eval_add, eval_mul, eval_C, eval_pow, eval_X]; ring
lemma bPolyT_eval (s t x : ℝ) : (bPolyT s x).eval t = bF s t x := by
  simp only [bPolyT, bF, eval_add, eval_mul, eval_C, eval_pow, eval_X]; ring
lemma bPolyT_deriv (s t x : ℝ) : (bPolyT s x).derivative.eval t = btF s t x := by
  simp only [bPolyT, btF, derivative_add, derivative_C_mul_X_pow, eval_add, eval_mul, eval_C, eval_pow, eval_X]; ring
lemma QPolyT_eval (s t x : ℝ) : (QPolyT s x).eval t = QF s t x := by
  simp only [QPolyT, QF, uF, cF, eval_add, eval_mul, eval_C, eval_pow, eval_X]; ring
lemma QPolyT_deriv (s t x : ℝ) : (QPolyT s x).derivative.eval t = QtF s t x := by
  simp only [QPolyT, QtF, derivative_add, derivative_C_mul_X_pow, eval_add, eval_mul, eval_C, eval_pow, eval_X]; ring

theorem hasDerivAt_AF_s {s t x : ℝ} (hQ : QF s t x ≠ 0) :
    HasDerivAt (fun s => AF s t x) (dAF s t x) s := by
  have ha := (aPolyS t x).hasDerivAt s
  have hq := (((QPolyS t x).hasDerivAt s).pow 2).const_mul 12
  simp only [aPolyS_eval, aPolyS_deriv, QPolyS_eval, QPolyS_deriv] at ha hq
  have hne : (12 * QF s t x ^ 2) ≠ 0 := mul_ne_zero (by norm_num) (pow_ne_zero _ hQ)
  have := ha.div hq hne
  unfold AF dAF
  convert this using 1
  simp only [Pi.pow_apply]
  field_simp
  ring

theorem hasDerivAt_BF_t {s t x : ℝ} (hQ : QF s t x ≠ 0) :
    HasDerivAt (fun t => BF s t x) (dBF s t x) t := by
  have hb := (bPolyT s x).hasDerivAt t
  have hq := (((QPolyT s x).hasDerivAt t).pow 2).const_mul 12
  simp only [bPolyT_eval, bPolyT_deriv, QPolyT_eval, QPolyT_deriv] at hb hq
  have hne : (12 * QF s t x ^ 2) ≠ 0 := mul_ne_zero (by norm_num) (pow_ne_zero _ hQ)
  have := hb.div hq hne
  unfold BF dBF
  convert this using 1
  simp only [Pi.pow_apply]
  field_simp
  ring

/-! ## Boundary terms and their rational antiderivative -/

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

lemma hasDerivAt_GB (t : ℝ) : HasDerivAt GB (hB t) t := by
  have h : t ^ 2 + t + 1 ≠ 0 := by nlinarith [sq_nonneg (t + 1 / 2)]
  have hn : HasDerivAt (fun t : ℝ => -21 * t ^ 3 * (t ^ 2 + t + 1) - 7 * t + 1)
      (-21 * (3 * t ^ 2) * (t ^ 2 + t + 1) + -21 * t ^ 3 * (2 * t + 1) - 7) t := by
    have := ((((hasDerivAt_pow 3 t).const_mul (-21)).mul
      (((hasDerivAt_pow 2 t).add (hasDerivAt_id t)).add_const 1)).sub
      ((hasDerivAt_id t).const_mul 7)).add_const 1
    convert this using 1
    simp only [Pi.add_apply, id, Nat.cast_ofNat]
    ring
  have hd : HasDerivAt (fun t : ℝ => 12 * (t ^ 2 + t + 1)) (12 * (2 * t + 1)) t := by
    have := (((hasDerivAt_pow 2 t).add (hasDerivAt_id t)).add_const 1).const_mul 12
    convert this using 1
    simp only [Pi.add_apply, id, Nat.cast_ofNat]
    ring
  have := hn.div hd (mul_ne_zero (by norm_num) h)
  have hq : 0 < t ^ 2 + t + 1 := by nlinarith [sq_nonneg (t + 1 / 2)]
  have d3 : (12 * (t ^ 2 + t + 1) ^ 3) ≠ 0 := by positivity
  have d2 : ((12 * (t ^ 2 + t + 1)) ^ 2) ≠ 0 := by positivity
  have e : hB t = ((7 * t ^ 4 + 5 * t ^ 3 - 9 * t ^ 2 - 24 * t - 12) + 2 * (t + 2) * (3 * t + 1) -
      63 * t ^ 2 * (t ^ 2 + t + 1) ^ 3) / (12 * (t ^ 2 + t + 1) ^ 3) := by
    rw [eq_div_iff d3]
    unfold hB
    rw [add_mul, sub_mul, div_mul_cancel₀ _ d3, div_mul_cancel₀ _ d3]
    ring
  unfold GB
  convert this using 1
  rw [e, div_eq_div_iff d3 d2]
  ring

lemma GB_one_sub_zero : GB 1 - GB 0 = -2 := by unfold GB; norm_num

lemma tq_pos (y : ℝ) : 0 < y ^ 2 + y + 1 := by nlinarith [sq_nonneg (y + 1 / 2)]

lemma continuous_hB : Continuous hB := by
  have hd : ∀ y : ℝ, 12 * (y ^ 2 + y + 1) ^ 3 ≠ 0 := fun y => by
    have := tq_pos y; positivity
  unfold hB
  refine ((Continuous.div (by fun_prop) (by fun_prop) hd).sub (by fun_prop)).add
    (Continuous.div (by fun_prop) (by fun_prop) hd)

theorem integral_hB : ∫ t in (0 : ℝ)..1, hB t = -2 := by
  rw [integral_eq_sub_of_hasDerivAt (fun t _ => hasDerivAt_GB t)
    (continuous_hB.intervalIntegrable _ _), GB_one_sub_zero]

/-! ## The integrated identity `∫₀¹∫₀¹ 𝒟ₓR ds dt = −2` -/

lemma cont_QF (x : ℝ) : Continuous fun p : ℝ × ℝ => QF p.1 p.2 x := by
  unfold QF uF cF; fun_prop
lemma cont_aF (x : ℝ) : Continuous fun p : ℝ × ℝ => aF p.1 p.2 x := by unfold aF; fun_prop
lemma cont_bF (x : ℝ) : Continuous fun p : ℝ × ℝ => bF p.1 p.2 x := by unfold bF; fun_prop
lemma cont_asF (x : ℝ) : Continuous fun p : ℝ × ℝ => asF p.1 p.2 x := by unfold asF; fun_prop
lemma cont_btF (x : ℝ) : Continuous fun p : ℝ × ℝ => btF p.1 p.2 x := by unfold btF; fun_prop
lemma cont_QsF (x : ℝ) : Continuous fun p : ℝ × ℝ => QsF p.1 p.2 x := by unfold QsF; fun_prop
lemma cont_QtF (x : ℝ) : Continuous fun p : ℝ × ℝ => QtF p.1 p.2 x := by unfold QtF; fun_prop

lemma continuousOn_dAF {x : ℝ} (hx : x < 1 / 9) :
    ContinuousOn (fun p : ℝ × ℝ => dAF p.1 p.2 x) (Icc (0 : ℝ) 1 ×ˢ Icc (0 : ℝ) 1) := by
  unfold dAF
  apply ContinuousOn.div
  · exact (((cont_asF x).mul (cont_QF x)).sub ((continuous_const.mul (cont_aF x)).mul
      (cont_QsF x))).continuousOn
  · exact (continuous_const.mul ((cont_QF x).pow 3)).continuousOn
  · rintro ⟨s, t⟩ ⟨hs, ht⟩
    exact mul_ne_zero (by norm_num) (pow_ne_zero _ (QF_pos hs ht hx).ne')

lemma continuousOn_dBF {x : ℝ} (hx : x < 1 / 9) :
    ContinuousOn (fun p : ℝ × ℝ => dBF p.1 p.2 x) (Icc (0 : ℝ) 1 ×ˢ Icc (0 : ℝ) 1) := by
  unfold dBF
  apply ContinuousOn.div
  · exact (((cont_btF x).mul (cont_QF x)).sub ((continuous_const.mul (cont_bF x)).mul
      (cont_QtF x))).continuousOn
  · exact (continuous_const.mul ((cont_QF x).pow 3)).continuousOn
  · rintro ⟨s, t⟩ ⟨hs, ht⟩
    exact mul_ne_zero (by norm_num) (pow_ne_zero _ (QF_pos hs ht hx).ne')

attribute [local irreducible] dAF dBF AF BF aF bF asF btF QsF QtF QF DxR

lemma mem_Icc_of_uIcc {y : ℝ} (hy : y ∈ uIcc (0 : ℝ) 1) : y ∈ Icc (0 : ℝ) 1 := by
  rwa [uIcc_of_le zero_le_one] at hy

/-- The inner `s`-integral of `∂ₛA` by the fundamental theorem of calculus. -/
lemma integral_dAF_s {t x : ℝ} (ht : t ∈ Icc (0 : ℝ) 1) (hx : x < 1 / 9) :
    ∫ s in (0 : ℝ)..1, dAF s t x = AF 1 t x - AF 0 t x := by
  refine integral_eq_sub_of_hasDerivAt (f := fun s => AF s t x) ?_ ?_
  · intro s hs
    exact hasDerivAt_AF_s (QF_pos (mem_Icc_of_uIcc hs) ht hx).ne'
  · apply ContinuousOn.intervalIntegrable
    rw [uIcc_of_le zero_le_one]
    have := continuousOn_dAF hx
    exact this.comp (Continuous.continuousOn (f := fun s : ℝ => ((s, t) : ℝ × ℝ)) (by fun_prop))
      (fun s hs => ⟨hs, ht⟩)

lemma integral_dBF_t {s x : ℝ} (hs : s ∈ Icc (0 : ℝ) 1) (hx : x < 1 / 9) :
    ∫ t in (0 : ℝ)..1, dBF s t x = BF s 1 x - BF s 0 x := by
  refine integral_eq_sub_of_hasDerivAt (f := fun t => BF s t x) ?_ ?_
  · intro t ht
    exact hasDerivAt_BF_t (QF_pos hs (mem_Icc_of_uIcc ht) hx).ne'
  · apply ContinuousOn.intervalIntegrable
    rw [uIcc_of_le zero_le_one]
    have := continuousOn_dBF hx
    exact this.comp (Continuous.continuousOn (f := fun t : ℝ => ((s, t) : ℝ × ℝ)) (by fun_prop))
      (fun t ht => ⟨hs, ht⟩)

lemma integrable_dBF {x : ℝ} (hx : x < 1 / 9) :
    Integrable (Function.uncurry fun t s => dBF s t x)
      ((volume.restrict (uIoc (0 : ℝ) 1)).prod (volume.restrict (Ioc (0 : ℝ) 1))) := by
  rw [uIoc_of_le zero_le_one, Measure.prod_restrict, ← Measure.volume_eq_prod]
  have hc : ContinuousOn (Function.uncurry fun t s => dBF s t x) (Icc (0 : ℝ) 1 ×ˢ Icc (0 : ℝ) 1) := by
    have := continuousOn_dBF hx
    exact this.comp (Continuous.continuousOn (f := fun p : ℝ × ℝ => ((p.2, p.1) : ℝ × ℝ)) (by fun_prop))
      (fun p (hp : p ∈ Icc (0 : ℝ) 1 ×ˢ Icc (0 : ℝ) 1) => ⟨hp.2, hp.1⟩)
  exact (hc.integrableOn_compact (isCompact_Icc.prod isCompact_Icc)).mono_set
    (prod_mono Ioc_subset_Icc_self Ioc_subset_Icc_self)

/-- **`∫₀¹∫₀¹ 𝒟ₓR ds dt = −2` for every `x < 1/9`.** -/
theorem integral_DxR {x : ℝ} (hx : x < 1 / 9) :
    ∫ t in (0 : ℝ)..1, ∫ s in (0 : ℝ)..1, DxR s t x = -2 := by
  -- split the integrand by the certificate, then integrate `∂ₛA` in `s`
  have step1 : ∀ t ∈ uIcc (0 : ℝ) 1, ∫ s in (0 : ℝ)..1, DxR s t x =
      (AF 1 t x - AF 0 t x) + ∫ s in (0 : ℝ)..1, dBF s t x := by
    intro t ht
    have ht' := mem_Icc_of_uIcc ht
    rw [← integral_dAF_s ht' hx, ← intervalIntegral.integral_add]
    · apply intervalIntegral.integral_congr
      intro s hs
      exact DxR_eq (QF_pos (mem_Icc_of_uIcc hs) ht' hx).ne'
    · apply ContinuousOn.intervalIntegrable
      rw [uIcc_of_le zero_le_one]
      exact (continuousOn_dAF hx).comp
        (Continuous.continuousOn (f := fun s : ℝ => ((s, t) : ℝ × ℝ)) (by fun_prop)) (fun s hs => ⟨hs, ht'⟩)
    · apply ContinuousOn.intervalIntegrable
      rw [uIcc_of_le zero_le_one]
      exact (continuousOn_dBF hx).comp
        (Continuous.continuousOn (f := fun s : ℝ => ((s, t) : ℝ × ℝ)) (by fun_prop)) (fun s hs => ⟨hs, ht'⟩)
  rw [intervalIntegral.integral_congr step1]
  -- the `∂ₜB` part: swap the order and integrate in `t`
  have hswap : ∫ t in (0 : ℝ)..1, ∫ s in (0 : ℝ)..1, dBF s t x =
      ∫ s in (0 : ℝ)..1, (BF s 1 x - BF s 0 x) := by
    have e1 : ∀ t, ∫ s in (0 : ℝ)..1, dBF s t x = ∫ s in Ioc (0 : ℝ) 1, dBF s t x :=
      fun t => intervalIntegral.integral_of_le zero_le_one
    simp_rw [e1]
    rw [intervalIntegral_integral_swap (integrable_dBF hx), intervalIntegral.integral_of_le zero_le_one]
    apply setIntegral_congr_fun measurableSet_Ioc
    intro s hs
    exact integral_dBF_t ⟨hs.1.le, hs.2⟩ hx
  have hA : Continuous fun t => AF 1 t x - AF 0 t x := by
    have : (fun t => AF 1 t x - AF 0 t x) = fun t =>
        (7 * t ^ 4 + 5 * t ^ 3 - 9 * t ^ 2 - 24 * t - 12) / (12 * (t ^ 2 + t + 1) ^ 3) - 63 * t ^ 2 / 12 := by
      funext t; rw [AF_one, AF_zero]
    rw [this]
    have hd : ∀ y : ℝ, 12 * (y ^ 2 + y + 1) ^ 3 ≠ 0 := fun y => by have := tq_pos y; positivity
    exact (Continuous.div (by fun_prop) (by fun_prop) hd).sub (by fun_prop)
  have hBc : Continuous fun s => BF s 1 x - BF s 0 x := by
    have : (fun s => BF s 1 x - BF s 0 x) = fun s =>
        2 * (s + 2) * (3 * s + 1) / (12 * (s ^ 2 + s + 1) ^ 3) := by
      funext s; rw [BF_one, BF_zero, sub_zero]
    rw [this]
    have hd : ∀ y : ℝ, 12 * (y ^ 2 + y + 1) ^ 3 ≠ 0 := fun y => by have := tq_pos y; positivity
    exact Continuous.div (by fun_prop) (by fun_prop) hd
  have hint : IntervalIntegrable (fun t => ∫ s in (0 : ℝ)..1, dBF s t x) volume 0 1 := by
    have hI := (integrable_dBF hx).integral_prod_left
    rw [uIoc_of_le zero_le_one] at hI
    rw [intervalIntegrable_iff_integrableOn_Ioc_of_le zero_le_one]
    refine hI.congr (Filter.Eventually.of_forall (fun t => ?_))
    exact (intervalIntegral.integral_of_le zero_le_one).symm
  rw [intervalIntegral.integral_add (hA.intervalIntegrable _ _) hint, hswap,
    ← intervalIntegral.integral_add (hA.intervalIntegrable _ _) (hBc.intervalIntegrable _ _),
    ← integral_hB]
  apply intervalIntegral.integral_congr
  intro t _
  simp only [hB, AF_one, AF_zero, BF_one, BF_zero]
  ring

/-! ## Differentiating `F` under the integral sign (closed-form bounds) -/

/-- The unit square, with points `p = (t, s)`. -/
def SQ : Set (ℝ × ℝ) := Icc (0 : ℝ) 1 ×ˢ Icc (0 : ℝ) 1

/-- `F(x) = ∫∫_{[0,1]²} R`. -/
def FZ (x : ℝ) : ℝ := ∫ p in SQ, RF p.2 p.1 x
/-- `∫∫ ∂ₓR`. -/
def F1Z (x : ℝ) : ℝ := ∫ p in SQ, RxF p.2 p.1 x
/-- `∫∫ ∂ₓ²R`. -/
def F2Z (x : ℝ) : ℝ := ∫ p in SQ, RxxF p.2 p.1 x

lemma measurableSet_SQ : MeasurableSet SQ := measurableSet_Icc.prod measurableSet_Icc

lemma mem_SQ {p : ℝ × ℝ} (hp : p ∈ SQ) : p.2 ∈ Icc (0 : ℝ) 1 ∧ p.1 ∈ Icc (0 : ℝ) 1 := ⟨hp.2, hp.1⟩

lemma uF_bounds {s t : ℝ} (hs : s ∈ Icc (0 : ℝ) 1) (ht : t ∈ Icc (0 : ℝ) 1) :
    0 ≤ uF s t ∧ uF s t ≤ 2 := by
  obtain ⟨hs0, hs1⟩ := hs; obtain ⟨ht0, ht1⟩ := ht
  have h1 : s * t ≤ 1 := mul_le_one₀ hs1 ht0 ht1
  have h0 : 0 ≤ s * t := mul_nonneg hs0 ht0
  constructor
  · unfold uF; positivity
  · unfold uF; nlinarith

/-- **Closed-form lower bound:** `Q ≥ 9δ` when `x ≤ 1/9 − δ`, `0 < δ ≤ 1/9`. -/
lemma QF_ge {s t x δ : ℝ} (hs : s ∈ Icc (0 : ℝ) 1) (ht : t ∈ Icc (0 : ℝ) 1)
    (hδ : δ ≤ 1 / 9) (hx : x ≤ 1 / 9 - δ) : 9 * δ ≤ QF s t x := by
  have hc0 := cF_nonneg hs ht
  have hc9 := cF_le hs ht
  have hu := (uF_bounds hs ht).1
  have h1 : 1 ≤ (1 + uF s t) ^ 2 := by nlinarith
  unfold QF
  rcases le_or_gt x 0 with hx0 | hx0
  · nlinarith
  · nlinarith

lemma hasDerivAt_RF {s t x : ℝ} (hQ : QF s t x ≠ 0) :
    HasDerivAt (fun x => RF s t x) (RxF s t x) x := by
  have hq : HasDerivAt (fun x => QF s t x) (-cF s t) x := by
    have := (hasDerivAt_id x).const_mul (cF s t)
    unfold QF
    convert (hasDerivAt_const x ((1 + uF s t) ^ 2)).sub this using 1
    simp
  have := (hasDerivAt_const x (1 + uF s t)).div hq hQ
  unfold RF RxF
  convert this using 1
  ring

lemma hasDerivAt_RxF {s t x : ℝ} (hQ : QF s t x ≠ 0) :
    HasDerivAt (fun x => RxF s t x) (RxxF s t x) x := by
  have hq : HasDerivAt (fun x => QF s t x) (-cF s t) x := by
    have := (hasDerivAt_id x).const_mul (cF s t)
    unfold QF
    convert (hasDerivAt_const x ((1 + uF s t) ^ 2)).sub this using 1
    simp
  have := (hasDerivAt_const x ((1 + uF s t) * cF s t)).div (hq.pow 2) (pow_ne_zero 2 hQ)
  unfold RxF RxxF
  convert this using 1
  simp only [Pi.pow_apply]
  field_simp
  ring

lemma cont_RF_on {x : ℝ} (hx : x < 1 / 9) : ContinuousOn (fun p : ℝ × ℝ => RF p.2 p.1 x) SQ := by
  unfold RF
  apply ContinuousOn.div
  · exact (Continuous.continuousOn (by unfold uF; fun_prop))
  · exact ((cont_QF x).comp (f := fun p : ℝ × ℝ => ((p.2, p.1) : ℝ × ℝ)) (by fun_prop)).continuousOn
  · intro p hp; exact (QF_pos (mem_SQ hp).1 (mem_SQ hp).2 hx).ne'

lemma cont_RxF_on {x : ℝ} (hx : x < 1 / 9) : ContinuousOn (fun p : ℝ × ℝ => RxF p.2 p.1 x) SQ := by
  unfold RxF
  apply ContinuousOn.div
  · exact (Continuous.continuousOn (by unfold uF cF; fun_prop))
  · exact (((cont_QF x).comp (f := fun p : ℝ × ℝ => ((p.2, p.1) : ℝ × ℝ)) (by fun_prop)).pow 2).continuousOn
  · intro p hp; exact pow_ne_zero _ (QF_pos (mem_SQ hp).1 (mem_SQ hp).2 hx).ne'

lemma cont_RxxF_on {x : ℝ} (hx : x < 1 / 9) : ContinuousOn (fun p : ℝ × ℝ => RxxF p.2 p.1 x) SQ := by
  unfold RxxF
  apply ContinuousOn.div
  · exact (Continuous.continuousOn (by unfold uF cF; fun_prop))
  · exact (((cont_QF x).comp (f := fun p : ℝ × ℝ => ((p.2, p.1) : ℝ × ℝ)) (by fun_prop)).pow 3).continuousOn
  · intro p hp; exact pow_ne_zero _ (QF_pos (mem_SQ hp).1 (mem_SQ hp).2 hx).ne'

lemma isCompact_SQ : IsCompact SQ := isCompact_Icc.prod isCompact_Icc

instance : IsFiniteMeasure (volume.restrict SQ) :=
  ⟨by rw [Measure.restrict_apply_univ]; exact isCompact_SQ.measure_lt_top⟩

lemma ball_bound {x₀ x : ℝ} (_hx₀ : x₀ < 1 / 9) (hx : x ∈ Metric.ball x₀ (min ((1 / 9 - x₀) / 2) (1 / 18))) :
    x ≤ 1 / 9 - min ((1 / 9 - x₀) / 2) (1 / 18) := by
  rw [Metric.mem_ball, Real.dist_eq] at hx
  have h1 := min_le_left ((1 / 9 - x₀) / 2) (1 / 18)
  have := (abs_lt.mp hx).2
  linarith

lemma eps_pos {x₀ : ℝ} (hx₀ : x₀ < 1 / 9) : 0 < min ((1 / 9 - x₀) / 2) (1 / 18) :=
  lt_min (by linarith) (by norm_num)

lemma eps_le {x₀ : ℝ} : min ((1 / 9 - x₀) / 2) (1 / 18) ≤ 1 / 9 :=
  (min_le_right _ _).trans (by norm_num)

/-- **`F′ = ∫∫ ∂ₓR`** for `x < 1/9`. -/
theorem hasDerivAt_FZ {x₀ : ℝ} (hx₀ : x₀ < 1 / 9) : HasDerivAt FZ (F1Z x₀) x₀ := by
  set ε := min ((1 / 9 - x₀) / 2) (1 / 18) with hε
  have hε0 : 0 < ε := eps_pos hx₀
  have hball : ∀ x ∈ Metric.ball x₀ ε, x < 1 / 9 := fun x hx => by
    have := ball_bound hx₀ hx; linarith
  have key := hasDerivAt_integral_of_dominated_loc_of_deriv_le (μ := volume.restrict SQ)
    (F := fun x p => RF p.2 p.1 x) (F' := fun x p => RxF p.2 p.1 x) (x₀ := x₀)
    (bound := fun _ => 27 / (9 * ε) ^ 2) hε0
    (Filter.eventually_of_mem (Metric.ball_mem_nhds x₀ hε0) (fun x hx =>
      (cont_RF_on (hball x hx)).aestronglyMeasurable measurableSet_SQ))
    ((cont_RF_on hx₀).integrableOn_compact (μ := volume) isCompact_SQ)
    ((cont_RxF_on hx₀).aestronglyMeasurable measurableSet_SQ)
    (ae_restrict_of_forall_mem measurableSet_SQ (fun p hp x hx => by
      obtain ⟨hs, ht⟩ := mem_SQ hp
      have hQ := QF_ge hs ht eps_le (ball_bound hx₀ hx)
      have hu := uF_bounds hs ht
      have hc0 := cF_nonneg hs ht
      have hc9 := cF_le hs ht
      have h9 : 0 < 9 * ε := by positivity
      have hQp : 0 < QF p.2 p.1 x := lt_of_lt_of_le h9 hQ
      unfold RxF
      rw [Real.norm_eq_abs, abs_of_nonneg (div_nonneg (mul_nonneg (by linarith) hc0) (sq_nonneg _))]
      rw [div_le_div_iff₀ (pow_pos hQp 2) (pow_pos h9 2)]
      have : (9 * ε) ^ 2 ≤ QF p.2 p.1 x ^ 2 := pow_le_pow_left₀ h9.le hQ 2
      have h27 : (1 + uF p.2 p.1) * cF p.2 p.1 ≤ 27 := by nlinarith
      nlinarith [mul_le_mul h27 this (by positivity) (by norm_num)]))
    (integrable_const _)
    (ae_restrict_of_forall_mem measurableSet_SQ (fun p hp x hx => by
      obtain ⟨hs, ht⟩ := mem_SQ hp
      exact hasDerivAt_RF (QF_pos hs ht (hball x hx)).ne'))
  exact key.2

/-- **`F″ = ∫∫ ∂ₓ²R`** for `x < 1/9`. -/
theorem hasDerivAt_F1Z {x₀ : ℝ} (hx₀ : x₀ < 1 / 9) : HasDerivAt F1Z (F2Z x₀) x₀ := by
  set ε := min ((1 / 9 - x₀) / 2) (1 / 18) with hε
  have hε0 : 0 < ε := eps_pos hx₀
  have hball : ∀ x ∈ Metric.ball x₀ ε, x < 1 / 9 := fun x hx => by
    have := ball_bound hx₀ hx; linarith
  have key := hasDerivAt_integral_of_dominated_loc_of_deriv_le (μ := volume.restrict SQ)
    (F := fun x p => RxF p.2 p.1 x) (F' := fun x p => RxxF p.2 p.1 x) (x₀ := x₀)
    (bound := fun _ => 486 / (9 * ε) ^ 3) hε0
    (Filter.eventually_of_mem (Metric.ball_mem_nhds x₀ hε0) (fun x hx =>
      (cont_RxF_on (hball x hx)).aestronglyMeasurable measurableSet_SQ))
    ((cont_RxF_on hx₀).integrableOn_compact (μ := volume) isCompact_SQ)
    ((cont_RxxF_on hx₀).aestronglyMeasurable measurableSet_SQ)
    (ae_restrict_of_forall_mem measurableSet_SQ (fun p hp x hx => by
      obtain ⟨hs, ht⟩ := mem_SQ hp
      have hQ := QF_ge hs ht eps_le (ball_bound hx₀ hx)
      have hu := uF_bounds hs ht
      have hc0 := cF_nonneg hs ht
      have hc9 := cF_le hs ht
      have h9 : 0 < 9 * ε := by positivity
      have hQp : 0 < QF p.2 p.1 x := lt_of_lt_of_le h9 hQ
      unfold RxxF
      rw [Real.norm_eq_abs, abs_of_nonneg (div_nonneg (mul_nonneg (mul_nonneg (by norm_num)
        (by linarith)) (sq_nonneg _)) (pow_pos hQp 3).le)]
      rw [div_le_div_iff₀ (pow_pos hQp 3) (pow_pos h9 3)]
      have : (9 * ε) ^ 3 ≤ QF p.2 p.1 x ^ 3 := pow_le_pow_left₀ h9.le hQ 3
      have hc2 : cF p.2 p.1 ^ 2 ≤ 81 := by nlinarith
      have h486 : 2 * (1 + uF p.2 p.1) * cF p.2 p.1 ^ 2 ≤ 486 := by nlinarith
      nlinarith [mul_le_mul h486 this (by positivity) (by norm_num)]))
    (integrable_const _)
    (ae_restrict_of_forall_mem measurableSet_SQ (fun p hp x hx => by
      obtain ⟨hs, ht⟩ := mem_SQ hp
      exact hasDerivAt_RxF (QF_pos hs ht (hball x hx)).ne'))
  exact key.2

/-- `∫∫_{[0,1]²} g` as an iterated interval integral (`t` outer, `s` inner). -/
lemma setIntegral_SQ_eq {g : ℝ → ℝ → ℝ} (hg : IntegrableOn (fun p : ℝ × ℝ => g p.2 p.1) SQ) :
    ∫ p in SQ, g p.2 p.1 = ∫ t in (0 : ℝ)..1, ∫ s in (0 : ℝ)..1, g s t := by
  unfold SQ
  rw [Measure.volume_eq_prod, setIntegral_prod _ (by rwa [← Measure.volume_eq_prod]),
    integral_Icc_eq_integral_Ioc, ← intervalIntegral.integral_of_le zero_le_one]
  apply intervalIntegral.integral_congr
  intro t _
  simp only
  rw [integral_Icc_eq_integral_Ioc, ← intervalIntegral.integral_of_le zero_le_one]

/-- **Zagier's case-C differential equation for `F`** (proved, no hypothesis): for every
    `x < 1/9`, with `F′ = F1Z`, `F″ = F2Z` (`hasDerivAt_FZ`, `hasDerivAt_F1Z`),
    `x(1−x)(1−9x)F″ + (1−20x+27x²)F′ + (9x−3)F = −2`. -/
theorem zagierC_ode {x : ℝ} (hx : x < 1 / 9) :
    x * (1 - x) * (1 - 9 * x) * F2Z x + (1 - 20 * x + 27 * x ^ 2) * F1Z x + (9 * x - 3) * FZ x = -2 := by
  have i0 := (cont_RF_on hx).integrableOn_compact (μ := volume) isCompact_SQ
  have i1 := (cont_RxF_on hx).integrableOn_compact (μ := volume) isCompact_SQ
  have i2 := (cont_RxxF_on hx).integrableOn_compact (μ := volume) isCompact_SQ
  unfold FZ F1Z F2Z
  rw [← MeasureTheory.integral_const_mul, ← MeasureTheory.integral_const_mul,
    ← MeasureTheory.integral_const_mul]
  have j1 : IntegrableOn (fun a : ℝ × ℝ => x * (1 - x) * (1 - 9 * x) * RxxF a.2 a.1 x +
      (1 - 20 * x + 27 * x ^ 2) * RxF a.2 a.1 x) SQ :=
    (i2.const_mul _).add (i1.const_mul _)
  rw [← MeasureTheory.integral_add (i2.const_mul _) (i1.const_mul _),
    ← MeasureTheory.integral_add j1 (i0.const_mul _)]
  have hfun : (fun p : ℝ × ℝ => x * (1 - x) * (1 - 9 * x) * RxxF p.2 p.1 x +
      (1 - 20 * x + 27 * x ^ 2) * RxF p.2 p.1 x + (9 * x - 3) * RF p.2 p.1 x) =
      fun p => DxR p.2 p.1 x := by
    funext p; rw [DxR]
  have hD : IntegrableOn (fun p : ℝ × ℝ => DxR p.2 p.1 x) SQ := by
    rw [← hfun]; exact j1.add (i0.const_mul _)
  calc _ = ∫ p in SQ, DxR p.2 p.1 x :=
        setIntegral_congr_fun measurableSet_SQ (fun p _ => by rw [DxR])
    _ = ∫ t in (0 : ℝ)..1, ∫ s in (0 : ℝ)..1, DxR s t x := setIntegral_SQ_eq (g := fun s t => DxR s t x) hD
    _ = -2 := by have h := integral_DxR hx; exact h

/-- **`F(0) = L(2, χ₋₃)`**: the family starts at the Dirichlet value. -/
theorem FZ_zero : FZ 0 = QOU.Transcendental.Volumes.dirichletLChiMinus3Two := by
  rw [QOU.Transcendental.Volumes.dirichletL_eq_double_integral]
  unfold FZ
  rw [setIntegral_SQ_eq (g := fun s t => RF s t 0) ((cont_RF_on (by norm_num)).integrableOn_compact
    (μ := volume) isCompact_SQ)]
  apply intervalIntegral.integral_congr
  intro t _
  apply intervalIntegral.integral_congr
  intro s _
  have h : 0 < 1 + uF s t := by
    have : 0 < 1 + s * t + (s * t) ^ 2 := by nlinarith [sq_nonneg (s * t + 1 / 2)]
    unfold uF; nlinarith
  simp only [RF, QF, mul_zero, sub_zero]
  rw [pow_two, div_mul_cancel_left₀ h.ne']
  unfold uF
  rw [one_div]
  ring_nf

end

end QOU.Transcendental.Volumes.ZagierC
