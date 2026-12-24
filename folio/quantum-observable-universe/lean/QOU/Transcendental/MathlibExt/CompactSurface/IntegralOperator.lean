import Mathlib.Topology.PartitionOfUnity
import Mathlib.Topology.ContinuousMap.Compact
import Mathlib.MeasureTheory.Integral.Bochner.Set
import Mathlib.Analysis.Normed.Ring.Units
import Mathlib.Analysis.Complex.Basic
import Mathlib.LinearAlgebra.FiniteDimensional.Basic

/-!
# `1 + A` for an integral operator `A` with a continuous kernel

`finite_codim`: on the continuous functions on a compact space, the range of `1 + A` has finite
codimension. The proof approximates the kernel by kernels of finite rank; no spectral theory is
used.

Archimedean step: T3 finite_codim
-/
set_option autoImplicit false
open Set Filter Topology MeasureTheory
namespace IntegralOperator

section algebra
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] [CompleteSpace E]

/-- If `A` differs from an operator of finite rank by one of norm less than 1, the range of `1 + A`
has finite codimension. -/
theorem finite_quotient (A F : E →L[ℂ] E) (hF : FiniteDimensional ℂ (LinearMap.range F))
    (h : ‖F - A‖ < 1) :
    FiniteDimensional ℂ (E ⧸ LinearMap.range ((1 : E →L[ℂ] E) + A)) := by
  obtain ⟨S, hS⟩ : IsUnit (1 - (F - A)) := isUnit_one_sub_of_norm_lt_one h
  let W : Submodule ℂ E := LinearMap.ker F
  haveI : Module.Finite ℂ (LinearMap.range (F : E →ₗ[ℂ] E)) := hF
  haveI : FiniteDimensional ℂ (E ⧸ W) :=
    Module.Finite.equiv (F : E →ₗ[ℂ] E).quotKerEquivRange.symm
  let T : E →ₗ[ℂ] E := ((S : E →L[ℂ] E) : E →ₗ[ℂ] E)
  have hT : Function.Surjective T := fun y => ⟨(↑S⁻¹ : E →L[ℂ] E) y, by
    change ((S : E →L[ℂ] E) * (↑S⁻¹ : E →L[ℂ] E)) y = y
    rw [Units.mul_inv]; rfl⟩
  let R := LinearMap.range ((1 : E →L[ℂ] E) + A)
  have hW : W ≤ (R.comap T) := fun x hx => by
    refine ⟨x, ?_⟩
    have hx' : F x = 0 := hx
    change _ = (S : E →L[ℂ] E) x
    rw [hS]
    simp [hx']
  exact Module.Finite.of_surjective (W.mapQ R T hW) fun y => by
    obtain ⟨y, rfl⟩ := R.mkQ_surjective y
    obtain ⟨x, rfl⟩ := hT y
    exact ⟨W.mkQ x, rfl⟩

end algebra

variable {K : Type*} [TopologicalSpace K] [CompactSpace K] [T2Space K] [MeasurableSpace K]
  [BorelSpace K] (μ : Measure K) [IsFiniteMeasure μ]

theorem integrable_mul (f g : C(K, ℂ)) : MeasureTheory.Integrable (fun y => f y * g y) μ :=
  (f * g).continuous.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)

/-- Integration against `f`. -/
noncomputable def pairing (f : C(K, ℂ)) : C(K, ℂ) →L[ℂ] ℂ :=
  LinearMap.mkContinuous
    { toFun := fun g => ∫ y, f y * g y ∂μ
      map_add' := fun g h => by
        simp only [ContinuousMap.add_apply, mul_add]
        exact integral_add (integrable_mul μ f g) (integrable_mul μ f h)
      map_smul' := fun c g => by
        simp only [ContinuousMap.smul_apply, smul_eq_mul, RingHom.id_apply]
        rw [← integral_const_mul]; congr 1; ext y; ring } (‖f‖ * μ.real univ) fun g => by
    refine (norm_integral_le_of_norm_le_const (C := ‖f‖ * ‖g‖)
        (Eventually.of_forall fun y => ?_)).trans
      (le_of_eq (by ring))
    rw [norm_mul]
    exact mul_le_mul (f.norm_coe_le_norm y) (g.norm_coe_le_norm y) (norm_nonneg _) (norm_nonneg _)

