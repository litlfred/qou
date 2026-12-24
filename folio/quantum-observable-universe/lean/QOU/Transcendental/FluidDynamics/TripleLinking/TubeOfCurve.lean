import QOU.Transcendental.FluidDynamics.TripleLinking.TubeLoops
import QOU.Transcendental.MathlibExt.GaussLinking.GaussTheorem
import Mathlib.Analysis.Calculus.InverseFunctionTheorem.Deriv

/-!
# The circle around a regular curve has the linking number one

A regular simple closed curve in `ℝ³` is near each of its points the graph of a function, after a choice of axes, and the axes can be chosen so that the
small circle around the curve has a projection with one crossing (`exists_tube`). So its linking number with the curve is `1`.

-- Ref: C. F. Gauss, linking integral; [dgkmsv2009] §2.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3

namespace QOU.TripleLinking

/-- A smooth closed curve. -/
lemma closedCurveE3 {f : ℝ → E3} (h : ContDiff ℝ 1 f) (h1 : f 1 = f 0) : ClosedCurve 1 f := by
  obtain ⟨B, hB⟩ := isCompact_Icc.exists_bound_of_continuousOn (s := Icc (0 : ℝ) 1) (h.continuous_deriv le_rfl).continuousOn
  exact ⟨zero_le_one, h.continuous.continuousOn, h1, ∅, countable_empty, B, fun t ht => ⟨h.differentiable le_rfl t, hB t (Ioo_subset_Icc_self ht.1)⟩⟩

/-- The circle of radius `ρ` around `x₀` in the plane of `N` and `M`. -/
noncomputable def ring3 (x₀ N M : E3) (ρ s : ℝ) : E3 := x₀ + (ρ * cos (π + 2 * π * s)) • N + (ρ * sin (π + 2 * π * s)) • M

lemma contDiff_ring3 (x₀ N M : E3) : ContDiff ℝ 1 fun q : ℝ × ℝ => ring3 x₀ N M q.1 q.2 := by unfold ring3; fun_prop

lemma ring3_one (x₀ N M : E3) (ρ : ℝ) : ring3 x₀ N M ρ 1 = ring3 x₀ N M ρ 0 := by simp [ring3]

lemma closedCurve_ring3 (x₀ N M : E3) (ρ : ℝ) : ClosedCurve 1 (ring3 x₀ N M ρ) :=
  closedCurveE3 ((contDiff_ring3 x₀ N M).comp (contDiff_prodMk_right ρ)) (ring3_one _ _ _ _)

lemma norm_ring3_sub (x₀ N M : E3) {ρ : ℝ} (hρ : 0 ≤ ρ) (s : ℝ) : ‖ring3 x₀ N M ρ s - x₀‖ ≤ ρ * (‖N‖ + ‖M‖) := by
  have : ring3 x₀ N M ρ s - x₀ = (ρ * cos (π + 2 * π * s)) • N + (ρ * sin (π + 2 * π * s)) • M := by unfold ring3; abel
  rw [this, mul_add]
  refine (norm_add_le _ _).trans (add_le_add ?_ ?_) <;> rw [norm_smul, norm_mul, Real.norm_of_nonneg hρ]
  · exact mul_le_mul_of_nonneg_right (mul_le_of_le_one_right hρ (abs_cos_le_one _)) (norm_nonneg _)
  · exact mul_le_mul_of_nonneg_right (mul_le_of_le_one_right hρ (abs_sin_le_one _)) (norm_nonneg _)

