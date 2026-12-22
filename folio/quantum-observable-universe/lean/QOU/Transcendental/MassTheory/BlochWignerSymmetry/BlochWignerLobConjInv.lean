import QOU.Transcendental.MassTheory.BlochWignerSymmetry.BlochWignerLobConj
import QOU.Transcendental.MathlibExt.BlochWignerLobachevsky
import QOU.Core.IdealTetrahedronShapeCycle

/-!
# `BlochWignerSymmetry`, step 4 of 4: `BlochWigner_lob_conj_inv`

Split from `QOU.Transcendental.MassTheory.BlochWignerSymmetry` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 BlochWigner_lob_conj_inv
-/


namespace QOU.Archimedean

open _root_.ClausenFunctionMathlibFiller
open _root_.BlochWignerLobachevsky
open Complex


/-- **`D(conj (1/z)) = D(z)`** — the two orientation reversals compose back to
the identity on `D`.

This is the step that connects Ohtsuki's shape `y₀` (a root of `y³ − 3y² + 2y −
1` in the *upper* half plane) to the corpus's triangulation shape `y₊` (a root
of the reciprocal cubic `y³ − 2y² + 3y − 1`, also upper): the reciprocal drops
into the lower half plane, and conjugation lifts it back. Measured,
`y₊ = 0.7849201454990266… + 1.3071412786820454…i = conj (1/y₀)`, and both give
`D = 0.9427073627769277…`. -/
theorem BlochWigner_lob_conj_inv {z : ℂ} (hz : z.im ≠ 0) :
    BlochWigner_lob ((starRingEnd ℂ) (1 / z)) = BlochWigner_lob z := by
  rw [BlochWigner_lob_conj (one_div_im_ne_zero hz), BlochWigner_lob_inv hz, neg_neg]


end QOU.Archimedean
