/-
Copyright (c) 2026 litlfred. All rights reserved.
Audit: docs/audits/2026-12-18-muon-conditional-six-step.md (§4c)
-/
import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import QOU.MassTheory.MuonConditional.TorsionChart

/-!
# Park's torsion asymptotics for 4₁: the volume from integer torsions in one archimedean step

Archimedean step: T3 tendsto_secondDiff_logTorsion

**Source.** J. Park, *Reidemeister torsion, complex volume, and Zograf infinite product for
hyperbolic 3-manifolds with cusps*, arXiv:1712.08270v1, Theorem 5.1, eq. (5.1): for a complete
finite-volume hyperbolic 3-manifold `M₀` with `h` cusps and an acyclic spin structure, for
`n ≥ 2`,

  `|T(M₀, ρ^{2n−1})⁻¹ · ∏ᵢ (θ₀₁(0, τᵢ) η(τᵢ))⁻¹| = |exp((1/π)(n² − 1/12) 𝕍(M₀)) · G_n(M₀)|`,

with `ρ^{2n−1}` the `2n`-dimensional representation `Sym^{2n−1}` of the spin lift of the
holonomy, `𝕍 = Vol + i·2π²·CS`, and `G_n(M₀) = ∏_{[γ]} ∏_{m ≥ n} (1 − q_γ^{m+1/2})` Zograf's
product over prime closed geodesics, `|q_γ| = e^{−ℓ_γ}`.

**Specialised to 4₁ (one cusp), in the form used here.** Write `N = 2n` and `T n` for the
integer torsion `T_N` of `Fig8ExactTorsion` (our Fox-calculus normalisation, which is the
reciprocal of Park's `T`). Since `(n² − 1/12)/π = (N² − 1)/(4π) + 1/(6π)`
(`ParkFig8.exponent_split`), (5.1) reads

  `log|T_{2n}| = V·((2n)² − 1)/(4π) + c + ε n`,

with `V = Vol(4₁)`, a constant `c` (the `V/(6π)` term and the cusp factor `log|θ₀₁ η|` at the
cusp shape), and `ε n = log|G_n|`. The class `ParkTorsionAsymptotic` assumes this, together
with an exponential bound `|ε n| ≤ C·e^{−a n}` (`a > 0`). The bound is not part of the
statement of Theorem 5.1: it is the standard tail estimate for Zograf's product (`|q_γ|^{m}`
with `ℓ_γ ≥ ℓ₀ > 0`), and the identification of our sign lift `+` with Park's acyclic spin
structure is the one the audit fixed by a 10⁻¹⁴ agreement of the constants (§3). These three
inputs are cited or numerically supported, not proved; hence a hypothesis class with no
instance.

**Human semantic equivalent of the theorem.** If the exact integer torsions of the
figure-eight knot (−2, 4, −98, 9604, …) obey Park's asymptotic law, then the hyperbolic volume
of the figure-eight complement is recovered from them as the limit of `π/2` times the second
difference of `log|T_{2n}|` in `n`. The step `n ↦ n + 1` is the step `N ↦ N + 2`, along which
the second difference of `N² − 1` is exactly `8` (`TorsionChart.attackA_second_diff`): it
removes the constant `c` and leaves `8V/(4π) = 2V/π` plus a second difference of the
exponentially small tail. So `Vol(4₁)` sits behind exactly one archimedean step (a logarithm
and a limit) applied to integer data.

No measured value enters: `V`, `c`, `C`, `a`, `ε` are hypotheses, and the torsion values are
exact integers.
-/

namespace QOU.Transcendental.MassTheory.MuonConditional.ParkTorsionFig8

open Filter Topology

