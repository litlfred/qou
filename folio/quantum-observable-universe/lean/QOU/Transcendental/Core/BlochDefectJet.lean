import QOU.Transcendental.Core.BlochDefectJetTaylor

/-!
# Taylor coefficients of the two-loop Bloch defect jet: Transcendental-side marker

Bean `qou-l4t2`. The ℚ-valued Taylor coefficients `jetCoeff k = B_{k−2}/((k−2)·k!)` and their
lemmas (`jetCoeff_eq_dpJetCoeff_div`, `jetCoeff_third_deriv`, `jetCoeff_odd_eq_zero`,
`jetCoeff_even`, `jetCoeff_three/four/six`, `hbar_coeffs`) moved to
`QOU.Transcendental.Core.BlochDefectJetTaylor` (owner decision, issue #11909, "Move algebra to Core"), with
names, namespace `QOU.Core.BlochDefectJet` and statements unchanged. This module declares
nothing; it re-exports that file so existing importers keep resolving.

What stays archimedean is not stated here: reading `x^[k]` as `x^k/k!` over `ℝ` and summing the
series, in `QOU.Transcendental.MassTheory.BlochDefectExactJet`.
-/
