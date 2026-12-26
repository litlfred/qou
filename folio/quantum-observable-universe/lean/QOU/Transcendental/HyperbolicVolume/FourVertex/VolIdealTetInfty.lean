import QOU.Transcendental.HyperbolicVolume.FourVertex.BlochDNegOfImNeg
import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Volume

set_option autoImplicit false

/-!
# Ideal tetrahedra with four finite vertices: `vol_idealTet_infty`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.FourVertex`.

Archimedean step: T3 `vol_idealTet_infty`
-/

open MeasureTheory Set Complex QOU.FluidDynamics QOU.Archimedean.FiveTermProof
open scoped Real

namespace QOU.HyperbolicVolume

/-- **Every ideal tetrahedron with a vertex at `∞`**: its volume is `|D(z)|`, with
`z = (u₃ − u₁)/(u₂ − u₁)`; the sign of `D(z)` is the orientation of `u₁, u₂, u₃`. -/
theorem vol_idealTet_infty {u1 u2 u3 : ℂ} (h12 : u1 ≠ u2) :
    H3.vol (idealTet ![none, some u1, some u2, some u3])
      = ENNReal.ofReal |blochD ((u3 - u1) / (u2 - u1))| := by
  have hn : 0 < Complex.normSq (u2 - u1) := Complex.normSq_pos.2 (sub_ne_zero.2 h12.symm)
  rcases lt_trichotomy (cross (u2 - u1) (u3 - u1)) 0 with hκ | hκ | hκ
  · have hσ : (![none, some u1, some u3, some u2] : Fin 4 → Option ℂ) ∘ Equiv.swap 2 3
        = ![none, some u1, some u2, some u3] := by
      funext i; fin_cases i <;> rfl
    have hκ' : 0 < cross (u3 - u1) (u2 - u1) := by
      rw [cross_eq] at hκ ⊢; linarith
    have him : ((u3 - u1) / (u2 - u1)).im < 0 := by
      rw [im_div_eq_cross]; exact div_neg_of_neg_of_pos hκ hn
    rw [← hσ, idealTet_perm, vol_idealTet_infty_pos hκ',
      show (u2 - u1) / (u3 - u1) = ((u3 - u1) / (u2 - u1))⁻¹ by rw [inv_div], blochD_inv,
      abs_of_neg (blochD_neg_of_im_neg him)]
  · have hre : (u3 - u1) / (u2 - u1) = (((u3 - u1) / (u2 - u1)).re : ℂ) := by
      apply Complex.ext
      · simp
      · rw [im_div_eq_cross, hκ, zero_div]; simp
    rw [vol_idealTet_infty_flat h12 hκ, hre, blochD_ofReal, abs_zero, ENNReal.ofReal_zero]
  · have him : 0 < ((u3 - u1) / (u2 - u1)).im := by
      rw [im_div_eq_cross]; exact div_pos hκ hn
    rw [vol_idealTet_infty_pos hκ, abs_of_pos (blochD_pos' him)]

end QOU.HyperbolicVolume
