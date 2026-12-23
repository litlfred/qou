import QOU.Core.TripleLinking.InvariantField
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeLift

/-!
# The average of a function on the 3-sphere along a map of the 3-torus

For a map `f` of the 3-torus into the unit quaternions, `∫ H(f(x) g) f^*(vol)` depends only on the norm of the quaternion `g`
(`integral_comp_mul`): the derivative along an invariant vector field is the integral of a divergence.

-- Ref: [dgkmsv2009] §2; standard proof that the integral of a top form over a torus factors through its class.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

/-- The derivative along an invariant vector field integrates to zero. -/
lemma integral_field_zero {f : E3 → ℍ[ℝ]} (hf : ContDiff ℝ 2 f) (p : IsPer f) (h1 : ∀ x, ‖f x‖ = 1) {H : ℍ[ℝ] → ℝ} (hH : ContDiff ℝ 1 H)
    {a : ℍ[ℝ]} (ha : IsIm a) : ∫ x in Icc (0 : E3) 1, fderiv ℝ H (f x) (f x * a) * volPull f x = 0 := by
  have f1 : ContDiff ℝ 1 f := hf.of_le (by norm_num)
  have cA : ∀ i, ContDiff ℝ 1 (logL f i) := fun i => (contDiff_star (n := 1) f1).mul (contDiff_pDer hf i)
  have pA : ∀ i, IsPer (logL f i) := fun i x j => by simp only [logL, p x j, p.pDer i x j]
  let re : ℍ[ℝ] →L[ℝ] ℝ := ⟨⟨⟨fun q => q.re, fun _ _ => rfl⟩, fun _ _ => rfl⟩, Quaternion.continuous_re⟩
  let V : Fin 3 → Fin 3 → E3 → ℝ := fun i j x => vol3 a (logL f i x) (logL f j x)
  have cV : ∀ i j, ContDiff ℝ 1 (V i j) := fun i j => (re.contDiff.comp ((contDiff_const.mul (cA i)).mul (cA j))).neg
  have cHf : ContDiff ℝ 1 fun x => H (f x) := hH.comp f1
  let W : Fin 3 → E3 → ℝ := ![fun x => H (f x) * V 1 2 x, fun x => H (f x) * V 2 0 x, fun x => H (f x) * V 0 1 x]
  have dV : ∀ i j k x, pDer (V i j) k x = vol3 a (pDer (logL f i) k x) (logL f j x) + vol3 a (logL f i x) (pDer (logL f j) k x) := fun i j k x => by
    have hA := fun i => (cA i).differentiable le_rfl x
    have h0 : DifferentiableAt ℝ (fun x => a * logL f i x) x := (differentiableAt_const a).mul (hA i)
    have e1 : pDer (V i j) k x = -(re (pDer (fun x => a * logL f i x * logL f j x) k x)) := by
      have := ((re.hasFDerivAt.comp x (h0.mul (hA j)).hasFDerivAt).neg).fderiv
      exact (congrArg (fun L : E3 →L[ℝ] ℝ => L (Pi.single k 1)) this)
    rw [e1, pDer_mul h0 (hA j), pDer_mul (differentiableAt_const a) (hA i), pDer_const_eq (c := a) (fun _ => rfl)]
    show -(a * logL f i x * pDer (logL f j) k x + (a * pDer (logL f i) k x + 0 * logL f i x) * logL f j x).re = _
    rw [zero_mul, add_zero, Quaternion.re_add, vol3, vol3]; ring
  have dW : ∀ i j k x, pDer (fun x => H (f x) * V i j x) k x = H (f x) * pDer (V i j) k x + V i j x * fderiv ℝ H (f x) (f x * logL f k x) := fun i j k x => by
    have hc : HasFDerivAt (fun x => H (f x)) ((fderiv ℝ H (f x)).comp (fderiv ℝ f x)) x :=
      (hH.differentiable le_rfl (f x)).hasFDerivAt.comp x (f1.differentiable le_rfl x).hasFDerivAt
    have := (hc.mul ((cV i j).differentiable le_rfl x).hasFDerivAt).fderiv
    have e := congrArg (fun L : E3 →L[ℝ] ℝ => L (Pi.single k 1)) this
    refine e.trans ?_
    rw [logL, ← mul_assoc, mul_star_self_of_norm (h1 x), one_mul]; rfl
  have hW : ∫ x in Icc (0 : E3) 1, ∑ i, pDer (W i) i x = 0 :=
    integral_div_periodic (by intro i; fin_cases i <;> exact cHf.mul (cV _ _)) (by
      intro i; fin_cases i <;> intro x k <;> simp only [W, V, Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, Matrix.cons_val_zero, Matrix.cons_val_one,
        Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons, p x k, pA _ x k])
  rw [← hW]
  congr 1; ext x
  have im := fun i => isIm_logL f1 h1 i x
  have imd : ∀ k i, IsIm (pDer (logL f i) k x) := fun k i => by
    have e := (re.hasFDerivAt.comp x ((cA i).differentiable le_rfl x).hasFDerivAt).fderiv
    have z := pDer_const_eq (f := re ∘ logL f i) (c := 0) (fun y => isIm_logL f1 h1 i y) k x
    rw [pDer, e] at z; exact z
  have c1 := vol3_closed (A := fun i => logL f i x) (dA := fun k i => pDer (logL f i) k x) ha im imd fun k i => pDer_logL hf h1 k i x
  have c2 := vol3_cramer (A := fun i => logL f i x) ha im
  have c3 := congrArg (fun q => fderiv ℝ H (f x) (f x * q)) c2
  simp only [mul_add, mul_smul_comm, map_add, map_smul, smul_eq_mul] at c3
  rw [Fin.sum_univ_three]
  simp only [W, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons, dW, dV]
  simp only [V, volPull]
  linear_combination -c3 - H (f x) * c1

