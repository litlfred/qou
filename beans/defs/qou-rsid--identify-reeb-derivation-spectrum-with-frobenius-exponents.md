---
# qou-rsid
$schema: bean/1.0.0
title: 'q-RH: identify the Reeb derivation xi_q with an operator whose spectrum is the Frobenius exponents (HasReebSpectralCoords instance)'
status: todo
type: task
priority: high
tags:
    - result-completeness
    - q-riemann-hypothesis
    - lean-formalisation
created_at: 2026-12-18T18:00:00Z
updated_at: 2027-01-01T05:22:00Z
parent: qou-spm1
---

Successor of `qou-qspc` (completed 2026-11-28 via PR #10077), which built the carrier but did not close the identification. Filed 2026-12-18 by fix14 thread f6 (owner's "Fix all 14 (standing rule)" card), because `cor:spectral-half-line` still cited the completed bean for an open hypothesis.

## What is open

`cor:spectral-half-line` (folio/speculative-open-problems/q-geometric-langlands/spectral-half-line.{ts,md,lean}) states the Reeb identification $\alpha_i = q^{\rho_i}$ as an explicit hypothesis. In Lean it is the class `HasReebSpectralCoords Z R` (`QOU/BringsSurface/ReebSpectrum.lean`): `∀ i, Z.eigenvalues i = (Z.q : ℂ) ^ (R.spec i)` for a `ReebSpectrum R` (operator, eight non-zero modes, eigenvalue equations). **It has no instance.** `hasReebSpectralCoords_satisfiable` shows the class is consistent (a diagonal operator built from any choice of exponents satisfies it), but that operator is bookkeeping, not the framework's Reeb derivation.

The open claim: the framework's Reeb derivation $\xi_q$, acting on the eight fundamental modes of Bring's curve, is an operator whose spectrum is the Frobenius exponents $\rho_i$ with $\alpha_i = q^{\rho_i}$. Prerequisites recorded in `qou-qspc`: `CategoricalReebDerivation` has no instance and its period $\Omega_q$ is not pinned; the identification of its `reeb : End obj` with a ℂ-linear operator on an 8-dimensional space is part of this bean. Necessary conditions already proved (falsification tests for any candidate): `reeb_spectrum_sum_re` ($\sum_i \mathrm{Re}\,\rho_i = 4$), `reeb_spectrum_fixed_point_on_critical_line`, and under periodicity `reeb_spectrum_pinned_by_periodicity` ($\rho_i = 1/2 \pm i\sqrt{3}/2$, so $6 \mid \Omega$).

## Done when

A sorry-free, ring-first Lean instance (or theorem constructing one) of `HasReebSpectralCoords Z R` with `R` built from the framework's Reeb derivation, not from the exponents, lean-direct exit 0 with `-DautoImplicit=false`, and `cor:spectral-half-line` restated without the hypothesis. Or: a refutation (a candidate $\xi_q$ failing one of the necessary conditions), recorded in the block. Or: the owner rules otherwise and the bean is closed with that ruling quoted.

2026-12-26 (Wenzl thread): owner card chose option A. Periodic reading refuted for every Weil datum with algebraic q and one algebraic eigenvalue (so every curve over a finite field), conditional only on the cited class GelfondSchneider (a 1934 theorem, not in Mathlib). Lean QOU/Transcendental/BringsSurface/ReebPeriodicGelfondSchneider.lean, PR #19894, issue #19892. Bean stays open: the non-periodic identification of the Reeb derivation is unresolved.

2026-12-27: PR #20625 merged (6056ea3c94). The Gelfond-Schneider theorem is proved in Lean, the class `GelfondSchneider` is removed, and `not_periodic_hasReebSpectralCoords_of_algebraic` has no hypothesis from transcendence theory and holds for any index. Issue #20539 is closed.



## 2026-12-27 16:25Z
Gelfond–Schneider is now proved on main (litlfred/qou#20625 merged), so this bean no longer depends on an assumed theorem. Reported by 'Clear stalled milestone items, part 1'.

## Moved to Speculative Milestone `qou-spec` (2027-01-01)

Re-parented to `qou-spm1` under dedicated 8th milestone `qou-spec` (*Speculative & Off-Core Open Problems*) per owner directive.
