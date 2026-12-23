import QOU.Transcendental.HyperbolicVolume.Invariance

set_option autoImplicit false

open MeasureTheory Set Complex QOU.FluidDynamics
open scoped ComplexConjugate

namespace QOU.HyperbolicVolume

local notation "SL2" => Matrix.SpecialLinearGroup (Fin 2) ℂ

/-! ### The generators of `SL₂(ℂ)` -/

/-- `z ↦ z + b`. -/
def Tm (b : ℂ) : SL2 := ⟨!![1, b; 0, 1], by simp [Matrix.det_fin_two]⟩

/-- `z ↦ λ² z`. -/
noncomputable def Dm (l : ℂ) (hl : l ≠ 0) : SL2 :=
  ⟨!![l, 0; 0, l⁻¹], by simp [Matrix.det_fin_two, hl]⟩

/-- `z ↦ −1/z`. -/
def Jm : SL2 := ⟨!![0, -1; 1, 0], by simp [Matrix.det_fin_two]⟩

theorem ofReal_norm_sq' (z : ℂ) : ((‖z‖ : ℂ)) ^ 2 = z * conj z := by
  rw [← ofReal_pow, ofReal_norm_sq]

theorem hermAct_eq_smul {g : Matrix (Fin 2) (Fin 2) ℂ} {X Y : ℝ × ℂ × ℝ} {r : ℝ}
    (h0 : A00 g X = r * Y.1) (h1 : A01 g X = r * Y.2.1) (h2 : A11 g X = r * Y.2.2) :
    hermAct g X = r • Y := by
  refine Prod.ext ?_ (Prod.ext ?_ ?_)
  · show (A00 g X).re = r * Y.1
    rw [h0, ← ofReal_mul, ofReal_re]
  · show A01 g X = r • Y.2.1
    rw [h1, Complex.real_smul]
  · show (A11 g X).re = r * Y.2.2
    rw [h2, ← ofReal_mul, ofReal_re]

theorem smulH_eq_of {g : SL2} {p q : H3} {r : ℝ}
    (h : hermAct g (liftH p) = r • liftH q) : smulH g p = q := by
  obtain ⟨r1, -, h1⟩ := liftH_smulH g p
  rw [h, smul_smul] at h1
  exact eq_of_liftH_ray h1 (one_smul ℝ _).symm

