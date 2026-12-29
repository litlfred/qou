import QOU.Transcendental.MassTheory.CatalanClausenBridge
import QOU.Transcendental.BraidKnotOctonion.WhiteheadVolumeConjecture
import QOU.Transcendental.Confinement.WedderburnCatalanBridge
import QOU.BraidsAndKnots.HiggsCategoricalMassFormula

/-!
# One Catalan's constant: every copy is `QOU.Transcendental.Volumes.catalanConstant`

Catalan's constant `G = ∑_{n ≥ 0} (-1)^n / (2n+1)^2` has one definition,
`QOU.Transcendental.Volumes.catalanConstant`
(`QOU/Transcendental/MassTheory/VolumeIrrationalityStatements/SummableInvSuccSq.lean`; summability
`catalan_summable`). The other names for it in the tree are folded onto it:

| name | how |
|---|---|
| `QOU.Archimedean.catalan_G` | definitional alias |
| `QOU.Knot.WhiteheadVC.catalanG` | definitional alias |
| `QOU.Interactions.WedderburnCatalanBridge.catalanDirichletSeries` | definitional alias |
| `QOU.Interactions.catalan_G` (was a 50-digit decimal) | definitional alias |
| `ClausenFunctionMathlibFiller.Catalan_constant := Cl_2 (π/2)` | proved equal (`catalan_G_eq_Cl_2_pi_div_two`) |
| `QOU.BraidKnot.catalanG := Catalan_constant` | proved equal (same bridge) |

The Clausen value stays a separate definition, because it is a value of the Clausen function
`Cl_2` and its own lemmas (`Vol_Borromean`, the Clausen bounds) use it by `rfl`; the equality with
the series is the even/odd splitting of `CatalanClausenBridge`.

`catalanConstant_fold` records all six identities in one statement.

Archimedean step: T1 catalanConstant_fold
-/

namespace QOU.Transcendental.Volumes

/-- Every name for Catalan's constant in the tree equals the series `catalanConstant`. The first
four are aliases (`rfl`); the Clausen value `Cl_2 (π/2)` and its alias are equal to it by
`QOU.Archimedean.catalan_G_eq_Cl_2_pi_div_two`. -/
theorem catalanConstant_fold :
    QOU.Archimedean.catalan_G = catalanConstant ∧
      QOU.Knot.WhiteheadVC.catalanG = catalanConstant ∧
      QOU.Interactions.WedderburnCatalanBridge.catalanDirichletSeries = catalanConstant ∧
      QOU.Interactions.catalan_G = catalanConstant ∧
      ClausenFunctionMathlibFiller.Catalan_constant = catalanConstant ∧
      QOU.BraidKnot.catalanG = catalanConstant :=
  ⟨rfl, rfl, rfl, rfl, QOU.Archimedean.catalan_G_eq_Cl_2_pi_div_two.symm,
    QOU.Archimedean.catalan_G_eq_Cl_2_pi_div_two.symm⟩

end QOU.Transcendental.Volumes
