import QOU.Transcendental.MassTheory.BridgeALogPoleModerateGrowth.NormLeRpowOfLogPole

/-!
# Moderate growth at a logarithmic pole (the one-variable Grönwall step)

Issue #10914. An external proposal suggested closing "Deligne full faithfulness" in Bridge A by a
one-variable Grönwall estimate plus a Liouville argument on a punctured `ℙ¹`. This file proves the
Grönwall half, which is the only part that is cheap in Lean.

## Result (sorry-free)

* `norm_le_rpow_of_logPole`: if `f : ℝ → E` is differentiable on `(0, 1]` and
  `‖f' t‖ ≤ (K / t) ‖f t‖` there, then `‖f t‖ ≤ ‖f 1‖ · t^{-K}` on `(0, 1]`.
* `norm_le_rpow_of_linear_logPole`: the same for a linear system with a logarithmic pole,
  `f' t = (t⁻¹ • A + B t) (f t)`, `‖B t‖ ≤ C`, with exponent `K = ‖A‖ + C`.

Proof: substitute `t = e^{-s}`. Then `g(s) = f(e^{-s})` satisfies `‖g'‖ ≤ K ‖g‖` on `[0, ∞)`, and
Mathlib's Grönwall inequality gives `‖g s‖ ≤ ‖g 0‖ e^{K s}`.

## What this is, and what it is not

* It is the **moderate-growth** estimate along one ray into a puncture. In Deligne's proof that a
  regular-singular connection on a curve is determined by its monodromy, this estimate, applied
  to a single-valued horizontal section, shows the section has at most a pole at each puncture
  (Riemann's removable-singularity theorem on `t^N h`), and a function meromorphic on all of `ℙ¹`
  is rational. The proposal called the last step "Liouville"; it is the rationality of
  meromorphic functions on `ℙ¹`. Neither of those two steps is formalised here: the uniform bound
  on a punctured disc (every ray, every sector) and the removable-singularity step are not.
* For `n = 3` points the KZ connection lives on `Conf₃ ≅ ℂ × ℂ^× × M_{0,4}` and
  `M_{0,4} = ℙ¹ ∖ {0, 1, ∞}`, so the one-variable picture is exact there. For `n ≥ 4`,
  `M_{0,n+1}` has dimension `n − 2` and a one-variable argument does not suffice.
* It is **not on the critical path**. On the P1–P3 route the Lagrangian form equals the KZ form,
  so the algebraic gauge is the identity and `DeligneFullyFaithful` is never used
  (`QOU.Mass.BridgeAStokesAlgebraic.lagrangian_gauge_to_KZ_algebraic`). Full faithfulness enters
  only on the monodromy-only route B (`QOU.Mass.BridgeADeligneGauge.gauge_of_conj_monodromy`).

No empirical number enters. Base ring: `ℝ`, because the statement is an archimedean estimate
(§7c); it sits under `QOU/Transcendental/`.

-- Ref: [deligne1970] Deligne, Équations différentielles à points singuliers réguliers, LNM 163, Ch. II (moderate growth and regularity on curves).

The earlier steps of this file are a chain of modules under `BridgeALogPoleModerateGrowth/`, one
archimedean step each (issue #12834).

Archimedean step: T3 norm_le_rpow_of_linear_logPole
-/

set_option autoImplicit false
namespace QOU.Mass.BridgeALogPoleModerateGrowth
open Set Real
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- **A linear system with a logarithmic pole has moderate growth.** If
`f' t = (t⁻¹ • A + B t) (f t)` on `(0, 1]` with `‖B t‖ ≤ C`, then
`‖f t‖ ≤ ‖f 1‖ · t^{-(‖A‖ + C)}` there. -/
theorem norm_le_rpow_of_linear_logPole {f f' : ℝ → E} {A : E →L[ℝ] E} {B : ℝ → E →L[ℝ] E}
    {C : ℝ} (hC : 0 ≤ C)
    (hf : ∀ t ∈ Ioc (0 : ℝ) 1, HasDerivAt f (f' t) t)
    (hode : ∀ t ∈ Ioc (0 : ℝ) 1, f' t = (t⁻¹ • A + B t) (f t))
    (hB : ∀ t ∈ Ioc (0 : ℝ) 1, ‖B t‖ ≤ C) :
    ∀ t ∈ Ioc (0 : ℝ) 1, ‖f t‖ ≤ ‖f 1‖ * t ^ (-(‖A‖ + C)) := by
  refine norm_le_rpow_of_logPole hf fun t ht => ?_
  have ht0 : 0 < t := ht.1
  rw [hode t ht]
  have hop : ‖t⁻¹ • A + B t‖ ≤ (‖A‖ + C) / t := by
    calc ‖t⁻¹ • A + B t‖ ≤ ‖t⁻¹ • A‖ + ‖B t‖ := norm_add_le _ _
      _ ≤ t⁻¹ * ‖A‖ + C := by
          rw [norm_smul, Real.norm_eq_abs, abs_of_pos (inv_pos.mpr ht0)]
          exact add_le_add le_rfl (hB t ht)
      _ ≤ t⁻¹ * ‖A‖ + C / t := by
          gcongr
          exact le_div_self hC ht0 ht.2
      _ = (‖A‖ + C) / t := by field_simp
  calc ‖(t⁻¹ • A + B t) (f t)‖ ≤ ‖t⁻¹ • A + B t‖ * ‖f t‖ := ContinuousLinearMap.le_opNorm _ _
    _ ≤ (‖A‖ + C) / t * ‖f t‖ := mul_le_mul_of_nonneg_right hop (norm_nonneg _)

end QOU.Mass.BridgeALogPoleModerateGrowth
