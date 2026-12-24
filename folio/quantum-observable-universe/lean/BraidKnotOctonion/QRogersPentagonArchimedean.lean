/-
Post-τ pentagon = pre-τ pentagon + q-log² Rogers correction (algebraic core).

  Li_2^q(u) + Li_2^q(v) - Li_2^q(uv) - Li_2^q(α) - Li_2^q(β)
    = log_q((1-u)/(1-uv)) · log_q((1-v)/(1-uv)) + O((q-1)²)

where α = u(1-v)/(1-uv), β = v(1-u)/(1-uv).

All rational substitution identities, logarithmic-symbol bilinear identities,
rational witness bounds, and conjecture-class carriers are formulated here over
arbitrary fields / ordered fields without transcendental `Real.log` imports.
The `Real.log` instantiations live in
`QOU/Transcendental/BraidKnotOctonion/QRogersPentagonArchimedeanReal.lean`.

Ref: [rogers1907] On Function Sum Theorems Connected with Σ x^n/n^2
Ref: [abel1826] Note sur la fonction…
Ref: [lewin1981] Polylogarithms and Associated Functions §1.6
Ref: prop:q-rogers-pentagon-archimedean.md
-/

import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Data.Rat.Cast.Order
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.LinearCombination
import Mathlib.Algebra.GroupWithZero.Units.Basic

namespace QOU.BraidKnot

/-- Rogers's α-substitution `α(u, v) = u(1-v)·(1-uv)⁻¹` over any commutative ring `K`
(`Ring.inverse`; the field quotient when `K` is a field, see `rogersAlpha_eq_div`). -/
noncomputable def rogersAlpha {K : Type*} [CommRing K] (u v : K) : K :=
  u * (1 - v) * Ring.inverse (1 - u * v)

/-- Rogers's β-substitution `β(u, v) = v(1-u)·(1-uv)⁻¹` over any commutative ring `K`. -/
noncomputable def rogersBeta {K : Type*} [CommRing K] (u v : K) : K :=
  v * (1 - u) * Ring.inverse (1 - u * v)

/-- The Rogers-substitution symmetry: `α(u, v) = β(v, u)`. -/
theorem rogersAlpha_beta_symmetry {K : Type*} [CommRing K] (u v : K) :
    rogersAlpha u v = rogersBeta v u := by
  unfold rogersAlpha rogersBeta
  rw [mul_comm v u]

/-- The α-β complement identity: `(1 - α)(1 - β) = (1-u)(1-v)·((1-uv)⁻¹)²` when `1 - uv`
is a unit. -/
theorem rogersAlphaBeta_complement {K : Type*} [CommRing K] (u v : K) (h : IsUnit (1 - u * v)) :
    (1 - rogersAlpha u v) * (1 - rogersBeta u v) =
      (1 - u) * (1 - v) * Ring.inverse (1 - u * v) ^ 2 := by
  unfold rogersAlpha rogersBeta
  have e := Ring.mul_inverse_cancel _ h
  set w := Ring.inverse (1 - u * v)
  linear_combination (-w * u * v + w * u + w * v - w - 1) * e

/-- Bilinear Rogers correction `L((1-u)/(1-uv)) · L((1-v)/(1-uv))` with respect to
any formal or algebraic logarithm map `L : K → R`. -/
noncomputable def rogersLogCorrectionWith {K R : Type*} [CommRing K] [CommRing R] (L : K → R)
    (u v : K) : R :=
  L ((1 - u) * Ring.inverse (1 - u * v)) * L ((1 - v) * Ring.inverse (1 - u * v))

/-- Symmetry of `rogersLogCorrectionWith` under `u ↔ v`. -/
theorem rogersLogCorrectionWith_symmetric {K R : Type*} [CommRing K] [CommRing R]
    (L : K → R) (u v : K) :
    rogersLogCorrectionWith L u v = rogersLogCorrectionWith L v u := by
  unfold rogersLogCorrectionWith
  rw [mul_comm u v]
  exact mul_comm _ _

/-- Additive-logarithm expansion of `rogersLogCorrectionWith` for any map `L`
converting unit quotients `a·b⁻¹` into differences. -/
theorem rogersLogCorrectionWith_eq_sub {K R : Type*} [CommRing K] [CommRing R]
    (L : K → R)
    (hdiv : ∀ a b : K, IsUnit a → IsUnit b → L (a * Ring.inverse b) = L a - L b)
    (u v : K) (hu : IsUnit (1 - u)) (hv : IsUnit (1 - v)) (huv : IsUnit (1 - u * v)) :
    rogersLogCorrectionWith L u v =
      (L (1 - u) - L (1 - u * v)) * (L (1 - v) - L (1 - u * v)) := by
  unfold rogersLogCorrectionWith
  rw [hdiv (1 - u) (1 - u * v) hu huv, hdiv (1 - v) (1 - u * v) hv huv]

/-- Vanishing of `rogersLogCorrectionWith` at the degenerate vertex `u = v = 0`
whenever `L 1 = 0`. -/
theorem rogersLogCorrectionWith_at_zero {K R : Type*} [CommRing K] [CommRing R]
    (L : K → R) (h1 : L 1 = 0) :
    rogersLogCorrectionWith L 0 0 = 0 := by
  unfold rogersLogCorrectionWith
  simp [h1]

/-- The q-Rogers analytic-continuation conjecture carrier over a coefficient type
(defaulting to `ℚ`). -/
class QRogersAnalyticContinuation (K : Type := ℚ) [One K] where
  /-- The `(u, v, q)` configurations where the q-Rogers identity holds. -/
  q_rogers_holds_at : K → K → K → Prop
  /-- At `q = 1`, the classical Rogers five-term relation holds on the domain. -/
  q_rogers_holds_classical : ∀ u v : K, q_rogers_holds_at u v 1

