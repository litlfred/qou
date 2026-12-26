import QOU.Transcendental.HyperbolicVolume.Neumann.CountDegree
import QOU.Transcendental.HyperbolicVolume.Neumann.RadialPrimitive
import QOU.Transcendental.HyperbolicVolume.Neumann.RadialIntegral
import QOU.Transcendental.HyperbolicVolume.Neumann.IntegrableSupport
import QOU.Transcendental.HyperbolicVolume.Neumann.RotationField
import QOU.Transcendental.HyperbolicVolume.Neumann.GnomonDet
import QOU.Transcendental.HyperbolicVolume.Neumann.DensityLift
import QOU.Transcendental.HyperbolicVolume.Neumann.StokesQuotient

/-!
# The degree of a map from `ℍ³/Γ` to the rotation group, if the identity is a regular value

Let `u` be an invariant map to the unitary elements up to sign, constant outside a compact part of `ℍ³/Γ`. If `1` is a regular value, then
the integral of the density of `u` is an integer times `2π²`.

**Why.** The volume form of the rotation group is the sum of an exact form and of a form with support close to the identity. The integral of
the first is zero by the divergence theorem. The integral of the second counts the points where `u = ±1`, with signs. One point gives the
integral of the volume form over the rotation group.

Archimedean step: T3 exists_integral_of_regular
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory Set Filter Topology
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume

attribute [local instance] mobiusAction

