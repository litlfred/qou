/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.BringsSurface.QRHReebPeriodicityAndExplicitTail
import QOU.Transcendental.MathlibExt.GelfondSchneider.TranscendentalCpow
import Mathlib.RingTheory.Algebraic.Basic

/-!
# No algebraic Weil datum has a periodic Reeb spectrum (`qou-rsid`, option A)

`QRHReebPeriodicityAndExplicitTail` shows that a *periodic* Reeb spectrum realising a Weil datum
has every exponent `ρ_i` a primitive sixth root of unity (`ρ² − ρ + 1 = 0`), and it refutes the
periodic reading on one supersingular example (`q = 4`, `α = 2`).

This file removes the example.  Gelfond–Schneider says that `a ^ b` is transcendental whenever
`a ≠ 0, 1` is algebraic and `b` is algebraic and irrational.  A primitive sixth root of unity is
algebraic and not real, so if `q` and one Frobenius eigenvalue `α_i = q ^ ρ_i` are algebraic,
the periodic reading is impossible.  Every Weil datum of a curve over a finite field has an
integer `q ≥ 2` and algebraic eigenvalues (they are roots of the integer polynomial `L(T)`), so
the periodic reading of `HasReebSpectralCoords` is refuted for all of them.

Gelfond–Schneider (Gelfond 1934, Schneider 1934) is proved in
`MathlibExt.GelfondSchneider.transcendental_cpow`.  No measured value enters.

The non-periodic reading of `HasReebSpectralCoords` is untouched: the identification of the
framework's Reeb derivation with an operator whose spectrum is the Frobenius exponents stays
open (`qou-rsid`).
-/

set_option autoImplicit false

namespace QOU.Transcendental.BringsSurface.ReebPeriodicGelfondSchneider

open QOU.AlgebraicSubstrate
open QOU.BringsSurface.QRHExplicitFormulaAndReebPeriodicity
open QOU.Transcendental.BringsSurface.QRHReebPeriodicityAndExplicitTail

/-- **Refutation of the periodic reading for algebraic Weil data** (`qou-rsid`, option A).
If `q > 1` is algebraic and one eigenvalue `α_i` is algebraic, no
periodic Reeb spectrum (`Ω ≠ 0`, `R.op ^ Ω = id`) realises `Z`.  An integer `q ≥ 2` is
algebraic (`isAlgebraic_nat`), and every Frobenius eigenvalue of a curve over `𝔽_q` is algebraic,
so this covers every finite-field Weil datum. -/
theorem not_periodic_hasReebSpectralCoords_of_algebraic
    (Z : LocalQZetaFunction) (hq : Z.q > 1) [IsWeilZeta Z]
    (hqalg : IsAlgebraic ℚ ((Z.q : ℝ) : ℂ)) {i : Fin 8} (halg : IsAlgebraic ℚ (Z.eigenvalues i))
    {H : Type*} [AddCommGroup H] [Module ℂ H] (R : ReebSpectrum H)
    {Ω : ℕ} (hΩ : Ω ≠ 0) (hper : R.op ^ Ω = LinearMap.id) :
    ¬ HasReebSpectralCoords Z R := by
  intro hcoord
  haveI : HasReebSpectralCoords Z R := hcoord
  obtain ⟨_, him, hcyc⟩ := reeb_periodic_spec_cyclotomic6 Z hq R hΩ hper i
  have him0 : (R.spec i).im ≠ 0 := by
    intro h0
    rw [h0] at him
    norm_num at him
  have hq0 : ((Z.q : ℝ) : ℂ) ≠ 0 := by
    exact_mod_cast (show (Z.q : ℝ) ≠ 0 by linarith)
  have hq1 : ((Z.q : ℝ) : ℂ) ≠ 1 := by
    exact_mod_cast (show (Z.q : ℝ) ≠ 1 by linarith)
  have hρalg : IsAlgebraic ℚ (R.spec i) := by
    refine ⟨Polynomial.X ^ 2 - Polynomial.X + 1, fun h0 => ?_, by simp [hcyc]⟩
    have := congr_arg (Polynomial.coeff · 2) h0
    simp [Polynomial.coeff_X, Polynomial.coeff_one] at this
  have hρirr : ∀ r : ℚ, R.spec i ≠ (r : ℂ) := fun r hr => him0 (by rw [hr]; simp)
  have htr := MathlibExt.GelfondSchneider.transcendental_cpow hqalg hq0 hq1 hρalg hρirr
  rw [← HasReebSpectralCoords.coords (Z := Z) (R := R) i] at htr
  exact htr halg

end QOU.Transcendental.BringsSurface.ReebPeriodicGelfondSchneider
