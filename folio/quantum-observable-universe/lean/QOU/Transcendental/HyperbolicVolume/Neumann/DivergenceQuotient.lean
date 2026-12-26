import QOU.Transcendental.HyperbolicVolume.Neumann.IntegralUnfold
import QOU.Transcendental.HyperbolicVolume.Neumann.PoincareExtJacobian
import QOU.Transcendental.MassTheory.HyperbolicManifoldVolume.FundamentalDomainVolume
import Mathlib.Analysis.Calculus.LineDeriv.IntegrationByParts

/-!
# The divergence theorem on `ℍ³/Γ`

A 2-form `ω` on `ℍ³` is given by a vector field `W`, with `dω = div W · dx dy dt`. If `ω` is invariant under `Γ` and its support is compact
modulo `Γ`, then the integral of `dω` over a fundamental domain is zero.

The proof uses a function `χ` whose translates sum to `1`. The integral over the fundamental domain is the integral of `d(χ ω)` over `ℍ³`,
because the translates of `dχ ∧ ω` sum to `d1 ∧ ω = 0`.

Archimedean step: T3 setIntegral_div_eq_zero
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory Set Filter Topology
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume
open QOU.Archimedean.HyperbolicMobius

attribute [local instance] mobiusAction

/-- The divergence of a vector field. -/
noncomputable def div (W : (Fin 3 → ℝ) → Fin 3 → ℂ) (p : Fin 3 → ℝ) : ℂ := ∑ i, fderiv ℝ (fun q => W q i) p (Pi.single i 1)

/-- The 2-form of the vector field `W` is invariant under `Γ`. -/
def IsInvariantField (Γ : Subgroup SL2C) (W : (Fin 3 → ℝ) → Fin 3 → ℂ) : Prop :=
  ∀ γ ∈ Γ, ∀ p ∈ upperHalfSpace, ∀ i, ((γ • p) 2 : ℂ) ^ 3 * W (γ • p) i =
    (p 2 : ℂ) ^ 3 * ∑ j, (fderiv ℝ (fun q => γ • q) p (Pi.single j 1) i : ℂ) * W p j

/-- The integral of the divergence of a field with compact support is zero. -/
theorem integral_div_eq_zero {W : (Fin 3 → ℝ) → Fin 3 → ℂ} (hW : ∀ i, ContDiff ℝ 1 fun q => W q i)
    (hc : ∀ i, HasCompactSupport fun q => W q i) : Integrable (div W) ∧ ∫ p, div W p = 0 := by
  have h1 : ∀ i, Integrable fun p => fderiv ℝ (fun q => W q i) p (Pi.single i 1) := fun i =>
    (((hW i).continuous_fderiv le_rfl).clm_apply continuous_const).integrable_of_hasCompactSupport ((hc i).fderiv_apply ℝ _)
  refine ⟨integrable_finset_sum _ fun i _ => h1 i, (integral_finset_sum _ fun i _ => h1 i).trans (Finset.sum_eq_zero fun i _ => ?_)⟩
  have := integral_mul_fderiv_eq_neg_fderiv_mul_of_integrable (μ := volume) (f := fun _ : Fin 3 → ℝ => (1 : ℂ)) (g := fun q => W q i)
    (v := Pi.single i 1) (by simp) (by simpa using h1 i) (by simpa using (hW i).continuous.integrable_of_hasCompactSupport (hc i))
    (differentiable_const _) ((hW i).differentiable le_rfl)
  simpa using this

