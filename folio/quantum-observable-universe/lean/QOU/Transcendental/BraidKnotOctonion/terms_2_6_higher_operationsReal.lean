import BraidKnotOctonion.terms_2_6_higher_operations
import Mathlib.Topology.Algebra.InfiniteSum.Real
import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Order.Filter.AtTopBot.Basic
import Mathlib.MeasureTheory.Integral.CircleIntegral
import Mathlib.Analysis.SpecialFunctions.Complex.Circle
import Mathlib.RingTheory.RootsOfUnity.Complex

/-!
# Archimedean `ℝ` / `ℂ` Specialization of `terms_2_6_higher_operations`

Supplies the concrete analytic instantiation of `QOU.BraidKnot.Terms26HigherOperations`
at `ζ_ℓ = exp(2πi/ℓ)`, `Filter.Tendsto · atTop (𝓝 ·)`, Cauchy circle-integral residue
`(2πi)⁻¹ ∮_{|z - ζ| = ε} F`, and `HasSum`.

-- Ref: [leitner2026] quantum-observable-universe/mass-theory/terms-2-6-higher-operations
-- Ref: [habiro2004] Habiro, "A unified Witten-Reshetikhin-Turaev invariant for integral homology spheres"
-/

namespace QOU.BraidKnot

open Filter Topology

/-- The primitive `ℓ`-th root of unity `ζ_ℓ = exp(2πi/ℓ)`. -/
noncomputable def cyclotomicRoot (ℓ : ℕ) : ℂ :=
  Complex.exp (2 * Real.pi * Complex.I / ℓ)

/-- `r` is the residue of `F` at `ζ`: for every sufficiently small `ε > 0`,
`(2πi)⁻¹ ∮_{|z − ζ| = ε} F z dz = r`. No simple-pole assumption. -/
def IsResidueAt (F : ℂ → ℂ) (ζ r : ℂ) : Prop :=
  ∀ᶠ ε in 𝓝[>] (0 : ℝ), (2 * Real.pi * Complex.I)⁻¹ * (∮ z in C(ζ, ε), F z) = r

/-- `‖ζ_ℓ‖ = 1`. -/
theorem norm_cyclotomicRoot (ℓ : ℕ) : ‖cyclotomicRoot ℓ‖ = 1 := by
  unfold cyclotomicRoot
  have h : (2 * Real.pi * Complex.I / ℓ : ℂ) = ((2 * Real.pi / ℓ : ℝ) : ℂ) * Complex.I := by
    push_cast; ring
  rw [h, Complex.norm_exp_ofReal_mul_I]

/-- For a substrate point `q₀ > 1`, no denominator `q₀ − ζ_ℓ` of the Term-6
series vanishes: `‖q₀‖ = q₀ > 1 = ‖ζ_ℓ‖`. -/
theorem cyclotomicRoot_ne_substrate {q₀ : ℝ} (hq : 1 < q₀) (ℓ : ℕ) :
    (q₀ : ℂ) - cyclotomicRoot ℓ ≠ 0 := by
  intro h
  have h' : (q₀ : ℂ) = cyclotomicRoot ℓ := sub_eq_zero.mp h
  have hn := congrArg (‖·‖) h'
  simp only [norm_cyclotomicRoot, Complex.norm_real, Real.norm_eq_abs] at hn
  rw [abs_of_pos (by linarith)] at hn
  linarith

/-- Archimedean `ℝ`/`ℂ` specialization of `Terms26HigherOperations`. -/
abbrev Terms26HigherOperationsReal (q₀ term2 : ℝ) (levelTrace : ℕ → ℝ)
    (integrand : ℕ → ℂ → ℂ) (residue : ℕ → ℂ) (term6 : ℂ) : Prop :=
  Terms26HigherOperations
    (algebraMap ℝ ℂ)
    cyclotomicRoot
    (fun s a => Tendsto s atTop (𝓝 a))
    IsResidueAt
    HasSum
    q₀ term2 levelTrace integrand residue term6

/-- Under `Terms26HigherOperationsReal`, Term 2 is uniquely determined by `levelTrace`. -/
theorem term2_eq_of_conj_real {q₀ t2 t2' : ℝ} {t6 t6' : ℂ} {levelTrace : ℕ → ℝ}
    {integrand : ℕ → ℂ → ℂ} {residue : ℕ → ℂ}
    (h : Terms26HigherOperationsReal q₀ t2 levelTrace integrand residue t6)
    (h' : Terms26HigherOperationsReal q₀ t2' levelTrace integrand residue t6') :
    t2 = t2' :=
  tendsto_nhds_unique h.term2_wedderburn_limit h'.term2_wedderburn_limit

/-- Under `Terms26HigherOperationsReal`, Term 6 is uniquely determined by `residue`. -/
theorem term6_eq_of_conj_real {q₀ t2 t2' : ℝ} {t6 t6' : ℂ} {levelTrace : ℕ → ℝ}
    {integrand : ℕ → ℂ → ℂ} {residue : ℕ → ℂ}
    (h : Terms26HigherOperationsReal q₀ t2 levelTrace integrand residue t6)
    (h' : Terms26HigherOperationsReal q₀ t2' levelTrace integrand residue t6') :
    t6 = t6' :=
  h.term6_residue_sum.unique h'.term6_residue_sum

/-- A divergent level-trace sequence `k ↦ (k : ℝ)` admits no `Terms26HigherOperationsReal` witness. -/
theorem not_conj_of_divergent_real {q₀ t2 : ℝ} {t6 : ℂ} {integrand : ℕ → ℂ → ℂ}
    {residue : ℕ → ℂ} :
    ¬ Terms26HigherOperationsReal q₀ t2 (fun k => (k : ℝ)) integrand residue t6 :=
  fun h => not_tendsto_nhds_of_tendsto_atTop tendsto_natCast_atTop_atTop t2
    h.term2_wedderburn_limit

end QOU.BraidKnot
