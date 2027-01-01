import QOU.Transcendental.QCalculus.ExtendedBloch.RingForm.Turn
import QOU.Transcendental.HyperbolicVolume.Neumann.Cycle.ImRog
import QOU.Transcendental.MassTheory.NahmRegulator.RegulatorMkGen
import QOU.MassTheory.PreBlochRingHom

/-!
# The imaginary part of the Rogers dilogarithm is the volume

On the extended Bloch group of `(ℂ, ℂ, exp)` the imaginary part of the Rogers dilogarithm is the
Bloch–Wigner regulator of the plain class (`imCls_ringRogers`). On the whole extended pre-Bloch group there
is one more term, half of the pairing `Re e · Im f − Im e · Re f`. This pairing is alternating, so it is
zero on the kernel of the extended Dehn invariant.

Archimedean step: T1 imCls_ringRogers_add

-- Ref: [neumann2004] Neumann, Extended Bloch group and the Cheeger-Chern-Simons class, Geom. Topol. 8 (2004) 413-474, §2.
-/

set_option autoImplicit false

namespace ExtendedBloch

open Complex QOU.Core.ExtendedBlochRing QOU.Archimedean.PreBlochRingHom
open QOU.HyperbolicVolume.Neumann (imCls reIm im_rog)
open QOU.Core.AlternatingSquare (antisymm_of_alternating)
open QOU.Archimedean.NahmRegulator (regulator regulator_mk_gen)

/-- The pairing `Re u · Im v − Im u · Re v` is alternating. -/
theorem reIm_self (u : ℂ) : reIm u u = 0 := by
  change u.re * u.im - u.im * u.re = 0
  ring

/-- The imaginary part on the extended pre-Bloch group. -/
theorem imCls_ringRogers_add (p : ExtPre complexLog) :
    imCls (ringRogers p) + 1 / 2 * dehn reIm (antisymm_of_alternating reIm_self) p =
      regulator (forget p) := by
  let half : ℝ →+ ℝ := AddMonoidHom.mulLeft (1 / 2)
  have h : imCls.comp ringRogers + half.comp (dehn reIm (antisymm_of_alternating reIm_self)) =
      regulator.comp forget := ExtPre.hom_ext fun t => by
    have hl := isLift_flat t
    have h1 : ringRogers (ExtPre.of t) = rog (t.z, t.e, -t.f) := ExtPre.lift_of _ _ _
    change imCls (ringRogers (ExtPre.of t)) + 1 / 2 * dehn reIm _ (ExtPre.of t) =
      regulator (forget (ExtPre.of t))
    rw [h1, im_rog hl, dehn_of, forget_of, QOU.Archimedean.TriangulationBlochClass.cls,
      regulator_mk_gen hl.1 hl.2.1, map_neg]
    ring
  exact DFunLike.congr_fun h p

/-- **The imaginary part of the Rogers dilogarithm of a class in the extended Bloch group is the
Bloch–Wigner regulator of the plain class.** -/
theorem imCls_ringRogers {p : ExtPre complexLog} (hp : p ∈ ExtBloch complexLog) :
    imCls (ringRogers p) = regulator (forget p) := by
  rw [← imCls_ringRogers_add, dehn_eq_zero reIm reIm_self hp, mul_zero, add_zero]

end ExtendedBloch
