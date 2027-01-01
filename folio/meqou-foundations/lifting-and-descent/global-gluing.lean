import Mathlib.Algebra.Group.Basic
import Mathlib.Algebra.Ring.Basic
import Mathlib.Algebra.Ring.Hom.Defs
import Mathlib.Algebra.Module.Basic
import QOU.LiftingDescent.GlobalGluing


/-!
# QOU.Torsion.global_gluing — Global gluing of twisted deformations

The direct limit algebra A_∞ is a well-defined global section of a
sheaf of twisted deformation algebras on the underlying site 𝒮.

The local deformations of A parameterised by q induce a twisted
associative deformation that admits a unique global gluing via
Yekutieli's twisted quantization map.

LaTeX label: `prop:global-gluing`

## References

- [yekutieli2008] Twisted Deformation Quantization of Algebraic Varieties
- [yekutieli2010] https://doi.org/10.1016/j.aim.2010.03.002
- [leitner2026] §3-lifting-of-quantum-torsion/global-gluing
-/

namespace QOU.Torsion


attribute [instance] LocalDeformation.instRing LocalDeformation.instModule


attribute [instance] TwistedQuantizationMap.instGlobalRing


attribute [instance] GlobalGluing.instVac

/-- The global algebra inherits a ring structure from the local data.
    (`Ring _` is data, not a `Prop`, so this is a `def`.) -/
-- Ref: [yekutieli2010] §4
def global_algebra_is_ring {R : Type*} [CommRing R]
    (gg : GlobalGluing R) : Ring gg.tqm.GlobalAlgebra :=
  gg.tqm.instGlobalRing

end QOU.Torsion
