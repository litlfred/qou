import Mathlib.Analysis.ODE.Gronwall
import Mathlib.Analysis.SpecialFunctions.Pow.Real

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
-/

set_option autoImplicit false

namespace QOU.Mass.BridgeALogPoleModerateGrowth

open Set Real

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- **Moderate growth at a logarithmic pole.** If `‖f' t‖ ≤ (K / t) ‖f t‖` on `(0, 1]`, then
`‖f t‖ ≤ ‖f 1‖ · t^{-K}` on `(0, 1]`. -/
theorem norm_le_rpow_of_logPole {f f' : ℝ → E} {K : ℝ}
    (hf : ∀ t ∈ Ioc (0 : ℝ) 1, HasDerivAt f (f' t) t)
    (hb : ∀ t ∈ Ioc (0 : ℝ) 1, ‖f' t‖ ≤ K / t * ‖f t‖) :
    ∀ t ∈ Ioc (0 : ℝ) 1, ‖f t‖ ≤ ‖f 1‖ * t ^ (-K) := by
  intro t ht
  -- the substitution `t = e^{-s}` maps `[0, ∞)` onto `(0, 1]`
  have hmem : ∀ s : ℝ, 0 ≤ s → rexp (-s) ∈ Ioc (0 : ℝ) 1 := fun s hs =>
    ⟨exp_pos _, exp_le_one_iff.mpr (neg_nonpos.mpr hs)⟩
  set g : ℝ → E := fun s => f (rexp (-s)) with hg
  set g' : ℝ → E := fun s => (rexp (-s) * -1) • f' (rexp (-s)) with hg'
  have hderiv : ∀ s : ℝ, 0 ≤ s → HasDerivAt g (g' s) s := by
    intro s hs
    have hexp : HasDerivAt (fun x : ℝ => rexp (-x)) (rexp (-s) * -1) s :=
      (hasDerivAt_neg s).exp
    exact (hf _ (hmem s hs)).scomp s hexp
  have hbound : ∀ s : ℝ, 0 ≤ s → ‖g' s‖ ≤ K * ‖g s‖ + 0 := by
    intro s hs
    have he : 0 < rexp (-s) := exp_pos _
    have h1 := hb _ (hmem s hs)
    simp only [hg', hg, norm_smul, Real.norm_eq_abs, abs_mul, abs_neg, abs_one, mul_one,
      abs_of_pos he, add_zero]
    calc rexp (-s) * ‖f' (rexp (-s))‖
        ≤ rexp (-s) * (K / rexp (-s) * ‖f (rexp (-s))‖) :=
          mul_le_mul_of_nonneg_left h1 he.le
      _ = K * ‖f (rexp (-s))‖ := by field_simp
  set S : ℝ := -Real.log t with hS
  have hS0 : 0 ≤ S := neg_nonneg.mpr (Real.log_nonpos ht.1.le ht.2)
  have hgr := norm_le_gronwallBound_of_norm_deriv_right_le (f := g) (f' := g') (δ := ‖g 0‖)
    (K := K) (ε := 0) (a := 0) (b := S)
    (fun x hx => (hderiv x hx.1).continuousAt.continuousWithinAt)
    (fun x hx => (hderiv x hx.1).hasDerivWithinAt) le_rfl
    (fun x hx => hbound x hx.1) S ⟨hS0, le_rfl⟩
  have hgS : g S = f t := by
    simp only [hg, hS, neg_neg, Real.exp_log ht.1]
  have hg0 : g 0 = f 1 := by simp [hg]
  rw [gronwallBound_ε0, hgS, hg0, sub_zero] at hgr
  have hpow : rexp (K * S) = t ^ (-K) := by
    rw [Real.rpow_def_of_pos ht.1, hS]
    ring_nf
  rwa [hpow] at hgr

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
