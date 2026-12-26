import QOU.Transcendental.HyperbolicVolume.Neumann.ContinuousDensity
import QOU.Transcendental.HyperbolicVolume.Neumann.CountDegree
import QOU.Transcendental.HyperbolicVolume.Neumann.DensityLift
import QOU.Transcendental.HyperbolicVolume.Neumann.GnomonDet
import QOU.Transcendental.HyperbolicVolume.Neumann.IntegrableSupport
import QOU.Transcendental.HyperbolicVolume.Neumann.LiftEventually
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.InvariantBump
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PoleFieldDiv
import QOU.Transcendental.HyperbolicVolume.Neumann.RadialIntegral
import QOU.Transcendental.HyperbolicVolume.Neumann.RadialPrimitive

/-!
# The part of the degree close to a regular value

Archimedean step: T2 exists_integral_cap
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory Set Filter Topology
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume

attribute [local instance] mobiusAction

/-- The radial factor is even. -/
theorem radialFactor_quat {ψ : ℝ → ℝ} (hodd : ∀ t, ψ (-t) = -ψ t) {g g' : SL2C} (h : SameFrame g g') :
    radialFactor ψ (quat g 0) = radialFactor ψ (quat g' 0) := by
  have hPe : ∀ t, radialFactor ψ (-t) = radialFactor ψ t := fun t => by
    have h1 : deriv ψ (-t) = deriv ψ t := by
      have h2 := deriv_comp_neg ψ t
      rw [show (fun x => ψ (-x)) = fun x => -ψ x from funext hodd, deriv.fun_neg] at h2
      linarith
    rw [radialFactor, radialFactor, h1, hodd]; ring
  rcases h.quat with e | e
  · rw [e]
  · rw [e]; exact hPe _

/-- **The integral over the part close to the identity** is an integer times `2π²`. The map `v` is given on an open set `Ω`, and only the points
of a compact set, up to `Γ`, have values close to the identity. -/
theorem exists_integral_cap {Γ : Subgroup SL2C} [Countable Γ] {D : Set (Fin 3 → ℝ)} (hD : D ⊆ upperHalfSpace)
    (h : IsFundamentalDomain Γ D hypVolume) (hfree : ∀ γ : Γ, ∀ p ∈ upperHalfSpace, γ • p = p → γ = 1)
    {Ω : Set (Fin 3 → ℝ)} (hΩ : IsOpen Ω) (hΩU : Ω ⊆ upperHalfSpace) (hΩΓ : ∀ γ : Γ, ∀ p, γ • p ∈ Ω ↔ p ∈ Ω)
    {u : (Fin 3 → ℝ) → SL2C} (hlift : ∀ p ∈ Ω, ∃ β, IsLift u p β) (hu : ∀ p ∈ Ω, IsUnitary (u p))
    (hinv : ∀ γ ∈ Γ, ∀ p ∈ Ω, SameFrame (u (γ • p)) (u p)) {K : Set (Fin 3 → ℝ)} (hK : IsCompact K) (hKΩ : K ⊆ Ω) {t₀ : ℝ} (ht₀ : 0 < t₀)
    (ht₀1 : t₀ < 1) (hcap : ∀ p ∈ Ω, t₀ < |quat (u p) 0| → ∃ γ : Γ, γ • p ∈ K)
    (hreg : ∀ p ∈ Ω, SameFrame (u p) 1 → ∀ β, IsLift u p β → density β p ≠ 0)
    {κ : (Fin 3 → ℝ) → ℂ} (hκ : ∀ p ∈ Ω, ∀ β, IsLift u p β → κ p = density β p) :
    ∃ ψ : ℝ → ℝ, ContDiff ℝ 1 ψ ∧ (∀ t, ψ (-t) = -ψ t) ∧ (∀ t, |t| ≤ t₀ → radialFactor ψ t = 1) ∧
      ∀ f : (Fin 3 → ℝ) → ℂ, (∀ p ∈ Ω, f p = ((1 - radialFactor ψ (quat (u p) 0) : ℝ) : ℂ) * κ p) → (∀ p ∈ upperHalfSpace, p ∉ Ω → f p = 0) →
        IntegrableOn f D ∧ ∃ n : ℤ, ∫ p in D, f p = n * (2 * Real.pi ^ 2 : ℝ) := by
  have hopen : IsOpen upperHalfSpace := isOpen_lt continuous_const (continuous_apply 2)
  have hUn : ∀ p ∈ Ω, ∀ᶠ q in 𝓝 p, IsUnitary (u q) := fun p hp => by
    filter_upwards [hΩ.mem_nhds hp] with q hq using hu q hq
  have hsq : ∀ {g g' : SL2C}, SameFrame g g' → quat g 0 ^ 2 = quat g' 0 ^ 2 := fun e => by
    rcases e.quat with e | e <;> simp [e]
  let O : Set (Fin 3 → ℝ) := {p | p ∈ Ω ∧ quat (u p) 0 ≠ 0}
  have hx : ∀ p ∈ Ω, ContinuousAt (fun q => quat (u q) 0 ^ 2) p := fun p hp => by
    obtain ⟨β, hβ⟩ := hlift p hp
    exact ((contDiffAt_quat hβ.contDiffAt 0).continuousAt.pow 2).congr (hβ.same.mono fun q hq => (hsq hq).symm)
  have hO : IsOpen O := isOpen_iff_mem_nhds.2 fun p ⟨hp, h0⟩ => by
    filter_upwards [hΩ.mem_nhds hp, (hx p hp).eventually_ne (pow_ne_zero 2 h0)] with q h1 h2 using ⟨h1, fun h3 => h2 (by simp [h3])⟩
  let G : (Fin 3 → ℝ) → Fin 3 → ℝ := fun p => gnomon (u p)
  have h0β : ∀ p ∈ O, ∀ β, IsLift u p β → quat (β p) 0 ≠ 0 := fun p hp β hβ h1 => hp.2 (by
    have := hsq hβ.same.self_of_nhds
    rw [h1] at this
    simpa using this)
  have hG : ContDiffOn ℝ 1 G O := fun p hp => by
    obtain ⟨β, hβ⟩ := hlift p hp.1
    exact ((hβ.density_eq_det (hUn p hp.1) (h0β p hp β hβ)).1.of_le (by norm_num)).contDiffWithinAt
  have hOΓ : ∀ γ : Γ, ∀ p ∈ O, γ • p ∈ O := fun γ p hp => ⟨(hΩΓ γ p).2 hp.1, fun h1 => hp.2 (by
    have := hsq (hinv γ γ.2 p hp.1)
    rw [show quat (u ((γ : SL2C) • p)) 0 = 0 from h1] at this
    simpa using this.symm)⟩
  have hGΓ : ∀ γ : Γ, ∀ p ∈ O, G (γ • p) = G p := fun γ p hp => (hinv γ γ.2 p hp.1).gnomon
  have hone : quat (1 : SL2C) 0 = 1 := by rw [quat_one]; rfl
  have hgone : gnomon (1 : SL2C) = 0 := by
    funext i; simp only [gnomon, quat_one]; fin_cases i <;> simp [QOU.Core.SphereForm.tail]
  -- a point with a small image is in the cap
  obtain ⟨δ₀, hδ₀, hδ₀t⟩ : ∃ δ₀ : ℝ, 0 < δ₀ ∧ t₀ ^ 2 * (1 + 3 * δ₀ ^ 2) < 1 := by
    have h1 : ContinuousAt (fun δ : ℝ => t₀ ^ 2 * (1 + 3 * δ ^ 2)) 0 := by fun_prop
    have h2 : ∀ᶠ δ in 𝓝[>] (0 : ℝ), t₀ ^ 2 * (1 + 3 * δ ^ 2) < 1 :=
      (h1.eventually_lt continuousAt_const (by show t₀ ^ 2 * (1 + 3 * (0 : ℝ) ^ 2) < 1; nlinarith)).filter_mono nhdsWithin_le_nhds
    obtain ⟨δ, h3, h4⟩ := (h2.and self_mem_nhdsWithin).exists
    exact ⟨δ, h4, h3⟩
  let K' : Set (Fin 3 → ℝ) := K ∩ (fun q => quat (u q) 0 ^ 2) ⁻¹' Ici (t₀ ^ 2)
  have hK' : IsCompact K' := hK.of_isClosed_subset
    (ContinuousOn.preimage_isClosed_of_isClosed (fun p hp => (hx p (hKΩ hp)).continuousWithinAt) hK.isClosed isClosed_Ici) inter_subset_left
  have hK'O : K' ⊆ O := fun p hp => ⟨hKΩ hp.1, fun h1 => by
    have h2 : t₀ ^ 2 ≤ quat (u p) 0 ^ 2 := hp.2
    rw [h1] at h2; nlinarith⟩
  have hcpt : ∀ p ∈ O, ‖G p‖ < δ₀ → ∃ γ : Γ, γ • p ∈ K' := fun p hp hlt => by
    have h1 := (hu p hp.1).gnomon_sq hp.2
    have h2 : ∀ i, gnomon (u p) i ^ 2 ≤ δ₀ ^ 2 := fun i => by
      rw [← sq_abs]; exact pow_le_pow_left₀ (abs_nonneg _) ((norm_le_pi_norm (G p) i).trans hlt.le) 2
    have h3 : t₀ ^ 2 < quat (u p) 0 ^ 2 := by
      have h4 : 0 < quat (u p) 0 ^ 2 := by have := hp.2; positivity
      have h5 : quat (u p) 0 ^ 2 * (1 + 3 * δ₀ ^ 2) ≥ 1 := by nlinarith [h2 0, h2 1, h2 2]
      by_contra hc
      have h6 : quat (u p) 0 ^ 2 * (1 + 3 * δ₀ ^ 2) ≤ t₀ ^ 2 * (1 + 3 * δ₀ ^ 2) := mul_le_mul_of_nonneg_right (not_lt.1 hc) (by positivity)
      linarith
    obtain ⟨γ, hγ⟩ := hcap p hp.1 (by rw [← abs_of_pos ht₀]; exact sq_lt_sq.1 h3)
    refine ⟨γ, hγ, ?_⟩
    show t₀ ^ 2 ≤ quat (u (γ • p)) 0 ^ 2
    rw [show quat (u (γ • p)) 0 ^ 2 = quat (u p) 0 ^ 2 from hsq (hinv γ γ.2 p hp.1)]
    exact h3.le
  have hreg' : ∀ p ∈ O, G p = 0 → (fderiv ℝ G p).det ≠ 0 := fun p hp h0 hd => by
    obtain ⟨β, hβ⟩ := hlift p hp.1
    have h1 : SameFrame (u p) 1 := (hu p hp.1).sameFrame_of_gnomon IsUnitary.one hp.2 (by rw [hone]; exact one_ne_zero) (h0.trans hgone.symm)
    refine hreg p hp.1 h1 β hβ ?_
    rw [(hβ.density_eq_det (hUn p hp.1) (h0β p hp β hβ)).2, show (fderiv ℝ (fun q => gnomon (u q)) p).det = 0 from hd]
    simp
  obtain ⟨δ, hδ, n, hn⟩ := exists_degree hD h hfree hO (fun p hp => hΩU hp.1) hOΓ hG hGΓ hK' hK'O hδ₀ hcpt hreg'
  -- the primitive outside a neighbourhood of the identity
  have ht1' : (√(1 + δ ^ 2))⁻¹ < 1 := inv_lt_one_of_one_lt₀ (Real.lt_sqrt_of_sq_lt (by nlinarith [pow_pos hδ 2]))
  obtain ⟨t₁, ht₁⟩ : ∃ t₁, t₁ = max t₀ (√(1 + δ ^ 2))⁻¹ := ⟨_, rfl⟩
  have ht : 0 < t₁ := by rw [ht₁]; exact ht₀.trans_le (le_max_left _ _)
  have ht1 : t₁ < 1 := by rw [ht₁]; exact max_lt ht₀1 ht1'
  obtain ⟨ψ, P, Φ, hψ, hodd, hP, hP1, hΦ, hΦ1, hΦ0, hΦd⟩ := exists_radialPrimitive ht ht1
  have hψ1 : ContDiff ℝ 1 ψ := hψ.of_le (by simp)
  have hPr : P = radialFactor ψ := funext hP
  have hPc : Continuous P := by
    rw [show P = fun t => 3 * t * ψ t - (1 - t ^ 2) * deriv ψ t from funext hP]
    exact ((continuous_const.mul continuous_id).mul hψ.continuous).sub ((continuous_const.sub (continuous_id.pow 2)).mul
      (hψ1.continuous_deriv le_rfl))
  have hPq : ∀ {g g' : SL2C}, SameFrame g g' → P (quat g 0) = P (quat g' 0) := fun e => by rw [hPr]; exact radialFactor_quat hodd e
  have hPe : ∀ t, P (-t) = P t := fun t => by
    have h1 : deriv ψ (-t) = deriv ψ t := by
      have h2 := deriv_comp_neg ψ t
      rw [show (fun x => ψ (-x)) = fun x => -ψ x from funext hodd, deriv.fun_neg] at h2
      linarith
    rw [hP, hP, h1, hodd]; ring
  refine ⟨ψ, hψ1, hodd, fun t h1 => by rw [← hPr]; exact hP1 t (h1.trans (by rw [ht₁]; exact le_max_left _ _)), fun f hf hf0 => ?_⟩
  rw [← hPr] at hf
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
  have hκinv : ∀ γ : Γ, ∀ p ∈ Ω, ((γ • p) 2 : ℂ) ^ 3 * κ (γ • p) = (p 2 : ℂ) ^ 3 * κ p := fun γ p hp => by
    obtain ⟨β, hβ⟩ := hlift p hp
    obtain ⟨β', hβ'⟩ := hlift _ ((hΩΓ γ p).2 hp)
    rw [hκ p hp β hβ, hκ _ ((hΩΓ γ p).2 hp) β' hβ']
    exact density_smul_of_lift (hΩU hp) hβ hβ' (by filter_upwards [hΩ.mem_nhds hp] with q hq using hinv γ γ.2 q hq)
  have hfK : ∀ p ∈ upperHalfSpace, f p ≠ 0 → ∃ γ : Γ, γ • p ∈ K := fun p hp h0 => by
    have hpΩ : p ∈ Ω := by_contra fun h1 => h0 (hf0 p hp h1)
    refine hcap p hpΩ (not_le.1 fun h1 => h0 ?_)
    rw [hf p hpΩ, hP1 _ (h1.trans (by rw [ht₁]; exact le_max_left _ _))]; simp
  have hfi : IntegrableOn f D := by
    refine integrableOn_of_support hD h (fun p hp => ContinuousAt.continuousWithinAt ?_) (fun γ p hp => ?_) hK (hKΩ.trans hΩU) hfK
    · by_cases hpΩ : p ∈ Ω
      · obtain ⟨β, hβ⟩ := hlift p hpΩ
        have h1 : ContinuousAt (fun q => ((1 - P (quat (β q) 0) : ℝ) : ℂ) * density β q) p :=
          (Complex.continuous_ofReal.continuousAt.comp (continuousAt_const.sub (hPc.continuousAt.comp
            (contDiffAt_quat hβ.contDiffAt 0).continuousAt))).mul (continuousAt_density hβ.contDiffAt)
        refine h1.congr ?_
        filter_upwards [hΩ.mem_nhds hpΩ, hβ.eventually, hβ.same] with q h2 h3 h4
        rw [hf q h2, hκ q h2 β h3, hPq h4]
      · have h1 : ∀ γ : Γ, γ • p ∉ K := fun γ h2 => hpΩ ((hΩΓ γ p).1 (hKΩ h2))
        refine (continuousAt_const (y := (0 : ℂ))).congr ?_
        filter_upwards [eventually_smul_notMem h hK (hKΩ.trans hΩU) hp h1, hopen.mem_nhds hp] with q h2 h3
        by_contra h4
        obtain ⟨γ, h5⟩ := hfK q h3 fun h5 => h4 h5.symm
        exact h2 γ h5
    · by_cases hpΩ : p ∈ Ω
      · rw [hf p hpΩ, hf _ ((hΩΓ γ p).2 hpΩ), show P (quat (u (γ • p)) 0) = P (quat (u p) 0) from hPq (hinv γ γ.2 p hpΩ)]
        linear_combination ((1 - P (quat (u p) 0) : ℝ) : ℂ) * hκinv γ p hpΩ
      · rw [hf0 p hp hpΩ, show f (γ • p) = 0 from hf0 _ ((mobiusSMul_mem_iff (γ : SL2C) p).2 hp) fun h1 => hpΩ ((hΩΓ γ p).1 h1)]; simp
  refine ⟨hfi, ?_⟩
  have hhδ' : ∀ y : Fin 3 → ℝ, δ ≤ ‖y‖ → |height y| ≤ t₁ := fun y hy => (hhδ y hy).trans (by rw [ht₁]; exact le_max_right _ _)
  have hmain := hn (fun y => (1 - P (height y)) * height y ^ 4) ((continuous_const.sub (hPc.comp hhc)).mul (hhc.pow 4))
    (fun y hy => by show (1 - P (height y)) * height y ^ 4 = 0; rw [hP1 _ (hhδ' y hy), sub_self, zero_mul]) (fun p => -f p / 2) (fun p hp => ?_) (fun p hp hpO => ?_)
  · have e1 : ∫ p in D, -f p / 2 = -(∫ p in D, f p) / 2 := by rw [integral_div, integral_neg]
    have e2 : ∫ y : Fin 3 → ℝ, (1 - P (height y)) * height y ^ 4 = Real.pi ^ 2 := by
      refine (integral_radial (Q := fun t => 1 - P t) ht (continuous_const.sub hPc) (fun t h1 => ?_) hΦ hΦ0 hΦd).trans ?_
      · show 1 - P t = 0
        rw [hP1 t h1, sub_self]
      · rw [hΦ1]; ring
    have e3 : -(∫ p in D, f p) / 2 = n * ((∫ y : Fin 3 → ℝ, (1 - P (height y)) * height y ^ 4 : ℝ) : ℂ) := e1.symm.trans hmain
    rw [e2] at e3
    refine ⟨-n, ?_⟩
    push_cast at e3 ⊢
    linear_combination -2 * e3
  · obtain ⟨β, hβ⟩ := hlift p hp.1
    have h1 := (hβ.density_eq_det (hUn p hp.1) (h0β p hp β hβ)).2
    have h2 : quat (β p) 0 ^ 4 = quat (u p) 0 ^ 4 := by
      have := hsq hβ.same.self_of_nhds
      linear_combination -(quat (β p) 0 ^ 2 + quat (u p) 0 ^ 2) * this
    show -f p / 2 = (((1 - P (height (G p))) * height (G p) ^ 4 * (fderiv ℝ G p).det : ℝ) : ℂ)
    rw [hf p hp.1, (hhG p hp).1, (hhG p hp).2, hκ p hp.1 β hβ, h1, h2, show fderiv ℝ G p = fderiv ℝ (fun q => gnomon (u q)) p from rfl]
    push_cast; ring
  · show -f p / 2 = 0
    by_cases hpΩ : p ∈ Ω
    · have h1 : quat (u p) 0 = 0 := by_contra fun h1 => hpO ⟨hpΩ, h1⟩
      rw [hf p hpΩ, h1, hP1 0 (by rw [abs_zero]; exact ht.le)]; simp
    · rw [hf0 p hp hpΩ]; simp

end QOU.HyperbolicVolume.Neumann
