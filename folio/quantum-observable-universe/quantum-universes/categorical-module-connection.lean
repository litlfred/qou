import MathlibExt.CategoryTheory.ModuleConnection

/-!
# Folio sibling: categorical module connection (`def:categorical-module-connection`)

Links `def:categorical-module-connection`
(`folio/quantum-observable-universe/quantum-universes/categorical-module-connection.ts`) to
`MathlibExt.ModuleConnection`: a left module `E` over a unital algebra object, the one-sided
Leibniz rule `IsModuleConnection d E ∇` (with the braiding moving `s` past `Ω`), the two-sided
rule `IsDerivation d` on the regular module, and the twist `twist E a = ρ⁻¹ ≫ E ◁ a`.
-/

namespace QOU.Folio.QuantumUniverses.CategoricalModuleConnection

export MathlibExt.ModuleConnection (UnitalAlgebra LeftModule IsModuleConnection IsDerivation twist
  twistOn leibnizD leibnizN)

end QOU.Folio.QuantumUniverses.CategoricalModuleConnection
