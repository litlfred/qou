import QOU.Transcendental.MassTheory.GammaGammaEscapesSingleCrossing
import QOU.Core.DiprotonSecondOrder

/-!
# The γγ-selected diproton binding is second order in the deformation: the archimedean step

The algebraic part of this module lives in `QOU.Core.DiprotonSecondOrder` (same namespace, same
declaration names). This file keeps what needs the real place.

The real place enters through `log_one_add_le` (kept with it, because their statements or proofs are analytic or use it: `le_log_one_add`, `ratio_eq_one_add_of_linear_response`, `binding_magnitude_second_order`, `binding_negative_of_pos_response`, `bound_at_small_h_sq`, `bound_on_q_interval`, `response_bounded_of_deviation_bounded`). Every declaration whose statement and proof are algebraic lives in Core.

Archimedean step: T2 log_one_add_le
-/

namespace QOU.Mass.DiprotonSecondOrder

open QOU.Mass.GammaGammaWordSelection
open QOU.Mass.GammaGammaVertexOrder

/-- `log(1 + x) ≤ x` for `x > -1`. -/
theorem log_one_add_le {x : ℝ} (hx : -1 < x) : Real.log (1 + x) ≤ x := by
  have h1 : (0:ℝ) < 1 + x := by linarith
  have := Real.log_le_sub_one_of_pos h1
  linarith

/-- `x/(1+x) ≤ log(1 + x)` for `x > -1`. Together with `log_one_add_le` this brackets
`log(1+x)` between two quantities of the same order in `x`. -/
theorem le_log_one_add {x : ℝ} (hx : -1 < x) : x / (1 + x) ≤ Real.log (1 + x) := by
  have h1 : (0:ℝ) < 1 + x := by linarith
  have hinv := Real.log_le_sub_one_of_pos (show (0:ℝ) < (1 + x)⁻¹ by positivity)
  rw [Real.log_inv] at hinv
  have heq : x / (1 + x) = 1 - (1 + x)⁻¹ := by field_simp; ring
  rw [heq]
  linarith

/-- **The bookkeeping step.** If the interface trace is linear in the bond — `tr(W·(1 + M))
= tr W + tr (W·M)`, which the Markov trace is — and the bond's deviation is `h² • D`, then
the ratio is `1 + h²·r` with `r` the relative response `tr(W·D)/tr W`. Stated on the
scalars, so it applies block by block and to the weighted sum alike. -/
theorem ratio_eq_one_add_of_linear_response {trW trWD hsq : ℝ} (hW : trW ≠ 0) :
    (trW + hsq * trWD) / trW = 1 + hsq * (trWD / trW) := by
  field_simp

/-- **The headline: the binding magnitude is `Θ(h²)`.** With a positive scale `α`, a
non-zero deformation `h`, and a positive relative response `r`, the magnitude of
`B = −α·log(1 + h²r)` satisfies

    α·h²r / (1 + h²r)  ≤  |B|  ≤  α·h²r.

Both bounds carry `h²`, so the magnitude is exactly second order in the deformation — the
structural reason a γγ-selected interface bond moves a binding by keV rather than MeV, given
an `α` of a few MeV. No constant is chosen anywhere. -/
theorem binding_magnitude_second_order {α h r : ℝ} (hα : 0 < α) (hr : 0 < r) (hh : h ≠ 0) :
    α * (h ^ 2 * r) / (1 + h ^ 2 * r) ≤ |-α * Real.log (1 + h ^ 2 * r)| ∧
      |-α * Real.log (1 + h ^ 2 * r)| ≤ α * (h ^ 2 * r) := by
  have hh2 : 0 < h ^ 2 := by positivity
  have hx : 0 < h ^ 2 * r := by positivity
  have hx1 : -1 < h ^ 2 * r := by linarith
  have hden : (0:ℝ) < 1 + h ^ 2 * r := by linarith
  have hlogpos : 0 < Real.log (1 + h ^ 2 * r) := Real.log_pos (by linarith)
  have habs : |-α * Real.log (1 + h ^ 2 * r)| = α * Real.log (1 + h ^ 2 * r) := by
    rw [abs_of_neg (by nlinarith)]
    ring
  rw [habs]
  refine ⟨?_, ?_⟩
  · have hlow := le_log_one_add hx1
    rw [div_le_iff₀ hden] at *
    nlinarith [hlow, hα.le]
  · have hup := log_one_add_le hx1
    nlinarith [hup, hα.le]

