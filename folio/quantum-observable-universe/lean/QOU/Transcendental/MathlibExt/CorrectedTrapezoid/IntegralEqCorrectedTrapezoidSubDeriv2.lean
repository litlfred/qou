import QOU.Transcendental.MathlibExt.CorrectedTrapezoid.IntegralWeightSqMulDeriv4Eq
import QOU.Transcendental.MathlibExt.TrapezoidRule

/-!
# `CorrectedTrapezoid`, step 6 of 9: `integral_eq_corrected_trapezoid_sub_deriv2`

Split from `QOU.Transcendental.MathlibExt.CorrectedTrapezoid` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 integral_eq_corrected_trapezoid_sub_deriv2
-/

namespace MathlibExt
open Real MeasureTheory intervalIntegral

/-- **The order-2 identity from the order-1 one — only `C²` needed.**

    ∫_a^b g = (h/2)(g a + g b) − (h²/12)(g₁ b − g₁ a)
                + (1/24)·∫_a^b w″·g₂,      h = b−a

with NO `g‴` or `g⁗` hypotheses anywhere.  The order-2 rule was originally
derived from the quartic kernel, which forced four derivatives; but the kernel
identity

    w″ = 12(x−a)² − 12(b−a)(x−a) + 2(b−a)² = −12·(x−a)(b−x) + 2(b−a)²

expresses `w″` in terms of the ORDER-1 kernel `(x−a)(b−x)`, so

    (1/24)∫ w″ g₂ = −½∫ (x−a)(b−x) g₂ + ((b−a)²/12)·∫ g₂
                  = −½∫ (x−a)(b−x) g₂ + ((b−a)²/12)(g₁ b − g₁ a)

by the FTC on `g₂`.  Substituting into `integral_eq_trapezoid_sub` the `B₂`
terms cancel exactly and the order-1 identity is recovered.  So the order-2
rule is a REWRITING of the order-1 rule, not a deeper theorem — and it inherits
the order-1 rule's `C²` hypotheses. -/
theorem integral_eq_corrected_trapezoid_sub_deriv2 {g g₁ g₂ : ℝ → ℝ} {a b : ℝ}
    (hg : ∀ x ∈ Set.uIcc a b, HasDerivAt g (g₁ x) x)
    (hg1 : ∀ x ∈ Set.uIcc a b, HasDerivAt g₁ (g₂ x) x)
    (hc2 : ContinuousOn g₂ (Set.uIcc a b)) :
    ∫ x in a..b, g x
      = (b - a) / 2 * (g a + g b)
        - (b - a) ^ 2 / 12 * (g₁ b - g₁ a)
        + 1 / 24 * ∫ x in a..b,
            (12 * (x - a) ^ 2 - 12 * (b - a) * (x - a) + 2 * (b - a) ^ 2) * g₂ x := by
  have hord1 := integral_eq_trapezoid_sub hg hg1 hc2
  have hg2int := hc2.intervalIntegrable (μ := volume)
  have hftc : (∫ x in a..b, g₂ x) = g₁ b - g₁ a :=
    integral_eq_sub_of_hasDerivAt hg1 hg2int
  have hw1c : ContinuousOn (fun x : ℝ => (x - a) * (b - x)) (Set.uIcc a b) := by fun_prop
  have hw1g := (hw1c.mul hc2).intervalIntegrable (μ := volume)
  -- `w″·g₂ = −12·(x−a)(b−x)·g₂ + 2(b−a)²·g₂`
  have hpt : ∀ x : ℝ,
      (12 * (x - a) ^ 2 - 12 * (b - a) * (x - a) + 2 * (b - a) ^ 2) * g₂ x
        = -12 * ((x - a) * (b - x) * g₂ x) + 2 * (b - a) ^ 2 * g₂ x := by
    intro x; ring
  have hsplit : (∫ x in a..b,
      (12 * (x - a) ^ 2 - 12 * (b - a) * (x - a) + 2 * (b - a) ^ 2) * g₂ x)
      = -12 * (∫ x in a..b, (x - a) * (b - x) * g₂ x)
        + 2 * (b - a) ^ 2 * (g₁ b - g₁ a) := by
    simp_rw [hpt]
    have hw1g' : IntervalIntegrable (fun x => (x - a) * (b - x) * g₂ x) volume a b := hw1g
    rw [integral_add (hw1g'.const_mul _) (hg2int.const_mul _),
      intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul, hftc]
  rw [hsplit]
  linarith [hord1]
end MathlibExt