/-- The divergence of `χ W` at the image of `p` under a map `φ` for which the 2-form of `W` is invariant. -/
theorem div_mul_comp {χ : (Fin 3 → ℝ) → ℝ} {W : (Fin 3 → ℝ) → Fin 3 → ℂ} {φ : (Fin 3 → ℝ) → Fin 3 → ℝ} {p : Fin 3 → ℝ} {c c' : ℂ}
    (hφ : DifferentiableAt ℝ φ p) (hχ : DifferentiableAt ℝ χ (φ p)) (hW : ∀ i, DifferentiableAt ℝ (fun q => W q i) (φ p))
    (h : ∀ i, c' * W (φ p) i = c * ∑ j, (fderiv ℝ φ p (Pi.single j 1) i : ℂ) * W p j) (h' : c' * div W (φ p) = c * div W p) :
    c' * div (fun q i => (χ q : ℂ) * W q i) (φ p) = (χ (φ p) : ℂ) * (c * div W p) +
      c * ∑ j, (fderiv ℝ (fun q => χ (φ q)) p (Pi.single j 1) : ℂ) * W p j := by
  have e1 : ∀ i, fderiv ℝ (fun q => (χ q : ℂ) * W q i) (φ p) (Pi.single i 1) = (χ (φ p) : ℂ) * fderiv ℝ (fun q => W q i) (φ p) (Pi.single i 1) +
      (fderiv ℝ χ (φ p) (Pi.single i 1) : ℂ) * W (φ p) i := fun i => by
    have h1 : HasFDerivAt (fun q => (χ q : ℂ)) (Complex.ofRealCLM.comp (fderiv ℝ χ (φ p))) (φ p) :=
      Complex.ofRealCLM.hasFDerivAt.comp _ hχ.hasFDerivAt
    refine (congrArg (fun T : (Fin 3 → ℝ) →L[ℝ] ℂ => T (Pi.single i 1)) (h1.mul (hW i).hasFDerivAt).fderiv).trans ?_
    simp [mul_comm]
  have e2 : div (fun q i => (χ q : ℂ) * W q i) (φ p) = (χ (φ p) : ℂ) * div W (φ p) +
      ∑ i, (fderiv ℝ χ (φ p) (Pi.single i 1) : ℂ) * W (φ p) i := by
    simp only [div, e1, Finset.sum_add_distrib, Finset.mul_sum]
  have e3 : ∀ j, (fderiv ℝ (fun q => χ (φ q)) p (Pi.single j 1) : ℂ) =
      ∑ i, (fderiv ℝ φ p (Pi.single j 1) i : ℂ) * fderiv ℝ χ (φ p) (Pi.single i 1) := fun j => by
    have : fderiv ℝ (fun q => χ (φ q)) p = (fderiv ℝ χ (φ p)).comp (fderiv ℝ φ p) := (hχ.hasFDerivAt.comp p hφ.hasFDerivAt).fderiv
    rw [this, ContinuousLinearMap.comp_apply]
    generalize fderiv ℝ φ p (Pi.single j 1) = v
    conv_lhs => rw [show v = ∑ m, v m • (Pi.single m 1 : Fin 3 → ℝ) from by ext t; simp [Finset.sum_apply, Pi.single_apply]]
    rw [map_sum]
    push_cast
    exact Finset.sum_congr rfl fun m _ => by rw [map_smul, smul_eq_mul]; push_cast; rfl
  rw [e2, mul_add, mul_left_comm, h', Finset.mul_sum]
  congr 1
  calc _ = ∑ i, (fderiv ℝ χ (φ p) (Pi.single i 1) : ℂ) * (c' * W (φ p) i) := Finset.sum_congr rfl fun i _ => by ring
    _ = _ := by
        simp only [h, e3, Fin.sum_univ_three]
        ring

/-- **The divergence theorem on `ℍ³/Γ`.** `χ` is a function whose translates sum to `1`, locally a finite sum, and `K` is a compact set
whose translates contain the support of `W`. -/
theorem setIntegral_div_eq_zero {Γ : Subgroup SL2C} [Countable Γ] {D : Set (Fin 3 → ℝ)} (hD : D ⊆ upperHalfSpace)
    (h : IsFundamentalDomain Γ D hypVolume) {W : (Fin 3 → ℝ) → Fin 3 → ℂ} (hW : ∀ i, ContDiffOn ℝ 1 (fun q => W q i) upperHalfSpace)
    (hinv : IsInvariantField Γ W)
    (hdiv : ∀ γ ∈ Γ, ∀ p ∈ upperHalfSpace, ((γ • p) 2 : ℂ) ^ 3 * div W (γ • p) = (p 2 : ℂ) ^ 3 * div W p)
    {K : Set (Fin 3 → ℝ)} (hK : IsCompact K) (hKU : K ⊆ upperHalfSpace)
    (hsupp : ∀ p ∈ upperHalfSpace, W p ≠ 0 → ∃ γ ∈ Γ, γ • p ∈ K)
    {χ : (Fin 3 → ℝ) → ℝ} (hχ : ContDiffOn ℝ 1 χ upperHalfSpace)
    (hfin : ∀ p ∈ upperHalfSpace, ∃ V ∈ 𝓝 p, {γ : Γ | ∃ q ∈ V, q ∈ upperHalfSpace ∧ χ (γ⁻¹ • q) ≠ 0}.Finite)
    (hsum : ∀ p ∈ upperHalfSpace, ∑ᶠ γ : Γ, χ (γ⁻¹ • p) = 1) : ∫ p in D, div W p = 0 := by
  have hopen : IsOpen upperHalfSpace := isOpen_lt continuous_const (continuous_apply 2)
  have hdiff : ∀ (γ : SL2C), ∀ p ∈ upperHalfSpace, DifferentiableAt ℝ (fun q => γ • q) p := fun γ p hp => by
    obtain ⟨L, hL, -⟩ := hasFDerivAt_poincareExt γ.2 p hp
    refine (hL.congr_of_eventuallyEq (f₁ := fun q => γ • q) ?_).differentiableAt
    filter_upwards [hopen.mem_nhds hp] with q hq using mobiusSMul_of_mem hq
  have hmem : ∀ (γ : SL2C) (p : Fin 3 → ℝ), γ • p ∈ upperHalfSpace ↔ p ∈ upperHalfSpace := fun γ p => mobiusSMul_mem_iff γ p
  -- `χ W` has compact support
  obtain ⟨S, hS, hSU, hSW⟩ : ∃ S, IsCompact S ∧ S ⊆ upperHalfSpace ∧ ∀ p ∈ upperHalfSpace, p ∉ S → ∀ i, (χ p : ℂ) * W p i = 0 := by
    choose! V hV hVf using hfin
    obtain ⟨t, htK, ht⟩ := hK.elim_nhds_subcover V fun p hp => hV p (hKU hp)
    have hG : (⋃ p ∈ t, {γ : Γ | ∃ q ∈ V p, q ∈ upperHalfSpace ∧ χ (γ⁻¹ • q) ≠ 0}).Finite :=
      t.finite_toSet.biUnion fun p hp => hVf p (hKU (htK p hp))
    refine ⟨⋃ γ ∈ hG.toFinset, (fun q => (γ⁻¹ : Γ) • q) '' K, hG.toFinset.isCompact_biUnion fun γ _ => hK.image_of_continuousOn
      fun q hq => (hdiff (γ⁻¹ : Γ) q (hKU hq)).continuousAt.continuousWithinAt, ?_, fun p hp hpS i => ?_⟩
    · refine iUnion₂_subset fun γ _ => ?_
      rintro _ ⟨q, hq, rfl⟩
      exact (hmem _ q).2 (hKU hq)
    · by_contra hne
      obtain ⟨h1, h2⟩ := mul_ne_zero_iff.1 hne
      obtain ⟨γ, hγ, hγp⟩ := hsupp p hp fun h0 => h2 (congrFun h0 i)
      obtain ⟨q, hq, hqV⟩ := mem_iUnion₂.1 (ht hγp)
      refine hpS (mem_iUnion₂.2 ⟨⟨γ, hγ⟩, hG.mem_toFinset.2 (mem_iUnion₂.2 ⟨q, hq, γ • p, hqV, hKU hγp, ?_⟩), γ • p, hγp, ?_⟩)
      · show χ ((⟨γ, hγ⟩ : Γ)⁻¹ • ((⟨γ, hγ⟩ : Γ) • p)) ≠ 0
        rw [inv_smul_smul]
        exact_mod_cast h1
      · exact inv_smul_smul (⟨γ, hγ⟩ : Γ) p
  let P : (Fin 3 → ℝ) → Fin 3 → ℂ := fun p i => upperHalfSpace.indicator (fun q => (χ q : ℂ) * W q i) p
  have hP0 : ∀ i, ∀ p ∉ S, P p i = 0 := fun i p hp => by
    by_cases hpU : p ∈ upperHalfSpace
    · exact (indicator_of_mem hpU _).trans (hSW p hpU hp i)
    · exact indicator_of_notMem hpU _
  have hPc : ∀ i, HasCompactSupport fun q => P q i := fun i => HasCompactSupport.intro hS (hP0 i)
  have hPe : ∀ i, ∀ p ∈ upperHalfSpace, (fun q => P q i) =ᶠ[𝓝 p] fun q => (χ q : ℂ) * W q i := fun i p hp => by
    filter_upwards [hopen.mem_nhds hp] with q hq using indicator_of_mem hq _
  have hχc : ContDiffOn ℝ 1 (fun q => (χ q : ℂ)) upperHalfSpace := Complex.ofRealCLM.contDiff.comp_contDiffOn hχ
  have hPd : ∀ i, ContDiff ℝ 1 fun q => P q i := fun i => contDiff_iff_contDiffAt.2 fun p => by
    by_cases hpU : p ∈ upperHalfSpace
    · exact ((hχc.mul (hW i)).contDiffAt (hopen.mem_nhds hpU)).congr_of_eventuallyEq (hPe i p hpU)
    · refine (contDiffAt_const (c := (0 : ℂ))).congr_of_eventuallyEq ?_
      filter_upwards [hS.isClosed.isOpen_compl.mem_nhds fun h => hpU (hSU h)] with q hq using hP0 i q hq
  obtain ⟨i1, i2⟩ := integral_div_eq_zero hPd hPc
  have hdivP0 : ∀ p ∉ upperHalfSpace, div P p = 0 := fun p hp => Finset.sum_eq_zero fun i _ => by
    have : (fun q => P q i) =ᶠ[𝓝 p] fun _ => 0 := by
      filter_upwards [hS.isClosed.isOpen_compl.mem_nhds fun h => hp (hSU h)] with q hq using hP0 i q hq
    rw [this.fderiv_eq]; simp
  let f : (Fin 3 → ℝ) → ℂ := fun p => (p 2 : ℂ) ^ 3 * div P p
  let F : (Fin 3 → ℝ) → ℂ := fun p => (p 2 : ℂ) ^ 3 * div W p
  have hlt : ∀ᵐ p ∂(volume : Measure (Fin 3 → ℝ)), hypDensity p < ⊤ := Eventually.of_forall fun p => ENNReal.ofReal_lt_top
  have hdens : ∀ (g : (Fin 3 → ℝ) → ℂ), ∀ p ∈ upperHalfSpace, (hypDensity p).toReal • ((p 2 : ℂ) ^ 3 * g p) = g p := fun g p hp => by
    have h5 : (0 : ℝ) < p 2 := hp
    have h6 : (p 2 : ℂ) ≠ 0 := by exact_mod_cast h5.ne'
    rw [hypDensity, ENNReal.toReal_ofReal (by positivity), Complex.real_smul]
    push_cast
    field_simp
  have hfP : (fun p => (hypDensity p).toReal • f p) = div P := funext fun p => by
    by_cases hp : p ∈ upperHalfSpace
    · exact hdens _ p hp
    · simp [f, hdivP0 p hp]
  have hfi : Integrable f hypVolume := by
    rw [hypVolume, integrable_withDensity_iff_integrable_smul' measurable_hypDensity hlt, hfP]
    exact i1
  have hf0 : ∫ p, f p ∂hypVolume = 0 := by
    rw [hypVolume, integral_withDensity_eq_integral_toReal_smul measurable_hypDensity hlt, hfP, i2]
  have hFD : ∫ p in D, div W p = ∫ p in D, F p ∂hypVolume := by
    rw [hypVolume, restrict_withDensity' D, integral_withDensity_eq_integral_toReal_smul measurable_hypDensity (ae_restrict_of_ae hlt)]
    refine integral_congr_ae ?_
    filter_upwards [ae_restrict_of_ae_restrict_of_subset hD (ae_restrict_mem measurableSet_upperHalfSpace)] with p hp
      using (hdens _ p hp).symm
  have hae : ∀ᵐ p ∂(hypVolume.restrict D), p ∈ upperHalfSpace :=
    ae_restrict_of_ae_restrict_of_subset hD (ae_restrict_mem measurableSet_upperHalfSpace)
  rw [hFD, ← hf0]
  refine (integral_eq_setIntegral_of_hasSum h hfi (hae.mono fun p hp => ?_)).symm
  -- the sum of the translates at `p`
  obtain ⟨V, hV, hVf⟩ := hfin p hp
  have hz : ∀ γ : Γ, γ ∉ hVf.toFinset → (fun q => χ (γ⁻¹ • q)) =ᶠ[𝓝 p] fun _ => 0 := fun γ hγ => by
    filter_upwards [hV, hopen.mem_nhds hp] with q hq hqU
    by_contra hne
    exact hγ (hVf.mem_toFinset.2 ⟨q, hq, hqU, hne⟩)
  have hχd : ∀ γ : Γ, DifferentiableAt ℝ (fun q => χ (γ⁻¹ • q)) p := fun γ =>
    ((hχ.differentiableOn le_rfl).differentiableAt (hopen.mem_nhds ((hmem _ p).2 hp))).comp p (hdiff (γ⁻¹ : Γ) p hp)
  have hs1 : (fun q => ∑ γ ∈ hVf.toFinset, χ (γ⁻¹ • q)) =ᶠ[𝓝 p] fun _ => 1 := by
    filter_upwards [hV, hopen.mem_nhds hp] with q hq hqU
    rw [← hsum q hqU]
    exact (finsum_eq_sum_of_support_subset _ fun γ hγ => hVf.mem_toFinset.2 ⟨q, hq, hqU, hγ⟩).symm
  have hs2 : ∑ γ ∈ hVf.toFinset, fderiv ℝ (fun q => χ (γ⁻¹ • q)) p = 0 := by
    rw [← fderiv_fun_sum fun γ _ => hχd γ, hs1.fderiv_eq]; simp
  have key : ∀ γ : Γ, f (γ⁻¹ • p) = (χ (γ⁻¹ • p) : ℂ) * F p +
      (p 2 : ℂ) ^ 3 * ∑ j, (fderiv ℝ (fun q => χ (γ⁻¹ • q)) p (Pi.single j 1) : ℂ) * W p j := fun γ => by
    have hy : (γ⁻¹ • p : Fin 3 → ℝ) ∈ upperHalfSpace := (hmem _ p).2 hp
    have e : div P (γ⁻¹ • p) = div (fun q i => (χ q : ℂ) * W q i) (γ⁻¹ • p) :=
      Finset.sum_congr rfl fun i _ => by rw [(hPe i _ hy).fderiv_eq]
    show (((γ⁻¹ • p : Fin 3 → ℝ) 2 : ℝ) : ℂ) ^ 3 * div P (γ⁻¹ • p) = _
    rw [e]
    exact div_mul_comp (φ := fun q => γ⁻¹ • q) (hdiff (γ⁻¹ : Γ) p hp) ((hχ.differentiableOn le_rfl).differentiableAt (hopen.mem_nhds hy))
      (fun i => ((hW i).differentiableOn le_rfl).differentiableAt (hopen.mem_nhds hy)) (hinv (γ⁻¹ : Γ) (γ⁻¹).2 p hp)
      (hdiv (γ⁻¹ : Γ) (γ⁻¹).2 p hp)
  have hsupp' : ∀ γ : Γ, γ ∉ hVf.toFinset → f (γ⁻¹ • p) = 0 := fun γ hγ => by
    have h0 : χ (γ⁻¹ • p) = 0 := (hz γ hγ).self_of_nhds
    rw [key, (hz γ hγ).fderiv_eq, h0]; simp
  have hval : ∑ γ ∈ hVf.toFinset, f (γ⁻¹ • p) = F p := by
    simp only [key, Finset.sum_add_distrib, ← Finset.sum_mul, ← Finset.mul_sum]
    have h1 : ∑ γ ∈ hVf.toFinset, (χ (γ⁻¹ • p) : ℂ) = 1 := by exact_mod_cast hs1.self_of_nhds
    rw [h1, one_mul, Finset.sum_comm]
    simp only [← Finset.sum_mul]
    have h2 : ∀ j, ∑ γ ∈ hVf.toFinset, (fderiv ℝ (fun q => χ (γ⁻¹ • q)) p (Pi.single j 1) : ℂ) = 0 := fun j => by
      have := congrArg (fun T : (Fin 3 → ℝ) →L[ℝ] ℝ => T (Pi.single j 1)) hs2
      simp only [ContinuousLinearMap.sum_apply, ContinuousLinearMap.zero_apply] at this
      exact_mod_cast this
    simp [h2]
  rw [← hval]
  exact hasSum_sum_of_ne_finset_zero hsupp'

end QOU.HyperbolicVolume.Neumann
