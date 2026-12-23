import MathlibExt.LipschitzFlow
import MathlibExt.SlicePerturbation

/-!
# Orbits of a Reeb flow on the 3-sphere that follow a prescribed sequence of points in the plane

`L` is a finite list of smooth functions with compact support on the plane, `M` a radius. `exists_reeb`
gives a contact form on the 3-sphere whose Reeb flow returns to a disc with the composition of the flows of
the list as return map: a sequence of points `P 0, P 1, …` in which `P (k+1)` is reached from `P k` by the
flows of the list is followed by one orbit, and this orbit enters the open set `window N O` exactly when
some `P k` is in `O`.
-/

set_option autoImplicit false

open Set Complex Topology MeasureTheory
open scoped ContDiff ComplexConjugate

noncomputable section

namespace MathlibExt.SliceFlow

open MathlibExt.BoxIsotopy MathlibExt.ReebSphere MathlibExt.ReebSphere.Perturbation MathlibExt.LipschitzFlow

/-- The point of the sphere over the point `p / N` of the disc. -/
def base (N : ℕ) (p : ℝ × ℝ) : E := Perturbation.lift 0 (toC ((N : ℝ)⁻¹ • p))

/-- The open set of points whose angle is less than a sixth of a turn and whose place in the disc is in
`O / N`. -/
def window (N : ℕ) (O : Set (ℝ × ℝ)) : Set E :=
  {p | ‖p.2‖ < 2 * p.2.re} ∩
    (fun p : E => ((N : ℝ) * (p.1 * conj p.2 / ‖p.2‖).re, (N : ℝ) * (p.1 * conj p.2 / ‖p.2‖).im)) ⁻¹' O

/-- The disc transverse to the flow: the points where the second coordinate is real and positive. -/
def disc : Set E := {p | p ∈ sphere ∧ p.2.im = 0 ∧ 0 < p.2.re}

theorem isOpen_window (N : ℕ) {O : Set (ℝ × ℝ)} (hO : IsOpen O) : IsOpen (window N O) := by
  refine ContinuousOn.isOpen_inter_preimage ?_
    (isOpen_lt continuous_snd.norm (continuous_const.mul (continuous_re.comp continuous_snd))) hO
  have h : ContinuousOn (fun p : E => p.1 * conj p.2 / (‖p.2‖ : ℂ)) {p : E | ‖p.2‖ < 2 * p.2.re} := by
    refine ContinuousOn.div (by fun_prop) (by fun_prop) fun p hp h0 => ?_
    have h1 : ‖p.2‖ = 0 := by exact_mod_cast h0
    rw [norm_eq_zero] at h1
    simp [h1] at hp
  exact (continuousOn_const.mul (continuous_re.comp_continuousOn h)).prodMk
    (continuousOn_const.mul (continuous_im.comp_continuousOn h))