/-- The polar form of a unit quaternion. -/
lemma exists_polar {q : ℍ[ℝ]} (h : ‖q‖ = 1) : ∃ (a : ℍ[ℝ]) (T : ℝ), IsIm a ∧ a * a = -1 ∧ q = circ (cos T) (sin T) a := by
  have n := normSq_coord q
  rw [h] at n
  let s : ℝ := √(1 - q.re ^ 2)
  have hs : s ^ 2 = q.imI ^ 2 + q.imJ ^ 2 + q.imK ^ 2 := by
    rw [Real.sq_sqrt (by nlinarith [sq_nonneg q.imI, sq_nonneg q.imJ, sq_nonneg q.imK])]; linarith
  have c : cos (arccos q.re) = q.re := cos_arccos (by nlinarith [sq_nonneg q.imI, sq_nonneg q.imJ, sq_nonneg q.imK])
    (by nlinarith [sq_nonneg q.imI, sq_nonneg q.imJ, sq_nonneg q.imK])
  rcases eq_or_ne s 0 with h0 | h0
  · rw [h0] at hs
    have h1 : q.imI = 0 := by nlinarith [sq_nonneg q.imI, sq_nonneg q.imJ, sq_nonneg q.imK]
    have h2 : q.imJ = 0 := by nlinarith [sq_nonneg q.imI, sq_nonneg q.imJ, sq_nonneg q.imK]
    have h3 : q.imK = 0 := by nlinarith [sq_nonneg q.imI, sq_nonneg q.imJ, sq_nonneg q.imK]
    refine ⟨⟨0, 1, 0, 0⟩, arccos q.re, rfl, im_sq rfl (by norm_num), ?_⟩
    rw [c, sin_arccos, show √(1 - q.re ^ 2) = 0 from h0]
    ext <;> simp [circ, h1, h2, h3]
  · refine ⟨⟨0, s⁻¹ * q.imI, s⁻¹ * q.imJ, s⁻¹ * q.imK⟩, arccos q.re, rfl, im_sq rfl ?_, ?_⟩
    · show (s⁻¹ * q.imI) ^ 2 + (s⁻¹ * q.imJ) ^ 2 + (s⁻¹ * q.imK) ^ 2 = 1
      rw [mul_pow, mul_pow, mul_pow, ← mul_add, ← mul_add, ← hs, ← mul_pow, inv_mul_cancel₀ h0, one_pow]
    · rw [c, sin_arccos]
      show q = circ q.re s _
      ext <;> simp [circ, mul_inv_cancel_left₀ h0]

