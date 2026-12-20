import QOU.Transcendental.BraidKnotOctonion.PLMapsTopology.IsLinearOnContinuousOn
import BraidKnotOctonion.PLStar
import Mathlib.Topology.LocallyFinite
import Mathlib.Analysis.Normed.Module.FiniteDimension

/-!
# `PLMapsTopology`, step 7 of 8: `continuousOn_coneFun`

Split from `QOU.Transcendental.BraidKnotOctonion.PLMapsTopology` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 continuousOn_coneFun
-/

set_option autoImplicit false
namespace QOU.MathlibExt.PL
open Set Geometry Finset Topology
variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F]
  [NormedSpace ℝ F]

/-- **The cone of a PL map is continuous on the cone.** -/
theorem continuousOn_coneFun [DecidableEq E] [FiniteDimensional ℝ E]
    {K : SimplicialComplex ℝ E} {p q : E} (hp : p ∉ K.space)
    (hray : RaysMeetOnce ℝ p K.space) {f : E → E} (hf : IsLinearOn K f) (hK : K.faces.Finite) :
    ContinuousOn (coneFun ℝ p q K.space f) (pointCone ℝ p K.space) := by
  rw [pointCone_eq ℝ, ← coneComplex_space (hp := hp) (hray := hray)]
  exact (isLinearOn_coneComplex (q := q) hp hray hf).continuousOn
    (coneComplex_faces_finite (hp := hp) (hray := hray) hK)

/-- **The cone of a simplicial-linear bijection is a homeomorphism of the cones.** -/
noncomputable def coneHomeomorph [DecidableEq E] [FiniteDimensional ℝ E]
    {K K' : SimplicialComplex ℝ E} {p q : E} (hp : p ∉ K.space) (hray : RaysMeetOnce ℝ p K.space)
    (hq : q ∉ K'.space) (hray' : RaysMeetOnce ℝ q K'.space) (hK : K.faces.Finite)
    (hK' : K'.faces.Finite) {f g : E → E} (hfl : IsLinearOn K f) (hgl : IsLinearOn K' g)
    (hf : MapsTo f K.space K'.space) (hg : MapsTo g K'.space K.space)
    (hinv : InvOn g f K.space K'.space) :
    pointCone ℝ p K.space ≃ₜ pointCone ℝ q K'.space where
  toFun := (coneFun_mapsTo hray hp hf).restrict _ _ _
  invFun := (coneFun_mapsTo hray' hq hg).restrict _ _ _
  left_inv x := Subtype.ext ((coneFun_invOn hray hp hray' hq hf hg hinv).1 x.2)
  right_inv y := Subtype.ext ((coneFun_invOn hray hp hray' hq hf hg hinv).2 y.2)
  continuous_toFun := (continuousOn_coneFun hp hray hfl hK).mapsToRestrict _
  continuous_invFun := (continuousOn_coneFun hq hray' hgl hK').mapsToRestrict _
end QOU.MathlibExt.PL
