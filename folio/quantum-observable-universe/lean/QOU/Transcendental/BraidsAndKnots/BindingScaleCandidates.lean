/-
# The binding scale: the candidate class, what a fitted "best scale" measures,
# and why the bond-level factors are not scale candidates

The adopted binding law (owner ruling 2026-09-04, Option B; arc synthesis
2026-09-05) is

```
B(Z,N) = E · S(Z,N),     S = log( tr_M(β_free) / tr_M(β_atom) )
                           = (Z−1)(−ln b_pp) + (−ln b_pn) + (N−1)(−ln b_nn)
```

with the derived scale `E₀ = m_e / (q₀(q₀−1))` (`rem:energy-scale-planck`) and,
after the 2026-09-05 tower ruling, `E₀^full = E₀ / (1 − ℏ_q²)`. Against the 2548
measured AME2020 nuclides the *best single scale* is `11.119 MeV`, a factor
`2.656` above `E₀` (`qbeta_binding_law_options_probe.py`). Bean `qou-v8ct` asks
whether that factor is a **scale** defect or belongs to the **bond factors**.

This file proves the structural facts that frame that question, so that no
number has to be chosen. Nothing here selects a candidate; every statement is
an identity or an inequality over an arbitrary field / ordered field.

## What is proved

**§1 — the scale candidates are identities in the substrate constants.**
`E₀ = m_e·c_q²·ℏ_q` (`E0_eq_planck`), `1 − ℏ_q² = (2q−1)/q²`
(`one_sub_hbarQ_sq`), so the tower-summed scale has the closed form
`E₀^full = m_e·q / ((q−1)(2q−1))` (`E0full_closed`) and the ratio of the two
derived forms is `q²/(2q−1)` (`E0full_div_E0`), independent of the anchor `m_e`.
Over `ℝ` the tower sum is literally the geometric series
`Σ_N ℏ_q^{2N} = 1/(1 − ℏ_q²)` (`E0full_eq_E0_mul_tsum`), which is what
"brane-tower summed" means.

**§2 — the bond-level factors already live inside `S`.** The two pure-crossing
bonds satisfy `b_pp · b_nn = 1/[2]_q²` identically (`fPP_mul_fNN`), with
`b_pp = q²/[2]_q` and `b_nn = q⁻²/[2]_q` (`fPP_eq_sq_div_quantumTwo`,
`fNN_eq_inv_sq_div_quantumTwo`), so over `ℝ` the per-strand coefficient of `S`
is exactly `ln [2]_q` (`neg_log_fPP_add_neg_log_fNN`). Hence `[2]_q`, `z_D` and
`1/(q²+1)` are **bond-factor content, not scale candidates**: multiplying `E` by
any of them would count the same factor twice. This is `qou-xf14`'s pinning
identity in Lean; the probe there was symbolic, this is the proof.

**§3 — what a fitted "best scale" is.** For any sample of nuclides with
`B_i, S_i > 0`, the log-least-squares scale is the **geometric mean of the
per-nuclide residuals** `B_i / S_i` (`sum_sq_sub_decomp`, `mean_minimises`,
`bestLogScale_eq_mean`). So the 11.119 MeV target *is* `E₀ × exp(mean ln r_i)`
— an average of a residual that ranges from 1.27 (²H) to 3.26 (⁴He). A scale
that "lands on 11.119" lands on a sample average of the shape defect, which is
why the target is sample-dependent (measured: 2.61 → 2.41 across the mass
bands). On a single-nuclide sample the best scale is that nuclide's own
residual (`bestLogScale_singleton`).

**§4 — rescaling cannot touch the residual's (Z,N)-dependence.** The ratio of
the residuals at two nuclides is the same at every scale
(`residual_ratio_scale_invariant`). Whatever part of `B_exp / (E·S)` varies
across the chart is therefore *not* a scale defect at any `E`; only the
constant part could be. This is the separation the bean asks for, and it is an
identity rather than a measurement.

## What is NOT proved here

That any candidate is the right scale. In particular nothing here derives
`11.119 MeV`, and the Lean would be exactly as true if the measured factor were
`1.000`. The `q ≠ 0`, `q ≠ 1`, `q² + 1 ≠ 0`, `1 < q` hypotheses are all
satisfied at the proton pin `q₀ ≈ 1.10998` and are established there by the
probe, not here.

Base ring per AGENTS.md §7c: §1–§2, §4 and the sum-of-squares algebra of §3 are in
`QOU.Core.BindingScaleCandidates` (same namespace) over a commutative ring, with divisions as
`Ring.inverse` and nonvanishing as `IsUnit`. This file keeps what needs `Real.log` / `tsum`:
the tower sum, the bond energies and the fitted geometric-mean scale.

Archimedean step: T2 E0full_eq_E0_mul_tsum

Producer / measurement: `computations/qbeta/qbeta_e0_scale_candidates_probe.py`.
Bean `qou-v8ct` (parent `qou-vyvt`).
-/
import Mathlib.Tactic
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import QOU.Core.BindingScaleCandidates

namespace QOU.Hecke.BindingScaleCandidates

open Finset

section Tower

