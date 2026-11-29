import QOU.Confinement.AlgebraicPrimality
import QOU.Confinement.BetaReceptivity
import QOU.Confinement.BorromeanUnique
import QOU.Confinement.BringShellBinding
import QOU.Confinement.CentralElement
import QOU.Confinement.ConfinementLP
import QOU.Confinement.ConfinementSDP
import QOU.Confinement.DemandStability
import QOU.Confinement.demand_stability
import QOU.Confinement.DerivedAtom
import QOU.Confinement.DoubleMagicDeltaI
import QOU.Confinement.GramIndefinite
import HeckeTemperleyLieb.HeckeEnergyPositivity
import QOU.Confinement.HeckeEngine
import QOU.Confinement.LRFusion
import QOU.Confinement.MagicLadderEquivalences
import QOU.Confinement.NuclearOperatorRegimes
import QOU.Confinement.NuclearRegimeShellRule
import QOU.Confinement.NucleonNFWitness
import QOU.Confinement.ProtonTrefoilSign
import QOU.Confinement.TrefoilVanishing
import QOU.Confinement.TrefoilCanonicalMassUnit
import QOU.Confinement.WedderburnMassFormula

/-!
# Interactions — Module Index

Re-exports all particle interaction formalization modules.

## Modules

- BetaReceptivity: beta decay receptivity from e⁻ NF coefficient
- BorromeanUnique: uniqueness of B₃ among short braid words
- CentralElement: B₃ as non-identity central element
- ConfinementLP: LP proof that energy alone is insufficient
- ConfinementSDP: matrix Frobenius positivity (LP is scalar projection)
- DemandStability: demand profile determines nuclear stability
- DerivedAtom: derived atom construction from typed crossings
- GramIndefinite: Gram matrix indefiniteness (fully proved)
- HeckeEngine: 6-basis NF computation engine
- LRFusion: LR-fusion rigidity for double-magic compositions
- NuclearOperatorRegimes: operator selection rules by Z
- NucleonNFWitness: proton/neutron NF coefficient verification
- ProtonTrefoilSign: sign analysis of trefoil coefficient
- TrefoilVanishing: B₃ trefoil coefficient = 0 (fully proved)
- TrefoilCanonicalMassUnit: trefoil as CAL-1 electron mass unit (conditional theorems)
- WedderburnMassFormula: three-invariant atomic mass formula
  (`prop:wedderburn-mass-formula`)
-/
