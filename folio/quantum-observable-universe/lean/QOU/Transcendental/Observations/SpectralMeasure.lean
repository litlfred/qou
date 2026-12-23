import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Basic
import Mathlib.Analysis.CStarAlgebra.ContinuousLinearMap
import Mathlib.MeasureTheory.Integral.RieszMarkovKakutani.Real
import Mathlib.MeasureTheory.Integral.DominatedConvergence

/-!
# The spectral measure of a bounded self-adjoint operator

`K` is a bounded self-adjoint operator on a complex Hilbert space and `x` a vector. `IsSpectral K x ν`
says that `ν` is a finite measure on `ℝ`, carried by a bounded set, with
`∫ f dν = ⟨x, f(K) x⟩` for every continuous `f`, where `f(K)` is Mathlib's continuous functional
calculus.

* `exists_isSpectral`: it exists (Riesz–Markov–Kakutani);
* `norm_cfc_sq`: `‖f(K) x‖² = ∫ f² dν`; so `ν` has total mass `‖x‖²`: no state is missing;
* `atom`: the mass of a point `t` is `‖e‖²`, for `e` the part of `x` in the eigenspace of `t`;
* `gap`: `ν` has no mass near a `t` at which `K − t` is bounded below;
* `ae_nonneg`: a lower bound `a‖v‖² + b⟨v, K v⟩ ≥ 0` for all `v` gives `a + b s ≥ 0` for `ν`-almost
  every `s`.

Archimedean step: T3 exists_isSpectral
-/

set_option autoImplicit false

namespace QOU.Transcendental.Observations.SpectralMeasure

open MeasureTheory Filter Topology Set InnerProductSpace
open scoped CompactlySupported

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℂ V] [CompleteSpace V]
  {K : V →L[ℂ] V} {x : V} {ν : Measure ℝ}

local notation "⟪" x ", " y "⟫" => inner ℂ x y

/-- `ν` is the spectral measure of `K` at the vector `x`. -/
structure IsSpectral (K : V →L[ℂ] V) (x : V) (ν : Measure ℝ) : Prop where
  finite : IsFiniteMeasure ν
  bounded : ∃ M : ℝ, ∀ᵐ s ∂ν, |s| ≤ M
  integral_eq : ∀ f : ℝ → ℝ, Continuous f → ∫ s, f s ∂ν = (⟪x, cfc f K x⟫).re

theorem cfc_adj (f : ℝ → ℝ) (u v : V) : ⟪cfc f K u, v⟫ = ⟪u, cfc f K v⟫ := by
  have h : IsSelfAdjoint (cfc f K) := cfc_predicate f K
  exact h.isSymmetric u v

theorem cfc_mul_apply {f g : ℝ → ℝ} (hf : Continuous f) (hg : Continuous g) (u : V) :
    cfc f K (cfc g K u) = cfc (fun s => f s * g s) K u := by
  rw [cfc_mul f g K hf.continuousOn hg.continuousOn]; rfl

