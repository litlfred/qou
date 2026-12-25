import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection
import QOU.Transcendental.QCalculus.GaroufalidisWheelerFigureEightModular.ConnectionFormula

/-!
# `GaroufalidisWheelerFigureEightModular`: `GWTheorem17a_holds`

-- Ref: [garoufalidis-wheeler-modular] Theorem 1.7(a), eqs. (30)–(32).

Theorem 1.7(a) of Garoufalidis–Wheeler, with no hypothesis: the connection formula `V⁻¹ U = M`
is `GaroufalidisWheelerConnection.connection_formula`, and the modular laws of `M` under `T²`,
`STS` and `TST` are `GWTheorem17a_iff_monodromy`.

Archimedean step: T3 GWTheorem17a_holds
-/

namespace QOU.QCalculus.GaroufalidisWheelerFigureEight

/-- **Theorem 1.7(a)** of Garoufalidis–Wheeler, proved. -/
theorem GWTheorem17a_holds : GWTheorem17a :=
  GWTheorem17a_iff_monodromy.2 GaroufalidisWheelerConnection.connection_formula

end QOU.QCalculus.GaroufalidisWheelerFigureEight
