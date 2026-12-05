import QOU.Transcendental.MassTheory.AlphaEmFormCConditionalContent
import QOU.MassTheory.EmTwoLoopMeasureConnected
import Mathlib.Analysis.SpecialFunctions.Gaussian.GaussianIntegral
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.MeasureTheory.Group.Integral

/-!
# The structure of Form C's two-loop slot `c₂ = [2]_q · μ₁² · Δ_{B₃}`

Bean `qou-l4t2`. Audit `docs/audits/2026-12-04-formc-c2-structure.md`. This file asks
which parts of the shape of `c₂` follow from corpus definitions and standard proper-time
mathematics, and which do not. It does **not** prove Form C (`FormCPinned`), and it adds
no instance and no axiom. No measured value enters.

## Bookkeeping (§1)

* `formCc2_eq_carrier`: `[2]_q μ₁² Δ_{B₃}` with `μ₁ = 1/(8π)` is the carrier's two-loop
  term `habiroNorm q · (Δ_{B₃} / (π b₁))`.
* `formCc2_eq_H_mul`: `c₂ = H · μ₁ · Δ_{B₃}`: one-loop `H` times a second-loop insertion.

## (i) Two factors of the per-loop measure (§2)

* `twoLoopGaussian`: the two-loop Gaussian (Schwinger proper-time) momentum integral
  `∫∫ exp(−(a x² + 2bxy + c y²)) = π / √(ac − b²)`.
* `twoLoop_plane_factor`: normalised per momentum by `1/(2π)` and taken in the per-loop
  plane (`d = 2`, the two coordinates separate), the two-loop integral is
  `(1/(4π))² · (ac − b²)⁻¹`: **one factor of the one-loop plane coefficient `a₀ = 1/(4π)`
  per independent loop** (`oneLoop_plane_factor`: one loop gives `a₀/a`), times the
  inverse first Symanzik polynomial, a graph value. `theta_symanzik`: for the θ (sunset)
  graph `ac − b² = t₁t₂ + t₁t₃ + t₂t₃`.
* `slot_iff_factorizes`: with graph value `θ = [2]_q Δ_{B₃}` (nonzero for `q > 1`), the
  measure realises `c₂` iff it factorises, `μ₂ = μ₁²` (zero connected cumulant).

## (ii) One factor of the q-walk rate (§3)

* `pathWeight_eq_zpow`: a path of the `q`-walk (weights `q` up, `q⁻¹` down) has weight
  `q^{displacement}`. `closedPath_weight_one`, `closedPaths_sum_card`: every closed path has
  weight `1`, so a sum over closed paths is a `q`-free count. Hence the diagonal of
  `exp(t(qS + q⁻¹S⁻¹ − [2]_q))` is `e^{−[2]_q t}` times a `q`-free series: the only
  `q`-dependence of the walk's return amplitude is its total rate `[2]_q`
  (`oneStep_rate`), and it enters `log` of the diagonal exactly linearly.

## (iii) The kernel is a Mellin-order-2 proper-time transform (§4)

* `properTime_moment`: `∫₀^∞ s e^{−rs} ds = 1/r²`.
* `deltaB3_eq_properTime`: `Δ_{B₃}(q) = Σ_{n≥1} (1/n) ∫₀^∞ s (e^{−ns} − e^{−n(s+x)}) ds`,
  `x = 2 log q`. The summand `(1/n)e^{−ny}` is the `n`-th term of the one-oscillator KMS
  log-partition function `log Z(y) = −log(1 − e^{−y})` (`kmsLogPartition_hasSum`). So
  `Δ_{B₃}` is the proper-time transform with weight `s ds` (Mellin order 2) of the shift of
  the KMS free energy between the classical point and the thermal point.

Which steps remain open is recorded in the audit (hypotheses `H-fact`, `H-rate`, `H-mellin`).
-/

set_option autoImplicit false

namespace QOU.Archimedean
namespace FormCTwoLoopStructure

open Real MeasureTheory Set
open QOU.Archimedean.BringSchwingerNormalizationDerivation (habiroNorm)
open QOU.Archimedean.AlphaEmTwoLoopBlochSchwinger
open QOU.Archimedean.AlphaEmFormCConditionalContent (deltaB3 deltaB3_nonneg)

/-! ## §1 Bookkeeping -/

/-- The per-loop measure `μ₁ = 1/(8π)` (Betti route `1/(π b₁)`, `b₁ = 8`). -/
noncomputable def mu1 : ℝ := 1 / (8 * π)

