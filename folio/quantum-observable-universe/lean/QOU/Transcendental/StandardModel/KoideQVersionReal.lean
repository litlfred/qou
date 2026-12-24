import QOU.Transcendental.StandardModel.KoideQVersionReal.KoidePivotalSech

/-!
# The q-Koide quotient as a hyperbolic secant (evaluation layer, §7c)

At `q = e^λ`, the pivotal (closed-link) Koide quotient of `KoideQVersion.koide_pivotal`,
`Q(q) = (q² + 1)²/(3(q⁴ + 1)) = (1 + 2/(q² + q⁻²))/3`, is `(1 + sech(2λ))/3` (`koide_pivotal_sech`).
At `λ = 0` it is `2/3`: the singlet and doublet Temperley–Lieb blocks carry equal weight, i.e. Koide's
relation is block equipartition. No `sorry`, no axiom.

The earlier steps of this file are a chain of modules under `KoideQVersionReal/`, one
archimedean step each (issue #12834).

Archimedean step: T1 koide_pivotal_sech_zero
-/

namespace QOU.StandardModel.KoideQVersion

/-- At `λ = 0` the quotient is `2/3`. -/
theorem koide_pivotal_sech_zero : (1 + 1 / Real.cosh (2 * 0)) / 3 = (2 : ℝ) / 3 := by
  simp; norm_num

end QOU.StandardModel.KoideQVersion
