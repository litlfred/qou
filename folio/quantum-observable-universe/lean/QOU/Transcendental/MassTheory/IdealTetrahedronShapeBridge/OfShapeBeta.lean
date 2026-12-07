import QOU.Transcendental.MassTheory.IdealTetrahedronShapeBridge.OfShapeAlpha

/-!
# `IdealTetrahedronShapeBridge`, step 2 of 5: `AngleTriple.ofShape_β`

Split from `QOU.Transcendental.MassTheory.IdealTetrahedronShapeBridge` so that each module carries one archimedean step
(issue #12834). The file's overview is in `IdealTetrahedronShapeBridge.lean`.

Archimedean step: T3 AngleTriple.ofShape_β
-/

namespace IdealTetrahedronConcavity
open _root_.BlochWignerLobachevsky
open _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller
open _root_.BlochWignerLobachevsky

@[simp] theorem AngleTriple.ofShape_β (z : ℂ) (hz : 0 < z.im) :
    (AngleTriple.ofShape z hz).β = tetAngle₂ z := rfl

end IdealTetrahedronConcavity
