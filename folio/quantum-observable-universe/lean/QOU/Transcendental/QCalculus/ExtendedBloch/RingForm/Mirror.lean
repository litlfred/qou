import QOU.Transcendental.QCalculus.ExtendedBloch.RingForm.FlatConj
import QOU.Transcendental.HyperbolicVolume.Neumann.Cycle.ImRog

/-!
# The mirror image in the extended Bloch group

The mirror image of a hyperbolic manifold has the conjugate shapes and the opposite orientation, so its
class is `mirrorOf conjHom p = −conj p`. **The mirror keeps the imaginary part of the Rogers dilogarithm,
which is the volume, and changes the sign of the real part modulo `π²`, which is the Chern–Simons part.**
The sign rule is `mirrorOf_parts`, over every ring with logarithms. The analytic input is that the
dilogarithm commutes with conjugation.

Archimedean step: T3 rogers_mirror

-- Ref: [neumann2004] Neumann, Extended Bloch group and the Cheeger-Chern-Simons class, Geom. Topol. 8 (2004) 413-474, §2.
-- Ref: [meyerhoff1986] Meyerhoff, Density of the Chern–Simons invariant for hyperbolic 3-manifolds, §3.
-/

set_option autoImplicit false

namespace ExtendedBloch

open Complex QOU.Core.ExtendedBlochRing
open QOU.HyperbolicVolume.Neumann (imCls)

/-- **The mirror image has the same volume and the opposite Chern–Simons part.** -/
theorem rogers_mirror (p : ExtPre complexLog) :
    imCls (ringRogers (mirrorOf conjHom p)) = imCls (ringRogers p) ∧
      rePart (ringRogers (mirrorOf conjHom p)) = -rePart (ringRogers p) := by
  have h : ringRogers.comp (map conjHom) = conjCls.comp ringRogers :=
    ExtPre.hom_ext fun t => by
      rw [AddMonoidHom.comp_apply, AddMonoidHom.comp_apply, map_of]
      exact (ExtPre.lift_of _ _ _).trans
        ((flatRogers_conj t).trans (congrArg conjCls (ExtPre.lift_of _ _ _).symm))
  refine mirrorOf_parts ringRogers conjCls (DFunLike.congr_fun h) imCls rePart (fun w => ?_) (fun w => ?_) p <;>
    obtain ⟨w, rfl⟩ := QuotientAddGroup.mk_surjective w <;> rfl

end ExtendedBloch
