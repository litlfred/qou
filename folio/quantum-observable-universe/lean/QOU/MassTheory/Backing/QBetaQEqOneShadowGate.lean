import Mathlib.Algebra.Polynomial.Coeff
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Order.Filter.Basic
import Mathlib.Topology.Order.Basic
import Mathlib.Tactic

/-!
# The `q = 1` shadow gate of the `𝔔_β` ladder (`prop:q-beta-q-eq-one-shadow-gate`)

Hypotheses, for the canonical ladder coefficients `c₂ c₃ : ℝ → ℝ`:

* (H2) for every `q`, the `N = 2` factor `1 + c₂(q) u²`, as a polynomial in the ladder
  variable `u = b(q) ħ_q²`, is `1 - b²ħ⁴ = 1 - u²`;
* (H3) `c₃(q) → J_Hopf(1)` as `q → 1`, with `J_Hopf(q) = -q^{1/2} - q^{5/2}` the Jones
  polynomial of the positive Hopf link (closed form; the narrative also derives
  `J_Hopf(1) = -2` from the skein relation).

Conclusions: `c₂ → -1`, `c₃ → -2` as `q → 1` (punctured), and any candidate whose
coefficient pair fails either shadow differs from the canonical pair (is refuted).
Limits are archimedean, so the setting is `ℝ`.

-- Ref: [leitner2026] quantum-observable-universe/mass-theory/q-beta-q-eq-one-shadow-gate.md
-/

namespace QOU.MassTheory.Backing.QBetaQEqOneShadowGate

open Filter Topology Polynomial

/-- Jones polynomial of the positive Hopf link, `J(q) = -q^{1/2} - q^{5/2}`. -/
noncomputable def jonesHopf (q : ℝ) : ℝ := -Real.sqrt q - Real.sqrt q ^ 5

/-- `J_Hopf(1) = -2`. -/
theorem jonesHopf_one : jonesHopf 1 = -2 := by
  simp [jonesHopf]; norm_num

/-- Step 1: (H2) forces `c₂(q) = -1` (compare the `u²` coefficients). -/
theorem c2_eq_neg_one {c : ℝ} (h : (1 + C c * X ^ 2 : ℝ[X]) = 1 - X ^ 2) : c = -1 := by
  have := congrArg (fun p : ℝ[X] => p.coeff 2) h
  simp only [coeff_add, coeff_one, coeff_C_mul_X_pow, coeff_sub, coeff_X_pow] at this
  norm_num at this
  linarith

/-- **Proposition (`prop:q-beta-q-eq-one-shadow-gate`).**  Under (H2) and (H3) the
canonical ladder has the classical shadows `lim_{q→1} c₂ = -1`, `lim_{q→1} c₃ = -2`, and
every candidate coefficient pair `(d₂, d₃)` failing either shadow is not the canonical
pair. -/
theorem shadow_gate (c₂ c₃ : ℝ → ℝ)
    (H2 : ∀ q, (1 + C (c₂ q) * X ^ 2 : ℝ[X]) = 1 - X ^ 2)
    (H3 : Tendsto c₃ (𝓝[≠] 1) (𝓝 (jonesHopf 1))) :
    Tendsto c₂ (𝓝[≠] 1) (𝓝 (-1)) ∧ Tendsto c₃ (𝓝[≠] 1) (𝓝 (-2)) ∧
      ∀ d₂ d₃ : ℝ → ℝ,
        (¬ Tendsto d₂ (𝓝[≠] 1) (𝓝 (-1)) ∨ ¬ Tendsto d₃ (𝓝[≠] 1) (𝓝 (-2))) →
          (d₂, d₃) ≠ (c₂, c₃) := by
  have hc2 : c₂ = fun _ => -1 := funext fun q => c2_eq_neg_one (H2 q)
  have L2 : Tendsto c₂ (𝓝[≠] 1) (𝓝 (-1)) := by rw [hc2]; exact tendsto_const_nhds
  have L3 : Tendsto c₃ (𝓝[≠] 1) (𝓝 (-2)) := jonesHopf_one ▸ H3
  refine ⟨L2, L3, fun d₂ d₃ hd heq => ?_⟩
  simp only [Prod.mk.injEq] at heq
  obtain ⟨rfl, rfl⟩ := heq
  rcases hd with h | h
  · exact h L2
  · exact h L3

end QOU.MassTheory.Backing.QBetaQEqOneShadowGate
