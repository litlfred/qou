import QOU.Transcendental.MassTheory.BalancedThetaLimit.LogClassEShift

/-
# The balanced family's theta limit — the `E`-shifted recentring, and the exact
# sense in which the `A_w` machinery does (and does not) transfer

The KSel-2-ID chain closed the **SW core** leg: the Stieltjes–Wigert core's
Nevanlinna denominator is `D_SW(z) = c₀ z A_w(z)` with `w = q̃⁻¹`, and
`AwZeroLocalization` formalises the algebraic core of the theta-limit Rouché
argument that localises its zeros at `w^{1−2n}` (`docs/audits/2026-08-01-awzero-asymptotics.md`).

What was still owed is the **balanced** leg: the balanced moment problem
`m_k = q̃^{k(k−1)/2} (p;p)_k E^k` (`SWJacksonMomentFactorization`) has its own
Nevanlinna denominator `D_bal(z) = z Σ_n p_n(0) p_n(z)`, whose zeros are the
Krein extremal support.  The claim "balanced extremal class = φ₁ = frac(log_q̃ E)"
was *measured*, not derived.

This module formalises the **exact algebra** of the transfer, which is the
part that is genuinely proved (`docs/audits/2026-08-01-balanced-theta-limit.md`):

* writing the balanced Taylor coefficients in the normalised form
  `d_j = d₀ (−1)^j E^{−j} w^{j²} g_j`, the substitution `z = E w^{1−2n} u`
  — the **`E`-shifted recentring** — makes the factor `E` cancel *identically*,
  leaving precisely the SW recentred series with `1/(w;w)_{n+k}` replaced by
  `g_{n+k}` (`balanced_E_absorption`);
* the recentred summand's exponent is the **same** Gaussian `k(k+1)` as in the
  SW core, and it is a Jacobi-triple-product index at base `w²` — so the theta
  limit, hence the candidate zero lattice `u ∈ w^{2ℤ}`, is the **same** object
  (`theta_index_base_change`, `defect_index_base_change`);
* the balanced coefficient ratios (the tropical / Newton-polygon corners of
  `D_bal`) are `E w^{−(2j+1)} g_j / g_{j+1}` (`balanced_dcoef_ratio`,
  division-free, generic `CommRing`);
* the `E`-shifted lattice `E v^{2n−1}` has `log_v`-class exactly `frac(log_v E)`,
  i.e. φ₁ (`logClass_E_shift`, `fract_logClass_E_shift`) — the class arithmetic of the
  target statement, over `ℝ`;
* the SW normaliser `Ψ_SW(x) = (wx;w)_∞` **vanishes at every negative index**
  `x = (w^m)⁻¹`, `m ≥ 1` (`swPsi_zero_at_inv_pow`) — the structural fact that
  lets the SW defect expansion run over all `k ∈ ℤ`, and precisely the property
  whose balanced analogue is NOT known.

NOT proved here, and explicitly NOT claimed: that the balanced normaliser
`g_m` converges; that `g_m = g_∞ Ψ(w^m)` for an analytic `Ψ` (hypothesis (H) of
the audit — *measured*, at high precision and overdetermined, but not derived);
that `Ψ_bal` is entire or vanishes on the negative-index lattice; the Jacobi
triple product itself; Rouché / the argument principle; any value of `n₀`; and
anything about the target conjecture.  Nothing here is wired to production.

Base ring (§7c): everything algebraic is stated over a generic `[CommRing K]`
or `[Field K]` (the content is rational q-shift bookkeeping).  Only the class
arithmetic is archimedean and lives over `ℝ`; the algebra is in
`QOU.Core.BalancedThetaRecentring`.

-- Ref: [leitner2026] docs/audits/2026-08-01-balanced-theta-limit.md;
--      docs/audits/2026-08-01-awzero-asymptotics.md;
--      docs/audits/2026-08-01-ksel2id-tropical-transport.md §3;
--      docs/audits/2026-08-01-ksel2id-friedrichs-sw-identification.md §1;
--      bean qou-r4ya.
-/

/-!

The earlier steps of this file are a chain of modules under `BalancedThetaLimit/`, one
archimedean step each (issue #12834).

Archimedean step: T3 fract_logClass_E_shift
-/

namespace QOU.Archimedean.BalancedThetaLimit
open Finset

/-- **The class statement.**  The fractional part of `log_v` of any point of the
`E`-shifted lattice `E v^m` is exactly `frac(log_v E)` — the class φ₁.  This is
the arithmetic content of "the balanced tropical class is φ₁": the integer part
of the lattice index drops out, for every `m : ℤ`.  Combined with
`balanced_dcoef_ratio`, it says the balanced `D`-function's tropical corners
carry class φ₁ exactly once the normaliser ratio tends to 1. -/
theorem fract_logClass_E_shift {v E : ℝ} (hv : 1 < v) (hE : 0 < E) (m : ℤ) :
    Int.fract (logClass v (E * v ^ m)) = Int.fract (logClass v E) := by
  rw [logClass_E_shift hv hE m]
  exact Int.fract_intCast_add _ _

end QOU.Archimedean.BalancedThetaLimit
