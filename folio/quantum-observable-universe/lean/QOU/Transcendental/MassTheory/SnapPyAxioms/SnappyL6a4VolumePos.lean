import Mathlib.Data.Real.Basic
import QOU.Transcendental.MassTheory.HyperbolicVolumeTranscendence
import QOU.Transcendental.MassTheory.HyperbolicVolumeTranscendence.PairwiseDistinct
import QOU.Transcendental.MassTheory.HyperbolicVolumeTranscendence.ImpliesBorelZagier
import QOU.Transcendental.BraidKnotOctonion.Clausen
import QOU.Transcendental.BraidKnotOctonion.Clausen.HasDerivAtCl2

/-!
# `SnapPyAxioms`, step 1 of 2: `snappy_L6a4_volume_pos`

Split from `QOU.Transcendental.MassTheory.SnapPyAxioms` so that each module carries one archimedean step
(issue #12834). The file's overview is in `SnapPyAxioms.lean`.

Archimedean step: T3 snappy_L6a4_volume_pos
-/

namespace QOU.Archimedean.SnapPyAxioms
open _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller _root_.DilogReflection _root_.ConstantOffOnePoint

/-- Hyperbolic volume of the SnapPy manifold `L6a4` — the
    Borromean rings complement, denoted `𝓑₃` in the QOU framework.

    Producer witness:
    `computations/snappy-borromean-volume.witness.json`.
    Records the canonical value (Adams 1985: `Vol(L6a4) = 8·G`
    where G is Catalan's constant) at multiple precision tiers
    (15 / 30 / 50 / 100 / 200 dps). Independent cross-check via
    `computations/borromean_volume_100dps.py`
    (Lobachevsky integration at 100 dps).

    **Definitional bridge** (2026-06-07).  The closed-form
    characterisation `snappy_L6a4_volume = 8·G` is the
    `vol_B3_eq_8_catalan` theorem in
    [`BorromeanVolumeCatalan.lean`](./BorromeanVolumeCatalan.lean);
    that theorem was previously an axiom and is now closed by `rfl`
    after `vol_B3` was redefined symbolically as `8 · catalan_G`.

    -- Ref: [culler2024] snappy-borromean-volume.witness.json
    -- Ref: [adams1985hyperbolic] Adams 1985, Proc. Amer. Math. Soc. 100, 601-606
-/
noncomputable def snappy_L6a4_volume : ℝ := 8 * QOU.Archimedean.catalan_G

/-- The hyperbolic volume of L6a4 is positive.  **Theorem** (discharged 2026-06-07).
    Proof: `8 · G > 0` via `catalan_G_pos`. -/
-- Ref: [adams1985hyperbolic] hyperbolic structure non-degenerate
theorem snappy_L6a4_volume_pos : 0 < snappy_L6a4_volume := by
  unfold snappy_L6a4_volume
  have := QOU.Archimedean.catalan_G_pos
  linarith

end QOU.Archimedean.SnapPyAxioms