theorem smulH_Tm (b : ℂ) (p : H3) : smulH (Tm b) p = transH b p := by
  refine smulH_eq_of (r := 1) (hermAct_eq_smul ?_ ?_ ?_) <;>
    simp only [A00, A01, A11, Tm, liftH, transH, Matrix.of_apply, Matrix.cons_val',
      Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.head_cons, Matrix.empty_val',
      Matrix.cons_val_fin_one, Matrix.head_fin_const, ofReal_add, ofReal_pow, ofReal_one,
      ofReal_norm_sq', map_one, map_zero, map_add, ofReal_ofNat] <;> ring

/-- `(z, t) ↦ (μ z, |μ| t)`. -/
noncomputable def mulE (μ : ℂ) (hμ : μ ≠ 0) : ℂ ≃ₗ[ℝ] ℂ :=
  (LinearEquiv.smulOfNeZero ℂ ℂ μ hμ).restrictScalars ℝ

theorem det_mulE (μ : ℂ) (hμ : μ ≠ 0) :
    LinearMap.det (mulE μ hμ : ℂ →ₗ[ℝ] ℂ) = Complex.normSq μ := by
  rw [← Algebra.norm_complex_apply, Algebra.norm_apply]
  congr 1

theorem smulH_Dm (l : ℂ) (hl : l ≠ 0) (p : H3) :
    smulH (Dm l hl) p = linH (mulE (l ^ 2) (pow_ne_zero 2 hl)) (pow_pos (norm_pos_iff.2 hl) 2) p := by
  have hc : conj l ≠ 0 := (map_ne_zero _).2 hl
  refine smulH_eq_of (r := (‖l‖ ^ 2)⁻¹) (hermAct_eq_smul ?_ ?_ ?_) <;>
    simp only [A00, A01, A11, Dm, liftH, linH, mulE, Matrix.of_apply, Matrix.cons_val',
      Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.head_cons, Matrix.empty_val',
      Matrix.cons_val_fin_one, Matrix.head_fin_const, ofReal_add, ofReal_pow, ofReal_one,
      ofReal_mul, ofReal_inv, ofReal_norm_sq', map_one, map_zero, map_add, map_inv₀, map_pow,
      map_mul, LinearEquiv.restrictScalars_apply, LinearEquiv.smulOfNeZero_apply, smul_eq_mul,
      ofReal_ofNat] <;> field_simp <;> ring

/-- `(z, t) ↦ (−z̄, t)`. -/
noncomputable def negConj : ℂ ≃ₗ[ℝ] ℂ := Complex.conjAe.toLinearEquiv.trans (LinearEquiv.neg ℝ)

theorem det_negConj : |LinearMap.det (negConj : ℂ →ₗ[ℝ] ℂ)| = 1 ^ 2 := by
  have : (negConj : ℂ →ₗ[ℝ] ℂ) = (-1 : ℝ) • (Complex.conjAe.toLinearMap) := by
    ext z <;> simp [negConj]
  rw [this, LinearMap.det_smul, ← LinearMap.det_toMatrix Complex.basisOneI,
    Complex.toMatrix_conjAe, Matrix.det_fin_two_of, Complex.finrank_real_complex]
  norm_num

theorem smulH_Jm (p : H3) : smulH Jm p = linH negConj one_pos (invH p) := by
  have hρ : 0 < ‖p.z‖ ^ 2 + p.t ^ 2 := by nlinarith [p.pos, sq_nonneg ‖p.z‖]
  have hρc : ((‖p.z‖ : ℂ) ^ 2 + (p.t : ℂ) ^ 2) ≠ 0 := by exact_mod_cast hρ.ne'
  refine smulH_eq_of (r := ‖p.z‖ ^ 2 + p.t ^ 2) (hermAct_eq_smul ?_ ?_ ?_)
  all_goals
    simp only [A00, A01, A11, Jm, liftH, linH, invH, negConj, Matrix.of_apply,
      Matrix.cons_val', Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.head_cons,
      Matrix.empty_val', Matrix.cons_val_fin_one, Matrix.head_fin_const, ofReal_add, ofReal_pow,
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

theorem factor_upper (g : SL2) (hγ : (g : Matrix (Fin 2) (Fin 2) ℂ) 1 0 = 0)
    (hα : (g : Matrix (Fin 2) (Fin 2) ℂ) 0 0 ≠ 0) :
    g = Dm (g 0 0) hα * Tm (g 0 1 / g 0 0) := by
  have hdet := det_SL g
  rw [hγ, mul_zero, sub_zero] at hdet
  have hδ : (g : Matrix (Fin 2) (Fin 2) ℂ) 1 1 = (g 0 0)⁻¹ := eq_inv_of_mul_eq_one_right hdet
  apply Subtype.ext
  rw [Matrix.SpecialLinearGroup.coe_mul]
  simp only [Dm, Tm]
  rw [Matrix.mul_fin_two]
  ext i j
  fin_cases i <;> fin_cases j
  · simp
  · simp; field_simp
  · simp [hγ]
  · simp [hδ]

theorem factor_lower (g : SL2) (hγ : (g : Matrix (Fin 2) (Fin 2) ℂ) 1 0 ≠ 0) :
    g = Tm (g 0 0 / g 1 0) * (Jm * (Dm (g 1 0) hγ * Tm (g 1 1 / g 1 0))) := by
  have hdet := det_SL g
  apply Subtype.ext
  simp only [Matrix.SpecialLinearGroup.coe_mul, Dm, Tm, Jm]
  rw [Matrix.mul_fin_two, Matrix.mul_fin_two, Matrix.mul_fin_two]
  ext i j
  fin_cases i <;> fin_cases j
  · simp; field_simp
  · simp; field_simp; linear_combination -hdet
  · simp
  · simp; field_simp

/-- **`SL₂(ℂ)` preserves hyperbolic volume**: `vol (g · S) = vol S` for every set `S`. -/
theorem vol_image_smulH (g : SL2) (S : Set H3) : H3.vol (smulH g '' S) = H3.vol S := by
  by_cases hγ : (g : Matrix (Fin 2) (Fin 2) ℂ) 1 0 = 0
  · have hα : (g : Matrix (Fin 2) (Fin 2) ℂ) 0 0 ≠ 0 := by
      intro h; have := det_SL g; rw [h, hγ] at this; simp at this
    rw [factor_upper g hγ hα]
    exact volPres_smulH_mul (volPres_Dm _ hα) (volPres_Tm _) S
  · rw [factor_lower g hγ]
    exact volPres_smulH_mul (volPres_Tm _)
      (volPres_smulH_mul volPres_Jm (volPres_smulH_mul (volPres_Dm _ hγ) (volPres_Tm _))) S

end QOU.HyperbolicVolume
