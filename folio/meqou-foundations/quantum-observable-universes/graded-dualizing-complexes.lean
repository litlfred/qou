import MathlibExt.DGBimodule.Balanced
import MathlibExt.DGBimodule.EvQuasiIso
import MathlibExt.DGBimodule.Macaulay

/-!
# Dualizing complexes of graded bimodules

Content block `def:graded-dualizing-complexes`. The other notions of the block are `BiCpx.IsDualizing`, `IsRigid`,
`IsRigidDualizing`, `BiCpx.IsAuslander`, `BiCpx.IsMacaulayLeft` and `IsPerfect` in `MathlibExt/DGBimodule/`.
-/

set_option autoImplicit false

open MathlibExt.DGBimodule

namespace QOU.QuantumObservableUniverses

universe u

/-- **Balanced dualizing complex** over the graded algebra `L`: a dualizing complex with an injective resolution `I` whose
torsion parts, for the left action and for the right action, are isomorphic to the graded dual `L^*` in the derived category of
graded bimodules. -/
abbrev BalancedDualizingComplex {R L : Type u} [CommRing R] [Ring L] [Algebra R L] {𝓛 : ℤ → Submodule R L}
    (h : IsGradedAlg 𝓛) (X : Bi 𝓛) : Prop :=
  IsBalancedDualizing h X

end QOU.QuantumObservableUniverses
