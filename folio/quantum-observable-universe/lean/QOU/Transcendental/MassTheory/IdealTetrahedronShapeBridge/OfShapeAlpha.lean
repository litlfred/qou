import Mathlib.Tactic
import QOU.Transcendental.MathlibExt.BlochWignerLobachevsky
import QOU.Transcendental.MathlibExt.IdealTetrahedronConcavity.DetEqOneAtOctahedron

/-!
# `IdealTetrahedronShapeBridge`, step 1 of 5: `AngleTriple.ofShape_α`

Split from `QOU.Transcendental.MassTheory.IdealTetrahedronShapeBridge` so that each module carries one archimedean step
(issue #12834). The file's overview is in `IdealTetrahedronShapeBridge.lean`.

Archimedean step: T3 AngleTriple.ofShape_α
-/

namespace IdealTetrahedronConcavity
open _root_.BlochWignerLobachevsky

open _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller
open _root_.BlochWignerLobachevsky

/-- **The shape parameter of an ideal tetrahedron is an `AngleTriple`.**

For `Im z > 0`, the dihedral angles `(arg z, arg(1/(1−z)), arg(1−1/z))` are
positive and sum to `π` — exactly the `AngleTriple` data.  Every hypothesis is
discharged by a theorem that already existed; what was missing was the
observation that the two files describe the same object. -/
noncomputable def AngleTriple.ofShape (z : ℂ) (hz : 0 < z.im) : AngleTriple where
  α := tetAngle₁ z
  β := tetAngle₂ z
  γ := tetAngle₃ z
  hα := (arg_mem_Ioo_of_im_pos z hz).1
  hβ := (arg_mem_Ioo_of_im_pos _ (tet_im_pos z hz).1).1
  hγ := (arg_mem_Ioo_of_im_pos _ (tet_im_pos z hz).2).1
  sum := tetAngles_sum_eq_pi z hz

@[simp] theorem AngleTriple.ofShape_α (z : ℂ) (hz : 0 < z.im) :
    (AngleTriple.ofShape z hz).α = tetAngle₁ z := rfl

end IdealTetrahedronConcavity
