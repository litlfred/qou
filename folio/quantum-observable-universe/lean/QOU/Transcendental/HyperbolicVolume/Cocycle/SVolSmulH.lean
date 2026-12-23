import QOU.Transcendental.HyperbolicVolume.Cocycle.AbsVolCochainLe
import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Volume

set_option autoImplicit false

/-!
# The straight volume cocycle: `sVol_smulH`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Cocycle`.

Archimedean step: T3 `sVol_smulH`
-/

open MeasureTheory Set Complex QOU.FluidDynamics
open scoped NNReal
open QOU.Archimedean.FiveTermProof IdealTetrahedronConcavity BlochWignerLobachevsky
  ClausenFunctionMathlibFiller

namespace QOU.HyperbolicVolume

/-! ### Invariance -/

theorem sVol_smulH (g : SL2) (v : Fin 4 → H3) : sVol (smulH g ∘ v) = sVol v := by
  have hvol : H3.vol (geodSimplex (Sum.inl ∘ (smulH g ∘ v))) = H3.vol (geodSimplex (Sum.inl ∘ v)) := by
    have : Sum.inl ∘ (smulH g ∘ v) = smulV g ∘ (Sum.inl ∘ v) := rfl
    rw [this, ← image_smulH_geodSimplex, vol_image_smulH]
  choose r hr hlift using fun i => liftH_smulH g (v i)
  have hdet : det4 (liftH ∘ (smulH g ∘ v))
      = (∏ i, r i) * (LinearMap.det (lorL (ent g)) * det4 (liftH ∘ v)) := by
    have : liftH ∘ (smulH g ∘ v) = fun i => r i • hermAct (ent g) (liftH (v i)) := funext hlift
    rw [this, det4_smul, det4_hermAct]; rfl
  have hpos : 0 < (∏ i, r i) * LinearMap.det (lorL (ent g)) :=
    mul_pos (Finset.prod_pos fun i _ => hr i) (det_lorL_pos g)
  rw [sVol, sVol, hvol, hdet, ← mul_assoc, sign_mul, sign_pos hpos, one_mul]

end QOU.HyperbolicVolume
