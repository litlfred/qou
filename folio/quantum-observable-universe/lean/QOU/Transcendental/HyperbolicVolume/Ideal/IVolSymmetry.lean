import QOU.Transcendental.HyperbolicVolume.Ideal.SumIVolFaces
import QOU.Core.HyperbolicVolume.Det4Perm

set_option autoImplicit false

/-!
# Symmetries and size of the signed volume of ideal tetrahedra

Archimedean step: T3 `iVol_symmetry`
-/

open MeasureTheory Set Complex QOU.FluidDynamics
open IdealTetrahedronConcavity BlochWignerLobachevsky ClausenFunctionMathlibFiller
  QOU.Archimedean.FiveTermProof

namespace QOU.HyperbolicVolume

/-- **The signed volume of ideal tetrahedra** vanishes when two vertices coincide, is invariant under
`SL₂(ℂ)`, changes by the sign of a permutation of the vertices, and is at most `v₃` in absolute
value. -/
theorem iVol_symmetry (v : Fin 4 → Option ℂ) :
    (¬ Function.Injective v → iVol v = 0) ∧ (∀ g : SL2, iVol (smulB g ∘ v) = iVol v) ∧
    (∀ π : Equiv.Perm (Fin 4), iVol (v ∘ π) = ((Equiv.Perm.sign π : ℤ) : ℝ) * iVol v) ∧
    |iVol v| ≤ blochD ωReg := by
  refine ⟨fun h => ?_, fun g => ?_, fun π => ?_, ?_⟩
  · rw [iVol, vol_idealTet_eq_zero_of_not_injective h]; simp
  · have hvol : H3.vol (idealTet (smulB g ∘ v)) = H3.vol (idealTet v) := by
      have : (Sum.inr ∘ (smulB g ∘ v) : Fin 4 → H3 ⊕ Option ℂ) = smulV g ∘ (Sum.inr ∘ v) := rfl
      rw [← geodSimplex_inr, this, ← image_smulH_geodSimplex, vol_image_smulH, geodSimplex_inr]
    choose r hr hlift using fun i => liftB_smulB g (v i)
    have hdet : det4 (liftB ∘ (smulB g ∘ v)) = (∏ i, r i) * det4 (liftB ∘ v) := by
      have : liftB ∘ (smulB g ∘ v) = fun i => r i • hermAct (ent g) (liftB (v i)) := funext hlift
      rw [this, det4_smul, det4_hermAct_SL g (fun i => liftB (v i))]; rfl
    rw [iVol, iVol, hvol, hdet, sign_mul, sign_pos (Finset.prod_pos fun i _ => hr i), one_mul]
  · have h : det4 (liftB ∘ (v ∘ π)) = ((Equiv.Perm.sign π : ℤ) : ℝ) * det4 (liftB ∘ v) :=
      det4_perm (liftB ∘ v) π
    rw [iVol, iVol, idealTet_perm, h]
    rcases Int.units_eq_one_or (Equiv.Perm.sign π) with hs | hs <;> rw [hs] <;>
      simp [Left.sign_neg]
  · rw [iVol, abs_mul]
    have h1 : |((SignType.sign (det4 (liftB ∘ v)) : SignType) : ℝ)| ≤ 1 := by
      rcases SignType.sign (det4 (liftB ∘ v)) with _ | _ | _ <;> simp
    have h2 : (H3.vol (idealTet v)).toReal ≤ blochD ωReg :=
      ENNReal.toReal_le_of_le_ofReal blochD_ω_pos.le (vol_idealTet_le _)
    rw [abs_of_nonneg ENNReal.toReal_nonneg]
    exact (mul_le_mul_of_nonneg_right h1 ENNReal.toReal_nonneg).trans (by rw [one_mul]; exact h2)

end QOU.HyperbolicVolume