/-- For `1 < q`, `0 ≤ ℏ_q² < 1`. -/
theorem hbarQ_sq_lt_one (q : ℝ) (hq : 1 < q) : hbarQ q ^ 2 < 1 := by
  unfold hbarQ
  rw [Ring.inverse_eq_inv']
  have h0 : 0 < q := by linarith
  have h1 : 0 < q⁻¹ := inv_pos.mpr h0
  have h2 : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
  simp only [QOU.Core.QStep.stepBwd]
  nlinarith

/-- **The tower-summed scale is the geometric series.** For `1 < q`,
`E₀^full = E₀ · Σ_{N≥0} ℏ_q^{2N}`: "brane-tower summed" means exactly the sum
of the `ℏ_q^{2N}` ladder, and the ruled `1/(1 − ℏ_q²)` is its value. -/
theorem E0full_eq_E0_mul_tsum (m q : ℝ) (hq : 1 < q) :
    E0full m q = E0 m q * ∑' n : ℕ, (hbarQ q ^ 2) ^ n := by
  rw [tsum_geometric_of_lt_one (sq_nonneg _) (hbarQ_sq_lt_one q hq)]
  unfold E0full
  rw [Ring.inverse_eq_inv']

end Tower

section BondLevelReal

/-- Over `ℝ` with `0 < q`: the two pure-crossing bond energies sum to
`2 ln [2]_q`, so `ln [2]_q` is the per-strand coefficient **inside** `S`.
Multiplying the scale by `[2]_q` (or by `z_D`, or by `1/(q²+1)`) would count a
factor the law already carries. -/
theorem neg_log_fPP_add_neg_log_fNN (q : ℝ) (hq : 0 < q) :
    -Real.log (fPP q) + -Real.log (fNN q) = 2 * Real.log (quantumTwo q) := by
  have hq0 : IsUnit q := isUnit_iff_ne_zero.mpr hq.ne'
  have h21 : IsUnit (q ^ 2 + 1) := isUnit_iff_ne_zero.mpr (by positivity)
  have hpp : 0 < fPP q := by
    unfold fPP markovZ; rw [Ring.inverse_eq_inv']; positivity
  have hnn : 0 < fNN q := by unfold fNN; rw [Ring.inverse_eq_inv']; positivity
  have h2 : 0 < quantumTwo q := by unfold quantumTwo; rw [Ring.inverse_eq_inv']; positivity
  have key : Real.log (fPP q) + Real.log (fNN q) = -(2 * Real.log (quantumTwo q)) := by
    rw [← Real.log_mul hpp.ne' hnn.ne', fPP_mul_fNN q hq0 h21, Ring.inverse_eq_inv',
      Real.log_pow, Real.log_inv]
    push_cast
    ring
  linarith [key]

end BondLevelReal

/-! ## §3. A fitted "best scale" is the geometric mean of the residuals -/

section BestScale

variable {ι : Type*}

/-- The log-least-squares residual of the additive law `B = E·S` at scale
`E > 0`, over a sample with `B_i, S_i > 0`. -/
noncomputable def logResidual (s : Finset ι) (B S : ι → ℝ) (E : ℝ) : ℝ :=
  ∑ i ∈ s, (Real.log (B i) - Real.log (E * S i)) ^ 2

/-- The best log-scale is the sample geometric mean of `B_i/S_i`:
`logResidual` at `E* = exp(mean ln(B_i/S_i))` is at most its value at any
`E > 0`. This is exactly the `_geo` the probe uses, so `11.119 MeV` is
`exp(mean ln(B_i/S_i))` over the 2548 measured nuclides and nothing else.
The sum-of-squares algebra is `QOU.Core.BindingScaleCandidates.mean_minimises_of_card_mul`. -/
theorem bestLogScale_eq_mean (s : Finset ι) (hs : s.Nonempty) (B S : ι → ℝ)
    (hB : ∀ i ∈ s, 0 < B i) (hS : ∀ i ∈ s, 0 < S i) (E : ℝ) (hE : 0 < E) :
    logResidual s B S (Real.exp (mean s (fun i => Real.log (B i / S i))))
      ≤ logResidual s B S E := by
  unfold logResidual
  have rw1 : ∀ E' : ℝ, 0 < E' → ∀ i ∈ s,
      (Real.log (B i) - Real.log (E' * S i)) ^ 2
        = (Real.log (B i / S i) - Real.log E') ^ 2 := by
    intro E' hE' i hi
    rw [Real.log_mul hE'.ne' (hS i hi).ne', Real.log_div (hB i hi).ne' (hS i hi).ne']
    ring
  rw [Finset.sum_congr rfl (rw1 E hE),
    Finset.sum_congr rfl (rw1 _ (Real.exp_pos _)), Real.log_exp]
  have hn : IsUnit (s.card : ℝ) :=
    isUnit_iff_ne_zero.mpr (by exact_mod_cast (Finset.card_pos.mpr hs).ne')
  exact mean_minimises s hn _ _

/-- On a one-nuclide sample the best scale is that nuclide's own residual
`B_i / S_i`: the fitted target ranges over the residual, so it inherits the
residual's shape. -/
theorem bestLogScale_singleton (i : ι) (B S : ι → ℝ) (hB : 0 < B i) (hS : 0 < S i) :
    Real.exp (mean {i} (fun j => Real.log (B j / S j))) = B i / S i := by
  unfold mean
  simp [Ring.inverse_eq_inv', Real.exp_log (div_pos hB hS)]

end BestScale

end QOU.Hecke.BindingScaleCandidates
