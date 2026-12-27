import QOU.Transcendental.MathlibExt.KhesinClosed.FiniteCrossings
import Mathlib.MeasureTheory.Function.Jacobian

/-!
# Almost every chord from a point crosses a disc transversally: `splitR3_single`

One step towards `critical`; see `GeneralChords.lean`.

Archimedean step: T2 splitR3_single
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

/-- `ℝ³` as `ℂ × ℝ`. -/
noncomputable def splitR3 : R3 ≃L[ℝ] ℂ × ℝ :=
  LinearEquiv.toContinuousLinearEquiv
    { toFun := fun v => (⟨v 0, v 1⟩, v 2)
      invFun := fun p => ![p.1.re, p.1.im, p.2]
      map_add' := fun u v => rfl
      map_smul' := fun c v => Prod.ext (Complex.ext (by simp) (by simp)) rfl
      left_inv := fun v => by funext i; fin_cases i <;> rfl
      right_inv := fun p => rfl }

lemma splitR3_single :
    splitR3 (Pi.single 0 1) = ((1 : ℂ), (0 : ℝ)) ∧ splitR3 (Pi.single 1 1) = (Complex.I, 0) ∧
      splitR3 (Pi.single 2 1) = (0, 1) := by
  refine ⟨?_, ?_, ?_⟩ <;>
  · change ((⟨_, _⟩ : ℂ), _) = _
    refine Prod.ext (Complex.ext ?_ ?_) ?_ <;> simp

end MathlibExt.KhesinClosed
