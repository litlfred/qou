import Mathlib.Analysis.Normed.Field.Basic
import Mathlib.Algebra.Polynomial.Eval.Defs
import Mathlib.Topology.Algebra.Polynomial
import Mathlib.Tactic

/-!
# Shadow prices on the generic locus (prop:shadow-price-continuity)

Archimedean step: T3 shadow_price_continuity (continuity of the field operations of a
normed field, applied to a quotient of polynomials).

`shadow_price_continuity` proves both halves of the proposition in one statement.

* **Algebraic half, over any commutative ring** (so also over `𝔽_p`). If `[k]_q!` and
  `d_λ(q)` are units, the shadow price `u = w · d⁻¹ − [k]_q!⁻¹` satisfies
  `u · ([k]_q! · d) = w · [k]_q! − d`, and it is the unique element doing so: on the
  generic locus the shadow price is a well-defined quotient with denominator
  `[k]_q! · d_λ(q)`.
* **Topological half, over any normed field** (`ℝ`, `ℚ_p`, …). A quotient of polynomials
  `N / D` is continuous at every `q₀` with `D(q₀) ≠ 0`; and if two such quotients satisfy
  `‖y₁(q₀)‖ < ‖y₂(q₀)‖`, there is an open `U ∋ q₀` on which `‖y₁‖ ≤ ‖y₂‖`, which is the
  local shadow-price ordering `λ₁ ≼_{q₀} λ₂`.

Axioms: `propext`, `Classical.choice`, `Quot.sound`.

NOT proved: that the specific `w_λ`, `d_λ`, `[k]_q!` of the knot operator energy are
rational functions of `q` (the quantum hook-length formula; taken as the hypothesis that
the shadow prices are quotients of polynomials), smoothness in the real realisation, and
anything about `𝔽_p` beyond well-definedness.
-/

namespace QOU.Transcendental.MassTheory.ShadowPriceContinuity

open Polynomial Topology

/-- **Shadow prices on the generic locus.** -/
theorem shadow_price_continuity :
    (∀ {R : Type} [CommRing R] (w d F di Fi : R), d * di = 1 → F * Fi = 1 →
      (w * di - Fi) * (F * d) = w * F - d ∧
      ∀ v : R, v * (F * d) = w * F - d → v = w * di - Fi) ∧
    (∀ {K : Type} [NormedField K] (N₁ D₁ N₂ D₂ : K[X]) (q₀ : K),
      D₁.eval q₀ ≠ 0 → D₂.eval q₀ ≠ 0 →
      ContinuousAt (fun q => N₁.eval q / D₁.eval q) q₀ ∧
      ContinuousAt (fun q => N₂.eval q / D₂.eval q) q₀ ∧
      (‖N₁.eval q₀ / D₁.eval q₀‖ < ‖N₂.eval q₀ / D₂.eval q₀‖ →
        ∃ U : Set K, IsOpen U ∧ q₀ ∈ U ∧
          ∀ q ∈ U, ‖N₁.eval q / D₁.eval q‖ ≤ ‖N₂.eval q / D₂.eval q‖)) := by
  refine ⟨?_, ?_⟩
  · intro R _ w d F di Fi hd hF
    refine ⟨by linear_combination (w * F) * hd - d * hF, ?_⟩
    intro v hv
    linear_combination (Fi * di) * hv + (w * di - v * d * di) * hF + (-v - Fi) * hd
  · intro K _ N₁ D₁ N₂ D₂ q₀ h₁ h₂
    have c₁ : ContinuousAt (fun q => N₁.eval q / D₁.eval q) q₀ :=
      (N₁.continuous.continuousAt).div (D₁.continuous.continuousAt) h₁
    have c₂ : ContinuousAt (fun q => N₂.eval q / D₂.eval q) q₀ :=
      (N₂.continuous.continuousAt).div (D₂.continuous.continuousAt) h₂
    refine ⟨c₁, c₂, fun hlt => ?_⟩
    have hev : ∀ᶠ q in 𝓝 q₀, ‖N₁.eval q / D₁.eval q‖ < ‖N₂.eval q / D₂.eval q‖ :=
      c₁.norm.eventually_lt c₂.norm hlt
    obtain ⟨U, hU, hUo, hq⟩ := mem_nhds_iff.mp hev
    exact ⟨U, hUo, hq, fun q hq' => (hU hq').le⟩

end QOU.Transcendental.MassTheory.ShadowPriceContinuity
