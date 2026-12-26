import QOU.Transcendental.MathlibExt.GaussLinking.CrossingCount
import Mathlib.Topology.Baire.Lemmas
import Mathlib.Topology.Baire.CompleteMetrizable

/-!
# Gauss's linking integral of a small ellipse around a point of a curve

Let the closed curve `η` pass through `x₀` exactly at the times `T`, along straight pieces with the
velocities `v t`. Let `p`, `q` span a plane that contains none of these velocities. Then a small
ellipse around `x₀` in this plane has with `η` the linking integral `∑ sign det (p, q, v t)`
(`gaussInt_ellipse`). In a general projection each straight piece crosses the ellipse once.

Archimedean step: T2 Gauss's linking integral as a crossing count
-/

set_option autoImplicit false

open MeasureTheory Filter Topology Set Real
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

local infixl:74 " ⨯₃ " => crossProduct

/-! ### A point of the circle has one angle in `[0, 1]`, unless it is the base point -/

lemma exists_unique_angle {x y : ℝ} (h : x ^ 2 + y ^ 2 = 1) (hy : y ≠ 0) :
    ∃ s ∈ Ioo (0 : ℝ) 1, cos (2 * π * s) = x ∧ sin (2 * π * s) = y ∧
      ∀ s' ∈ Icc (0 : ℝ) 1, cos (2 * π * s') = x → sin (2 * π * s') = y → s' = s := by
  have h2 := two_pi_pos
  obtain ⟨θ, h3, h4⟩ : ∃ θ : ℝ, cos θ = x ∧ sin θ = y := by
    refine ⟨Complex.arg ⟨x, y⟩, ?_, ?_⟩
    · have hn : ‖(⟨x, y⟩ : ℂ)‖ = 1 := by
        rw [Complex.norm_def, Complex.normSq_mk, ← pow_two, ← pow_two, h, sqrt_one]
      rw [Complex.cos_arg (fun e => hy (congrArg Complex.im e)), hn, div_one]
    · have hn : ‖(⟨x, y⟩ : ℂ)‖ = 1 := by
        rw [Complex.norm_def, Complex.normSq_mk, ← pow_two, ← pow_two, h, sqrt_one]
      rw [Complex.sin_arg, hn, div_one]
  let s := Int.fract (θ / (2 * π))
  have h5 : 2 * π * s = θ - ⌊θ / (2 * π)⌋ * (2 * π) := by
    change 2 * π * (θ / (2 * π) - ⌊θ / (2 * π)⌋) = _
    field_simp
  have h6 : cos (2 * π * s) = x := by rw [h5, cos_sub_int_mul_two_pi, h3]
  have h7 : sin (2 * π * s) = y := by rw [h5, sin_sub_int_mul_two_pi, h4]
  have h8 : s ≠ 0 := fun e => hy (by rw [← h7, e, mul_zero, sin_zero])
  have h9 : s ∈ Ioo (0 : ℝ) 1 :=
    ⟨lt_of_le_of_ne (Int.fract_nonneg _) h8.symm, Int.fract_lt_one _⟩
  refine ⟨s, h9, h6, h7, fun s' hs' h10 h11 => ?_⟩
  have h12 : cos (2 * π * s' - 2 * π * s) = 1 := by
    rw [cos_sub, h10, h11, h6, h7]; linear_combination h
  obtain ⟨n, hn⟩ := (cos_eq_one_iff _).1 h12
  have h13 : s' - s = n := by
    have : (s' - s - n) * (2 * π) = 0 := by linarith
    rcases mul_eq_zero.1 this with h | h
    · linarith
    · exact absurd h h2.ne'
  have h14 : |(n : ℝ)| < 1 := by
    rw [← h13, abs_lt]; constructor <;> linarith [hs'.1, hs'.2, h9.1, h9.2]
  have h15 : n = 0 := Int.abs_lt_one_iff.1 (by exact_mod_cast h14)
  rw [h15, Int.cast_zero] at h13
  linarith

/-! ### Coordinates in a basis -/

/-- The determinant of three vectors. -/
def det3 (p q v : E3) : ℝ := p ⬝ᵥ (q ⨯₃ v)

lemma det3_expand (p q v : E3) : det3 p q v = p 0 * (q 1 * v 2 - q 2 * v 1) +
    p 1 * (q 2 * v 0 - q 0 * v 2) + p 2 * (q 0 * v 1 - q 1 * v 0) := by
  simp [det3, cross_apply, dotProduct, Fin.sum_univ_three]

lemma det3_smul_eq (p q v N : E3) :
    det3 p q v • N = det3 N q v • p + det3 N v p • q + det3 N p q • v := by
  simp only [det3_expand]
  ext i
  fin_cases i <;> simp <;> ring

/-- The ellipse around `x` with the half axes `r p` and `r q`. -/
noncomputable def ellipse (x p q : E3) (r s : ℝ) : E3 :=
  x + r • (cos (2 * π * s) • p + sin (2 * π * s) • q)

lemma hasDerivAt_ellipse (x p q : E3) (r s : ℝ) : HasDerivAt (ellipse x p q r)
    ((2 * π * r) • (-sin (2 * π * s) • p + cos (2 * π * s) • q)) s := by
  have h0 : HasDerivAt (fun s : ℝ => 2 * π * s) (2 * π) s := by
    simpa using (hasDerivAt_id s).const_mul (2 * π)
  have h1 := (((h0.cos.smul_const p).add (h0.sin.smul_const q)).const_smul r).const_add x
  refine h1.congr_deriv ?_
  module

lemma closedCurve_ellipse (x p q : E3) (r : ℝ) : ClosedCurve 1 (ellipse x p q r) := by
  refine ⟨zero_le_one, fun s _ => (hasDerivAt_ellipse x p q r s).continuousAt.continuousWithinAt,
    by simp [ellipse], ∅, countable_empty, |2 * π * r| * (‖p‖ + ‖q‖), fun t _ =>
      ⟨(hasDerivAt_ellipse x p q r t).differentiableAt, ?_⟩⟩
  rw [(hasDerivAt_ellipse x p q r t).deriv, norm_smul, Real.norm_eq_abs]
  refine mul_le_mul_of_nonneg_left ((norm_add_le _ _).trans (add_le_add ?_ ?_)) (abs_nonneg _)
  · rw [norm_smul, Real.norm_eq_abs, abs_neg]
    exact mul_le_of_le_one_left (norm_nonneg _) (abs_sin_le_one _)
  · rw [norm_smul, Real.norm_eq_abs]
    exact mul_le_of_le_one_left (norm_nonneg _) (abs_cos_le_one _)

/-- The one crossing of the ellipse with a straight line, in the direction `N`. The numbers `s`,
`t`, `c` solve `τ v = r (cos p + sin q) + c N`. -/
lemma line_crossing {p q v N : E3} (hD : det3 p q v ≠ 0) (hB : det3 N v p ≠ 0) :
    ∃ s ∈ Ioo (0 : ℝ) 1, ∃ e > 0, ∃ m : ℝ, ∀ r > 0,
      (∀ s' ∈ Icc (0 : ℝ) 1, ∀ τ c : ℝ, 0 ≤ c →
        (τ • v = r • (cos (2 * π * s') • p + sin (2 * π * s') • q) + c • N ↔
          s' = s ∧ τ = r * m ∧ c = r * e)) ∧
      SignType.sign (N ⬝ᵥ (v ⨯₃ ((2 * π * r) • (-sin (2 * π * s) • p + cos (2 * π * s) • q)))) =
        SignType.sign (det3 p q v) := by
  obtain ⟨D, hDe⟩ : ∃ D, D = det3 p q v := ⟨_, rfl⟩
  obtain ⟨A, hAe⟩ : ∃ A, A = det3 N q v := ⟨_, rfl⟩
  obtain ⟨B, hBe⟩ : ∃ B, B = det3 N v p := ⟨_, rfl⟩
  obtain ⟨K, hKe⟩ : ∃ K, K = det3 N p q := ⟨_, rfl⟩
  have hN := det3_smul_eq p q v N
  rw [← hDe, ← hAe, ← hBe, ← hKe] at hN
  rw [← hDe] at hD ⊢
  rw [← hBe] at hB
  have hAB : 0 < A ^ 2 + B ^ 2 := by positivity
  let ρ := √(A ^ 2 + B ^ 2)
  have hρ : 0 < ρ := sqrt_pos.2 hAB
  have hρ2 : ρ ^ 2 = A ^ 2 + B ^ 2 := sq_sqrt hAB.le
  let e := |D| / ρ
  have he : 0 < e := div_pos (abs_pos.2 hD) hρ
  have he2 : e ^ 2 * (A ^ 2 + B ^ 2) = D ^ 2 := by
    rw [← hρ2, div_pow, sq_abs]; field_simp
  obtain ⟨s, hs, hsc, hss, huni⟩ := exists_unique_angle (x := -(e * A / D)) (y := -(e * B / D))
    (by field_simp; linarith) (by
      rw [neg_ne_zero]; exact div_ne_zero (mul_ne_zero he.ne' hB) hD)
  refine ⟨s, hs, e, he, e * K / D, fun r hr => ⟨fun s' hs' τ c hc => ⟨fun h => ?_, ?_⟩, ?_⟩⟩
  · -- the coordinates of the equation
    have h1 : ∀ i, τ * v i = r * (cos (2 * π * s') * p i + sin (2 * π * s') * q i) + c * N i :=
      fun i => by simpa [mul_add] using congrFun h i
    have e1 : r * cos (2 * π * s') * D = -(c * A) := by
      rw [hDe, hAe, det3_expand, det3_expand]
      linear_combination (-(q 1 * v 2 - q 2 * v 1)) * h1 0 - (q 2 * v 0 - q 0 * v 2) * h1 1 -
        (q 0 * v 1 - q 1 * v 0) * h1 2
    have e2 : r * sin (2 * π * s') * D = -(c * B) := by
      rw [hDe, hBe, det3_expand, det3_expand]
      linear_combination (-(v 1 * p 2 - v 2 * p 1)) * h1 0 - (v 2 * p 0 - v 0 * p 2) * h1 1 -
        (v 0 * p 1 - v 1 * p 0) * h1 2
    have e3 : τ * D = c * K := by
      rw [hDe, hKe, det3_expand, det3_expand]
      linear_combination (p 1 * q 2 - p 2 * q 1) * h1 0 + (p 2 * q 0 - p 0 * q 2) * h1 1 +
        (p 0 * q 1 - p 1 * q 0) * h1 2
    have e4 : c = r * e := by
      have h2 : c ^ 2 * (A ^ 2 + B ^ 2) = (r * e) ^ 2 * (A ^ 2 + B ^ 2) := by
        have h3 := cos_sq_add_sin_sq (2 * π * s')
        rw [mul_pow, mul_assoc, he2]
        linear_combination (-(c * A) + r * cos (2 * π * s') * D) * (-e1) +
          (-(c * B) + r * sin (2 * π * s') * D) * (-e2) + r ^ 2 * D ^ 2 * h3
      exact (pow_left_inj₀ hc (mul_pos hr he).le two_ne_zero).1 (mul_right_cancel₀ hAB.ne' h2)
    rw [e4] at e1 e2 e3
    refine ⟨huni s' hs' ?_ ?_, ?_, e4⟩
    · rw [← neg_div, eq_div_iff hD]
      exact mul_left_cancel₀ hr.ne' (by linear_combination e1)
    · rw [← neg_div, eq_div_iff hD]
      exact mul_left_cancel₀ hr.ne' (by linear_combination e2)
    · rw [← mul_div_assoc, eq_div_iff hD]
      linear_combination e3
  · rintro ⟨rfl, rfl, rfl⟩
    rw [hsc, hss]
    refine smul_right_injective _ hD ?_
    change D • _ = D • _
    rw [smul_add, smul_comm D (r * e) N, hN]
    ext i
    simp only [Pi.smul_apply, Pi.add_apply, smul_eq_mul]
    field_simp
    ring
  · have h1 : N ⬝ᵥ (v ⨯₃ ((2 * π * r) • (-sin (2 * π * s) • p + cos (2 * π * s) • q))) =
        2 * π * r * (-sin (2 * π * s) * B - cos (2 * π * s) * A) := by
      rw [hBe, hAe, det3_expand, det3_expand]
      simp [cross_apply, dotProduct, Fin.sum_univ_three]
      ring
    have h2 : 2 * π * r * (-sin (2 * π * s) * B - cos (2 * π * s) * A) =
        (2 * π * r * e * (A ^ 2 + B ^ 2) / D ^ 2) * D := by
      rw [hsc, hss]; field_simp; ring
    have h3 : 0 < 2 * π * r * e * (A ^ 2 + B ^ 2) / D ^ 2 := by positivity
    rw [h1, h2, sign_mul, sign_pos h3, one_mul]

/-! ### The ellipse and the curve -/

lemma isOpen_det3 (v p : E3) : IsOpen {N : E3 | det3 N v p ≠ 0} := by
  have : Continuous fun N : E3 => det3 N v p := by simp only [det3_expand]; fun_prop
  exact isOpen_ne.preimage this

lemma dense_det3 {v p : E3} (h : ∃ q, det3 p q v ≠ 0) : Dense {N : E3 | det3 N v p ≠ 0} := by
  obtain ⟨q, hq⟩ := h
  refine Metric.dense_iff.2 fun N ε hε => ?_
  by_cases hN : det3 N v p = 0
  · let c := ε / (2 * (‖q‖ + 1))
    have hc : 0 < c := by positivity
    refine ⟨N + c • q, ?_, ?_⟩
    · rw [Metric.mem_ball, dist_eq_norm, add_sub_cancel_left, norm_smul, Real.norm_of_nonneg hc.le]
      have h1 : c * (‖q‖ + 1) = ε / 2 := by
        have : ‖q‖ + 1 ≠ 0 := by positivity
        simp only [c]; field_simp
      linarith [mul_add c ‖q‖ 1]
    · have h1 : det3 (N + c • q) v p = det3 N v p + c * det3 p q v := by
        simp only [det3_expand, Pi.add_apply, Pi.smul_apply, smul_eq_mul]; ring
      change det3 (N + c • q) v p ≠ 0
      rw [h1, hN, zero_add]
      exact mul_ne_zero hc.ne' hq
  · exact ⟨N, Metric.mem_ball_self hε, hN⟩

/-- A direction in general position for a curve that passes through `x` with given velocities. -/
lemma exists_general_dir {a : ℝ} {η : ℝ → E3} (hη : ClosedCurve a η) (x p q : E3) (T : Finset ℝ)
    (v : ℝ → E3) (hD : ∀ t ∈ T, det3 p q (v t) ≠ 0) (hT : ∀ t ∈ Icc 0 a, η t = x → t ∈ T) :
    ∃ N : E3, N ⬝ᵥ N = 1 ∧ (∀ t ∈ T, det3 N (v t) p ≠ 0) ∧
      ∀ t ∈ Icc 0 a, ∀ c : ℝ, η t = x + c • N → t ∈ T := by
  have hO : IsOpen (⋂ t ∈ T, {N : E3 | det3 N (v t) p ≠ 0}) ∧
      Dense (⋂ t ∈ T, {N : E3 | det3 N (v t) p ≠ 0}) := by
    clear hT
    induction T using Finset.induction_on with
    | empty => simp [dense_univ]
    | insert t T _ ih =>
      obtain ⟨h1, h2⟩ := ih fun t ht => hD t (Finset.mem_insert_of_mem ht)
      rw [Finset.set_biInter_insert]
      exact ⟨(isOpen_det3 _ _).inter h1, (dense_det3 ⟨q, hD t (Finset.mem_insert_self t T)⟩
        ).inter_of_isOpen_left h2 (isOpen_det3 _ _)⟩
  obtain ⟨L, hL, hLO⟩ := (hη.dense_compl_cone x).exists_mem_open hO.1 hO.2.nonempty
  have hL0 : L ≠ 0 := by
    rintro rfl
    exact hL ⟨(0, 0), ⟨mem_univ _, le_rfl, hη.nonneg⟩, zero_smul _ _⟩
  have hp := nrm_pos_of_ne hL0
  refine ⟨(nrm L)⁻¹ • L, ?_, fun t ht => ?_, fun t ht c hc => ?_⟩
  · rw [smul_dotProduct, dotProduct_smul, smul_eq_mul, smul_eq_mul, ← nrm_sq]
    field_simp
  · have h1 : det3 ((nrm L)⁻¹ • L) (v t) p = (nrm L)⁻¹ * det3 L (v t) p := by
      simp only [det3_expand, Pi.smul_apply, smul_eq_mul]; ring
    rw [h1]
    exact mul_ne_zero (inv_ne_zero hp.ne') (mem_iInter₂.1 hLO t ht)
  · rcases eq_or_ne c 0 with rfl | hc0
    · exact hT t ht (by simpa using hc)
    · refine absurd ⟨(-(nrm L / c), t), ⟨mem_univ _, ht⟩, ?_⟩ hL
      beta_reduce
      rw [hc, sub_add_cancel_left, neg_smul_neg, smul_smul, smul_smul]
      have : nrm L / c * c * (nrm L)⁻¹ = 1 := by field_simp
      rw [this, one_smul]

lemma norm_ellipse_sub (x p q : E3) {r : ℝ} (hr : 0 < r) (s : ℝ) :
    ‖ellipse x p q r s - x‖ ≤ r * (‖p‖ + ‖q‖) := by
  rw [ellipse, add_sub_cancel_left, norm_smul, Real.norm_of_nonneg hr.le]
  refine mul_le_mul_of_nonneg_left ((norm_add_le _ _).trans (add_le_add ?_ ?_)) hr.le
  · rw [norm_smul]; exact mul_le_of_le_one_left (norm_nonneg _) (abs_cos_le_one _)
  · rw [norm_smul]; exact mul_le_of_le_one_left (norm_nonneg _) (abs_sin_le_one _)

/-- Away from the straight pieces, the curve does not meet the rays from a small ellipse. -/
lemma eventually_far_rays {a δ : ℝ} {η : ℝ → E3} (hη : ClosedCurve a η) (x p q N : E3)
    {T : Finset ℝ} (hδ : 0 < δ)
    (hN : ∀ t ∈ Icc 0 a, ∀ c : ℝ, η t = x + c • N → t ∈ T) :
    ∀ᶠ r : ℝ in 𝓝[>] 0, ∀ s, ∀ t ∈ Icc 0 a, ∀ c : ℝ, η t = ellipse x p q r s + c • N →
      ∃ t₀ ∈ T, |t - t₀| < δ := by
  let I : Set ℝ := Icc 0 a ∩ ⋂ t₀ ∈ T, {t | δ ≤ |t - t₀|}
  have hI : IsCompact I := isCompact_Icc.inter_right
    (isClosed_biInter fun t₀ _ => isClosed_le continuous_const (by fun_prop))
  have hK : IsCompact (η '' I) := hI.image_of_continuousOn (hη.cont.mono inter_subset_left)
  let ℓ : Set E3 := (fun z => z - x) ⁻¹' (Submodule.span ℝ {N} : Set E3)
  have hℓ : IsClosed ℓ :=
    (Submodule.closed_of_finiteDimensional _).preimage (continuous_id.sub continuous_const)
  have hKℓ : η '' I ⊆ ℓᶜ := by
    rintro _ ⟨t, ht, rfl⟩ h
    obtain ⟨c, hc⟩ := Submodule.mem_span_singleton.1 h
    have h1 := hN t ht.1 c (by rw [hc]; change η t = x + (η t - x); abel)
    have h2 : δ ≤ |t - t| := mem_iInter₂.1 ht.2 t h1
    rw [sub_self, abs_zero] at h2
    exact absurd hδ (not_lt.2 h2)
  obtain ⟨ε, hε, hεK⟩ := hK.exists_thickening_subset_open hℓ.isOpen_compl hKℓ
  have hpq : 0 < ‖p‖ + ‖q‖ + 1 := by positivity
  filter_upwards [Ioo_mem_nhdsGT (div_pos hε hpq)] with r hr s t ht c hc
  by_contra! h
  have h1 : t ∈ I := ⟨ht, mem_iInter₂.2 h⟩
  refine hεK (Metric.mem_thickening_iff.2 ⟨η t, mem_image_of_mem _ h1, ?_⟩)
    (show x + c • N ∈ ℓ from ?_)
  · rw [hc, dist_eq_norm]
    have h2 : x + c • N - (ellipse x p q r s + c • N) = -(ellipse x p q r s - x) := by abel
    rw [h2, norm_neg]
    refine (norm_ellipse_sub x p q hr.1 s).trans_lt ?_
    have h3 := (lt_div_iff₀ hpq).1 hr.2
    linarith [mul_add r (‖p‖ + ‖q‖) 1, hr.1]
  · change x + c • N - x ∈ Submodule.span ℝ {N}
    rw [add_sub_cancel_left]
    exact Submodule.smul_mem _ _ (Submodule.mem_span_singleton_self N)

/-- **The linking integral of a small ellipse around a point of a curve.** -/
theorem gaussInt_ellipse {a δ : ℝ} {η : ℝ → E3} (hη : ClosedCurve a η) {x p q : E3}
    {T : Finset ℝ} {v : ℝ → E3} (hδ : 0 < δ)
    (hline : ∀ t₀ ∈ T, ∀ t, |t - t₀| ≤ δ → t ∈ Ioo 0 a ∧ η t = x + (t - t₀) • v t₀)
    (hT : ∀ t ∈ Icc 0 a, η t = x → t ∈ T) (hD : ∀ t ∈ T, det3 p q (v t) ≠ 0) :
    ∀ᶠ r : ℝ in 𝓝[>] 0, (∀ s ∈ Icc (0 : ℝ) 1, ∀ t ∈ Icc 0 a, ellipse x p q r s ≠ η t) →
      gaussInt 1 a (ellipse x p q r) η = ∑ t ∈ T, (SignType.sign (det3 p q (v t)) : ℝ) := by
  obtain ⟨N, hN1, hNB, hNT⟩ := exists_general_dir hη x p q T v hD hT
  have hX : ∀ t₀ : ℝ, ∃ s e m : ℝ, t₀ ∈ T → s ∈ Ioo (0 : ℝ) 1 ∧ 0 < e ∧ ∀ r > 0,
      (∀ s' ∈ Icc (0 : ℝ) 1, ∀ τ c : ℝ, 0 ≤ c →
        (τ • v t₀ = r • (cos (2 * π * s') • p + sin (2 * π * s') • q) + c • N ↔
          s' = s ∧ τ = r * m ∧ c = r * e)) ∧
      SignType.sign (N ⬝ᵥ (v t₀ ⨯₃ ((2 * π * r) • (-sin (2 * π * s) • p +
        cos (2 * π * s) • q)))) = SignType.sign (det3 p q (v t₀)) := fun t₀ => by
    by_cases h : t₀ ∈ T
    · obtain ⟨s, h1, e, h2, m, h3⟩ := line_crossing (hD t₀ h) (hNB t₀ h)
      exact ⟨s, e, m, fun _ => ⟨h1, h2, h3⟩⟩
    · exact ⟨0, 0, 0, fun h' => absurd h' h⟩
  choose S E K hSK using hX
  have hsmall : ∀ᶠ r : ℝ in 𝓝[>] 0, ∀ t₀ ∈ T, |r * K t₀| < δ := by
    rw [Finset.eventually_all]
    intro t₀ _
    have h1 : Tendsto (fun r : ℝ => |r * K t₀|) (𝓝 0) (𝓝 0) := by
      have : Continuous fun r : ℝ => |r * K t₀| := by fun_prop
      simpa using this.tendsto 0
    exact (h1.eventually (gt_mem_nhds hδ)).filter_mono nhdsWithin_le_nhds
  have hinj : ∀ᶠ r : ℝ in 𝓝[>] 0, ∀ t₀ ∈ T, ∀ t₁ ∈ T, t₀ ≠ t₁ → t₀ + r * K t₀ ≠ t₁ + r * K t₁ := by
    rw [Finset.eventually_all]
    intro t₀ _
    rw [Finset.eventually_all]
    intro t₁ _
    by_cases h : t₀ = t₁
    · exact Eventually.of_forall fun _ h' => absurd h h'
    · have h1 : Tendsto (fun r : ℝ => t₀ + r * K t₀ - (t₁ + r * K t₁)) (𝓝 0) (𝓝 (t₀ - t₁)) := by
        have : Continuous fun r : ℝ => t₀ + r * K t₀ - (t₁ + r * K t₁) := by fun_prop
        simpa using this.tendsto 0
      filter_upwards [(h1.eventually_ne (sub_ne_zero.2 h)).filter_mono nhdsWithin_le_nhds]
        with r hr _ h2 using hr (sub_eq_zero.2 h2)
  filter_upwards [hsmall, hinj, eventually_far_rays hη x p q N hδ hNT, self_mem_nhdsWithin]
    with r h1 h2 h3 hr hd
  let P : ℝ → ℝ × ℝ := fun t₀ => (S t₀, t₀ + r * K t₀)
  have hr : 0 < r := hr
  have hPt : ∀ t₀ ∈ T, |t₀ + r * K t₀ - t₀| < δ := fun t₀ ht => by
    rw [add_sub_cancel_left]; exact h1 t₀ ht
  have hsol : ∀ t₀ ∈ T, ∀ s ∈ Icc (0 : ℝ) 1, ∀ t, |t - t₀| ≤ δ →
      ((∃ c : ℝ, 0 ≤ c ∧ η t = ellipse x p q r s + c • N) ↔ s = S t₀ ∧ t = t₀ + r * K t₀) := by
    intro t₀ ht s hs t htt
    obtain ⟨-, he, h4⟩ := hSK t₀ ht
    have h5 := (h4 r hr).1 s hs (t - t₀)
    rw [(hline t₀ ht t htt).2]
    constructor
    · rintro ⟨c, hc, h6⟩
      obtain ⟨h7, h8, -⟩ := (h5 c hc).1 (by
        rw [ellipse, add_assoc] at h6; exact add_left_cancel h6)
      exact ⟨h7, by linarith⟩
    · rintro ⟨h6, h7⟩
      refine ⟨r * E t₀, (mul_pos hr he).le, ?_⟩
      rw [ellipse, add_assoc, (h5 (r * E t₀) (mul_pos hr he).le).2 ⟨h6, by linarith, rfl⟩]
  have hder : ∀ t₀ ∈ T, HasDerivAt η (v t₀) (t₀ + r * K t₀) := fun t₀ ht => by
    have h4 : HasDerivAt (fun t : ℝ => x + (t - t₀) • v t₀) (v t₀) (t₀ + r * K t₀) := by
      simpa using (((hasDerivAt_id (t₀ + r * K t₀)).sub_const t₀).smul_const (v t₀)).const_add x
    refine h4.congr_of_eventuallyEq ?_
    have h5 : ∀ᶠ t in 𝓝 (t₀ + r * K t₀), |t - t₀| < δ :=
      (by fun_prop : Continuous fun t : ℝ => |t - t₀|).continuousAt.eventually
        (gt_mem_nhds (hPt t₀ ht))
    filter_upwards [h5] with t ht' using (hline t₀ ht t ht'.le).2
  have key := gaussInt_eq_sum_crossings (closedCurve_ellipse x p q r) hη hd hN1 (X := T.image P)
    (fun s hs t ht => ?_) ?_ ?_ ?_
  · rw [key, Finset.sum_image]
    · refine Finset.sum_congr rfl fun t₀ ht => ?_
      change (SignType.sign (N ⬝ᵥ (deriv η (t₀ + r * K t₀) ⨯₃ deriv (ellipse x p q r) (S t₀))) : ℝ)
        = _
      rw [(hder t₀ ht).deriv, (hasDerivAt_ellipse x p q r _).deriv,
        (((hSK t₀ ht).2.2) r hr).2]
    · intro t₀ h4 t₁ h5 h6
      by_contra h7
      exact h2 t₀ h4 t₁ h5 h7 (congrArg Prod.snd h6)
  · rw [Finset.mem_image]
    constructor
    · rintro ⟨c, hc, h4⟩
      obtain ⟨t₀, ht₀, h5⟩ := h3 s t ht c h4
      obtain ⟨h6, h7⟩ := (hsol t₀ ht₀ s hs t h5.le).1 ⟨c, hc, h4⟩
      exact ⟨t₀, ht₀, by rw [h6, h7]⟩
    · rintro ⟨t₀, ht₀, h4⟩
      have h5 : S t₀ = s := congrArg Prod.fst h4
      have h6 : t₀ + r * K t₀ = t := congrArg Prod.snd h4
      exact (hsol t₀ ht₀ s hs t (h6 ▸ (hPt t₀ ht₀).le)).2 ⟨h5.symm, h6.symm⟩
  all_goals
    intro z hz
    obtain ⟨t₀, ht₀, rfl⟩ := Finset.mem_image.1 hz
  · exact ⟨(hSK t₀ ht₀).1, (hline t₀ ht₀ _ (hPt t₀ ht₀).le).1⟩
  · exact ⟨(hasDerivAt_ellipse x p q r _).differentiableAt, (hder t₀ ht₀).differentiableAt⟩
  · change N ⬝ᵥ (deriv η (t₀ + r * K t₀) ⨯₃ deriv (ellipse x p q r) (S t₀)) ≠ 0
    rw [(hder t₀ ht₀).deriv, (hasDerivAt_ellipse x p q r _).deriv]
    intro h4
    have h5 := (((hSK t₀ ht₀).2.2) r hr).2
    rw [h4, sign_zero] at h5
    exact hD t₀ ht₀ (sign_eq_zero_iff.1 h5.symm)

end MathlibExt.KhesinClosed
