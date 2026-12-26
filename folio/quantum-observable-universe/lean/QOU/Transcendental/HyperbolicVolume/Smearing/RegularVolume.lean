import QOU.Transcendental.HyperbolicVolume.FourVertex
import QOU.Transcendental.HyperbolicVolume.MaxVolume
import QOU.Core.HyperbolicVolume.RegularVertices

/-!
# The volume of the regular ideal tetrahedron

The tetrahedron with ideal vertices `0, 1, -w, w - 1`, for `w² = w - 1`, has volume `v₃ = Cl₂(π/3)`.

Archimedean step: T3 vol_regV
-/

set_option autoImplicit false

noncomputable section

namespace QOU.HyperbolicVolume

open Complex QOU.FluidDynamics

/-- **The regular ideal tetrahedron on `0, 1, -w, w - 1` has volume `Cl₂(π/3)`.** -/
theorem vol_regV {w : ℂ} (hw : w ^ 2 = w - 1) : H3.vol (idealTet (some ∘ regV w)) =
    ENNReal.ofReal (ClausenFunctionMathlibFiller.Cl_2 (Real.pi / 3)) := by
  have hne : ∀ r : ℝ, w ≠ r := fun r h => im_ne_zero_of_sq_eq hw (by rw [h]; simp)
  have h1 : w ≠ 1 := by simpa using hne 1
  have h2 : w ≠ 2 := by simpa using hne 2
  have h3 : -w - (w - 1) ≠ 0 := fun h => hne (1 / 2) (by push_cast; linear_combination -h / 2)
  have e : (some ∘ regV w : Fin 4 → Option ℂ) = ![some 0, some 1, some (-w), some (w - 1)] := by
    funext i; fin_cases i <;> rfl
  rw [e, vol_idealTet zero_ne_one (fun h => h1 (by linear_combination -h))
    (fun h => h2 (by linear_combination -h)) (sub_ne_zero.1 h3)]
  have hc : (0 - -w) * (1 - (w - 1)) / ((0 - 1) * (-w - (w - 1))) = (starRingEnd ℂ) w := by
    rw [conj_of_sq_eq hw, div_eq_iff (mul_ne_zero (by norm_num) h3)]
    linear_combination hw
  have hω : ωReg ^ 2 = ωReg - 1 := by
    have hs : ((Real.sqrt 3 : ℝ) : ℂ) ^ 2 = 3 := by
      rw [← Complex.ofReal_pow, Real.sq_sqrt (by norm_num)]; norm_num
    rw [ω_eq]; push_cast
    linear_combination (1 / 4 : ℂ) * hs * I ^ 2 + (3 / 4 : ℂ) * I_sq
  have h4 : (w - ωReg) * (w - (1 - ωReg)) = 0 := by linear_combination hw - hω
  have h5 : |QOU.Archimedean.FiveTermProof.blochD w| =
      ClausenFunctionMathlibFiller.Cl_2 (Real.pi / 3) := by
    rcases mul_eq_zero.1 h4 with h | h
    · rw [sub_eq_zero.1 h, abs_of_pos blochD_ω_pos, blochD_ω_eq_Cl_2]
    · rw [sub_eq_zero.1 h, ← conj_of_sq_eq hω, QOU.Archimedean.FiveTermProof.blochD_conj, abs_neg,
        abs_of_pos blochD_ω_pos, blochD_ω_eq_Cl_2]
  rw [hc, QOU.Archimedean.FiveTermProof.blochD_conj, abs_neg, h5]

end QOU.HyperbolicVolume