/-- Witness model reading `q_rogers_holds_at` as `q = 1` (`def`, not an `instance`). -/
def qRogersAnalyticContinuation_qEqOne {K : Type} [One K] : QRogersAnalyticContinuation K where
  q_rogers_holds_at _ _ q := q = 1
  q_rogers_holds_classical _ _ := rfl

/-- Exact rational representation of the best-match specialisation's pentagon-residual `h⁴`
coefficient (`half_h_squared`, `2.488024668336228e-07`), from the Pachner→`h⁴` probe.
-- Ref: [leitner2026] computations/probes/pentagon-to-borromean-h4-probe.witness.json -/
def borromeanH4BestSpecCoeff : ℚ := 2488024668336228 / 10000000000000000000000

/-- Witnessed negative: the post-τ pentagon residual's `h⁴` coefficient at the
closest natural specialisation (`half_h_squared`) misses the Borromean Markov-trace
target `-3/4` by more than the `1%` tolerance band `(1/100) · (3/4) = 3/400`. -/
theorem borromeanH4BestSpec_misses_target_by_more_than_1pct :
    borromeanH4BestSpecCoeff + 3 / 4 > 3 / 400 := by
  unfold borromeanH4BestSpecCoeff
  norm_num

/-! ## Pentagon duplication-form identities (`u = v` case) -/

/-- At `u = v`, the Rogers `α` and `β` substitutions coincide. -/
theorem rogersAlpha_eq_beta_at_diagonal {K : Type*} [CommRing K] (u : K) :
    rogersAlpha u u = rogersBeta u u := by
  unfold rogersAlpha rogersBeta
  ring

/-- At `u = v = 0`, both `α` and `β` vanish. -/
theorem rogersAlphaBeta_at_zero {K : Type*} [CommRing K] :
    rogersAlpha (0 : K) 0 = 0 ∧ rogersBeta (0 : K) 0 = 0 := by
  refine ⟨?_, ?_⟩ <;> simp [rogersAlpha, rogersBeta]

/-- Type-level record that the Rogers correction's leading non-trivial `h`-order is `h⁴`. -/
class RogersCorrectionLeadingOrderH4 where
  leading_h_order : ℕ
  leading_h_order_eq_four : leading_h_order = 4

/-- Default instance recording leading `h`-order `4`. -/
instance : RogersCorrectionLeadingOrderH4 where
  leading_h_order := 4
  leading_h_order_eq_four := rfl

/-- Monotone contraction bound for `rogersAlpha` over any strict ordered commutative ring:
if `0 ≤ u ≤ 1`, `0 ≤ v`, `u * v < 1` and `1 - u * v` is a unit, then `rogersAlpha u v ≤ u`. -/
theorem rogersAlpha_bounded_under_convergence
    {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (u v : K) (hu : 0 ≤ u) (hu1 : u ≤ 1) (hv : 0 ≤ v) (huv_lt : u * v < 1)
    (hunit : IsUnit (1 - u * v)) :
    rogersAlpha u v ≤ u := by
  unfold rogersAlpha
  have hden : 0 < 1 - u * v := sub_pos.mpr huv_lt
  have e : (1 - u * v) * Ring.inverse (1 - u * v) = 1 := Ring.mul_inverse_cancel _ hunit
  have hw : 0 < Ring.inverse (1 - u * v) := by
    rcases lt_trichotomy (Ring.inverse (1 - u * v)) 0 with h | h | h
    · have := mul_neg_of_pos_of_neg hden h; rw [e] at this; exact absurd this (by norm_num)
    · rw [h, mul_zero] at e; exact absurd e (by norm_num)
    · exact h
  have h1u : 0 ≤ 1 - u := sub_nonneg.mpr hu1
  have key : u - u * (1 - v) * Ring.inverse (1 - u * v) =
      u * v * (1 - u) * Ring.inverse (1 - u * v) := by
    linear_combination (-u) * e
  nlinarith [mul_nonneg (mul_nonneg (mul_nonneg hu hv) h1u) hw.le]

section FieldForms

variable {K : Type*} [Field K]

/-- Field form of the Rogers substitutions: `α = u(1-v)/(1-uv)`, `β = v(1-u)/(1-uv)`. -/
theorem rogersAlpha_eq_div (u v : K) :
    rogersAlpha u v = u * (1 - v) / (1 - u * v) ∧
      rogersBeta u v = v * (1 - u) / (1 - u * v) := by
  simp only [rogersAlpha, rogersBeta, Ring.inverse_eq_inv', div_eq_mul_inv, and_self]

/-- Field form of the α-β complement identity (`1 - uv ≠ 0`). -/
theorem rogersAlphaBeta_complement_div (u v : K) (h : 1 - u * v ≠ 0) :
    (1 - rogersAlpha u v) * (1 - rogersBeta u v) =
      (1 - u) * (1 - v) / (1 - u * v) ^ 2 := by
  rw [rogersAlphaBeta_complement u v h.isUnit, Ring.inverse_eq_inv', div_eq_mul_inv, inv_pow]

/-- Field form of the bounded-convergence bound (no unit hypothesis needed). -/
theorem rogersAlpha_bounded_under_convergence_field [LinearOrder K] [IsStrictOrderedRing K]
    (u v : K) (hu : 0 ≤ u) (hu1 : u ≤ 1) (hv : 0 ≤ v) (huv_lt : u * v < 1) :
    rogersAlpha u v ≤ u :=
  rogersAlpha_bounded_under_convergence u v hu hu1 hv huv_lt
    (sub_pos.mpr huv_lt).ne'.isUnit

end FieldForms

end QOU.BraidKnot