theorem pairing_apply (f g : C(K, ℂ)) : pairing μ f g = ∫ y, f y * g y ∂μ := rfl

theorem norm_pairing_le (f g : C(K, ℂ)) : ‖pairing μ f g‖ ≤ ‖f‖ * μ.real univ * ‖g‖ :=
  by
    rw [pairing_apply]
    refine (norm_integral_le_of_norm_le_const (C := ‖f‖ * ‖g‖)
        (Eventually.of_forall fun y => ?_)).trans
      (le_of_eq (by ring))
    rw [norm_mul]
    exact mul_le_mul (f.norm_coe_le_norm y) (g.norm_coe_le_norm y) (norm_nonneg _) (norm_nonneg _)

theorem pairing_sub (f f' g : C(K, ℂ)) : pairing μ (f - f') g = pairing μ f g - pairing μ f' g := by
  simp only [pairing_apply, ContinuousMap.sub_apply, sub_mul]
  exact integral_sub (integrable_mul μ f g) (integrable_mul μ f' g)

/-- **An integral operator with continuous kernel.** `1 + A` has a range of finite codimension. -/
theorem finite_codim (Φ : C(K, C(K, ℂ))) :
    ∃ A : C(K, ℂ) →L[ℂ] C(K, ℂ), (∀ g x, A g x = ∫ y, Φ x y * g y ∂μ) ∧
      FiniteDimensional ℂ (C(K, ℂ) ⧸ LinearMap.range ((1 : C(K, ℂ) →L[ℂ] C(K, ℂ)) + A)) := by
  set m := μ.real univ with hm
  have hm0 : 0 ≤ m := measureReal_nonneg
  have hcont : ∀ g : C(K, ℂ), Continuous fun x => pairing μ (Φ x) g := fun g => by
    refine continuous_iff_continuousAt.2 fun x => ?_
    rw [ContinuousAt, tendsto_iff_norm_sub_tendsto_zero]
    have h1 : Tendsto (fun y => ‖Φ y - Φ x‖ * m * ‖g‖) (𝓝 x) (𝓝 0) := by
      have := (tendsto_iff_norm_sub_tendsto_zero.1 (Φ.continuous.tendsto x)).mul_const (m * ‖g‖)
      simpa [mul_assoc] using this
    exact squeeze_zero (fun _ => norm_nonneg _) (fun y => by
      rw [← pairing_sub]; exact norm_pairing_le μ _ _) h1
  let A : C(K, ℂ) →L[ℂ] C(K, ℂ) := LinearMap.mkContinuous
    { toFun := fun g => ⟨fun x => pairing μ (Φ x) g, hcont g⟩
      map_add' := fun g h => ContinuousMap.ext fun x => (pairing μ (Φ x)).map_add g h
      map_smul' := fun c g => ContinuousMap.ext fun x => (pairing μ (Φ x)).map_smul c g } (‖Φ‖ * m)
          fun g => by
    refine (ContinuousMap.norm_le _ (by positivity)).2 fun x => ?_
    refine (norm_pairing_le μ (Φ x) g).trans ?_
    exact mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right (Φ.norm_coe_le_norm x) hm0)
      (norm_nonneg _)
  refine ⟨A, fun g x => rfl, ?_⟩
  -- a finite partition of unity on which `Φ` is almost constant
  set ε := (2 * (m + 1))⁻¹ with hε
  have hε0 : 0 < ε := by positivity
  let U : K → Set K := fun c => {x | ‖Φ x - Φ c‖ < ε}
  have hU : ∀ c, IsOpen (U c) := fun c =>
    isOpen_lt ((Φ.continuous.sub continuous_const).norm) continuous_const
  obtain ⟨t, ht⟩ := isCompact_univ.elim_finite_subcover U hU fun x _ =>
    mem_iUnion.2 ⟨x, by simp [U, hε0]⟩
  obtain ⟨φ, hφ⟩ := PartitionOfUnity.exists_isSubordinate (X := K) isClosed_univ
    (fun c : t => U c) (fun c => hU c) fun x hx => by
      obtain ⟨c, hc, hx⟩ := mem_iUnion₂.1 (ht hx)
      exact mem_iUnion.2 ⟨⟨c, hc⟩, hx⟩
  let φ' : t → C(K, ℂ) := fun c => ⟨fun x => (φ c x : ℂ), by fun_prop⟩
  let F : C(K, ℂ) →L[ℂ] C(K, ℂ) := ∑ c : t, (pairing μ (Φ c)).smulRight (φ' c)
  have hF : ∀ g, F g = ∑ c : t, pairing μ (Φ c) g • φ' c := fun g => by
    simp [F, ContinuousLinearMap.sum_apply]
  refine finite_quotient A F ?_ ?_
  · have h1 : LinearMap.range F ≤ Submodule.span ℂ (range φ') := by
      rintro _ ⟨g, rfl⟩
      change F g ∈ _
      rw [hF]
      exact Submodule.sum_mem _ fun c _ => Submodule.smul_mem _ _ (Submodule.subset_span ⟨c, rfl⟩)
    haveI := FiniteDimensional.span_of_finite ℂ (finite_range φ')
    exact Submodule.finiteDimensional_of_le h1
  · have h2 : ‖F - A‖ ≤ ε * m := by
      refine ContinuousLinearMap.opNorm_le_bound _ (by positivity) fun g => ?_
      refine (ContinuousMap.norm_le _ (by positivity)).2 fun x => ?_
      have hs : ∑ c : t, φ c x = 1 := by
        rw [← finsum_eq_sum_of_fintype]; exact φ.sum_eq_one (mem_univ x)
      have hs' : ∑ c : t, (φ c x : ℂ) = 1 := by exact_mod_cast hs
      have e : (F - A) g x = ∑ c : t, (φ c x : ℂ) * pairing μ (Φ c - Φ x) g := by
        rw [ContinuousLinearMap.sub_apply, ContinuousMap.sub_apply, hF]
        simp only [pairing_sub, mul_sub, Finset.sum_sub_distrib, ← Finset.sum_mul, hs', one_mul]
        change _ = _ - A g x
        congr 1
        rw [ContinuousMap.sum_apply]
        exact Finset.sum_congr rfl fun c _ => mul_comm _ _
      rw [e]
      calc ‖∑ c : t, (φ c x : ℂ) * pairing μ (Φ c - Φ x) g‖
          ≤ ∑ c : t, φ c x * (ε * m * ‖g‖) := by
            refine norm_sum_le_of_le _ fun c _ => ?_
            rw [norm_mul, Complex.norm_real, Real.norm_of_nonneg (φ.nonneg c x)]
            rcases eq_or_ne (φ c x) 0 with h0 | h0
            · rw [h0, zero_mul, zero_mul]
            refine mul_le_mul_of_nonneg_left ((norm_pairing_le μ _ _).trans ?_) (φ.nonneg c x)
            have hx : x ∈ U c := hφ c (subset_tsupport _ h0)
            have hx' : ‖Φ c - Φ x‖ ≤ ε := by rw [norm_sub_rev]; exact le_of_lt hx
            gcongr
        _ = _ := by rw [← Finset.sum_mul, hs, one_mul]
    refine h2.trans_lt ?_
    rw [hε, inv_mul_lt_one₀ (by positivity)]
    linarith

end IntegralOperator