/-- **Existence of the spectral measure.** -/
theorem exists_isSpectral (hK : IsSelfAdjoint K) (x : V) : ∃ ν : Measure ℝ, IsSpectral K x ν := by
  haveI : CompactSpace (spectrum ℝ K) := isCompact_iff_compactSpace.1 (spectrum.isCompact K)
  let Λ₀ : C_c(spectrum ℝ K, ℝ) →ₗ[ℝ] ℝ :=
    { toFun := fun f => (⟪x, cfcHom hK f.toContinuousMap x⟫).re
      map_add' := fun f g => by
        have : (f + g).toContinuousMap = f.toContinuousMap + g.toContinuousMap := rfl
        rw [this, map_add, ContinuousLinearMap.add_apply, inner_add_right, Complex.add_re]
      map_smul' := fun r f => by
        have : (r • f).toContinuousMap = r • f.toContinuousMap := rfl
        rw [this, map_smul, ContinuousLinearMap.smul_apply, RingHom.id_apply, smul_eq_mul,
          ← Complex.coe_smul, inner_smul_right, Complex.re_ofReal_mul] }
  let Λ : C_c(spectrum ℝ K, ℝ) →ₚ[ℝ] ℝ := PositiveLinearMap.mk₀ Λ₀ (by
    intro f hf
    let g : C(spectrum ℝ K, ℝ) := ⟨fun s => √(f s), f.continuous.sqrt⟩
    have hg : f.toContinuousMap = g * g := by
      ext s; exact (Real.mul_self_sqrt (hf s)).symm
    have hs : IsSelfAdjoint (cfcHom hK g) := cfcHom_predicate hK g
    show 0 ≤ (⟪x, cfcHom hK f.toContinuousMap x⟫).re
    have h1 : ⟪cfcHom hK g x, cfcHom hK g x⟫ = ⟪x, cfcHom hK g (cfcHom hK g x)⟫ :=
      hs.isSymmetric x _
    rw [hg, map_mul, ContinuousLinearMap.mul_apply, ← h1]
    exact inner_self_nonneg (𝕜 := ℂ))
  let ρ := RealRMK.rieszMeasure Λ
  haveI : ρ.Regular := MeasureTheory.Content.regular _
  have hρ : IsFiniteMeasure ρ := ⟨isCompact_univ.measure_lt_top⟩
  have hv : MeasurableEmbedding (Subtype.val : spectrum ℝ K → ℝ) :=
    MeasurableEmbedding.subtype_coe (spectrum.isCompact K).measurableSet
  refine ⟨ρ.map Subtype.val, inferInstance, ?_, fun f hf => ?_⟩
  · obtain ⟨M, hM⟩ := (spectrum.isCompact (𝕜 := ℝ) K).isBounded.exists_norm_le
    exact ⟨M, (hv.ae_map_iff).2 (Eventually.of_forall fun s => hM s s.2)⟩
  · rw [hv.integral_map]
    let f' : C_c(spectrum ℝ K, ℝ) := ⟨⟨fun s => f s, hf.comp continuous_subtype_val⟩,
      HasCompactSupport.of_compactSpace _⟩
    have h := RealRMK.integral_rieszMeasure Λ f'
    rw [cfc_apply f K hK hf.continuousOn]
    exact h

theorem IsSpectral.integrable (h : IsSpectral K x ν) {f : ℝ → ℝ} (hf : Continuous f) :
    Integrable f ν := by
  haveI := h.finite
  obtain ⟨M, hM⟩ := h.bounded
  obtain ⟨C, hC⟩ := (isCompact_Icc (a := -M) (b := M)).exists_bound_of_continuousOn hf.continuousOn
  exact Integrable.of_bound hf.aestronglyMeasurable C
    (hM.mono fun s hs => hC s (abs_le.1 hs))

variable (hK : IsSelfAdjoint K)
include hK

omit hK in
/-- `‖f(K) x‖² = ∫ f² dν`. -/
theorem norm_cfc_sq (h : IsSpectral K x ν) {f : ℝ → ℝ} (hf : Continuous f) :
    ‖cfc f K x‖ ^ 2 = ∫ s, f s ^ 2 ∂ν := by
  rw [h.integral_eq _ (hf.pow 2), ← inner_self_eq_norm_sq (𝕜 := ℂ), cfc_adj, cfc_mul_apply hf hf]
  simp only [pow_two]; rfl

/-- **Total mass**: nothing is missing from the resolution of `x`. -/
theorem mass (h : IsSpectral K x ν) : ν.real univ = ‖x‖ ^ 2 := by
  have := norm_cfc_sq h (f := fun _ => 1) continuous_const
  rw [cfc_const_one ℝ K] at this
  simpa using this.symm

theorem first_moment (h : IsSpectral K x ν) : ∫ s, s ∂ν = (⟪x, K x⟫).re := by
  rw [h.integral_eq _ continuous_id', cfc_id' ℝ K]

theorem cfc_linear (a b : ℝ) (v : V) : cfc (fun s : ℝ => a + b * s) K v = a • v + b • K v := by
  rw [cfc_const_add a (fun s => b * s) K, cfc_const_mul_id b K]
  simp [Algebra.algebraMap_eq_smul_one]

/-- `f(K) x` is a limit of nothing new: if `f = 0` almost everywhere then `f(K) x = 0`. -/
theorem cfc_eq_zero (h : IsSpectral K x ν) {f : ℝ → ℝ} (hf : Continuous f)
    (h0 : ∀ᵐ s ∂ν, f s = 0) : cfc f K x = 0 := by
  have := norm_cfc_sq h hf
  rw [integral_eq_zero_of_ae (h0.mono fun s hs => by simp [hs])] at this
  exact norm_eq_zero.1 (pow_eq_zero_iff two_ne_zero |>.1 this)

