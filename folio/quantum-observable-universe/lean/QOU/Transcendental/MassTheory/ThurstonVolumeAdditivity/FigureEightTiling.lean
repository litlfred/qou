import QOU.Transcendental.MassTheory.ThurstonVolumeAdditivity.OfGluing
import QOU.Transcendental.MassTheory.ThurstonVolumeAdditivity.RegularShape
import QOU.Transcendental.MassTheory.KnotComplementPoincare.FigureEightVolume

/-!
# The figure-eight group is tiled by two regular ideal tetrahedra

Content sibling of `prop:thurston-volume-additivity`, step 5 of its proof. Riley's group of
the figure-eight knot has an ideal tiling by two tetrahedra of shape `e^{iπ/3}`, so its
volume is `2 D(e^{iπ/3})`.

Archimedean step: T3 `quotientVolume_figureEight_eq_two_D`
Ref: [riley1972]; [thurston1978] Ch. 4
-/

namespace QOU.Archimedean.ThurstonVolumeAdditivity

open QOU.Core.RileyParabolicRepresentation QOU.Core.RileyIdealTriangulations
open QOU.Core.RileyPoincareWords
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Archimedean.KnotComplementVolume
open QOU.Archimedean.KnotComplementPoincare
open _root_.BlochWignerLobachevsky

attribute [local instance] mobiusAction

/-- The regular shape lies in the upper half plane. -/
lemma regularShape_im_pos : 0 < regularShape.im := by
  rw [regularShape, Complex.exp_ofReal_mul_I_im]
  exact Real.sin_pos_of_pos_of_lt_pi (by positivity) (by linarith [Real.pi_pos])

/-- **The ideal tiling of Riley's figure-eight group by two regular ideal tetrahedra.** -/
noncomputable def figureEightTiling : IdealTiling rileyGroup₄₁ (Fin 2) :=
  IdealTiling.ofGluing D41 D41_conditions (pairGroup₄₁ omega_sq_add) (fun _ => regularShape)
    (fun _ => regularShape_im_pos) (fun _ => congrFun shapeAngles_regularShape 0)
    (fun _ => congrFun shapeAngles_regularShape 1) (fun _ => congrFun shapeAngles_regularShape 2)

/-- **`Vol(ℍ³/Γ(4₁)) = 2 D(e^{iπ/3})`**, by additivity over the two tetrahedra. -/
theorem quotientVolume_figureEight_eq_two_D :
    quotientVolume rileyGroup₄₁ = ENNReal.ofReal (2 * BlochWigner_lob regularShape) := by
  rw [quotientVolume_eq_sum_D _ figureEightTiling]
  simp [figureEightTiling, IdealTiling.ofGluing]

end QOU.Archimedean.ThurstonVolumeAdditivity
