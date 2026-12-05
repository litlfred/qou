import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Topology.Instances.RealVectorSpace
import Mathlib.Tactic
import QOU.Core.BindingLawClassInvariants

/-!
# What the two-nucleon binding LAW can and cannot change

Owner ask (2026-10-11, "explore all", item 3, "the binding law"). The working law
`B = E₀ · ln(tr_free/tr_atom) = −α · ln μ` is tagged **POSITED** by
`computations/mass_binding_dashboard.py` ("no block in the corpus licenses α·ln(ratio) as an
energy"). This file proves three things about the space of candidate laws. None of them
selects a law, and nothing here asserts a value of any trace.

## 1. Additivity forces the logarithm — conditionally, and only up to a free constant

`binding_canonical.py` asserts that `log` "is forced rather than chosen (`log` is the unique
multiplicative-to-additive map)", and `binding_functional_extensivity_probe.py` records that
the uniqueness half of that argument is classical and **not in Lean**
(`QOU.Mass.MarkovBondRuleForcesPairwise` deliberately avoids needing it). It is proved here:

* `eq_mul_log_of_logAdditive_of_continuousOn` — if `f : ℝ → ℝ` satisfies
  `f (x*y) = f x + f y` for `x, y > 0` and is continuous on `(0, ∞)`, then
  `f x = c · log x` on `(0, ∞)` with `c = f e`.

The three premises are all explicit and none is established here: (i) the binding is a
function of the trace ratio **alone** (`L_diff = E₀(tr_free − tr_atom)` and the
`Δ_λ`-weighted functional below are not); (ii) binding is additive over blocks whose traces
multiply (the Markov bond product, `tr_stabWord_eq_prod_tr`, supplies the multiplying half);
(iii) regularity. Without (iii) Hamel-basis solutions exist (not proved here).

What the theorem does **not** do: `cauchy_admits_every_constant` shows every `c ∈ ℝ`,
including `c = 0` and both signs, satisfies all the hypotheses. So additivity fixes the
*shape* and fixes neither the scale nor the trace→energy direction — which is exactly the
open direction recorded in `QOU.Hecke.TwistSplitSignDictionary`.

## 2. Within the class `B = F(μ)`, signs and ordering do not depend on the law

For every `F` strictly antitone on `(0, ∞)` with `F 1 = 0` — the log law, the Mayer
two-body term `α(1 − μ)`, and every other decreasing function of the ratio vanishing at the
free point —

* `pos_iff_lt_one` / `neg_iff_one_lt`: the sign of `B` is the sign of `1 − μ`;
* `lt_iff_gt_ratio`: the channel ORDER is the reverse order of `μ`;
* `projector_channels_both_bind`: under the isospin projector decomposition
  `μ₊ + μ₋ = 1` (`QOU.QBeta.InterfaceScalar.mu_sum_eq_one`) with both channels positive,
  **both** channels bind.

And reversing the direction does not help: `projector_channels_same_sign` shows that for any
`F` strictly monotone *either way* with `F 1 = 0`, the two projector channels have the
**same** sign. So no law of the form `F(μ)` produces one bound and one unbound projector
channel. Changing the law inside this class can only rescale magnitudes; the two-nucleon
sign pattern and ordering are properties of the channel **ratios**, i.e. of the composition
and the letters, never of `F`.

## 3. The `Δ_λ`-weighted functional leaves the class, and splits the channels

The corpus also states `B(K) = m_e · Σ_λ y_λ χ^λ(K) Δ_λ` with
`Δ_λ = (−1)^{n(λ)} dim V_λ` (value proved: `dtEuler_eq_deltaLambda_unconditional`; the LAW is
posited — `computations/delta-lambda-witness.json` caveat: "NOT a binding energy"). At
`n = 2`, `Δ_(2) = +1` and `Δ_(1,1) = −1`, and this functional is linear, not a function of the
ratio. On the projectors:

* `phi_Pplus` : `Φ(P₊) = y_(2)` and `phi_Pminus` : `Φ(P₋) = −y_(1,1)` — opposite signs,
  because the antisymmetric block carries `Δ = −1`;