/-- **The sign, from step 8's law.** A positive relative response — the bond moves the
interface trace upward — makes the binding negative, i.e. unbound. -/
theorem binding_negative_of_pos_response {α h r : ℝ} (hα : 0 < α) (hr : 0 < r) (hh : h ≠ 0) :
    -α * Real.log (1 + h ^ 2 * r) < 0 := by
  have hh2 : 0 < h ^ 2 := by positivity
  have hlogpos : 0 < Real.log (1 + h ^ 2 * r) := Real.log_pos (by nlinarith)
  nlinarith

/-- **On the arc's own interval.** For `h² ≤ 1/10` — which `1 < q ≤ 23/20` guarantees
(`h_sq_le_of_q_le`, step 4) and the proton pin satisfies with `h² ≈ 0.0437` — the magnitude
is at most `α·r/10`. With `α = 𝔈₀^full ≈ 4.23` MeV and a response of order `10⁻²`, that is a
keV-scale ceiling derived rather than observed. -/
theorem bound_at_small_h_sq {α h r : ℝ} (hα : 0 < α) (hr : 0 < r) (hh : h ≠ 0)
    (hsmall : h ^ 2 ≤ 1 / 10) :
    |-α * Real.log (1 + h ^ 2 * r)| ≤ α * r / 10 := by
  have hub := (binding_magnitude_second_order hα hr hh).2
  have hαr : 0 ≤ α * r := (mul_pos hα hr).le
  have : α * (h ^ 2 * r) ≤ α * r / 10 :=
    calc α * (h ^ 2 * r) = (α * r) * h ^ 2 := by ring
      _ ≤ (α * r) * (1 / 10) := mul_le_mul_of_nonneg_left hsmall hαr
      _ = α * r / 10 := by ring
  linarith

/-- The same statement at the proton pin's bound, written on `q` so the chain from the
substrate modulus to the order is visible: `1 < q ≤ 23/20` forces the `h²` ceiling. -/
theorem bound_on_q_interval {α q r : ℝ} (hα : 0 < α) (hr : 0 < r) (hq1 : 1 < q)
    (hq2 : q ≤ 23 / 20) :
    |-α * Real.log (1 + (q - q⁻¹) ^ 2 * r)| ≤ α * r / 10 := by
  have hqpos : 0 < q := by linarith
  have hpos : 0 < q - q⁻¹ := by
    have : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq1
    linarith
  exact bound_at_small_h_sq hα hr (ne_of_gt hpos) (h_sq_le_of_q_le hq1.le hq2)

/-- **The relative response is bounded independently of `h`.** If the numerator `tr(W·D)` is
bounded by `K` and the free trace is bounded away from zero by `m > 0`, then `|r| ≤ K/m` — a
bound with no `h` in it. This is what makes `binding_magnitude_second_order` a statement about
a *scale*: without it, `r := (μ − 1)/h²` is a definition and the bracket is vacuous. -/
theorem response_bounded_of_deviation_bounded {trWD trW K m : ℝ} (hm : 0 < m)
    (hlow : m ≤ |trW|) (hK : |trWD| ≤ K) : |trWD / trW| ≤ K / m := by
  have hW : trW ≠ 0 := by
    intro h0
    rw [h0, abs_zero] at hlow
    linarith
  rw [abs_div]
  have hKnn : 0 ≤ K := le_trans (abs_nonneg _) hK
  have hWpos : 0 < |trW| := lt_of_lt_of_le hm hlow
  rw [div_le_div_iff₀ hWpos hm]
  calc |trWD| * m ≤ K * m := mul_le_mul_of_nonneg_right hK hm.le
    _ ≤ K * |trW| := mul_le_mul_of_nonneg_left hlow hKnn

end QOU.Mass.DiprotonSecondOrder