/-- **The integral is an integer times `2π²`.** -/
theorem exists_integral_of_regular {Γ : Subgroup SL2C} [Countable Γ] {D : Set (Fin 3 → ℝ)} (hD : D ⊆ upperHalfSpace)
    (h : IsFundamentalDomain Γ D hypVolume) (hfree : ∀ γ : Γ, ∀ p ∈ upperHalfSpace, γ • p = p → γ = 1)
    {u : (Fin 3 → ℝ) → SL2C} (hlift : ∀ p ∈ upperHalfSpace, ∃ β, IsLift u p β) (hu : ∀ p ∈ upperHalfSpace, IsUnitary (u p))
    (hinv : ∀ γ ∈ Γ, ∀ p ∈ upperHalfSpace, SameFrame (u (γ • p)) (u p)) {K : Set (Fin 3 → ℝ)} (hK : IsCompact K) (hKU : K ⊆ upperHalfSpace)
    {E : Set SL2C} (hE : E.Finite) (hout : ∀ p ∈ upperHalfSpace, (∀ γ : Γ, γ • p ∉ K) → ∃ e ∈ E, ∀ᶠ q in 𝓝 p, SameFrame (u q) e)
    (hreg : ∀ p ∈ upperHalfSpace, SameFrame (u p) 1 → ∀ β, IsLift u p β → density β p ≠ 0) (hE1 : ∀ e ∈ E, ¬ SameFrame e 1)
    {κ : (Fin 3 → ℝ) → ℂ} (hκ : ∀ p ∈ upperHalfSpace, ∀ β, IsLift u p β → κ p = density β p) :
    ∃ n : ℤ, ∫ p in D, κ p = n * (2 * Real.pi ^ 2 : ℝ) := by
  have hopen : IsOpen upperHalfSpace := isOpen_lt continuous_const (continuous_apply 2)
  have hUn : ∀ p ∈ upperHalfSpace, ∀ᶠ q in 𝓝 p, IsUnitary (u q) := fun p hp => by
    filter_upwards [hopen.mem_nhds hp] with q hq using hu q hq
  have hmem : ∀ (γ : Γ), ∀ p ∈ upperHalfSpace, γ • p ∈ upperHalfSpace := fun γ p hp => (mobiusSMul_mem_iff (γ : SL2C) p).2 hp
  have hsq : ∀ {g g' : SL2C}, SameFrame g g' → quat g 0 ^ 2 = quat g' 0 ^ 2 := fun e => by
    rcases e.quat with e | e <;> simp [e]
  let O : Set (Fin 3 → ℝ) := {p | p ∈ upperHalfSpace ∧ quat (u p) 0 ≠ 0}
  have hx : ∀ p ∈ upperHalfSpace, ContinuousAt (fun q => quat (u q) 0 ^ 2) p := fun p hp => by
    obtain ⟨β, hβ⟩ := hlift p hp
    exact ((contDiffAt_quat hβ.contDiffAt 0).continuousAt.pow 2).congr (hβ.same.mono fun q hq => (hsq hq).symm)
  have hO : IsOpen O := isOpen_iff_mem_nhds.2 fun p ⟨hp, h0⟩ => by
    filter_upwards [hopen.mem_nhds hp, (hx p hp).eventually_ne (pow_ne_zero 2 h0)] with q h1 h2 using ⟨h1, fun h3 => h2 (by simp [h3])⟩
  let G : (Fin 3 → ℝ) → Fin 3 → ℝ := fun p => gnomon (u p)
  have h0β : ∀ p ∈ O, ∀ β, IsLift u p β → quat (β p) 0 ≠ 0 := fun p hp β hβ h1 => hp.2 (by
    have := hsq hβ.same.self_of_nhds
    rw [h1] at this
    simpa using this)
  have hG : ContDiffOn ℝ 1 G O := fun p hp => by
    obtain ⟨β, hβ⟩ := hlift p hp.1
    exact ((hβ.density_eq_det (hUn p hp.1) (h0β p hp β hβ)).1.of_le (by norm_num)).contDiffWithinAt
  have hOΓ : ∀ γ : Γ, ∀ p ∈ O, γ • p ∈ O := fun γ p hp => ⟨hmem γ p hp.1, fun h1 => hp.2 (by
    have := hsq (hinv γ γ.2 p hp.1)
    rw [show quat (u ((γ : SL2C) • p)) 0 = 0 from h1] at this
    simpa using this.symm)⟩
  have hGΓ : ∀ γ : Γ, ∀ p ∈ O, G (γ • p) = G p := fun γ p hp => (hinv γ γ.2 p hp.1).gnomon
  -- the constants at infinity are not close to the identity
  have hone : quat (1 : SL2C) 0 = 1 := by rw [quat_one]; rfl
  have hgone : gnomon (1 : SL2C) = 0 := by
    funext i; simp only [gnomon, quat_one]; fin_cases i <;> simp [QOU.Core.SphereForm.tail]
  obtain ⟨δ₀, hδ₀E, hδ₀⟩ : ∃ δ₀ : ℝ, (∀ e ∈ E, IsUnitary e → quat e 0 ≠ 0 → δ₀ ≤ ‖gnomon e‖) ∧ δ₀ ∈ Ioo (0 : ℝ) 1 := by
    refine (((eventually_all_finite hE).2 fun e he => ?_).and (Ioo_mem_nhdsGT one_pos : ∀ᶠ t in 𝓝[>] (0 : ℝ), _)).exists
    by_cases hc : IsUnitary e ∧ quat e 0 ≠ 0
    · have h1 : 0 < ‖gnomon e‖ := norm_pos_iff.2 fun h2 =>
        hE1 e he (hc.1.sameFrame_of_gnomon IsUnitary.one hc.2 (by rw [hone]; exact one_ne_zero) (h2.trans hgone.symm))
      filter_upwards [Ioo_mem_nhdsGT h1] with t ht _ _ using ht.2.le
    · exact Eventually.of_forall fun t h1 h2 => (hc ⟨h1, h2⟩).elim
  let K' : Set (Fin 3 → ℝ) := K ∩ (fun q => quat (u q) 0 ^ 2) ⁻¹' Ici (1 / 4)
  have hK' : IsCompact K' := hK.of_isClosed_subset
    (ContinuousOn.preimage_isClosed_of_isClosed (fun p hp => (hx p (hKU hp)).continuousWithinAt) hK.isClosed isClosed_Ici) inter_subset_left
  have hK'O : K' ⊆ O := fun p hp => ⟨hKU hp.1, fun h1 => by
    have h2 : (1 / 4 : ℝ) ≤ quat (u p) 0 ^ 2 := hp.2
    rw [h1] at h2; norm_num at h2⟩
  have hcpt : ∀ p ∈ O, ‖G p‖ < δ₀ → ∃ γ : Γ, γ • p ∈ K' := fun p hp hlt => by
    obtain ⟨γ, hγ⟩ : ∃ γ : Γ, γ • p ∈ K := by
      by_contra hc
      push_neg at hc
      obtain ⟨e, he, h1⟩ := hout p hp.1 hc
      have h2 := h1.self_of_nhds
      have h3 : quat e 0 ≠ 0 := fun h3 => hp.2 (by have := hsq h2; rw [h3] at this; simpa using this)
      have h4 := hδ₀E e he ((hu p hp.1).of_sameFrame h2.symm) h3
      rw [← h2.gnomon] at h4
      exact absurd hlt (not_lt.2 h4)
    refine ⟨γ, hγ, ?_⟩
    show (1 / 4 : ℝ) ≤ quat (u (γ • p)) 0 ^ 2
    rw [show quat (u (γ • p)) 0 ^ 2 = quat (u p) 0 ^ 2 from hsq (hinv γ γ.2 p hp.1)]
    have h1 := (hu p hp.1).gnomon_sq hp.2
    have h2 : ∀ i, gnomon (u p) i ^ 2 ≤ 1 := fun i => (sq_le_one_iff_abs_le_one _).2 ((norm_le_pi_norm (G p) i).trans (hlt.le.trans hδ₀.2.le))
    nlinarith [h2 0, h2 1, h2 2, sq_nonneg (quat (u p) 0)]
  have hreg' : ∀ p ∈ O, G p = 0 → (fderiv ℝ G p).det ≠ 0 := fun p hp h0 hd => by
    obtain ⟨β, hβ⟩ := hlift p hp.1
    have h1 : SameFrame (u p) 1 := (hu p hp.1).sameFrame_of_gnomon IsUnitary.one hp.2 (by rw [hone]; exact one_ne_zero) (h0.trans hgone.symm)
    refine hreg p hp.1 h1 β hβ ?_
    rw [(hβ.density_eq_det (hUn p hp.1) (h0β p hp β hβ)).2, show (fderiv ℝ (fun q => gnomon (u q)) p).det = 0 from hd]
    simp
  obtain ⟨δ, hδ, n, hn⟩ := exists_degree hD h hfree hO (fun p hp => hp.1) hOΓ hG hGΓ hK' hK'O hδ₀.1 hcpt hreg'
  -- the primitive outside a neighbourhood of the identity
  have ht : 0 < (√(1 + δ ^ 2))⁻¹ := inv_pos.2 (Real.sqrt_pos.2 (by positivity))
  have ht1 : (√(1 + δ ^ 2))⁻¹ < 1 := inv_lt_one_of_one_lt₀ (Real.lt_sqrt_of_sq_lt (by nlinarith [pow_pos hδ 2]))
  obtain ⟨ψ, P, Φ, hψ, hodd, hP, hP1, hΦ, hΦ1, hΦ0, hΦd⟩ := exists_radialPrimitive ht ht1
  have hψ1 : ContDiff ℝ 1 ψ := hψ.of_le (by simp)
  have hPc : Continuous P := by
    rw [show P = fun t => 3 * t * ψ t - (1 - t ^ 2) * deriv ψ t from funext hP]
    exact ((continuous_const.mul continuous_id).mul hψ.continuous).sub ((continuous_const.sub (continuous_id.pow 2)).mul
      (hψ1.continuous_deriv le_rfl))
  have hPe : ∀ t, P (-t) = P t := fun t => by
    have h1 : deriv ψ (-t) = deriv ψ t := by
      have h2 := deriv_comp_neg ψ t
      rw [show (fun x => ψ (-x)) = fun x => -ψ x from funext hodd, deriv.fun_neg] at h2
      linarith
    rw [hP, hP, h1, hodd]; ring
  have hPq : ∀ {g g' : SL2C}, SameFrame g g' → P (quat g 0) = P (quat g' 0) := fun e => by
    rcases e.quat with e | e
    · rw [e]
    · rw [e]; exact hPe _
  obtain ⟨W, hW, hWinv, hWdiv, hW0⟩ := exists_rotationField hlift hu hinv hψ1 hodd
  have hdiv : ∀ p ∈ upperHalfSpace, div W p = -(P (quat (u p) 0) : ℂ) / 2 * κ p := fun p hp => by
    obtain ⟨β, hβ⟩ := hlift p hp
    rw [hWdiv p hp β hβ, hκ p hp β hβ, hPq hβ.same.self_of_nhds, hP]
    push_cast; ring
  have hκinv : ∀ γ : Γ, ∀ p ∈ upperHalfSpace, ((γ • p) 2 : ℂ) ^ 3 * κ (γ • p) = (p 2 : ℂ) ^ 3 * κ p := fun γ p hp => by
    obtain ⟨β, hβ⟩ := hlift p hp
    obtain ⟨β', hβ'⟩ := hlift _ (hmem γ p hp)
    rw [hκ p hp β hβ, hκ _ (hmem γ p hp) β' hβ']
    exact density_smul_of_lift hp hβ hβ' (by filter_upwards [hopen.mem_nhds hp] with q hq using hinv γ γ.2 q hq)
  have hκ0 : ∀ p ∈ upperHalfSpace, κ p ≠ 0 → ∃ γ : Γ, γ • p ∈ K := fun p hp h0 => by
    by_contra hc
    push_neg at hc
    obtain ⟨e, -, he⟩ := hout p hp hc
    refine h0 ?_
    rw [hκ p hp _ (IsLift.const he)]
    simp [density, formH, formE, formF, partialDeriv]
  have hκc : ContinuousOn κ upperHalfSpace := fun p hp => by
    obtain ⟨β, hβ⟩ := hlift p hp
    refine ((continuousAt_density hβ.contDiffAt).congr ?_).continuousWithinAt
    filter_upwards [hopen.mem_nhds hp, hβ.eventually] with q h1 h2 using (hκ q h1 β h2).symm
  have hκi := integrableOn_of_support hD h hκc hκinv hK hKU hκ0
  have hdinv : ∀ γ ∈ Γ, ∀ p ∈ upperHalfSpace, ((γ • p) 2 : ℂ) ^ 3 * div W (γ • p) = (p 2 : ℂ) ^ 3 * div W p := fun γ hγ p hp => by
    rw [hdiv p hp, show div W (γ • p) = _ from hdiv _ (hmem ⟨γ, hγ⟩ p hp), hPq (hinv γ hγ p hp)]
    linear_combination -(P (quat (u p) 0) : ℂ) / 2 * hκinv ⟨γ, hγ⟩ p hp
  have hWi : IntegrableOn (div W) D := by
    refine integrableOn_of_support hD h ?_ (fun γ p hp => hdinv γ γ.2 p hp) hK hKU fun p hp h0 => hκ0 p hp fun h1 => h0 (by
      rw [hdiv p hp, h1, mul_zero])
    exact continuousOn_finset_sum _ fun i _ => ((hW i).continuousOn_fderiv_of_isOpen hopen le_rfl).clm_apply continuousOn_const
  have hW00 : ∫ p in D, div W p = 0 := integral_exact_eq_zero hD h hW hWinv hdinv hK hKU fun p hp h0 => by
    by_contra hc
    push_neg at hc
    obtain ⟨e, -, he⟩ := hout p hp fun γ => hc γ γ.2
    exact h0 (hW0 p hp e he)
  -- the form with support close to the identity
  have hht : ∀ y : Fin 3 → ℝ, 0 < height y := fun y => inv_pos.2 (Real.sqrt_pos.2 (by positivity))
  have hhc : Continuous height := ((continuous_const.add ((((continuous_apply 0).pow 2).add ((continuous_apply 1).pow 2)).add
    ((continuous_apply 2).pow 2))).sqrt).inv₀ fun y => (Real.sqrt_pos.2 (by positivity)).ne'
  have hhδ : ∀ y : Fin 3 → ℝ, δ ≤ ‖y‖ → |height y| ≤ (√(1 + δ ^ 2))⁻¹ := fun y hy => by
    rw [abs_of_pos (hht y)]
    refine inv_anti₀ (Real.sqrt_pos.2 (by positivity)) (Real.sqrt_le_sqrt ?_)
    obtain ⟨i, hi⟩ : ∃ i, δ ≤ |y i| := by
      by_contra hc
      push_neg at hc
      exact absurd hy (not_le.2 ((pi_norm_lt_iff hδ).2 hc))
    have h1 : δ ^ 2 ≤ y i ^ 2 := by rw [← sq_abs (y i)]; exact pow_le_pow_left₀ hδ.le hi 2
    fin_cases i <;> simp at h1 <;> nlinarith [sq_nonneg (y 0), sq_nonneg (y 1), sq_nonneg (y 2)]
  have hhG : ∀ p ∈ O, P (height (G p)) = P (quat (u p) 0) ∧ height (G p) ^ 4 = quat (u p) 0 ^ 4 := fun p hp => by
    have h1 := (hu p hp.1).gnomon_sq hp.2
    have h2 : height (G p) = |quat (u p) 0| := by
      refine inv_eq_of_mul_eq_one_left ?_
      have h3 : 1 + (G p 0 ^ 2 + G p 1 ^ 2 + G p 2 ^ 2) = (|quat (u p) 0|⁻¹) ^ 2 := by
        rw [inv_pow, sq_abs]; exact eq_inv_of_mul_eq_one_right h1
      rw [h3, Real.sqrt_sq (by positivity)]
      exact mul_inv_cancel₀ (abs_pos.2 hp.2).ne'
    rw [h2]
    rcases abs_choice (quat (u p) 0) with h3 | h3 <;> rw [h3]
    · exact ⟨rfl, rfl⟩
    · exact ⟨hPe _, by ring⟩
  have hmain := hn (fun y => (1 - P (height y)) * height y ^ 4) ((continuous_const.sub (hPc.comp hhc)).mul (hhc.pow 4))
    (fun y hy => by show (1 - P (height y)) * height y ^ 4 = 0; rw [hP1 _ (hhδ y hy), sub_self, zero_mul]) (fun p => -κ p / 2 - div W p) (fun p hp => ?_) (fun p hp hpO => ?_)
  · have e1 : ∫ p in D, (-κ p / 2 - div W p) = -(∫ p in D, κ p) / 2 := by
      rw [integral_sub (f := fun p => -κ p / 2) (hκi.neg.div_const 2) hWi, hW00, sub_zero, integral_div, integral_neg]
    have e2 : ∫ y : Fin 3 → ℝ, (1 - P (height y)) * height y ^ 4 = Real.pi ^ 2 := by
      refine (integral_radial (Q := fun t => 1 - P t) ht (continuous_const.sub hPc) (fun t h1 => ?_) hΦ hΦ0 hΦd).trans ?_
      · show 1 - P t = 0
        rw [hP1 t h1, sub_self]
      · rw [hΦ1]; ring
    have e3 : -(∫ p in D, κ p) / 2 = n * ((∫ y : Fin 3 → ℝ, (1 - P (height y)) * height y ^ 4 : ℝ) : ℂ) := e1.symm.trans hmain
    rw [e2] at e3
    refine ⟨-n, ?_⟩
    push_cast at e3 ⊢
    linear_combination -2 * e3
  · obtain ⟨β, hβ⟩ := hlift p hp.1
    have h1 := (hβ.density_eq_det (hUn p hp.1) (h0β p hp β hβ)).2
    have h2 : quat (β p) 0 ^ 4 = quat (u p) 0 ^ 4 := by
      have := hsq hβ.same.self_of_nhds
      linear_combination -(quat (β p) 0 ^ 2 + quat (u p) 0 ^ 2) * this
    show -κ p / 2 - div W p = (((1 - P (height (G p))) * height (G p) ^ 4 * (fderiv ℝ G p).det : ℝ) : ℂ)
    rw [hdiv p hp.1, (hhG p hp).1, (hhG p hp).2, hκ p hp.1 β hβ, h1, h2, show fderiv ℝ G p = fderiv ℝ (fun q => gnomon (u q)) p from rfl]
    push_cast; ring
  · have h1 : quat (u p) 0 = 0 := by_contra fun h1 => hpO ⟨hp, h1⟩
    show -κ p / 2 - div W p = 0
    rw [hdiv p hp, h1, hP1 0 (by rw [abs_zero]; exact ht.le)]
    push_cast; ring

end QOU.HyperbolicVolume.Neumann
