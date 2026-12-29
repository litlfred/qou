import QOU.Transcendental.MathlibExt.PowerStateIntegral.Defs

/-!
# The state integral as an analytic function, definition

Archimedean step: none.
-/

set_option autoImplicit false

namespace Complex.Faddeev

/-- A function of `(ζ, b)`, analytic for `Re b > 0`, `|b| < 1`, that extends the state integral with the integrand
`φ_b(w)^{A+D} e^{−Aπi(w² − Qw)} e^{2πiζw}`. There is one (`exists_power_extension`). -/
structure IsPower (A D : ℕ) (G : ℂ → ℂ → ℂ) : Prop where
  /-- analytic in both variables -/
  ana : ∀ ζ b : ℂ, 0 < b.re → ‖b‖ < 1 → AnalyticAt ℂ (fun p : ℂ × ℂ => G p.1 p.2) (ζ, b)
  /-- equal to the integral over every line `0 < Re w < Re b` on which it converges -/
  eq : ∀ (ζ b : ℂ) (h : ℝ), 0 < b.re → ‖b‖ < 1 → 0 < h → h < b.re → InStrip A D h b ζ → G ζ b = powLine A D h b ζ

end Complex.Faddeev