/-- Form C's two-loop coefficient `c₂ = [2]_q · μ₁² · Δ_{B₃}(q)`. -/
noncomputable def formCc2 (q : ℝ) : ℝ := (q + q⁻¹) * mu1 ^ 2 * deltaB3 q

/-- `c₂` is the carrier's term `habiroNorm q · (Δ_{B₃}/(π b₁))`. -/
theorem formCc2_eq_carrier (q : ℝ) :
    formCc2 q = habiroNorm q * (deltaB3 q / (π * firstBetti 4)) := by
  rw [(twoLoop_blochB3_tiling_measure q (deltaB3 q)).1]
  unfold formCc2 mu1
  field_simp
  ring

/-- **`c₂ = H · μ₁ · Δ_{B₃}`.** One power of `H = [2]_q μ₁`, one bare `μ₁`. -/
theorem formCc2_eq_H_mul (q : ℝ) : formCc2 q = habiroNorm q * mu1 * deltaB3 q := by
  unfold formCc2 habiroNorm mu1
  ring

/-! ## §2 (i) One per-loop factor per independent loop -/

/-- Translation invariance: `∫ exp(−a(x + s)²) dx = √(π/a)`. -/
theorem gaussian_shift (a s : ℝ) : ∫ x : ℝ, exp (-a * (x + s) ^ 2) = √(π / a) := by
  rw [integral_add_right_eq_self (fun x : ℝ => exp (-a * x ^ 2)) s, integral_gaussian]

/-- **Two-loop Gaussian.** For `a > 0` and `ac − b² > 0`,
`∫ dy ∫ dx exp(−(a x² + 2bxy + c y²)) = π / √(ac − b²)`. -/
theorem twoLoopGaussian {a b c : ℝ} (ha : 0 < a) (hD : 0 < a * c - b ^ 2) :
    ∫ y : ℝ, ∫ x : ℝ, exp (-(a * x ^ 2 + 2 * b * x * y + c * y ^ 2)) =
      π / √(a * c - b ^ 2) := by
  have hinner : ∀ y : ℝ, ∫ x : ℝ, exp (-(a * x ^ 2 + 2 * b * x * y + c * y ^ 2)) =
      √(π / a) * exp (-((a * c - b ^ 2) / a) * y ^ 2) := by
    intro y
    have hpt : ∀ x : ℝ, exp (-(a * x ^ 2 + 2 * b * x * y + c * y ^ 2)) =
        exp (-((a * c - b ^ 2) / a) * y ^ 2) * exp (-a * (x + b * y / a) ^ 2) := by
      intro x
      rw [← Real.exp_add]
      congr 1
      field_simp
      ring
    simp_rw [hpt]
    rw [integral_const_mul, gaussian_shift]
    ring
  simp_rw [hinner]
  rw [integral_const_mul, integral_gaussian]
  have hD' : 0 < (a * c - b ^ 2) / a := div_pos hD ha
  rw [← Real.sqrt_mul (div_pos pi_pos ha).le, div_div_eq_mul_div]
  rw [show π / a * (π * a / (a * c - b ^ 2)) = π ^ 2 / (a * c - b ^ 2) by
    field_simp]
  rw [Real.sqrt_div (sq_nonneg π), Real.sqrt_sq pi_pos.le]

/-- **One loop in the plane.** With momentum measure `dk/(2π)` per coordinate and `d = 2`
coordinates, one Gaussian loop gives `a₀ / a`, `a₀ = 1/(4π)`. -/
theorem oneLoop_plane_factor {a : ℝ} (ha : 0 < a) :
    ((1 / (2 * π)) * ∫ x : ℝ, exp (-a * x ^ 2)) ^ 2 = (1 / (4 * π)) * (1 / a) := by
  rw [integral_gaussian, mul_pow, Real.sq_sqrt (div_pos pi_pos ha).le]
  field_simp
  ring

/-- **Two loops in the plane.** The same normalisation gives `a₀² · (ac − b²)⁻¹`: one
factor `a₀ = 1/(4π)` per independent loop, times the inverse Symanzik polynomial. -/
theorem twoLoop_plane_factor {a b c : ℝ} (ha : 0 < a) (hD : 0 < a * c - b ^ 2) :
    ((1 / (2 * π)) ^ 2 *
        ∫ y : ℝ, ∫ x : ℝ, exp (-(a * x ^ 2 + 2 * b * x * y + c * y ^ 2))) ^ 2 =
      (1 / (4 * π)) ^ 2 * (1 / (a * c - b ^ 2)) := by
  rw [twoLoopGaussian ha hD, mul_pow, div_pow π, Real.sq_sqrt hD.le]
  field_simp
  ring