theorem lift_mem_window {N : ℕ} {O : Set (ℝ × ℝ)} {θ : ℝ} {Z : ℂ} (h : ‖Z‖ ≤ 1 / 2) :
    Perturbation.lift θ Z ∈ window N O ↔ 1 / 2 < Real.cos θ ∧ ((N : ℝ) * Z.re, (N : ℝ) * Z.im) ∈ O := by
  have hs : 0 < √(1 - normSq Z) := Real.sqrt_pos.2 (pos_of_le h)
  set s := √(1 - normSq Z) with hs'
  have hs0 : (s : ℂ) ≠ 0 := by exact_mod_cast hs.ne'
  have h1 : ‖(s : ℂ) * cexp (θ * I)‖ = s := by
    rw [norm_mul, norm_exp_ofReal_mul_I, mul_one, norm_real, Real.norm_eq_abs, abs_of_pos hs]
  have h2 : cexp (θ * I) * conj (cexp (θ * I)) = 1 := by
    rw [mul_conj, normSq_exp]; simp
  have h3 : Z * cexp (θ * I) * conj ((s : ℂ) * cexp (θ * I)) / (s : ℂ) = Z := by
    rw [map_mul, conj_ofReal, div_eq_iff hs0]
    linear_combination Z * s * h2
  have h4 : ((s : ℂ) * cexp (θ * I)).re = s * Real.cos θ := by
    rw [re_ofReal_mul, exp_ofReal_mul_I_re]
  simp only [window, Perturbation.lift, mem_inter_iff, mem_setOf_eq, mem_preimage, ← hs', h1, h3, h4]
  refine and_congr_left fun _ => ⟨fun h => ?_, fun h => ?_⟩ <;> nlinarith

theorem scale_back {N : ℕ} (hN : 0 < N) (p : ℝ × ℝ) :
    ((N : ℝ) * (toC ((N : ℝ)⁻¹ • p)).re, (N : ℝ) * (toC ((N : ℝ)⁻¹ • p)).im) = p := by
  have : (N : ℝ) ≠ 0 := by exact_mod_cast hN.ne'
  ext <;> simp [this]

/-- The point `θ` of a turn with `cos θ > 1/2` is in the first or the last sixth. -/
theorem sixth {θ : ℝ} (h : 1 / 2 < Real.cos θ) :
    θ ≤ Real.pi / 3 ∨ Real.pi ≤ θ := by
  by_contra hn
  rw [not_or, not_le, not_le] at hn
  have := Real.cos_le_cos_of_nonneg_of_le_pi (by positivity) hn.2.le hn.1.le
  rw [Real.cos_pi_div_three] at this
  linarith

theorem lift_mem_disc {θ : ℝ} {Z : ℂ} (h : ‖Z‖ ≤ 1 / 2) :
    Perturbation.lift θ Z ∈ disc ↔ Real.sin θ = 0 ∧ 0 < Real.cos θ := by
  have hs : 0 < √(1 - normSq Z) := Real.sqrt_pos.2 (pos_of_le h)
  rw [disc, mem_setOf_eq, and_iff_right (lift_mem h)]
  simp only [Perturbation.lift, re_ofReal_mul, im_ofReal_mul,
    exp_ofReal_mul_I_re, exp_ofReal_mul_I_im, mul_eq_zero, hs.ne', false_or, mul_pos_iff_of_pos_left hs]

/-- Inside one turn the disc is not met. -/
theorem not_mem_disc {θ : ℝ} (h0 : 0 < θ) (h1 : θ < 2 * Real.pi) :
    ¬ (Real.sin θ = 0 ∧ 0 < Real.cos θ) := by
  rintro ⟨h2, h3⟩
  rcases lt_trichotomy θ Real.pi with h | h | h
  · exact (Real.sin_pos_of_pos_of_lt_pi h0 h).ne' h2
  · rw [h, Real.cos_pi] at h3; linarith
  · rw [← Real.sin_sub_two_pi] at h2
    exact (Real.sin_neg_of_neg_of_neg_pi_lt (by linarith) (by linarith)).ne h2

section period

variable {K : Perturbation} {N : ℕ} {p q : ℝ × ℝ} {z : ℝ → ℂ}

/-- **One period.** -/
theorem period (hN : 0 < N) (hq : ∀ θ ∈ Icc Real.pi (2 * Real.pi), z θ = toC ((N : ℝ)⁻¹ • q))
    (hp : ∀ θ ∈ Icc 0 (Real.pi / 3), z θ = toC ((N : ℝ)⁻¹ • p))
    (hz : ∀ θ ∈ Icc 0 (2 * Real.pi), ‖z θ‖ ≤ 1 / 2 ∧ HasDerivAt z (K.Y (cexp (θ * I), z θ)) θ)
    {φ : ℝ → E} (hφ : ∀ t, HasDerivAt φ (K.R (φ t)) t) (h0 : φ 0 = base N p) :
    ∃ T : ℝ, 1 ≤ T ∧ φ T = base N q ∧ (∀ t ∈ Ioo 0 T, φ t ∉ disc) ∧
      ∀ O : Set (ℝ × ℝ), p ∉ O → q ∉ O → ∀ t ∈ Icc 0 T, φ t ∉ window N O := by
  have hπ := Real.pi_pos
  have h2π : (0 : ℝ) ≤ 2 * Real.pi := by linarith
  obtain ⟨C, hC⟩ := exists_lipschitz K.contDiff_R K.hasCompactSupport_R
  set r : ℝ → ℝ := fun θ => K.ρ (cexp (θ * I), IccExtend h2π ((Icc 0 (2 * Real.pi)).restrict z) θ)
    with hr
  have hzc : ContinuousOn z (Icc 0 (2 * Real.pi)) := fun θ hθ =>
    (hz θ hθ).2.continuousAt.continuousWithinAt
  have hrc : Continuous r := by
    have h1 : Continuous K.ρ := by
      exact continuous_const.add (K.smooth.continuous.add (continuous_im.comp
        ((continuous_conj.comp continuous_snd).mul K.contDiff_Y.continuous)))
    exact h1.comp ((by fun_prop : Continuous fun θ : ℝ => cexp (θ * I)).prodMk
      hzc.restrict.Icc_extend')
  have hr1 : ∀ θ, 7 / 8 ≤ r θ ∧ r θ ≤ 9 / 8 := fun θ => K.ρ_mem (normSq_exp θ)
  have hr2 : ∀ θ ∈ Icc 0 (2 * Real.pi), r θ = K.ρ (cexp (θ * I), z θ) := fun θ hθ => by
    simp only [hr]; rw [IccExtend_of_mem _ _ hθ]; rfl
  have hc : ∀ θ ∈ Icc 0 (2 * Real.pi),
      HasDerivAt (fun θ => Perturbation.lift θ (z θ)) (r θ • K.R (Perturbation.lift θ (z θ))) θ := fun θ hθ => by
    obtain ⟨h1, h2⟩ := hz θ hθ
    have h3 : K.α (Perturbation.lift θ (z θ)) (K.V (Perturbation.lift θ (z θ))) = r θ := by
      rw [hr2 θ hθ]
      exact K.α_V (normSq_exp θ) (Real.sqrt_pos.2 (pos_of_le h1)) (sq_add h1)
    rw [K.R_eq (lift_mem h1), h3, smul_smul, mul_inv_cancel₀ (by linarith [(hr1 θ).1]), one_smul]
    exact K.hasDerivAt_lift h1 h2
  have hS := eq_of_reparam (γ := φ) (c := fun θ => Perturbation.lift θ (z θ)) (B := 9 / 8) hC hrc
    (fun θ _ => abs_le.2 ⟨by linarith [(hr1 θ).1], (hr1 θ).2⟩) hφ hc
    (by simp only [h0, base, hp 0 ⟨le_rfl, by positivity⟩])
  set S : ℝ → ℝ := fun t => ∫ x in (0 : ℝ)..t, r x with hSd
  have hS0 : S 0 = 0 := by simp [hSd]
  have hSc : Continuous S := intervalIntegral.continuous_primitive (fun _ _ => hrc.intervalIntegrable _ _) 0
  refine ⟨S (2 * Real.pi), ?_, ?_, fun t ht => ?_, fun O hpO hqO t ht => ?_⟩
  · have := intervalIntegral.integral_mono_on h2π (intervalIntegrable_const (c := (7 / 8 : ℝ)))
      (hrc.intervalIntegrable (μ := volume) 0 (2 * Real.pi)) fun x _ => (hr1 x).1
    simp only [intervalIntegral.integral_const, smul_eq_mul] at this
    have h2 := Real.two_le_pi
    simp only [hSd]; linarith
  · rw [hS _ ⟨h2π, le_rfl⟩]
    simp only [hq _ ⟨by linarith, le_rfl⟩, base, Perturbation.lift]
    simp
  · obtain ⟨θ, hθ, rfl⟩ := intermediate_value_Icc h2π hSc.continuousOn (hS0.symm ▸ Ioo_subset_Icc_self ht)
    rw [hS θ hθ, lift_mem_disc (hz θ hθ).1]
    refine not_mem_disc (lt_of_le_of_ne hθ.1 ?_) (lt_of_le_of_ne hθ.2 ?_)
    · rintro rfl; exact ht.1.ne' hS0
    · rintro rfl; exact ht.2.ne rfl
  · rw [← hS0] at ht
    obtain ⟨θ, hθ, rfl⟩ := intermediate_value_Icc h2π hSc.continuousOn ht
    rw [hS θ hθ, lift_mem_window (hz θ hθ).1]
    rintro ⟨h1, h2⟩
    rcases sixth h1 with h | h
    · rw [hp θ ⟨hθ.1, h⟩, scale_back hN] at h2; exact hpO h2
    · rw [hq θ ⟨h, hθ.2⟩, scale_back hN] at h2; exact hqO h2

end period

theorem norm_base {N : ℕ} (hN : 0 < N) {M : ℝ} (hM : 4 * M ≤ N) {p : ℝ × ℝ} (hp : ‖p‖ ≤ M) :
    ‖toC ((N : ℝ)⁻¹ • p)‖ ≤ 1 / 2 := by
  have hN0 : (0 : ℝ) < N := by exact_mod_cast hN
  refine (norm_toC_le _).trans ?_
  rw [norm_smul, norm_inv, Real.norm_eq_abs, abs_of_pos hN0, inv_mul_eq_div]
  have : ‖p‖ / N ≤ 1 / 4 := by rw [div_le_iff₀ hN0]; linarith
  linarith

theorem base_mem_window {N : ℕ} (hN : 0 < N) {M : ℝ} (hM : 4 * M ≤ N) {p : ℝ × ℝ} (hp : ‖p‖ ≤ M)
    {O : Set (ℝ × ℝ)} : base N p ∈ window N O ↔ p ∈ O := by
  rw [base, lift_mem_window (norm_base hN hM hp), scale_back hN, Real.cos_zero]
  exact and_iff_right (by norm_num)

/-- **A Reeb flow with a prescribed return map.** There are a scale `N` and a smooth contact form on the
3-sphere, with Reeb field `K.R`, such that every integral curve `φ` that starts over `p` follows the steps
`Path M L`: its first return to the disc is over `q` if one step leads from `p` to `q`; it reaches the window over `O` in finite positive time if a finite number of steps leads from `p`
into `O`, and it never does if an infinite sequence of steps starts at `p` and avoids `O`. -/
theorem exists_reeb (L : List (ℝ × ℝ → ℝ)) (hL : ∀ f ∈ L, Good f) (M : ℝ) :
    ∃ (N : ℕ) (K : Perturbation), 0 < N ∧ (∀ p, ‖p‖ ≤ M → base N p ∈ disc) ∧
      ∀ (p : ℝ × ℝ) (φ : ℝ → E), φ 0 = base N p → (∀ t, HasDerivAt φ (K.R (φ t)) t) →
      (∀ q, ‖p‖ ≤ M → Path M L p q → ∃ T, 0 < T ∧ φ T = base N q ∧ ∀ t ∈ Ioo 0 T, φ t ∉ disc) ∧
      ∀ (O : Set (ℝ × ℝ)) (P : ℕ → ℝ × ℝ), P 0 = p → (∀ k, ‖P k‖ ≤ M) →
        (∀ n, (∀ k < n, Path M L (P k) (P (k + 1))) → P n ∈ O → ∃ t, 0 ≤ t ∧ φ t ∈ window N O) ∧
        ((∀ k, Path M L (P k) (P (k + 1))) → (∀ k, P k ∉ O) → ∀ t, 0 ≤ t → φ t ∉ window N O) := by
  obtain ⟨N₀, hN₀, H⟩ := exists_curve L hL M
  obtain ⟨N₁, hN₁⟩ := exists_nat_ge (4 * M)
  set N := max N₀ N₁
  have hN : 0 < N := lt_max_of_lt_left hN₀
  have hNM : 4 * M ≤ N := hN₁.trans (by exact_mod_cast le_max_right _ _)
  obtain ⟨K, hK⟩ := H N (le_max_left _ _)
  refine ⟨N, K, hN, fun p hp => ?_, fun p φ h0 hφ => ⟨fun q hp hq => ?_, fun O P hP0 hP => ?_⟩⟩
  · rw [base, lift_mem_disc (norm_base hN hNM hp)]; simp
  · obtain ⟨z, h1, h2, h3⟩ := hK _ _ hp hq
    obtain ⟨T, hT, hT', h4, -⟩ := period hN h1 h2 h3 hφ h0
    exact ⟨T, by linarith, hT', h4⟩
  -- one step, from any time
  have step : ∀ k, Path M L (P k) (P (k + 1)) → ∀ s, φ s = base N (P k) → ∃ s', s + 1 ≤ s' ∧
      φ s' = base N (P (k + 1)) ∧ (P k ∉ O → P (k + 1) ∉ O → ∀ t ∈ Icc s s', φ t ∉ window N O) := by
    intro k hk s hs
    obtain ⟨z, h1, h2, h3⟩ := hK _ _ (hP k) hk
    obtain ⟨T, hT, hT', -, h4⟩ := period hN h1 h2 h3 (φ := fun t => φ (t + s))
      (fun t => (hφ (t + s)).comp_add_const t s) (by simpa using hs)
    refine ⟨T + s, by linarith, hT', fun h5 h6 t ht => ?_⟩
    simpa using h4 O h5 h6 (t - s) ⟨by linarith [ht.1], by linarith [ht.2]⟩
  refine ⟨fun n hn hO => ?_, fun hn hO => ?_⟩
  · have : ∀ k ≤ n, ∃ t, 0 ≤ t ∧ φ t = base N (P k) := fun k => by
      induction k with
      | zero => exact fun _ => ⟨0, le_rfl, by rw [h0, hP0]⟩
      | succ k ih =>
        intro hk
        obtain ⟨t, ht, h1⟩ := ih (by omega)
        obtain ⟨s', hs, h2, -⟩ := step k (hn k (by omega)) t h1
        exact ⟨s', by linarith, h2⟩
    obtain ⟨t, ht, h1⟩ := this n le_rfl
    exact ⟨t, ht, by rw [h1, base_mem_window hN hNM (hP n)]; exact hO⟩
  · have : ∀ k : ℕ, ∃ s : ℝ, (k : ℝ) ≤ s ∧ φ s = base N (P k) ∧ ∀ t ∈ Icc 0 s, φ t ∉ window N O := fun k => by
      induction k with
      | zero =>
        refine ⟨0, by simp, by rw [h0, hP0], fun t ht => ?_⟩
        rw [show t = 0 from le_antisymm ht.2 ht.1, h0, ← hP0, base_mem_window hN hNM (hP 0)]
        exact hO 0
      | succ k ih =>
        obtain ⟨s, hs, h1, h2⟩ := ih
        obtain ⟨s', hs', h3, h4⟩ := step k (hn k) s h1
        refine ⟨s', by push_cast; linarith, h3, fun t ht => ?_⟩
        rcases le_total t s with h | h
        · exact h2 t ⟨ht.1, h⟩
        · exact h4 (hO k) (hO _) t ⟨h, ht.2⟩
    intro t ht
    obtain ⟨k, hk⟩ := exists_nat_ge t
    obtain ⟨s, hs, -, h⟩ := this k
    exact h t ⟨ht, hk.trans hs⟩

end MathlibExt.SliceFlow
