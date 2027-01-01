import QOU.Transcendental.MassTheory.BlochWignerSymmetry.BlochWignerLobConj
import QOU.Transcendental.MassTheory.BlochWignerFiveTermInstance
import QOU.Transcendental.MassTheory.BlochRigidity.Instance.BlochDOfImNeZero
import QOU.Transcendental.MassTheory.VolumeTriple.VolFiveTwoBlochEqVol
import QOU.Transcendental.MassTheory.FiveTwoVolume.PhaseDefs

/-!
# The critical value of the phase is the hyperbolic volume

Archimedean step: T3 two_pi_re_phase
-/

set_option autoImplicit false

namespace QOU.Mass.FiveTwoVolume

open Complex QOU.MathlibExt QOU.Archimedean.FiveTermProof BlochWignerLobachevsky ComplexConjugate

/-- **The critical value**: `2π Re Ψ(τ₀) = Vol(S³ ∖ 5₂)`. With `X = e^{2πiτ₀}`, the critical equation turns `Re Ψ(τ₀)` into `-(3/2π) D(X)`, and
`1/(1 - X̄)` is the shape of the tetrahedra. -/
theorem two_pi_re_phase {t η : ℝ} (h1 : 1 / 2 < t) (h2 : t < 1) (hη : 0 < η) (hX : (cexp (2 * Real.pi * I * (t + η * I))).im < 0)
    (hc : (1 - cexp (2 * Real.pi * I * (t + η * I))) ^ 3 = -cexp (2 * Real.pi * I * (t + η * I)))
    (hs : Real.pi * I * (1 - 2 * (t + η * I)) + 3 * log (1 - cexp (2 * Real.pi * I * (t + η * I))) = 0) :
    2 * Real.pi * (phase (t + η * I)).re = QOU.Knot.FiveTwoVolume.VOL_5_2 := by
  have hπ := Real.pi_pos
  have nX : Real.log ‖cexp (2 * Real.pi * I * (t + η * I))‖ = -(2 * Real.pi * η) := by
    rw [norm_exp, Real.log_exp, show 2 * Real.pi * I * (t + η * I) = ((2 * Real.pi : ℝ) : ℂ) * (I * (t + η * I)) by push_cast; ring, re_ofReal_mul]
    simp
  have hn1 : ‖cexp (2 * Real.pi * I * (t + η * I))‖ < 1 := by
    rw [← Real.log_neg_iff (norm_pos_iff.2 (exp_ne_zero _)), nX]; have := mul_pos hπ hη; linarith
  have hph : phase (t + η * I) = Real.pi * I * (t + η * I) - Real.pi * I * (t + η * I) ^ 2 -
    3 / (2 * Real.pi * I) * cLiTwo (cexp (2 * Real.pi * I * (t + η * I))) := rfl
  obtain ⟨X, hXe⟩ : ∃ X, X = cexp (2 * Real.pi * I * (t + η * I)) := ⟨_, rfl⟩
  rw [← hXe] at hX hc hs nX hn1 hph
  have ar : arg (1 - X) = -(Real.pi * (1 - 2 * t) / 3) := by
    have : log (1 - X) = ((-(Real.pi / 3) : ℝ) : ℂ) * (I * (1 - 2 * (t + η * I))) := by push_cast; linear_combination hs / 3
    rw [← log_im, this, im_ofReal_mul, I_mul_im]; simp; ring
  have X1 : 1 - X ≠ 0 := fun e => by have := congrArg Complex.im e; simp at this; linarith
  have y0 : 0 < (conj X).im := by simpa using hX
  have Y1 : 1 - conj X ≠ 0 := by rw [← map_one conj, ← map_sub]; exact (map_ne_zero _).2 X1
  have w0 : 0 < ((1 - conj X)⁻¹).im := by
    rw [inv_im]; exact div_pos (by simp; exact hX) (normSq_pos.2 Y1)
  have rt : QOU.Core.FiveTwoSaddleCubic.fiveTwoShapeCubic (1 - conj X)⁻¹ = 0 := by
    have cc : (1 - conj X) ^ 3 = -conj X := by simpa using congrArg conj hc
    rw [QOU.Core.FiveTwoSaddleCubic.fiveTwoShapeCubic]; field_simp; linear_combination cc
  have V := QOU.Transcendental.VolumeTriple.volFiveTwoBloch_eq_vol.symm.trans (QOU.Transcendental.VolumeTriple.volFiveTwoBloch_eq rt w0)
  have cyc := QOU.Archimedean.BlochWigner_lob_mobius_cycle (1 - conj X)⁻¹ (inv_ne_zero Y1) (fun e => by rw [e] at w0; simp at w0)
  rw [one_div, inv_inv, sub_sub_cancel] at cyc
  have hbar := QOU.Archimedean.BlochWigner_lob_conj y0.ne'
  rw [conj_conj] at hbar
  have hD : BlochWigner_lob (conj X) = -DNZ X := by
    have a1 : DNZ (conj X) = BlochWigner_lob (conj X) := by rw [← blochD_eq_lob y0, blochD_of_im_ne_zero y0.ne']
    have h3 : (1 - conj X) = conj (1 - X) := by simp
    have ap : arg (1 - X) ≠ Real.pi := by rw [ar]; nlinarith
    rw [← a1, DNZ, DNZ, h3, arg_conj, if_neg ap, RCLike.norm_conj, cLiTwoExt_eq_cLiTwo hn1, cLiTwoExt_eq_cLiTwo (by rwa [RCLike.norm_conj])]
    have : cLiTwo (conj X) = conj (cLiTwo X) := by
      simp only [cLiTwo, conj_tsum, map_div₀, map_pow, map_add, map_natCast, map_one]
    rw [this, conj_im]; ring
  rw [V, ← cyc, hD, DNZ, cLiTwoExt_eq_cLiTwo hn1, nX, ar, hph]
  have e : Real.pi * I * (t + η * I) - Real.pi * I * (t + η * I) ^ 2 - 3 / (2 * Real.pi * I) * cLiTwo X =
      ((Real.pi : ℝ) : ℂ) * (I * ((t + η * I) - (t + η * I) ^ 2)) + ((3 / (2 * Real.pi) : ℝ) : ℂ) * (I * cLiTwo X) := by
    have : (Real.pi : ℂ) ≠ 0 := ofReal_ne_zero.2 hπ.ne'
    have hI : I⁻¹ = -I := inv_I
    push_cast
    rw [show (3 : ℂ) / (2 * Real.pi * I) = 3 / (2 * Real.pi) * I⁻¹ by field_simp, hI]; ring
  have e2 : ((t + η * I : ℂ) - (t + η * I) ^ 2).im = η - 2 * t * η := by simp [sq]; ring
  rw [e, add_re, re_ofReal_mul, re_ofReal_mul, I_mul_re, I_mul_re, e2]
  field_simp; ring

end QOU.Mass.FiveTwoVolume