/-- The θ (sunset) graph: loop matrix `[[t₁+t₃, t₃], [t₃, t₂+t₃]]`, first Symanzik
polynomial `t₁t₂ + t₁t₃ + t₂t₃` (sum over spanning trees). -/
theorem theta_symanzik (t₁ t₂ t₃ : ℝ) :
    (t₁ + t₃) * (t₂ + t₃) - t₃ ^ 2 = t₁ * t₂ + t₁ * t₃ + t₂ * t₃ := by ring

open QOU.MassTheory.EmTwoLoopMeasureConnected in
/-- **(i) as a cumulant statement.** With graph value `θ = [2]_q Δ_{B₃} ≠ 0`, a two-loop
measure with one-loop weight `μ₁` realises `c₂` iff it is the product measure. -/
theorem slot_iff_factorizes {q : ℝ} (hq : 1 < q) (μ₂ : ℝ) (hΔ : deltaB3 q ≠ 0) :
    ((q + q⁻¹) * deltaB3 q) * (LoopMeasure.mk mu1 μ₂).μ₂ = formCc2 q ↔
      Factorizes (LoopMeasure.mk mu1 μ₂) := by
  have hq0 : 0 < q := lt_trans one_pos hq
  have h2 : q + q⁻¹ ≠ 0 := by positivity
  unfold Factorizes formCc2
  simp only
  constructor
  · intro h
    have hθ : (q + q⁻¹) * deltaB3 q ≠ 0 := mul_ne_zero h2 hΔ
    apply mul_left_cancel₀ hθ
    linear_combination h
  · intro h; rw [h]; ring

/-! ## §3 (ii) The q-walk enters closed loops only through its rate -/

/-- Weight of one step: `q` up (`true`), `q⁻¹` down (`false`). -/
noncomputable def stepWeight (q : ℝ) (b : Bool) : ℝ := if b then q else q⁻¹

/-- Displacement of one step. -/
def stepDisp (b : Bool) : ℤ := if b then 1 else -1

/-- Weight of a path. -/
noncomputable def pathWeight (q : ℝ) (l : List Bool) : ℝ := (l.map (stepWeight q)).prod

/-- Displacement of a path. -/
def displacement (l : List Bool) : ℤ := (l.map stepDisp).sum

/-- **A path's weight is `q` to its displacement.** -/
theorem pathWeight_eq_zpow {q : ℝ} (hq : q ≠ 0) (l : List Bool) :
    pathWeight q l = q ^ displacement l := by
  induction l with
  | nil => simp [pathWeight, displacement]
  | cons b l ih =>
    have e1 : pathWeight q (b :: l) = stepWeight q b * pathWeight q l := by
      simp [pathWeight]
    have e2 : displacement (b :: l) = stepDisp b + displacement l := by
      simp [displacement]
    rw [e1, e2, ih, zpow_add₀ hq]
    cases b <;> simp [stepWeight, stepDisp]

/-- **Closed paths have weight `1`.** -/
theorem closedPath_weight_one {q : ℝ} (hq : q ≠ 0) {l : List Bool}
    (hl : displacement l = 0) : pathWeight q l = 1 := by
  rw [pathWeight_eq_zpow hq, hl, zpow_zero]

/-- **A sum over closed paths is a `q`-free count.** -/
theorem closedPaths_sum_card {q : ℝ} (hq : q ≠ 0) (S : Finset (List Bool))
    (hS : ∀ l ∈ S, displacement l = 0) :
    ∑ l ∈ S, pathWeight q l = S.card := by
  rw [Finset.sum_congr rfl (fun l hl => closedPath_weight_one hq (hS l hl))]
  simp

/-- The one-step total rate is `[2]_q = q + q⁻¹`. -/
theorem oneStep_rate (q : ℝ) : stepWeight q true + stepWeight q false = q + q⁻¹ := by
  simp [stepWeight]

/-! ## §4 (iii) Δ_{B₃} as a Mellin-order-2 proper-time transform -/