* read as a **difference** against the free element `1`
  (`phi_one_sub_Pplus`, `phi_one_sub_Pminus`): `Φ(1) − Φ(P₊) = −y_(1,1)`,
  `Φ(1) − Φ(P₋) = y_(2)` — opposite signs again, **swapped**.

So this is the one corpus formula under which the projector decomposition yields a bound and
an unbound channel, and which channel is bound flips with the reading (direct vs.
difference). The corpus fixes neither reading; choosing one because its signs match the
two-nucleon spectrum would be selection against the target.

Archimedean step: T1 eq_mul_log_of_logAdditive_of_continuousOn

Per-theorem strangler (shard S1-nuclear): the class invariants of §2, the Mayer law and §3 are
algebraic and live in `QOU.Core.BindingLawClassInvariants` (same namespace, over an ordered
commutative ring); this file keeps the Cauchy step (continuity forces `c · log`, the
continuation from the rational points to the real line) and the log-law instances.

Probe: `computations/probes/two_nucleon_binding_law_comparison_probe.py` (all laws on the
same exact channel data). Base ring (§7c): §3 is over a generic field / ordered field; `ℝ`
enters only where `Real.log` and `Real.exp` do (§1, §2).
-/

namespace QOU.Mass.BindingLawClassInvariants

open Real Set

/-! ## §1 Cauchy: additivity on products + continuity ⇒ `c · log` -/

/-- **Additivity + continuity force the logarithm.** Any continuous solution of
`f (x*y) = f x + f y` on `(0, ∞)` is `c · log` with `c = f e`. -/
theorem eq_mul_log_of_logAdditive_of_continuousOn {f : ℝ → ℝ}
    (hf : IsLogAdditiveOnPos f) (hc : ContinuousOn f (Ioi 0)) :
    ∀ x : ℝ, 0 < x → f x = f (exp 1) * log x := by
  let g : ℝ →+ ℝ :=
    { toFun := fun t => f (exp t)
      map_zero' := by simp [map_one_eq_zero hf]
      map_add' := by
        intro s t
        simp only [exp_add]
        exact hf _ _ (exp_pos s) (exp_pos t) }
  have hg : Continuous g :=
    hc.comp_continuous continuous_exp (fun t => exp_pos t)
  have hlin : ∀ t : ℝ, f (exp t) = t * f (exp 1) := by
    intro t
    have h := map_real_smul g hg t 1
    simpa [g, smul_eq_mul] using h
  intro x hx
  rw [← exp_log hx, hlin, exp_log hx, mul_comm]

/-- **Additivity does not fix the constant.** Every `c · log`, for every real `c`, satisfies
both hypotheses — so the sign (trace→energy direction) and the scale stay free. -/
theorem cauchy_admits_every_constant (c : ℝ) :
    IsLogAdditiveOnPos (fun x => c * log x) ∧ ContinuousOn (fun x => c * log x) (Ioi 0) := by
  refine ⟨?_, ?_⟩
  · intro x y hx hy
    simp only
    rw [log_mul hx.ne' hy.ne']
    ring
  · exact continuousOn_const.mul (continuousOn_log.mono (fun x hx => (ne_of_gt hx)))

/-! ## §2 The log law is in the class `B = F(μ)`

The class invariants themselves are in `QOU.Core.BindingLawClassInvariants`. -/

/-- The log law `B = −c · ln μ`, `c > 0`, is in the class. -/
theorem negLog_strictAntiOn {c : ℝ} (hc : 0 < c) :
    StrictAntiOn (fun μ => -c * log μ) (Ioi 0) := by
  intro a ha b hb hab
  have := strictMonoOn_log ha hb hab
  simp only
  nlinarith

/-- **Concrete instance.** Under the projector decomposition the log law binds both channels,
for every positive scale. -/
theorem negLog_projector_both_bind {c μp μm : ℝ} (hc : 0 < c) (hsum : μp + μm = 1)
    (hp : 0 < μp) (hm : 0 < μm) : 0 < -c * log μp ∧ 0 < -c * log μm :=
  projector_channels_both_bind (F := fun μ => -c * log μ) (negLog_strictAntiOn hc)
    (by simp) hsum hp hm

end QOU.Mass.BindingLawClassInvariants
