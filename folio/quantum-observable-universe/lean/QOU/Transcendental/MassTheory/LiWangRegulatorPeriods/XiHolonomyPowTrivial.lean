import QOU.Transcendental.MassTheory.LiWangRegulatorPeriods.LiWangThm33

/-!
# `LiWangRegulatorPeriods`: `xi_holonomy_pow_trivial`

The overview is in `LiWangRegulatorPeriods.lean`.

Archimedean step: T1 xi_holonomy_pow_trivial
-/

set_option autoImplicit false

namespace QOU.MassTheory.LiWangRegulatorPeriods

open Real

/-- Consequence of (ii): `N` times the normalised period of the real part is an integer, so the
`U(1)`-holonomy `exp(2πi · N · (1/4π²) ∫_γ ξ)` is trivial — the Bohr–Sommerfeld form of the
statement. -/
theorem xi_holonomy_pow_trivial (Y : APolynomialCurveComponent)
    (γ : ℝ → Y.Yh) (hγ : Y.IsAdmissibleLoop γ) :
    Complex.exp (2 * π * Complex.I *
      ((Y.symbolOrder : ℂ) *
        ((xiPeriod (fun t => Y.l (γ t)) (fun t => Y.m (γ t)) / (4 * π ^ 2) : ℝ) : ℂ))) = 1 := by
  obtain ⟨k, hk⟩ := (liWangThm33 Y).2.2 γ hγ
  have hN : (Y.symbolOrder : ℝ) ≠ 0 := by exact_mod_cast (liWangThm33 Y).1.ne'
  have hmul : (Y.symbolOrder : ℝ) *
      (xiPeriod (fun t => Y.l (γ t)) (fun t => Y.m (γ t)) / (4 * π ^ 2)) = k := by
    rw [hk]; field_simp
  have hmulC : (Y.symbolOrder : ℂ) *
      ((xiPeriod (fun t => Y.l (γ t)) (fun t => Y.m (γ t)) / (4 * π ^ 2) : ℝ) : ℂ) = (k : ℂ) := by
    exact_mod_cast hmul
  rw [hmulC, Complex.exp_eq_one_iff]
  exact ⟨k, by ring⟩

end QOU.MassTheory.LiWangRegulatorPeriods
