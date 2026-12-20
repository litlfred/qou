import QOU.Transcendental.Zeta.WeilPositivity

/-!
# Realisation of `re_half_of_xi_eq_zero` discharging `riemannZeta_nat_ne_zero`

Connects the algebraic functional-equation deduction `re_half_of_xi_eq_zero_of_nat_ne_zero`
(`QOU.Core.RiemannXiAlgebra`) with the positive-series nonvanishing `riemannZeta_nat_ne_zero`
(`QOU.Transcendental.Zeta.WeilPositivity`), split for the per-theorem strangler (bean `qou-tnz0`).
-/

set_option autoImplicit false

namespace QOU.Transcendental.Zeta.Weil

/-- **Zeros of `ξ` are nontrivial zeros of `ζ`; under RH they lie on `Re s = 1/2`.** -/
theorem re_half_of_xi_eq_zero (hRH : RiemannHypothesis) {ρ : ℂ} (h : riemannXi ρ = 0) :
    ρ.re = 1 / 2 :=
  re_half_of_xi_eq_zero_of_nat_ne_zero (fun _ hk => riemannZeta_nat_ne_zero hk) hRH h

end QOU.Transcendental.Zeta.Weil
