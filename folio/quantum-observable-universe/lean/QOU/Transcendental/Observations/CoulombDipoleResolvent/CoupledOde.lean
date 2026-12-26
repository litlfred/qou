import QOU.Transcendental.Observations.CoulombDipoleResolvent.ResolventOde
import QOU.Transcendental.Observations.CoulombDipoleResolvent.CoupledState

/-!
# The Coulomb dipole resolvent: `resC_ode`

One archimedean statement of `QOU.Transcendental.Observations.CoulombDipoleResolvent`.

Archimedean step: T2 resC_ode
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Observations.CoulombDipoleResolvent

open Real MeasureTheory intervalIntegral Set Filter Topology

/-- At any coupling `β < 2`: `−u″ + 2u/r² − 2βκu/r + κ²u = r e^{−pr}`. -/
theorem resC_ode {β p κ : ℝ} (hp : 0 < p) (hκ0 : 0 < κ) (hβ : β < 2) {r : ℝ} (hr : 0 < r) :
    ∃ χ' : ℝ → ℝ, ∃ χ'' : ℝ, (∀ x, 0 < x → HasDerivAt (resC β p κ) (χ' x) x) ∧
      HasDerivAt χ' χ'' r ∧
      -χ'' + 2 / r ^ 2 * resC β p κ r - 2 * (β * κ) / r * resC β p κ r + κ ^ 2 * resC β p κ r = dip p r := by
  have ht : |tS p κ| < 1 := by
    have h := chart_abs (t := tS p κ) hp hκ0 (div_mul_cancel₀ _ (by positivity))
    exact abs_lt.2 h
  have hsc : κ * (1 + tS p κ) / (1 - tS p κ) = p := by
    have h2 : 1 - tS p κ ≠ 0 := by
      have := (abs_lt.1 ht).2; linarith
    rw [div_eq_iff h2]
    exact chart_scale (div_mul_cancel₀ _ (by positivity))
  have h1 : 0 < 1 - tS p κ := by have := (abs_lt.1 ht).2; linarith
  obtain ⟨χ', χ'', h, h', e⟩ := resolvent_ode (ν := 2) (β := β) (κ := κ) ht
    hβ hr
  refine ⟨fun x => (1 - tS p κ) ^ 4 / (2 * κ) * χ' x, _, fun x hx => (h x hx).const_mul _,
    h'.const_mul _, ?_⟩
  rw [hsc, show -(2 * 2 : ℝ) = -((4:ℕ):ℝ) by norm_num, rpow_neg h1.le, rpow_natCast,
    show (2:ℝ) - 1 = 1 by norm_num, rpow_one] at e
  unfold resC dip
  have h4 : (1 - tS p κ) ^ 4 ≠ 0 := by positivity
  generalize chi 2 β κ (tS p κ) r = X at *
  have : (1 - tS p κ) ^ 4 / (2 * κ) * (2 * κ * ((1 - tS p κ) ^ 4)⁻¹ * (r * exp (-(p * r))))
      = r * exp (-(p * r)) := by field_simp
  rw [← this, ← e]; ring

end QOU.Observations.CoulombDipoleResolvent
