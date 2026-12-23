import QOU.Transcendental.HyperbolicVolume.Invariance

set_option autoImplicit false

open MeasureTheory Set Complex QOU.FluidDynamics
open scoped ComplexConjugate

namespace QOU.HyperbolicVolume

/-! ### The generators of `SL₂(ℂ)` -/

theorem ofReal_norm_sq' (z : ℂ) : ((‖z‖ : ℂ)) ^ 2 = z * conj z := by
  rw [← ofReal_pow, ofReal_norm_sq]

theorem smulH_eq_of {g : SL2} {p q : H3} {r : ℝ}
    (h : hermAct (ent g) (liftH p) = r • liftH q) : smulH g p = q := by
  obtain ⟨r1, -, h1⟩ := liftH_smulH g p
  rw [h, smul_smul] at h1
  exact eq_of_liftH_ray h1 (one_smul ℝ _).symm

theorem smulH_Tm (b : ℂ) (p : H3) : smulH (Tm b) p = transH b p := by
  refine smulH_eq_of (r := 1) (hermAct_eq_smul ?_ ?_ ?_) <;>
    simp only [A00, A01, A11, Tm, liftH, transH, ent_mkSL, e00_ofE, e01_ofE, e10_ofE, e11_ofE, ofReal_add, ofReal_pow, ofReal_one,
      ofReal_norm_sq', map_one, map_zero, map_add, ofReal_ofNat] <;> ring

theorem smulH_Dm (l : ℂ) (hl : l ≠ 0) (p : H3) :
    smulH (Dm l hl) p = linH (mulE (l ^ 2) (pow_ne_zero 2 hl)) (pow_pos (norm_pos_iff.2 hl) 2) p := by
  have hc : conj l ≠ 0 := (map_ne_zero _).2 hl
  refine smulH_eq_of (r := (‖l‖ ^ 2)⁻¹) (hermAct_eq_smul ?_ ?_ ?_) <;>
    simp only [A00, A01, A11, Dm, liftH, linH, mulE, ent_mkSL, e00_ofE, e01_ofE, e10_ofE, e11_ofE, ofReal_add, ofReal_pow, ofReal_one,
      ofReal_mul, ofReal_inv, ofReal_norm_sq', map_one, map_zero, map_add, map_inv₀, map_pow,
      map_mul, LinearEquiv.restrictScalars_apply, LinearEquiv.smulOfNeZero_apply, smul_eq_mul,
      ofReal_ofNat] <;> field_simp <;> ring

theorem smulH_Jm (p : H3) : smulH Jm p = linH negConj one_pos (invH p) := by
  have hρ : 0 < ‖p.z‖ ^ 2 + p.t ^ 2 := by nlinarith [p.pos, sq_nonneg ‖p.z‖]
  have hρc : ((‖p.z‖ : ℂ) ^ 2 + (p.t : ℂ) ^ 2) ≠ 0 := by exact_mod_cast hρ.ne'
  refine smulH_eq_of (r := ‖p.z‖ ^ 2 + p.t ^ 2) (hermAct_eq_smul ?_ ?_ ?_)
  all_goals
    simp only [A00, A01, A11, Jm, liftH, linH, invH, negConj, ent_mkSL, e00_ofE, e01_ofE, e10_ofE, e11_ofE, ofReal_add, ofReal_pow,
      ofReal_one, ofReal_mul, ofReal_inv, map_one, map_zero, map_add, map_neg,
      LinearEquiv.trans_apply, AlgEquiv.toLinearEquiv_apply, Complex.conjAe_coe,
      LinearEquiv.neg_apply, Complex.real_smul, one_mul, ofReal_ofNat]
  · have hcast : ((‖p.z‖ : ℂ) ^ 2 + (p.t : ℂ) ^ 2) = ((‖p.z‖ ^ 2 + p.t ^ 2 : ℝ) : ℂ) := by
      push_cast; ring
    rw [norm_neg, Complex.norm_conj, norm_mul, norm_inv, hcast, Complex.norm_real,
      Real.norm_eq_abs, abs_of_pos hρ]
    have hρ' : (((‖p.z‖ ^ 2 + p.t ^ 2 : ℝ)) : ℂ) ≠ 0 := by exact_mod_cast hρ.ne'
    push_cast at hρ' ⊢
    field_simp
    ring
  · simp only [map_mul, map_inv₀, conj_ofReal, map_add, map_pow]
    field_simp; ring
  · ring

/-! ### Every `g ∈ SL₂(ℂ)` preserves volume -/

/-- A map of `H³` preserving the volume of every set. -/
def VolPres (f : H3 → H3) : Prop := ∀ S : Set H3, H3.vol (f '' S) = H3.vol S

theorem VolPres.comp {f h : H3 → H3} (hf : VolPres f) (hh : VolPres h) : VolPres (f ∘ h) :=
  fun S => by rw [image_comp, hf, hh]

theorem volPres_smulH_mul {g h : SL2} (hg : VolPres (smulH g)) (hh : VolPres (smulH h)) :
    VolPres (smulH (g * h)) := by
  have : smulH (g * h) = smulH g ∘ smulH h := funext (smulH_mul g h)
  rw [this]; exact hg.comp hh

theorem volPres_Tm (b : ℂ) : VolPres (smulH (Tm b)) := by
  have : smulH (Tm b) = transH b := funext (smulH_Tm b)
  rw [this]
  exact vol_image_of_inverse (transH_transH b) (transH_transH' b) (measurable_transH b)
    (measurable_transH _) (fun S hS => vol_image_transH b hS)

theorem volPres_Dm (l : ℂ) (hl : l ≠ 0) : VolPres (smulH (Dm l hl)) := by
  have : smulH (Dm l hl) = linH (mulE (l ^ 2) (pow_ne_zero 2 hl)) (pow_pos (norm_pos_iff.2 hl) 2) :=
    funext (smulH_Dm l hl)
  rw [this]
  refine vol_image_linH _ _ ?_
  rw [det_mulE, abs_of_nonneg (Complex.normSq_nonneg _), Complex.normSq_eq_norm_sq, norm_pow]

theorem volPres_Jm : VolPres (smulH Jm) := by
  have : smulH Jm = linH negConj one_pos ∘ invH := funext smulH_Jm
  rw [this]
  exact VolPres.comp (vol_image_linH negConj one_pos det_negConj)
    (vol_image_of_inverse invH_invH invH_invH measurable_invH measurable_invH
      (fun S hS => vol_image_invH hS))

/-- **`SL₂(ℂ)` preserves hyperbolic volume**: `vol (g · S) = vol S` for every set `S`. -/
theorem vol_image_smulH (g : SL2) (S : Set H3) : H3.vol (smulH g '' S) = H3.vol S := by
  by_cases hγ : e10 (ent g) = 0
  · have hα : e00 (ent g) ≠ 0 := by
      intro h; have := det_SL g; rw [h, hγ] at this; simp at this
    rw [factor_upper g hγ hα]
    exact volPres_smulH_mul (volPres_Dm _ hα) (volPres_Tm _) S
  · rw [factor_lower g hγ]
    exact volPres_smulH_mul (volPres_Tm _)
      (volPres_smulH_mul volPres_Jm (volPres_smulH_mul (volPres_Dm _ hγ) (volPres_Tm _))) S

end QOU.HyperbolicVolume
