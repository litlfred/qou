import BraidKnotOctonion.BorromeanMarkovTrace
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Tactic

/-!
# Algebraic half of `QOU.Transcendental.MassTheory.IntraOrderingInvariance`

Per-theorem strangler (shard S2): the declarations below are algebraic (no limit, no
analytic function, no completion) and were moved out of `QOU.Transcendental.MassTheory.IntraOrderingInvariance`
unchanged, in the same namespace, so every downstream name still resolves.
-/

namespace QOU.Mass.IntraOrdering

/-- The chain ratio `tr_M(W_atom)/tr_M(W_free)` when the trace factors as
`intra × interfaces`: the intra factor cancels. -/
theorem chainRatio_eq_interfaceProd {F P : ℝ} (hF : F ≠ 0) : (F * P) / F = P :=
  mul_div_cancel_left₀ _ hF

/-- **Ordering invariance of the bond model.** Two intra orderings produce intra
factors `F₁` and `F₂`; no hypothesis relates them — in the measurement they differ by
up to `14.325×` — and yet the chain ratio is the same. This is why `L`, the three bond
constants, and every log-ratio binding number are untouched by the ordering. -/
theorem chainRatio_eq_of_intra {F₁ F₂ P : ℝ} (h₁ : F₁ ≠ 0) (h₂ : F₂ ≠ 0) :
    (F₁ * P) / F₁ = (F₂ * P) / F₂ := by
  rw [chainRatio_eq_interfaceProd h₁, chainRatio_eq_interfaceProd h₂]

/-! ## The difference route can, and the scaling is exact -/
/-- And it genuinely moves: the difference route distinguishes the orderings whenever
the intra factors differ and the interface product is not `1`. (At `q₀` every factor
`z + d` lies in `(0,1)`, so `P ≠ 1` holds for every nonempty chain.) -/
theorem chainDiff_ne {F₁ F₂ P : ℝ} (hP : P ≠ 1) (hF : F₁ ≠ F₂) :
    F₁ - F₁ * P ≠ F₂ - F₂ * P := by
  intro hEq
  apply hF
  have h1 : F₁ * (1 - P) = F₂ * (1 - P) := by ring_nf; ring_nf at hEq; linarith
  have : (1 : ℝ) - P ≠ 0 := sub_ne_zero.mpr (Ne.symm hP)
  exact mul_right_cancel₀ this h1

/-! ## The two confinement words are different objects

`tr₂(σᵏ) = w₊ qᵏ + w₋ (−q⁻¹)ᵏ`, the level-2 Wenzl expectation of the block eigenvalues.
The grouped word `σ₀³σ₁⁻³` has each generator's letters contiguous, so its trace is the
per-generator product `tr₂(σ³) · tr₂(σ⁻³)`. The interleaved word `(σ₀σ₁⁻¹)³` does not,
and its trace is the Borromean closed form. -/
end QOU.Mass.IntraOrdering

