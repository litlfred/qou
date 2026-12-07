import QOU.Transcendental.MassTheory.IdealTetrahedronShapeBridge.OfShapeBeta

/-!
# `IdealTetrahedronShapeBridge`, step 3 of 5: `AngleTriple.ofShape_γ`

Split from `QOU.Transcendental.MassTheory.IdealTetrahedronShapeBridge` so that each module carries one archimedean step
(issue #12834). The file's overview is in `IdealTetrahedronShapeBridge.lean`.

Archimedean step: T3 AngleTriple.ofShape_γ
-/

namespace IdealTetrahedronConcavity
open _root_.BlochWignerLobachevsky
open _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller
open _root_.BlochWignerLobachevsky

@[simp] theorem AngleTriple.ofShape_γ (z : ℂ) (hz : 0 < z.im) :
    (AngleTriple.ofShape z hz).γ = tetAngle₃ z := rfl

end IdealTetrahedronConcavity