lemma Tube.ring_off {K : Set E3} {x₀ : E3} (t : Tube K x₀) {ρ : ℝ} (h1 : 0 < ρ) (h2 : ρ < t.r₀) (u : ℝ) : ring3 x₀ t.N t.M ρ u ∉ K := by
  have h5 := t.off 0 ⟨by linarith [t.κ_pos], t.κ_pos⟩ (ρ * Complex.exp ((π + 2 * π * u : ℝ) * Complex.I))
    (mul_ne_zero (by exact_mod_cast h1.ne') (Complex.exp_ne_zero _))
    (by rw [norm_mul, Complex.norm_exp_ofReal_mul_I, mul_one, Complex.norm_real, Real.norm_of_nonneg h1.le]; exact h2)
  have e1 : Complex.exp ((π + 2 * π * u : ℝ) * Complex.I) = ⟨cos (π + 2 * π * u), sin (π + 2 * π * u)⟩ :=
    Complex.ext (Complex.exp_ofReal_mul_I_re _) (Complex.exp_ofReal_mul_I_im _)
  rw [e1, t.g_zero] at h5
  simpa [ring3] using h5

/-- The circle does not link a curve that is far away. -/
lemma gaussInt_ring3_far {η : ℝ → E3} (hη : ClosedCurve 1 η) {x₀ N M : E3} {δ ρ : ℝ} (hρ : 0 ≤ ρ) (h : ρ * (‖N‖ + ‖M‖) < δ)
    (hf : ∀ s ∈ Icc (0 : ℝ) 1, δ ≤ ‖η s - x₀‖) : gaussInt 1 1 η (ring3 x₀ N M ρ) = 0 := by
  have := gaussInt_deform (a := 1) (b := 1) (Γ := fun _ => η) (H := fun τ => ring3 x₀ N M (τ * ρ)) (hη.cont.comp continuousOn_snd fun q hq => hq.2)
    ((contDiff_ring3 x₀ N M).continuous.comp (f := fun q : ℝ × ℝ => (q.1 * ρ, q.2)) (by fun_prop)).continuousOn (fun _ _ => hη)
    (fun _ _ => closedCurve_ring3 _ _ _ _) fun τ hτ s hs t ht e => by
      have h1 := hf s hs
      rw [show η s = ring3 x₀ N M (τ * ρ) t from e] at h1
      have h2 := norm_ring3_sub x₀ N M (mul_nonneg hτ.1 hρ) t
      have h3 : τ * ρ * (‖N‖ + ‖M‖) ≤ ρ * (‖N‖ + ‖M‖) :=
        mul_le_mul_of_nonneg_right (mul_le_of_le_one_left hρ hτ.2) (add_nonneg (norm_nonneg _) (norm_nonneg _))
      linarith
  simp only [one_mul, zero_mul] at this
  rw [← this]
  have c : ring3 x₀ N M 0 = fun _ => x₀ := funext fun s => by simp [ring3]
  rw [c, gaussInt]
  simp [gauss]

/-- The dot product with a vector product. -/
lemma dot_cross_eq (a b c : E3) : a ⬝ᵥ (crossProduct b c) = det3 a b c := by
  simp [crossProduct, dotProduct, Fin.sum_univ_three, det3]

/-- The axes: `N` is a unit vector, so that the line through `x₀` in the direction `N` does not meet the curve again. -/
lemma exists_axes {ξ : ℝ → E3} (hξ : ClosedCurve 1 ξ) (x₀ : E3) {T : E3} (hT : T ≠ 0) :
    ∃ N M : E3, N ⬝ᵥ N = 1 ∧ 0 < det3 T N M ∧ ∀ s ∈ Icc (0 : ℝ) 1, ∀ c : ℝ, x₀ - ξ s = c • N → c = 0 := by
  have cO : Continuous fun v : E3 => cr T v := by
    unfold cr
    refine continuous_pi fun i => ?_
    fin_cases i <;> simp <;> fun_prop
  have oO : IsOpen {v : E3 | cr T v ≠ 0} := isOpen_ne_fun cO continuous_const
  have nO : {v : E3 | cr T v ≠ 0}.Nonempty := by
    by_contra h
    rw [not_nonempty_iff_eq_empty, eq_empty_iff_forall_notMem] at h
    have h0 := not_not.1 (h ![1, 0, 0])
    have h1 := not_not.1 (h ![0, 1, 0])
    refine hT (funext fun i => ?_)
    have a1 := congrFun h0 1
    have a2 := congrFun h0 2
    have b2 := congrFun h1 2
    simp [cr] at a1 a2 b2
    fin_cases i
    · exact b2
    · exact a2
    · exact a1
  obtain ⟨L, hL, hLO⟩ := (hξ.dense_compl_cone x₀).exists_mem_open oO nO
  have L0 : L ≠ 0 := by rintro rfl; exact hLO (by ext i; fin_cases i <;> simp [cr])
  have np := nrm_pos_of_ne L0
  let N := (nrm L)⁻¹ • L
  have LN : L = nrm L • N := by simp only [N, smul_smul, mul_inv_cancel₀ np.ne', one_smul]
  refine ⟨N, cr T N, ?_, ?_, fun s hs c hc => ?_⟩
  · simp only [N]
    rw [smul_dotProduct, dotProduct_smul, ← nrm_sq, smul_eq_mul, smul_eq_mul]
    field_simp
  · rw [det3_cr]
    have h : cr T N ≠ 0 := fun e => hLO (by
      rw [LN]
      ext i
      have := congrFun e i
      fin_cases i <;> simp [cr] at this ⊢ <;> linear_combination nrm L * this)
    by_contra hn
    refine h (funext fun i => ?_)
    have p0 := sq_nonneg (cr T N 0)
    have p1 := sq_nonneg (cr T N 1)
    have p2 := sq_nonneg (cr T N 2)
    fin_cases i
    · exact pow_eq_zero_iff two_ne_zero |>.1 (by show cr T N 0 ^ 2 = 0; linarith)
    · exact pow_eq_zero_iff two_ne_zero |>.1 (by show cr T N 1 ^ 2 = 0; linarith)
    · exact pow_eq_zero_iff two_ne_zero |>.1 (by show cr T N 2 ^ 2 = 0; linarith)
  · by_contra hc0
    refine hL ⟨(nrm L * c⁻¹, s), ⟨mem_univ _, hs⟩, ?_⟩
    show (nrm L * c⁻¹) • (x₀ - ξ s) = L
    rw [hc, smul_smul, mul_assoc, inv_mul_cancel₀ hc0, mul_one, ← LN]

/-- **The circle around a regular curve links it once.** -/
lemma gaussInt_ring3_near {ξ : ℝ → E3} (hξ : ClosedCurve 1 ξ) {s₀ : ℝ} (h0 : s₀ ∈ Ioo (0 : ℝ) 1) {T N M : E3} (hd : HasDerivAt ξ T s₀) (hN : N ⬝ᵥ N = 1)
    (hT : 0 < det3 T N M) {S : Set ℝ} (hS : ∀ s ∈ S, det3 (ξ s - ξ s₀) N M = 0 → s = s₀) {δ ρ : ℝ} (hρ : 0 < ρ) (h : ρ * (‖N‖ + ‖M‖) < δ)
    (hf : ∀ s ∈ Icc (0 : ℝ) 1, s ∉ S → ∀ c ≥ (0 : ℝ), δ ≤ ‖ξ s + c • N - ξ s₀‖) (hdis : ∀ s ∈ Icc (0 : ℝ) 1, ∀ t ∈ Icc (0 : ℝ) 1, ξ s ≠ ring3 (ξ s₀) N M ρ t) :
    gaussInt 1 1 ξ (ring3 (ξ s₀) N M ρ) = 1 := by
  have hm : HasDerivAt (ring3 (ξ s₀) N M ρ) ((2 * π * ρ) • M) (1 / 2) := by
    have h1 : HasDerivAt (fun s : ℝ => π + 2 * π * s) (2 * π) (1 / 2) := by
      simpa using ((hasDerivAt_id (1 / 2 : ℝ)).const_mul (2 * π)).const_add π
    have h2 := (((h1.cos.const_mul ρ).smul_const N).const_add (ξ s₀)).add ((h1.sin.const_mul ρ).smul_const M)
    have e : π + 2 * π * (1 / 2) = 2 * π := by ring
    rw [e, sin_two_pi, cos_two_pi] at h2
    convert h2 using 1
    simp; ring_nf
  have key := gaussInt_eq_sum_crossings hξ (closedCurve_ring3 (ξ s₀) N M ρ) hdis hN (X := {(s₀, 1 / 2)}) (fun s hs t ht => ?_) (fun p hp => ?_)
    (fun p hp => ?_) fun p hp => ?_
  · rw [key, Finset.sum_singleton, hd.deriv, hm.deriv, dot_cross_eq]
    have : det3 N ((2 * π * ρ) • M) T = 2 * π * ρ * det3 T N M := by simp only [det3, Pi.smul_apply, smul_eq_mul]; ring
    rw [this, sign_pos (by positivity)]; simp
  · rw [Finset.mem_singleton, Prod.mk.injEq]
    constructor
    · rintro ⟨c, hc, e⟩
      have sS : s ∈ S := by
        by_contra hs'
        have h1 := hf s hs hs' c hc
        rw [← e] at h1
        exact absurd (h1.trans (norm_ring3_sub _ _ _ hρ.le _)) (not_le.2 h)
      have e' : ξ s - ξ s₀ = (ρ * cos (π + 2 * π * t) - c) • N + (ρ * sin (π + 2 * π * t)) • M := by
        rw [ring3] at e
        rw [sub_smul, ← add_right_cancel_iff (a := c • N), ← add_right_cancel_iff (a := ξ s₀)]
        rw [show ξ s - ξ s₀ + c • N + ξ s₀ = ξ s + c • N by abel, ← e]; abel
      obtain rfl := hS s sS (by rw [e', det3_add, det3_smul, det3_smul, det3_left, det3_right, mul_zero, mul_zero, add_zero])
      refine ⟨rfl, ?_⟩
      rw [sub_self] at e'
      have hT' : det3 T N M ≠ 0 := hT.ne'
      have a1 : (ρ * cos (π + 2 * π * t) - c) * det3 T N M = 0 := by
        have := congrArg (fun v => det3 v M T) e'
        simp only [det3_add, det3_smul, det3_left] at this
        have z : det3 (0 : E3) M T = 0 := by simp [det3]
        rw [z, det3_cycle] at this; linarith
      have a2 : ρ * sin (π + 2 * π * t) * det3 T N M = 0 := by
        have := congrArg (fun v => det3 v T N) e'
        simp only [det3_add, det3_smul, det3_right] at this
        have z : det3 (0 : E3) T N = 0 := by simp [det3]
        rw [z, ← det3_cycle] at this; linarith
      have b1 : ρ * cos (π + 2 * π * t) = c := by linarith [(mul_eq_zero.1 a1).resolve_right hT']
      have b2 : sin (π + 2 * π * t) = 0 := (mul_eq_zero.1 ((mul_eq_zero.1 a2).resolve_right hT')).resolve_left hρ.ne'
      have b3 : 0 ≤ cos (π + 2 * π * t) := by by_contra hc'; have := mul_neg_of_pos_of_neg hρ (not_le.1 hc'); linarith
      have b4 : cos (π + 2 * π * t) = 1 := by
        have := cos_sq_add_sin_sq (π + 2 * π * t)
        rw [b2] at this
        nlinarith
      obtain ⟨k, hk⟩ := (cos_eq_one_iff _).1 b4
      have k1 : (k : ℝ) = 1 / 2 + t := mul_right_cancel₀ (by positivity : 2 * π ≠ 0) (by rw [hk]; ring)
      have k2 : (0 : ℝ) < k := by linarith [ht.1]
      have k3 : (k : ℝ) < 2 := by linarith [ht.2]
      have : k = 1 := by have : 0 < k := by exact_mod_cast k2
                         have : k < 2 := by exact_mod_cast k3
                         omega
      rw [this] at k1; push_cast at k1; linarith
    · rintro ⟨rfl, rfl⟩
      refine ⟨ρ, hρ.le, ?_⟩
      have e : π + 2 * π * (1 / 2) = 2 * π := by ring
      rw [ring3, e, sin_two_pi, cos_two_pi]; simp
  · rw [Finset.mem_singleton.1 hp]; exact ⟨h0, by norm_num, by norm_num⟩
  · rw [Finset.mem_singleton.1 hp]; exact ⟨hd.differentiableAt, hm.differentiableAt⟩
  · rw [Finset.mem_singleton.1 hp, hd.deriv, hm.deriv, dot_cross_eq]
    have : det3 N ((2 * π * ρ) • M) T = 2 * π * ρ * det3 T N M := by simp only [det3, Pi.smul_apply, smul_eq_mul]; ring
    rw [this]; positivity

/-- **Tubes exist.** -/
theorem exists_tube {ξ η : ℝ → E3} (sξ : ContDiff ℝ 1 ξ) (pξ : ∀ s, ξ (s + 1) = ξ s) (hη : ClosedCurve 1 η) (pη : ∀ s, η (s + 1) = η s)
    (dis : ∀ s t, ξ s ≠ η t) (inj : ∀ s ∈ Ico (0 : ℝ) 1, ∀ t ∈ Ico (0 : ℝ) 1, ξ s = ξ t → s = t) {s₀ : ℝ} (h0 : s₀ ∈ Ioo (0 : ℝ) 1) (reg : deriv ξ s₀ ≠ 0) :
    ∃ t : Tube (range ξ ∪ range η) (ξ s₀), ∃ ρ₁ > 0, ∀ ρ, 0 < ρ → ρ < ρ₁ →
      gaussInt 1 1 ξ (ring3 (ξ s₀) t.N t.M ρ) = 1 ∧ gaussInt 1 1 η (ring3 (ξ s₀) t.N t.M ρ) = 0 := by
  have hξ := closedCurveE3 sξ (by simpa using pξ 0)
  obtain ⟨N, M, hN, hT, hfar⟩ := exists_axes hξ (ξ s₀) reg
  have hd := (sξ.differentiable le_rfl s₀).hasDerivAt
  let d := det3 (deriv ξ s₀) N M
  have hd0 : d ≠ 0 := hT.ne'
  -- the height function
  let h : ℝ → ℝ := fun s => det3 (ξ s - ξ s₀) N M / d
  have ch : ContDiff ℝ 1 h := by
    have c : ∀ i, ContDiff ℝ 1 fun s => ξ s i := fun i => contDiff_pi.1 sξ i
    have := c 0; have := c 1; have := c 2
    simp only [h, det3, Pi.sub_apply]
    fun_prop
  have dh : HasDerivAt h 1 s₀ := by
    have c : ∀ i, HasDerivAt (fun s => ξ s i) (deriv ξ s₀ i) s₀ := hasDerivAt_pi.1 hd
    have := ((((c 0).sub_const (ξ s₀ 0)).mul_const (N 1 * M 2 - N 2 * M 1)).add (((c 1).sub_const (ξ s₀ 1)).mul_const (N 2 * M 0 - N 0 * M 2))).add
      (((c 2).sub_const (ξ s₀ 2)).mul_const (N 0 * M 1 - N 1 * M 0)) |>.div_const d
    convert this using 1
    exact (div_self hd0).symm
  have sh : HasStrictDerivAt h 1 s₀ := ch.contDiffAt.hasStrictDerivAt' dh le_rfl
  let e := (sh.hasStrictFDerivAt_equiv one_ne_zero).toOpenPartialHomeomorph h
  have ec : ∀ s, e s = h s := fun s => rfl
  have h00 : h s₀ = 0 := by simp [h, det3]
  have es : s₀ ∈ e.source := (sh.hasStrictFDerivAt_equiv one_ne_zero).mem_toOpenPartialHomeomorph_source
  have et : (0 : ℝ) ∈ e.target := by rw [← h00]; exact e.map_source es
  have e0 : e.symm 0 = s₀ := by rw [← h00]; exact e.left_inv es
  let S := e.source ∩ Ioo 0 1
  have oS : IsOpen S := e.open_source.inter isOpen_Ioo
  -- the rest of the two curves is far away
  have fr : ∀ {c : ℝ → E3}, (∀ s, c (s + 1) = c s) → ∀ s, c s = c (Int.fract s) := fun {c} hp s => by
    have : Function.Periodic c 1 := hp
    rw [Int.fract]; simpa using (this.sub_int_mul_eq ⌊s⌋ (x := s)).symm
  have inj' : ∀ s ∈ Icc (0 : ℝ) 1, ξ s = ξ s₀ → s = s₀ := fun s hs e1 => by
    rcases eq_or_lt_of_le hs.2 with rfl | h1
    · have : ξ 0 = ξ s₀ := by rw [← e1]; simpa using (pξ 0).symm
      exact absurd (inj 0 ⟨le_rfl, one_pos⟩ s₀ ⟨h0.1.le, h0.2⟩ this) h0.1.ne
    · exact inj s ⟨hs.1, h1⟩ s₀ ⟨h0.1.le, h0.2⟩ e1
  have kF : IsCompact (Icc (0 : ℝ) 1 \ S) := isCompact_Icc.diff oS
  let R : Set E3 := (fun q : ℝ × E3 => q.1 • N + q.2) '' (Ici 0 ×ˢ (ξ '' (Icc (0 : ℝ) 1 \ S)))
  have cR : IsClosed R := by
    have c1 : IsClosed ((fun c : ℝ => c • N) '' Ici 0) := by
      have N0 : N ≠ 0 := by rintro rfl; simp at hN
      exact (isClosedEmbedding_smul_left N0).isClosedMap _ isClosed_Ici
    have := c1.add_right_of_isCompact (kF.image sξ.continuous)
    convert this using 1
    ext y; constructor
    · rintro ⟨⟨c, z⟩, ⟨hc, hz⟩, rfl⟩; exact ⟨_, ⟨c, hc, rfl⟩, z, hz, rfl⟩
    · rintro ⟨_, ⟨c, hc, rfl⟩, z, hz, rfl⟩; exact ⟨(c, z), ⟨hc, hz⟩, rfl⟩
  have x0R : ξ s₀ ∉ R := by
    rintro ⟨⟨c, z⟩, ⟨hc, s, hs, rfl⟩, e1⟩
    have e1 : c • N + ξ s = ξ s₀ := e1
    have c0 := hfar s hs.1 c (by rw [← e1]; abel)
    rw [c0, zero_smul, zero_add] at e1
    exact hs.2 (inj' s hs.1 e1 ▸ ⟨es, h0⟩)
  have kE : IsClosed (η '' Icc (0 : ℝ) 1) := hη.isCompact_range.isClosed
  have x0E : ξ s₀ ∉ η '' Icc (0 : ℝ) 1 := by rintro ⟨t, -, e1⟩; exact dis _ _ e1.symm
  obtain ⟨δ, hδ, hb⟩ := Metric.mem_nhds_iff.1 (Filter.inter_mem (cR.isOpen_compl.mem_nhds x0R) (kE.isOpen_compl.mem_nhds x0E))
  have farR : ∀ s ∈ Icc (0 : ℝ) 1, s ∉ S → ∀ c ≥ (0 : ℝ), δ ≤ ‖ξ s + c • N - ξ s₀‖ := fun s hs hs' c hc => by
    by_contra hn
    exact (hb (a := ξ s + c • N) (by rw [Metric.mem_ball, dist_eq_norm]; exact not_le.1 hn)).1 ⟨(c, ξ s), ⟨hc, s, ⟨hs, hs'⟩, rfl⟩, add_comm _ _⟩
  have farE : ∀ s, δ ≤ ‖η s - ξ s₀‖ := fun s => by
    by_contra hn
    refine (hb (a := η s) (by rw [Metric.mem_ball, dist_eq_norm]; exact not_le.1 hn)).2 ⟨Int.fract s, ⟨Int.fract_nonneg _, (Int.fract_lt_one _).le⟩, (fr pη s).symm⟩
  have farX : ∀ s, Int.fract s ∉ S → δ ≤ ‖ξ s - ξ s₀‖ := fun s hs => by
    have := farR (Int.fract s) ⟨Int.fract_nonneg _, (Int.fract_lt_one _).le⟩ hs 0 le_rfl
    rwa [zero_smul, add_zero, ← fr pξ] at this
  -- the graph
  have cg : ContinuousOn (fun σ => ξ (e.symm σ)) e.target := sξ.continuous.comp_continuousOn e.continuousOn_symm
  have ng : {σ | σ ∈ e.target ∧ e.symm σ ∈ S ∧ ‖ξ (e.symm σ) - ξ s₀‖ < δ / 2} ∈ 𝓝 (0 : ℝ) := by
    have h1 := e.open_target.mem_nhds et
    have h2 := (e.continuousOn_symm.continuousAt h1).eventually (oS.mem_nhds (by rw [e0]; exact ⟨es, h0⟩))
    have h3 := ((cg.continuousAt h1).sub (continuousAt_const (y := ξ s₀))).norm.eventually (gt_mem_nhds (b := δ / 2) (by
      simp only [e0, sub_self, norm_zero]; exact half_pos hδ))
    filter_upwards [h1, h2, h3] with σ a1 a2 a3 using ⟨a1, a2, a3⟩
  obtain ⟨κ, hκ, hκb⟩ := Metric.mem_nhds_iff.1 ng
  have hκ' : ∀ σ ∈ Ioo (-κ) κ, σ ∈ e.target ∧ e.symm σ ∈ S ∧ ‖ξ (e.symm σ) - ξ s₀‖ < δ / 2 := fun σ hσ =>
    hκb (by rw [Real.ball_eq_Ioo]; simpa using hσ)
  have hgt : ∀ σ ∈ Ioo (-κ) κ, det3 (ξ (e.symm σ) - ξ s₀) N M = σ * d := fun σ hσ => by
    have : h (e.symm σ) = σ := e.right_inv (hκ' σ hσ).1
    exact (div_eq_iff hd0).1 this
  let L := ‖N‖ + ‖M‖ + 1
  have nN := norm_nonneg N
  have nM := norm_nonneg M
  have hL : 0 < L := by positivity
  have hsm : ∀ ρ, 0 < ρ → ρ < δ / (2 * L) → ρ * (‖N‖ + ‖M‖) < δ / 2 := fun ρ h1 h2 => by
    rw [lt_div_iff₀ (by positivity)] at h2
    have : ρ * (‖N‖ + ‖M‖) = ρ * L - ρ := by simp only [L]; ring
    linarith
  let t : Tube (range ξ ∪ range η) (ξ s₀) :=
    { T := deriv ξ s₀, N := N, M := M, det := hd0, g := fun σ => ξ (e.symm σ), κ := κ, κ_pos := hκ, r₀ := δ / (2 * L), r₀_pos := by positivity
      cont := cg.mono fun σ hσ => (hκ' σ hσ).1
      g_zero := by simp only [e0]
      height := hgt
      mem := fun σ _ => Or.inl ⟨_, rfl⟩
      off := fun σ hσ z z0 hz hm => by
        have b1 : ‖z.re • N + z.im • M‖ < δ / 2 := by
          refine lt_of_le_of_lt ?_ (hsm ‖z‖ (norm_pos_iff.2 z0) hz)
          rw [mul_add]
          refine (norm_add_le _ _).trans (add_le_add ?_ ?_) <;> rw [norm_smul]
          · exact mul_le_mul_of_nonneg_right (Complex.abs_re_le_norm z) nN
          · exact mul_le_mul_of_nonneg_right (Complex.abs_im_le_norm z) nM
        have b2 : ‖ξ (e.symm σ) + z.re • N + z.im • M - ξ s₀‖ < δ := by
          have : ξ (e.symm σ) + z.re • N + z.im • M - ξ s₀ = (ξ (e.symm σ) - ξ s₀) + (z.re • N + z.im • M) := by abel
          rw [this]
          exact (norm_add_le _ _).trans_lt (by linarith [(hκ' σ hσ).2.2])
        rcases hm with ⟨s, hs⟩ | ⟨s, hs⟩
        · have sS : Int.fract s ∈ S := by
            by_contra hn
            have := farX s hn
            rw [hs] at this; linarith
          rw [fr pξ s] at hs
          have h1 : h (Int.fract s) = σ := by
            have : det3 (ξ (Int.fract s) - ξ s₀) N M = σ * d := by
              have e1 : ξ (Int.fract s) - ξ s₀ = (ξ (e.symm σ) - ξ s₀) + (z.re • N + z.im • M) := by rw [hs]; abel
              rw [e1, det3_add, det3_add, det3_smul, det3_smul, det3_left, det3_right, hgt σ hσ]; ring
            simp only [h]; rw [this, mul_div_cancel_right₀ _ hd0]
          have h2 : e.symm σ = Int.fract s := by rw [← h1]; exact e.left_inv sS.1
          rw [h2, add_assoc, left_eq_add] at hs
          have a1 : z.re * d = 0 := by
            have := congrArg (fun v => det3 v M (deriv ξ s₀)) hs
            simp only [det3_add, det3_smul, det3_left] at this
            rw [det3_cycle] at this; simpa [det3, d] using this
          have a2 : z.im * d = 0 := by
            have := congrArg (fun v => det3 v (deriv ξ s₀) N) hs
            simp only [det3_add, det3_smul, det3_right] at this
            rw [← det3_cycle] at this; simpa [det3, d] using this
          exact z0 (Complex.ext ((mul_eq_zero.1 a1).resolve_right hd0) ((mul_eq_zero.1 a2).resolve_right hd0))
        · have := farE s
          rw [hs] at this; linarith }
  refine ⟨t, δ / (2 * L), by positivity, fun ρ h1 h2 => ?_⟩
  have h3 := hsm ρ h1 h2
  refine ⟨?_, gaussInt_ring3_far hη h1.le (δ := δ) (by linarith) fun s _ => farE s⟩
  refine gaussInt_ring3_near hξ h0 hd hN hT (S := S) (fun s hs h4 => ?_) h1 (δ := δ) (by linarith) farR fun s hs u hu h4 => ?_
  · have h5 : h s = h s₀ := by rw [h00]; simp only [h]; rw [h4, zero_div]
    exact e.injOn hs.1 es h5
  · exact t.ring_off h1 h2 u (Or.inl ⟨s, h4⟩)

/-- Tubes exist at every point of the curve. -/
theorem exists_tube' {ξ η : ℝ → E3} (sξ : ContDiff ℝ 1 ξ) (pξ : ∀ s, ξ (s + 1) = ξ s) (hη : ClosedCurve 1 η) (pη : ∀ s, η (s + 1) = η s)
    (dis : ∀ s t, ξ s ≠ η t) (inj : ∀ s ∈ Ico (0 : ℝ) 1, ∀ t ∈ Ico (0 : ℝ) 1, ξ s = ξ t → s = t) (reg : ∀ s, deriv ξ s ≠ 0) (s₀ : ℝ) :
    ∃ t : Tube (range ξ ∪ range η) (ξ s₀), ∃ ρ₁ > 0, ρ₁ ≤ t.r₀ ∧ ∀ ρ, 0 < ρ → ρ < ρ₁ →
      gaussInt 1 1 ξ (ring3 (ξ s₀) t.N t.M ρ) = 1 ∧ gaussInt 1 1 η (ring3 (ξ s₀) t.N t.M ρ) = 0 := by
  have hp : Function.Periodic ξ 1 := pξ
  let k := s₀ - 1 / 2
  let ζ : ℝ → E3 := fun s => ξ (s + k)
  have rζ : range ζ = range ξ := by
    ext y; constructor
    · rintro ⟨s, rfl⟩; exact ⟨_, rfl⟩
    · rintro ⟨s, rfl⟩; exact ⟨s - k, by simp [ζ]⟩
  have sζ : ContDiff ℝ 1 ζ := sξ.comp (contDiff_id.add contDiff_const)
  have pζ : ∀ s, ζ (s + 1) = ζ s := fun s => by simp only [ζ]; rw [show s + 1 + k = s + k + 1 by ring, pξ]
  have inj' : ∀ s ∈ Ico (0 : ℝ) 1, ∀ t ∈ Ico (0 : ℝ) 1, ζ s = ζ t → s = t := fun s hs t ht e => by
    have fr : ∀ s, ξ s = ξ (Int.fract s) := fun s => by rw [Int.fract]; simpa using (hp.sub_int_mul_eq ⌊s⌋ (x := s)).symm
    have h1 := inj _ ⟨Int.fract_nonneg _, Int.fract_lt_one _⟩ _ ⟨Int.fract_nonneg _, Int.fract_lt_one _⟩ ((fr (s + k)).symm.trans (e.trans (fr (t + k))))
    obtain ⟨z, hz⟩ := Int.fract_eq_fract.1 h1
    have h2 : s - t = z := by linarith
    have h3 : (z : ℝ) < 1 := by linarith [hs.2, ht.1]
    have h4 : (-1 : ℝ) < z := by linarith [hs.1, ht.2]
    have h5 : z = 0 := by have : z < 1 := by exact_mod_cast h3
                          have : -1 < z := by exact_mod_cast h4
                          omega
    rw [h5] at h2; push_cast at h2; linarith
  have half : ζ (1 / 2) = ξ s₀ := by simp only [ζ, k]; congr 1; ring
  have H := exists_tube sζ pζ hη pη (fun s t => dis _ _) inj' (s₀ := 1 / 2) (by constructor <;> norm_num)
    (by simp only [ζ]; rw [deriv_comp_add_const]; exact reg _)
  rw [rζ, half] at H
  obtain ⟨t, ρ₁, h1, h2⟩ := H
  refine ⟨t, min ρ₁ t.r₀, lt_min h1 t.r₀_pos, min_le_right _ _, fun ρ h3 h4 => ⟨?_, (h2 ρ h3 (h4.trans_le (min_le_left _ _))).2⟩⟩
  refine Eq.trans ?_ (h2 ρ h3 (h4.trans_le (min_le_left _ _))).1
  have := gaussInt_deform (a := 1) (b := 1) (Γ := fun τ s => ξ (s + τ * k)) (H := fun _ => ring3 (ξ s₀) t.N t.M ρ)
    (sξ.continuous.comp (f := fun q : ℝ × ℝ => q.2 + q.1 * k) (by fun_prop)).continuousOn
    ((closedCurve_ring3 _ _ _ ρ).cont.comp continuousOn_snd fun q hq => hq.2)
    (fun τ _ => closedCurveE3 (sξ.comp (contDiff_id.add contDiff_const)) (by show ξ (1 + τ * k) = ξ (0 + τ * k); rw [add_comm (1 : ℝ), pξ, zero_add]))
    (fun _ _ => closedCurve_ring3 _ _ _ ρ) fun τ _ s _ u _ e => t.ring_off h3 (h4.trans_le (min_le_right _ _)) u (Or.inl ⟨_, e⟩)
  simpa only [zero_mul, add_zero, one_mul] using this

end QOU.TripleLinking