/-- `∫₀^∞ s e^{−rs} ds = 1/r²` (`Γ(2) = 1`). -/
theorem properTime_moment {r : ℝ} (hr : 0 < r) :
    ∫ s in Ioi (0 : ℝ), s * exp (-(r * s)) = 1 / r ^ 2 := by
  have h := Real.integral_rpow_mul_exp_neg_mul_Ioi (a := 2) (by norm_num) hr
  have hG : Real.Gamma 2 = 1 := by
    rw [show (2 : ℝ) = 1 + 1 by norm_num, Real.Gamma_add_one one_ne_zero, Real.Gamma_one]
    norm_num
  rw [hG, mul_one] at h
  rw [← show ((1 / r) ^ (2 : ℝ)) = 1 / r ^ 2 by
    rw [show (2 : ℝ) = ((2 : ℕ) : ℝ) by norm_num, Real.rpow_natCast]; ring, ← h]
  refine setIntegral_congr_fun measurableSet_Ioi (fun s hs => ?_)
  rw [show (2 : ℝ) - 1 = 1 by norm_num, Real.rpow_one]

/-- The `n`-th term (`n ≥ 1`) of the proper-time integrand. -/
theorem properTime_term {x : ℝ} (n : ℕ) :
    (1 / ((n + 1 : ℕ) : ℝ)) * ∫ s in Ioi (0 : ℝ),
        s * (exp (-(((n + 1 : ℕ) : ℝ) * s)) - exp (-(((n + 1 : ℕ) : ℝ) * (s + x)))) =
      (1 - exp (-(((n + 1 : ℕ) : ℝ) * x))) / ((n + 1 : ℕ) : ℝ) ^ 3 := by
  set r : ℝ := ((n + 1 : ℕ) : ℝ) with hr
  have hr0 : 0 < r := by rw [hr]; positivity
  have hpt : ∀ s : ℝ, s * (exp (-(r * s)) - exp (-(r * (s + x)))) =
      (1 - exp (-(r * x))) * (s * exp (-(r * s))) := by
    intro s
    rw [show -(r * (s + x)) = -(r * s) + -(r * x) by ring, Real.exp_add]
    ring
  simp_rw [hpt]
  rw [integral_const_mul, properTime_moment hr0]
  field_simp

/-- `e^{−n · 2 log q} = (q²)⁻¹ⁿ` for `q > 0`. -/
theorem exp_two_log {q : ℝ} (hq : 0 < q) (n : ℕ) :
    exp (-((n : ℝ) * (2 * Real.log q))) = (q ^ 2)⁻¹ ^ n := by
  rw [show -((n : ℝ) * (2 * Real.log q)) = (n : ℝ) * (-(2 * Real.log q)) by ring,
    Real.exp_nat_mul, show -(2 * Real.log q) = Real.log ((q ^ 2)⁻¹) by
      rw [Real.log_inv, Real.log_pow]; push_cast; ring,
    Real.exp_log (by positivity)]

/-- **`Δ_{B₃}` as a proper-time transform.** For `q > 0`, with `x = 2 log q`,
`Δ_{B₃}(q) = Σ_{n ≥ 1} (1/n) ∫₀^∞ s (e^{−ns} − e^{−n(s+x)}) ds`. -/
theorem deltaB3_eq_properTime {q : ℝ} (hq : 0 < q) :
    deltaB3 q = ∑' n : ℕ, (1 / ((n + 1 : ℕ) : ℝ)) * ∫ s in Ioi (0 : ℝ),
        s * (exp (-(((n + 1 : ℕ) : ℝ) * s)) -
          exp (-(((n + 1 : ℕ) : ℝ) * (s + 2 * Real.log q)))) := by
  unfold deltaB3
  congr 1
  funext n
  rw [properTime_term, exp_two_log hq]

/-- **The KMS log-partition function of one oscillator.** For `y > 0`,
`Σ_{n≥1} e^{−ny}/n = −log(1 − e^{−y})`. Its `n`-th term is the summand of
`deltaB3_eq_properTime`. -/
theorem kmsLogPartition_hasSum {y : ℝ} (hy : 0 < y) :
    HasSum (fun n : ℕ => exp (-y) ^ (n + 1) / ((n + 1 : ℕ) : ℝ))
      (-Real.log (1 - exp (-y))) := by
  have h0 : 0 ≤ exp (-y) := (Real.exp_pos _).le
  have h1 : exp (-y) < 1 := by
    have := Real.exp_lt_exp.2 (show -y < 0 by linarith)
    simpa using this
  have habs : |exp (-y)| < 1 := by rw [abs_of_nonneg h0]; exact h1
  have h := Real.hasSum_pow_div_log_of_abs_lt_one habs
  convert h using 1
  funext n
  push_cast
  ring

end FormCTwoLoopStructure
end QOU.Archimedean