omit hK in
theorem ae_zero_of_integral (h : IsSpectral K x ν) {f : ℝ → ℝ} (hf : Continuous f)
    (h0 : ∀ s, 0 ≤ f s) (hi : ∫ s, f s ∂ν ≤ 0) : ∀ᵐ s ∂ν, f s = 0 :=
  (integral_eq_zero_iff_of_nonneg h0 (h.integrable hf)).1 (le_antisymm hi (integral_nonneg h0))

/-- A lower bound for a linear function of `K` holds almost everywhere on the spectral side. -/
theorem ae_nonneg (h : IsSpectral K x ν) {a b : ℝ}
    (hab : ∀ v : V, 0 ≤ a * ‖v‖ ^ 2 + b * (⟪v, K v⟫).re) : ∀ᵐ s ∂ν, 0 ≤ a + b * s := by
  let g : ℝ → ℝ := fun s => max 0 (-(a + b * s))
  have hg : Continuous g := by fun_prop
  have hl : Continuous fun s : ℝ => a + b * s := by fun_prop
  have h1 := hab (cfc g K x)
  have h2 : a * ‖cfc g K x‖ ^ 2 + b * (⟪cfc g K x, K (cfc g K x)⟫).re
      = ∫ s, g s * ((a + b * s) * g s) ∂ν := by
    rw [h.integral_eq _ (hg.mul (hl.mul hg)), ← cfc_mul_apply hg (hl.mul hg),
      ← cfc_mul_apply hl hg, ← cfc_adj, cfc_linear hK, inner_add_right, Complex.add_re,
      ← Complex.coe_smul, ← Complex.coe_smul, inner_smul_right, inner_smul_right,
      Complex.re_ofReal_mul, Complex.re_ofReal_mul]
    congr 2
    exact (inner_self_eq_norm_sq (𝕜 := ℂ) _).symm
  rw [h2] at h1
  have h3 : ∀ s, g s * ((a + b * s) * g s) = -(g s ^ 3) := by
    intro s
    rcases le_total 0 (a + b * s) with h' | h'
    · simp only [g, max_eq_left (neg_nonpos.2 h')]; ring
    · simp only [g, max_eq_right (neg_nonneg.2 h')]; ring
  simp only [h3, integral_neg] at h1
  have h4 := ae_zero_of_integral h (hg.pow 3) (fun s => pow_nonneg (le_max_left _ _) 3)
    (by linarith)
  filter_upwards [h4] with s hs
  have : g s = 0 := pow_eq_zero_iff three_ne_zero |>.1 hs
  have := le_max_right 0 (-(a + b * s))
  simp only [g] at *
  linarith

/-- **Spectral gap**: no mass where `K − t` is bounded below. -/
theorem gap (h : IsSpectral K x ν) {t ρ : ℝ} (hb : ∀ v : V, ρ * ‖v‖ ≤ ‖K v - t • v‖) :
    ∀ᵐ s ∂ν, ρ ≤ |s - t| := by
  let g : ℝ → ℝ := fun s => max 0 (ρ - |s - t|)
  have hg : Continuous g := by fun_prop
  have hl : Continuous fun s : ℝ => -t + 1 * s := by fun_prop
  rcases le_or_gt ρ 0 with hρ | hρ
  · exact Eventually.of_forall fun s => hρ.trans (abs_nonneg _)
  have h1 := hb (cfc g K x)
  have e : K (cfc g K x) - t • cfc g K x = cfc (fun s => (-t + 1 * s) * g s) K x := by
    rw [← cfc_mul_apply hl hg, cfc_linear hK]; simp [sub_eq_add_neg, add_comm]
  rw [e] at h1
  have h2 := pow_le_pow_left₀ (by positivity) h1 2
  rw [mul_pow, norm_cfc_sq h hg, norm_cfc_sq h (hl.mul hg), ← integral_const_mul] at h2
  have hc : Continuous fun s => ρ ^ 2 * g s ^ 2 - ((-t + 1 * s) * g s) ^ 2 := by fun_prop
  have hs : ∀ s, 0 ≤ ρ ^ 2 * g s ^ 2 - ((-t + 1 * s) * g s) ^ 2 := by
    intro s
    rcases le_total ρ |s - t| with h' | h'
    · simp [g, max_eq_left (sub_nonpos.2 h')]
    · have : (-t + 1 * s) ^ 2 ≤ ρ ^ 2 := by
        rw [show -t + 1 * s = s - t by ring, ← sq_abs (s - t)]
        exact pow_le_pow_left₀ (abs_nonneg _) h' 2
      rw [mul_pow, ← sub_mul]
      exact mul_nonneg (by linarith) (sq_nonneg _)
  have h3 := ae_zero_of_integral h hc hs (by
    rw [integral_sub (h.integrable (by fun_prop)) (h.integrable (by fun_prop))]; linarith)
  filter_upwards [h3] with s h0
  by_contra hlt
  push_neg at hlt
  have hg0 : 0 < g s := lt_max_of_lt_right (sub_pos.2 hlt)
  have : (-t + 1 * s) ^ 2 < ρ ^ 2 := by
    rw [show -t + 1 * s = s - t by ring, ← sq_abs (s - t)]
    exact pow_lt_pow_left₀ hlt (abs_nonneg _) two_ne_zero
  have h5 : (ρ ^ 2 - (-t + 1 * s) ^ 2) * g s ^ 2 = 0 := by linarith [h0, mul_pow (-t + 1 * s) (g s) 2]
  have : 0 < (ρ ^ 2 - (-t + 1 * s) ^ 2) * g s ^ 2 := mul_pos (by linarith) (by positivity)
  linarith

/-- The bump functions at `t`. -/
noncomputable def bump (t : ℝ) (n : ℕ) (s : ℝ) : ℝ := max 0 (1 - n * |s - t|)

omit hK in
theorem bump_continuous (t : ℝ) (n : ℕ) : Continuous (bump t n) := by unfold bump; fun_prop

omit hK in
theorem bump_mem (t : ℝ) (n : ℕ) (s : ℝ) : 0 ≤ bump t n s ∧ bump t n s ≤ 1 :=
  ⟨le_max_left _ _, max_le zero_le_one (by have : 0 ≤ (n : ℝ) * |s - t| := by positivity
                                           linarith)⟩

theorem tendsto_atom (h : IsSpectral K x ν) (t : ℝ) :
    Tendsto (fun n => ∫ s, bump t n s ∂ν) atTop (𝓝 (ν.real {t})) := by
  haveI := h.finite
  have : ν.real {t} = ∫ s, indicator {t} (fun _ => (1 : ℝ)) s ∂ν := by
    rw [integral_indicator (measurableSet_singleton t)]; simp [Measure.real]
  rw [this]
  refine tendsto_integral_of_dominated_convergence (fun _ => 1)
    (fun n => (bump_continuous t n).aestronglyMeasurable) (integrable_const _)
    (fun n => Eventually.of_forall fun s => ?_) (Eventually.of_forall fun s => ?_)
  · rw [Real.norm_of_nonneg (bump_mem t n s).1]; exact (bump_mem t n s).2
  · by_cases hs : s = t
    · subst hs; simp [bump]
    · rw [indicator_of_notMem (by simpa using hs)]
      have hp : 0 < |s - t| := abs_pos.2 (sub_ne_zero.2 hs)
      obtain ⟨N, hN⟩ := exists_nat_gt (1 / |s - t|)
      refine tendsto_const_nhds.congr' ?_
      filter_upwards [eventually_ge_atTop N] with n hn
      have : 1 ≤ (n : ℝ) * |s - t| := by
        rw [← div_le_iff₀ hp]; exact hN.le.trans (by exact_mod_cast hn)
      exact (max_eq_left (by linarith)).symm

/-- On an eigenvector `f(K)` is multiplication by `f(t)`. -/
theorem cfc_eigen {e : V} {t : ℝ} (he : K e = t • e) {f : ℝ → ℝ} (hf : Continuous f) :
    cfc f K e = f t • e := by
  obtain ⟨ρ, hρ⟩ := exists_isSpectral hK e
  have hl : Continuous fun s : ℝ => -t + 1 * s := by fun_prop
  have h1 := norm_cfc_sq hρ hl
  have h0 : cfc (fun s : ℝ => -t + 1 * s) K e = 0 := by rw [cfc_linear hK, he]; simp
  rw [h0, norm_zero, zero_pow two_ne_zero] at h1
  have h2 := ae_zero_of_integral hρ (hl.pow 2) (fun s => sq_nonneg _) h1.ge
  have h3 := cfc_eq_zero hK hρ (f := fun s => -f t + f s) (by fun_prop) (by
    filter_upwards [h2] with s hs
    have : -t + 1 * s = 0 := pow_eq_zero_iff two_ne_zero |>.1 hs
    have : s = t := by linarith
    rw [this]; ring)
  rw [cfc_const_add (-f t) f K hf.continuousOn] at h3
  simp only [Algebra.algebraMap_eq_smul_one, ContinuousLinearMap.add_apply,
    ContinuousLinearMap.smul_apply, ContinuousLinearMap.one_apply, neg_smul] at h3
  exact (neg_add_eq_zero.1 h3).symm

theorem bump_tendsto_zero {t : ℝ} {y : V}
    (hy : y ∈ closure (range fun z => K z - t • z)) :
    Tendsto (fun n => cfc (bump t n) K y) atTop (𝓝 0) := by
  have hle : ∀ (n : ℕ) (w : V), ‖cfc (bump t n) K w‖ ≤ ‖w‖ := by
    intro n w
    obtain ⟨ρ, hρ⟩ := exists_isSpectral hK w
    haveI := hρ.finite
    refine le_of_sq_le_sq ?_ (norm_nonneg _)
    rw [norm_cfc_sq hρ (bump_continuous t n), ← mass hK hρ]
    calc ∫ s, bump t n s ^ 2 ∂ρ ≤ ∫ _, (1 : ℝ) ∂ρ :=
          integral_mono (hρ.integrable ((bump_continuous t n).pow 2)) (integrable_const _)
            fun s => pow_le_one₀ (bump_mem t n s).1 (bump_mem t n s).2
      _ = ρ.real univ := by simp
  have hrange : ∀ (n : ℕ) (z : V), ((n : ℝ) + 1) * ‖cfc (bump t (n + 1)) K (K z - t • z)‖ ≤ ‖z‖ := by
    intro n z
    obtain ⟨ρ, hρ⟩ := exists_isSpectral hK z
    haveI := hρ.finite
    have hl : Continuous fun s : ℝ => -t + 1 * s := by fun_prop
    have e : cfc (bump t (n + 1)) K (K z - t • z)
        = cfc (fun s => bump t (n + 1) s * (-t + 1 * s)) K z := by
      rw [← cfc_mul_apply (bump_continuous t _) hl, cfc_linear hK]; simp [sub_eq_add_neg, add_comm]
    refine le_of_sq_le_sq ?_ (norm_nonneg _)
    rw [mul_pow, e, norm_cfc_sq hρ ((bump_continuous t _).mul hl), ← mass hK hρ,
      ← integral_const_mul]
    calc _ ≤ ∫ _, (1 : ℝ) ∂ρ := by
          refine integral_mono (hρ.integrable
            (continuous_const.mul (((bump_continuous t _).mul hl).pow 2))) (integrable_const _) fun s => ?_
          simp only
          rw [← mul_pow, ← sq_abs]
          refine pow_le_one₀ (abs_nonneg _) ?_
          rw [abs_mul, abs_mul, abs_of_nonneg (bump_mem t _ s).1, show -t + 1 * s = s - t by ring,
            abs_of_nonneg (by positivity : (0 : ℝ) ≤ n + 1)]
          rcases le_total ((n + 1 : ℝ) * |s - t|) 1 with h' | h'
          · calc _ = bump t (n + 1) s * ((n + 1 : ℝ) * |s - t|) := by ring
              _ ≤ 1 * 1 := mul_le_mul (bump_mem t _ s).2 h' (by positivity) zero_le_one
              _ = 1 := one_mul 1
          · have : bump t (n + 1) s = 0 := max_eq_left (by push_cast; linarith)
            rw [this]; simp
      _ = ρ.real univ := by simp
  rw [Metric.tendsto_atTop]
  intro ε hε
  obtain ⟨_, ⟨z, rfl⟩, hz⟩ := Metric.mem_closure_iff.1 hy (ε / 2) (by positivity)
  obtain ⟨N, hN⟩ := exists_nat_gt (‖z‖ / (ε / 2))
  refine ⟨N + 1, fun n hn => ?_⟩
  obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
  have hm : (N : ℝ) ≤ m := by exact_mod_cast (by omega : N ≤ m)
  rw [dist_zero_right]
  have h1 : cfc (bump t (m + 1)) K y = cfc (bump t (m + 1)) K (y - (K z - t • z))
      + cfc (bump t (m + 1)) K (K z - t • z) := by rw [← map_add, sub_add_cancel]
  have h2 := hle (m + 1) (y - (K z - t • z))
  have h3 := hrange m z
  rw [dist_eq_norm] at hz
  have h4 : ‖cfc (bump t (m + 1)) K (K z - t • z)‖ < ε / 2 := by
    rw [div_lt_iff₀ (by positivity)] at hN
    by_contra hcon
    push_neg at hcon
    have : (m : ℝ) * (ε / 2) ≤ ((m : ℝ) + 1) * ‖cfc (bump t (m + 1)) K (K z - t • z)‖ :=
      mul_le_mul (by linarith) hcon (by positivity) (by positivity)
    have : (N : ℝ) * (ε / 2) ≤ m * (ε / 2) := by gcongr
    linarith
  rw [h1]
  exact (norm_add_le _ _).trans_lt (by linarith)

/-- **Point masses**: if `x = e + y` with `K e = t e` and `y` in the closure of the range of `K − t`,
the mass of `{t}` is `‖e‖²`. -/
theorem atom {e y : V} {t : ℝ} (he : K e = t • e)
    (hy : y ∈ closure (range fun z => K z - t • z)) (h : IsSpectral K (e + y) ν) :
    ν.real {t} = ‖e‖ ^ 2 := by
  have hort : ⟪y, e⟫ = 0 := by
    have hc : IsClosed {v : V | ⟪v, e⟫ = 0} := isClosed_eq (by fun_prop) continuous_const
    refine (hc.closure_subset_iff.2 ?_) hy
    rintro _ ⟨z, rfl⟩
    have := hK.isSymmetric z e
    simp only [ContinuousLinearMap.coe_coe] at this
    simp only [mem_setOf_eq, inner_sub_left, this, he, ← Complex.coe_smul, inner_smul_left,
      inner_smul_right, Complex.conj_ofReal, sub_self]
  refine tendsto_nhds_unique (tendsto_atom hK h t) ?_
  have h1 : ∀ n, ∫ s, bump t n s ∂ν = (⟪e + y, e + cfc (bump t n) K y⟫).re := by
    intro n
    rw [h.integral_eq _ (bump_continuous t n), map_add, cfc_eigen hK he (bump_continuous t n)]
    simp [bump]
  simp only [h1]
  have h2 : Tendsto (fun n => (⟪e + y, e + cfc (bump t n) K y⟫).re) atTop
      (𝓝 (⟪e + y, e + 0⟫).re) :=
    (Complex.continuous_re.tendsto _).comp
      (tendsto_const_nhds.inner (tendsto_const_nhds.add (bump_tendsto_zero hK hy)))
  convert h2 using 2
  rw [add_zero, inner_add_left, hort, add_zero]
  exact (inner_self_eq_norm_sq (𝕜 := ℂ) e).symm

/-- A vector orthogonal to the eigenspace of `t` is in the closure of the range of `K − t`. -/
theorem mem_closure_range {t : ℝ} {y : V} (hy : ∀ e, K e = t • e → ⟪e, y⟫ = 0) :
    y ∈ closure (range fun z => K z - t • z) := by
  let T : V →L[ℂ] V := K - (t : ℂ) • ContinuousLinearMap.id ℂ V
  have hT : ∀ z, T z = K z - t • z := fun z => by simp [T]
  have hmem : y ∈ (LinearMap.range T)ᗮᗮ := by
    rw [Submodule.mem_orthogonal]
    intro v hv
    refine hy v (sub_eq_zero.1 (ext_inner_left ℂ fun w => ?_))
    have h1 := hv (T w) (LinearMap.mem_range_self _ w)
    have := hK.isSymmetric w v
    simp only [ContinuousLinearMap.coe_coe] at this
    rw [hT, inner_sub_left, this, ← Complex.coe_smul, inner_smul_left, Complex.conj_ofReal] at h1
    rw [inner_zero_right, inner_sub_right, ← Complex.coe_smul, inner_smul_right, h1]
  rw [Submodule.orthogonal_orthogonal_eq_closure, ← SetLike.mem_coe,
    Submodule.topologicalClosure_coe] at hmem
  simp only [← hT]
  exact hmem

/-- If `K − t` is injective, `t` carries no mass. -/
theorem atom_eq_zero {t : ℝ} (ht : ∀ e, K e = t • e → e = 0) (h : IsSpectral K x ν) :
    ν.real {t} = 0 := by
  have hx := mem_closure_range hK (t := t) (y := x) fun e he => by rw [ht e he, inner_zero_left]
  have := atom hK (e := 0) (y := x) (t := t) (ν := ν) (by simp) hx (by simpa using h)
  simpa using this

end QOU.Transcendental.Observations.SpectralMeasure