/-- **The average along `f`** of a function of `f(x) g` depends only on the norm of `g`. -/
theorem integral_comp_mul {f : E3 → ℍ[ℝ]} (hf : ContDiff ℝ 2 f) (p : IsPer f) (h1 : ∀ x, ‖f x‖ = 1) {K : ℍ[ℝ] → ℝ} (hK : ContDiff ℝ 1 K)
    (g : ℍ[ℝ]) : ∫ x in Icc (0 : E3) 1, K (f x * g) * volPull f x = ∫ x in Icc (0 : E3) 1, K (‖g‖ • f x) * volPull f x := by
  have f1 : ContDiff ℝ 1 f := hf.of_le (by norm_num)
  have cv := continuous_volPull f1
  have key : ∀ (a u : ℍ[ℝ]) (T : ℝ), IsIm a → a * a = -1 →
      ∫ x in Icc (0 : E3) 1, K (f x * (circ (cos T) (sin T) a * u)) * volPull f x = ∫ x in Icc (0 : E3) 1, K (f x * u) * volPull f x := by
    intro a u T ha ha2
    let e : ℝ → ℍ[ℝ] := fun t => circ (cos t) (sin t) a
    have ce : Continuous e := (continuous_cos.smul continuous_const).add (continuous_sin.smul continuous_const)
    have he : ∀ t, HasDerivAt e (a * e t) t := fun t => by
      have := ((hasDerivAt_cos t).smul_const (1 : ℍ[ℝ])).add ((hasDerivAt_sin t).smul_const a)
      convert this using 1
      simp only [e, circ, mul_add, mul_smul_comm, mul_one, ha2, smul_neg, neg_smul]; abel
    have hd : ∀ x t, HasDerivAt (fun t => K (f x * (e t * u)) * volPull f x) (fderiv ℝ K (f x * (e t * u)) (f x * a * (e t * u)) * volPull f x) t := fun x t => by
      have h2 : HasDerivAt (fun t => f x * (e t * u)) (f x * a * (e t * u)) t := by
        have := ((he t).mul_const u).const_mul (f x)
        convert this using 1; noncomm_ring
      exact ((hK.differentiable le_rfl _).hasFDerivAt.comp_hasDerivAt t h2).mul_const _
    have cD : Continuous fun q : ℝ × E3 => fderiv ℝ K (f q.2 * (e q.1 * u)) (f q.2 * a * (e q.1 * u)) * volPull f q.2 := by
      have c1 : Continuous fun q : ℝ × E3 => f q.2 * (e q.1 * u) := (f1.continuous.comp continuous_snd).mul ((ce.comp continuous_fst).mul continuous_const)
      have c2 : Continuous fun q : ℝ × E3 => f q.2 * a * (e q.1 * u) :=
        ((f1.continuous.comp continuous_snd).mul continuous_const).mul ((ce.comp continuous_fst).mul continuous_const)
      exact (((hK.continuous_fderiv le_rfl).comp c1).clm_apply c2).mul (cv.comp continuous_snd)
    have z : ∀ t, ∫ x in Icc (0 : E3) 1, fderiv ℝ K (f x * (e t * u)) (f x * a * (e t * u)) * volPull f x = 0 := fun t => by
      have hH : ContDiff ℝ 1 fun y => K (y * (e t * u)) := hK.comp (contDiff_id.mul contDiff_const)
      rw [← integral_field_zero hf p h1 hH ha]
      congr 1; ext x
      have h3 : HasFDerivAt (fun y : ℍ[ℝ] => y * (e t * u)) ((ContinuousLinearMap.mul ℝ ℍ[ℝ]).flip (e t * u)) (f x) :=
        ((ContinuousLinearMap.mul ℝ ℍ[ℝ]).flip (e t * u)).hasFDerivAt
      have := ((hK.differentiable le_rfl _).hasFDerivAt.comp (f x) h3).fderiv
      rw [show fderiv ℝ (fun y => K (y * (e t * u))) (f x) = _ from this]; rfl
    have ftc : ∀ x, K (f x * (e T * u)) * volPull f x - K (f x * u) * volPull f x =
        ∫ t in (0 : ℝ)..T, fderiv ℝ K (f x * (e t * u)) (f x * a * (e t * u)) * volPull f x := fun x => by
      have := intervalIntegral.integral_eq_sub_of_hasDerivAt (fun t _ => hd x t)
        ((cD.comp (continuous_id.prodMk continuous_const)).intervalIntegrable 0 T)
      rw [show K (f x * u) = K (f x * (e 0 * u)) by simp [e, circ]]
      exact this.symm
    have i1 : ∀ t, IntegrableOn (fun x => K (f x * (e t * u)) * volPull f x) (Icc (0 : E3) 1) := fun t =>
      ((hK.continuous.comp (f1.continuous.mul continuous_const)).mul cv).continuousOn.integrableOn_compact isCompact_Icc
    have i2 : IntegrableOn (fun x => K (f x * u) * volPull f x) (Icc (0 : E3) 1) :=
      ((hK.continuous.comp (f1.continuous.mul continuous_const)).mul cv).continuousOn.integrableOn_compact isCompact_Icc
    refine sub_eq_zero.1 ?_
    rw [← integral_sub (i1 T) i2]
    simp only [ftc]
    rw [← intervalIntegral_integral_swap]
    · simp only [z, intervalIntegral.integral_zero]
    · rw [Measure.prod_restrict]
      exact (cD.continuousOn.integrableOn_compact (isCompact_uIcc.prod isCompact_Icc)).mono_set (prod_mono uIoc_subset_uIcc le_rfl)
  rcases eq_or_ne g 0 with rfl | hg
  · simp
  have hn : ‖g‖ ≠ 0 := norm_ne_zero_iff.2 hg
  obtain ⟨a, T, ha, ha2, e⟩ := exists_polar (q := nrmQ g) (norm_nrmQ hg)
  have eg : g = circ (cos T) (sin T) a * (‖g‖ • 1) := by
    rw [← e, nrmQ]
    ext <;> simp [mul_inv_cancel_left₀ hn]
  have := key a (‖g‖ • 1) T ha ha2
  rw [← eg] at this
  rw [this]
  congr 1; ext x; rw [mul_smul_comm, mul_one]

end QOU.TripleLinking