/-- **Park's Theorem 5.1 for the figure-eight knot, as a hypothesis (no instance).**
`T n` is the exact torsion `T_{2n}` of the figure-eight exterior (lift `+`), tied to
`QOU.MassTheory.MuonConditional.Fig8ExactTorsion` by its first three values (`torsion_plus_two`,
`torsion_plus_four`, `torsion_plus_six`). The expansion: there are real `c, C, a` with `a > 0`
and a sequence `ε` with `|ε n| ≤ C·e^{−a n}` such that for every `n ≥ 2` (the range of
Park's theorem) `log|T n| = V·((2n)² − 1)/(4π) + c + ε n`. -/
class ParkTorsionAsymptotic (T : ℕ → ℤ) (V : ℝ) : Prop where
  /-- `T₂ = −2` (`Fig8ExactTorsion.torsion_plus_two`). -/
  T_one : T 1 = -2
  /-- `T₄ = 4` (`Fig8ExactTorsion.torsion_plus_four`). -/
  T_two : T 2 = 4
  /-- `T₆ = −98` (`Fig8ExactTorsion.torsion_plus_six`). -/
  T_three : T 3 = -98
  /-- Park (5.1) with an exponentially small Zograf tail. -/
  expansion : ∃ c C a : ℝ, ∃ ε : ℕ → ℝ, 0 < a ∧ (∀ n, |ε n| ≤ C * Real.exp (-(a * n))) ∧
    ∀ n : ℕ, 2 ≤ n →
      Real.log |(T n : ℝ)| = V * ((2 * (n : ℝ)) ^ 2 - 1) / (4 * Real.pi) + c + ε n

/-- **The volume as the limit of a second difference of integer log-torsions.** Under Park's
asymptotic law for the figure-eight torsions `T n = T_{2n}`, with `L n = log|T n|`,

  `(π/2)·(L(n+2) − 2·L(n+1) + L(n)) → V`  as `n → ∞`.

In words: π/2 times the discrete second derivative of the logarithm of the integer torsions
converges to the hyperbolic volume. The constant `c` cancels exactly; the polynomial part
contributes exactly `V` (the second difference of `N² − 1` along `N ↦ N + 2` is `8`); the tail
contributes a second difference of `ε`, which tends to `0` by the exponential bound. -/
theorem tendsto_secondDiff_logTorsion (T : ℕ → ℤ) (V : ℝ) [h : ParkTorsionAsymptotic T V] :
    Tendsto (fun n : ℕ => Real.pi / 2 *
        (Real.log |(T (n + 2) : ℝ)| - 2 * Real.log |(T (n + 1) : ℝ)| + Real.log |(T n : ℝ)|))
      atTop (𝓝 V) := by
  obtain ⟨c, C, a, ε, ha, hb, he⟩ := h.expansion
  -- the tail tends to zero
  have hε : Tendsto ε atTop (𝓝 0) := by
    have hlin : Tendsto (fun n : ℕ => -(a * (n : ℝ))) atTop atBot :=
      tendsto_neg_atTop_atBot.comp (tendsto_natCast_atTop_atTop.const_mul_atTop ha)
    have hexp : Tendsto (fun n : ℕ => C * Real.exp (-(a * (n : ℝ)))) atTop (𝓝 0) := by
      simpa using (Real.tendsto_exp_atBot.comp hlin).const_mul C
    exact squeeze_zero_norm (fun n => by simpa [Real.norm_eq_abs] using hb n) hexp
  -- the polynomial part: second difference of N² − 1 along N ↦ N + 2 is 8
  have key : ∀ n : ℕ, 2 ≤ n →
      Real.pi / 2 * (Real.log |(T (n + 2) : ℝ)| - 2 * Real.log |(T (n + 1) : ℝ)|
        + Real.log |(T n : ℝ)|) = V + Real.pi / 2 * (ε (n + 2) - 2 * ε (n + 1) + ε n) := by
    intro n hn
    have h8 : ((2 * ((n : ℝ) + 2)) ^ 2 - 1) - 2 * ((2 * ((n : ℝ) + 1)) ^ 2 - 1)
        + ((2 * (n : ℝ)) ^ 2 - 1) = 8 := by
      have := QOU.MassTheory.MuonConditional.TorsionChart.attackA_second_diff (2 * (n : ℤ) + 2)
      have hc : ((((2 * (n : ℤ) + 2) + 2) ^ 2 - 1) - 2 * ((2 * (n : ℤ) + 2) ^ 2 - 1)
          + (((2 * (n : ℤ) + 2) - 2) ^ 2 - 1) : ℤ) = 8 := this
      have hr := congrArg (fun z : ℤ => (z : ℝ)) hc
      push_cast at hr
      linear_combination hr
    rw [he (n + 2) (by omega), he (n + 1) (by omega), he n hn]
    push_cast
    have hπ : Real.pi ≠ 0 := Real.pi_ne_zero
    field_simp
    linear_combination (Real.pi * V) * h8
  have hlim : Tendsto (fun n : ℕ => V + Real.pi / 2 * (ε (n + 2) - 2 * ε (n + 1) + ε n))
      atTop (𝓝 (V + Real.pi / 2 * (0 - 2 * 0 + 0))) := by
    refine tendsto_const_nhds.add (tendsto_const_nhds.mul ?_)
    exact ((hε.comp (tendsto_add_atTop_nat 2)).sub
      ((hε.comp (tendsto_add_atTop_nat 1)).const_mul 2)).add hε
  simp only [sub_self, mul_zero, add_zero] at hlim
  refine hlim.congr' ?_
  filter_upwards [eventually_ge_atTop 2] with n hn
  exact (key n hn).symm

end QOU.Transcendental.MassTheory.MuonConditional.ParkTorsionFig8
