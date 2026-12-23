import MathlibExt.BoxIsotopy
import MathlibExt.ReebSpherePerturbed
import MathlibExt.TimeSlots

/-!
# Finitely many plane flows, one after the other, as one small time-dependent Hamiltonian

`h 0, …, h (n - 1)` are smooth functions with compact support on the plane. For every large scale `N` the
time-dependent Hamiltonian `(2/N²) ∑ b_j(e) h_j(N Z)` is a `Perturbation` (`perturbation`), and its flow
over one turn of the circle is, up to the scale, the flow of `h 0`, then that of `h 1`, and so on
(`exists_curve`).
-/

set_option autoImplicit false

open Set Complex Topology
open scoped ContDiff ComplexConjugate

noncomputable section

namespace MathlibExt.SliceFlow

open MathlibExt.BoxIsotopy MathlibExt.TimeSlots MathlibExt.ReebSphere

/-- The point of `ℂ` with given coordinates. -/
def toC (w : ℝ × ℝ) : ℂ := ⟨w.1, w.2⟩

@[simp] theorem toC_re (w : ℝ × ℝ) : (toC w).re = w.1 := rfl
@[simp] theorem toC_im (w : ℝ × ℝ) : (toC w).im = w.2 := rfl

theorem toC_eq (w : ℝ × ℝ) : toC w = equivRealProdCLM.symm w := by
  apply equivRealProdCLM.injective; rw [ContinuousLinearEquiv.apply_symm_apply]; rfl

theorem norm_toC_le (w : ℝ × ℝ) : ‖toC w‖ ≤ 2 * ‖w‖ := by
  refine (norm_le_abs_re_add_abs_im _).trans ?_
  have h1 := norm_fst_le w
  have h2 := norm_snd_le w
  rw [Real.norm_eq_abs] at h1 h2
  simp only [toC_re, toC_im]; linarith

/-- The scaling `(e, Z) ↦ N Z`, in coordinates. -/
def scale (N : ℝ) : ℂ × ℂ →L[ℝ] ℝ × ℝ :=
  (N • reCLM.comp (ContinuousLinearMap.snd ℝ ℂ ℂ)).prod (N • imCLM.comp (ContinuousLinearMap.snd ℝ ℂ ℂ))

theorem scale_apply (N : ℝ) (x : ℂ × ℂ) : scale N x = (N * x.2.re, N * x.2.im) := rfl

variable (n : ℕ) (h : ℕ → ℝ × ℝ → ℝ)

/-- The time-dependent Hamiltonian. -/
def ham (N : ℝ) (x : ℂ × ℂ) : ℝ := 2 / N ^ 2 * ∑ j ∈ Finset.range n, b n j x.1 * h j (scale N x)

variable {n h}

theorem contDiff_ham (hg : ∀ j, Good (h j)) (N : ℝ) : ContDiff ℝ ∞ (ham n h N) :=
  contDiff_const.mul (ContDiff.sum fun j _ => ((contDiff_b n j).comp contDiff_fst).mul
    ((hg j).1.comp (scale N).contDiff))

theorem fderiv_ham (hg : ∀ j, Good (h j)) (N : ℝ) (e Z a : ℂ) :
    fderiv ℝ (ham n h N) (e, Z) (0, a) = 2 / N ^ 2 * ∑ j ∈ Finset.range n,
      b n j e * fderiv ℝ (h j) (scale N (e, Z)) (N * a.re, N * a.im) := by
  have H : HasFDerivAt (ham n h N) _ (e, Z) := (HasFDerivAt.fun_sum (u := Finset.range n) fun j _ =>
    ((((contDiff_b n j).differentiable (by simp)).differentiableAt (x := e)).hasFDerivAt.comp (e, Z)
      (hasFDerivAt_fst (𝕜 := ℝ) (p := (e, Z)))).mul
    ((((hg j).1.differentiable (by simp)).differentiableAt (x := scale N (e, Z))).hasFDerivAt.comp (e, Z)
      (scale N).hasFDerivAt)).const_mul (2 / N ^ 2)
  rw [H.fderiv]
  simp [scale_apply]

theorem halfField_ham (hg : ∀ j, Good (h j)) {N : ℝ} (hN : N ≠ 0) (e Z : ℂ) :
    halfField (ham n h N) (e, Z) =
      toC (N⁻¹ • ∑ j ∈ Finset.range n, b n j e • field (h j) (scale N (e, Z))) := by
  have hs : ∀ (j : ℕ) (u v : ℝ), fderiv ℝ (h j) (scale N (e, Z)) (N * u, N * v) =
      N * fderiv ℝ (h j) (scale N (e, Z)) (u, v) := fun j u v => by
    rw [← smul_eq_mul (a := N) (b := fderiv ℝ (h j) (scale N (e, Z)) (u, v)), ← map_smul]; rfl
  apply Complex.ext
  · simp only [halfField, fderiv_ham hg, toC_re, Prod.smul_fst, Prod.fst_sum, smul_eq_mul, field, hs,
      I_re, I_im, Finset.mul_sum, Finset.sum_div]
    refine Finset.sum_congr rfl fun j _ => ?_
    grind
  · simp only [halfField, fderiv_ham hg, toC_im, Prod.smul_snd, Prod.snd_sum, smul_eq_mul, field, hs,
      one_re, one_im, Finset.mul_sum, Finset.sum_div, neg_div, ← Finset.sum_neg_distrib]
    refine Finset.sum_congr rfl fun j _ => ?_
    grind

/-- The function that has to be small. -/
def g (f : ℝ × ℝ → ℝ) (w : ℝ × ℝ) : ℝ := 2 * f w + (w.1 * (field f w).2 - w.2 * (field f w).1)

theorem exists_bound_b (n j : ℕ) : ∃ C, ∀ e : ℂ, normSq e = 1 → |b n j e| ≤ C := by
  obtain ⟨C, hC⟩ := (isCompact_sphere (0 : ℂ) 1).exists_bound_of_continuousOn
    (contDiff_b n j).continuous.continuousOn
  refine ⟨C, fun e he => hC e ?_⟩
  rw [normSq_eq_norm_sq] at he
  rw [mem_sphere_zero_iff_norm]
  nlinarith [norm_nonneg e]

theorem exists_radius {f : ℝ × ℝ → ℝ} (hf : Good f) : ∃ r, ∀ w, r < ‖w‖ → f w = 0 := by
  obtain ⟨r, hr⟩ := hf.2.isCompact.isBounded.exists_norm_le
  exact ⟨r, fun w hw => image_eq_zero_of_notMem_tsupport fun h' => (hr w h').not_gt hw⟩

/-- **For every large scale the Hamiltonian is a perturbation.** -/
theorem exists_perturbation (hg : ∀ j, Good (h j)) : ∃ N₀ : ℕ, 0 < N₀ ∧ ∀ N : ℕ, N₀ ≤ N →
    ∃ K : Perturbation, K.κ = ham n h N := by
  have exists_bound : ∀ {f : ℝ × ℝ → ℝ}, Good f → ∃ C, ∀ w, |g f w| ≤ C := fun {f} hf => by
    have hd : ∀ v, Continuous fun w => fderiv ℝ f w v := fun v =>
      (hf.1.continuous_fderiv (by simp)).clm_apply continuous_const
    have hc : Continuous (g f) := by
      unfold g field
      have := hf.1.continuous
      have h1 := hd (0, 1)
      have h2 := hd (1, 0)
      fun_prop
    obtain ⟨C, hC⟩ := hf.2.isCompact.exists_bound_of_continuousOn hc.continuousOn
    refine ⟨max C 0, fun w => ?_⟩
    by_cases hw : w ∈ tsupport f
    · exact (hC w hw).trans (le_max_left _ _)
    · have h1 : fderiv ℝ f w = 0 := fderiv_of_notMem_tsupport (𝕜 := ℝ) hw
      simp [g, field, h1, image_eq_zero_of_notMem_tsupport hw]
  choose C hC using fun j => exists_bound (hg j)
  choose B hB using exists_bound_b n
  choose r hr using fun j => exists_radius (hg j)
  obtain ⟨N₀, hN₀⟩ := exists_nat_ge (max 1 (max (8 * ∑ j ∈ Finset.range n, B j * C j)
    (4 * ∑ j ∈ Finset.range n, |r j|)))
  have h1 : (1 : ℝ) ≤ N₀ := (le_max_left _ _).trans hN₀
  refine ⟨N₀, by exact_mod_cast h1, fun N hN => ?_⟩
  have hN' : (N₀ : ℝ) ≤ N := by exact_mod_cast hN
  have hN1 : (1 : ℝ) ≤ N := h1.trans hN'
  have hC' : 8 * ∑ j ∈ Finset.range n, B j * C j ≤ N :=
    ((le_max_left _ _).trans ((le_max_right _ _).trans hN₀)).trans hN'
  have hr' : 4 * ∑ j ∈ Finset.range n, |r j| ≤ N :=
    ((le_max_right _ _).trans ((le_max_right _ _).trans hN₀)).trans hN'
  have hN0 : (N : ℝ) ≠ 0 := by linarith
  refine ⟨⟨ham n h N, contDiff_ham hg N, fun e Z hZ => ?_, fun e Z he => ?_⟩, rfl⟩
  · rw [ham, Finset.sum_eq_zero, mul_zero]
    intro j hj
    rw [hr j, mul_zero]
    have h2 : |r j| ≤ ∑ j ∈ Finset.range n, |r j| :=
      Finset.single_le_sum (f := fun j => |r j|) (fun _ _ => abs_nonneg _) hj
    have h3 := norm_toC_le (scale N (e, Z))
    have h4 : toC (scale N (e, Z)) = (N : ℝ) • Z := by apply Complex.ext <;> simp [scale_apply]
    rw [h4, norm_smul, Real.norm_eq_abs, abs_of_nonneg (by linarith)] at h3
    have := le_abs_self (r j)
    nlinarith
  · have key : ham n h N (e, Z) + (conj Z * halfField (ham n h N) (e, Z)).im =
        (∑ j ∈ Finset.range n, b n j e * g (h j) (scale N (e, Z))) / N ^ 2 := by
      rw [halfField_ham hg hN0]
      simp only [mul_im, conj_re, conj_im, toC_re, toC_im, Prod.smul_fst, Prod.smul_snd, Prod.fst_sum,
        Prod.snd_sum, smul_eq_mul, ham, Finset.mul_sum, Finset.sum_div, ← Finset.sum_add_distrib]
      refine Finset.sum_congr rfl fun j _ => ?_
      simp only [g, scale_apply]
      grind
    rw [key, abs_div, abs_of_nonneg (by positivity : (0 : ℝ) ≤ (N : ℝ) ^ 2), div_le_iff₀ (by positivity)]
    calc |∑ j ∈ Finset.range n, b n j e * g (h j) (scale N (e, Z))|
        ≤ ∑ j ∈ Finset.range n, |b n j e * g (h j) (scale N (e, Z))| := Finset.abs_sum_le_sum_abs _ _
      _ ≤ ∑ j ∈ Finset.range n, B j * C j := Finset.sum_le_sum fun j _ => by
          rw [abs_mul]
          exact mul_le_mul (hB j e he) (hC j _) (abs_nonneg _) ((abs_nonneg _).trans (hB j e he))
      _ ≤ 1 / 8 * N ^ 2 := by nlinarith

/-- The pieces of a path. -/
theorem Path.pieces {M : ℝ} {L : List (ℝ × ℝ → ℝ)} {p q : ℝ × ℝ} (H : Path M L p q) (hp : ‖p‖ ≤ M) :
    ∃ (P : ℕ → ℝ × ℝ) (γ : ℕ → ℝ → ℝ × ℝ), P 0 = p ∧ P L.length = q ∧ (∀ j, ‖P j‖ ≤ M) ∧
      ∀ j < L.length, γ j 0 = P j ∧ γ j 1 = P (j + 1) ∧
        ∀ t ∈ Icc (0 : ℝ) 1, HasDerivAt (γ j) (field (L.getD j 0) (γ j t)) t ∧ ‖γ j t‖ ≤ M := by
  induction L generalizing p with
  | nil => exact ⟨fun _ => p, fun _ _ => p, rfl, H, fun _ => hp, fun j hj => absurd hj (by simp)⟩
  | cons a L ih =>
    obtain ⟨s, ⟨c, h0, h1, h2⟩, h3⟩ := H
    obtain ⟨P, γ, k0, k1, k2, k3⟩ := ih h3 (h1 ▸ (h2 1 (by simp)).2)
    refine ⟨fun j => Nat.casesOn (motive := fun _ => ℝ × ℝ) j p P,
      fun j => Nat.casesOn (motive := fun _ => ℝ → ℝ × ℝ) j c γ, rfl, k1, fun j => ?_, fun j hj => ?_⟩
    · cases j with
      | zero => exact hp
      | succ j => exact k2 j
    · cases j with
      | zero => exact ⟨h0, h1.trans k0.symm, fun t ht => by simpa using h2 t ht⟩
      | succ j => simpa using k3 j (by simpa using hj)

section curve

variable {P : ℕ → ℝ × ℝ} {γ : ℕ → ℝ → ℝ × ℝ} {M : ℝ}

/-- At most one piece is under way: the earlier ones are finished, the later ones have not begun. -/
theorem sum_pieces_eq {n : ℕ} {s : ℕ → ℝ} (h0 : ∀ j < n, γ j 0 = P j) (h1 : ∀ j < n, γ j 1 = P (j + 1))
    {J : ℕ} (hJ : J < n) (hl : ∀ i < J, s i = 1) (hr : ∀ i < n, J < i → s i = 0) :
    P 0 + ∑ j ∈ Finset.range n, (γ j (s j) - P j) = γ J (s J) := by
  have e1 : ∑ j ∈ Finset.range J, (γ j (s j) - P j) = P J - P 0 := by
    rw [← Finset.sum_range_sub]
    exact Finset.sum_congr rfl fun j hj => by
      rw [Finset.mem_range] at hj; rw [hl j hj, h1 j (hj.trans hJ)]
  have e2 : ∑ j ∈ Finset.Ico (J + 1) n, (γ j (s j) - P j) = 0 := Finset.sum_eq_zero fun j hj => by
    rw [Finset.mem_Ico] at hj
    rw [hr j hj.2 hj.1, h0 j hj.2, sub_self]
  rw [← Finset.sum_range_add_sum_Ico _ (Nat.succ_le_of_lt hJ), Finset.sum_range_succ, e1, e2]
  abel

/-- The curve that follows the pieces one after the other. -/
def curve (n : ℕ) (P : ℕ → ℝ × ℝ) (γ : ℕ → ℝ → ℝ × ℝ) (θ : ℝ) : ℝ × ℝ :=
  P 0 + ∑ j ∈ Finset.range n, (γ j (σ n j θ) - P j)

theorem norm_curve_le (hP : ∀ j, ‖P j‖ ≤ M) (h0 : ∀ j < n, γ j 0 = P j)
    (h1 : ∀ j < n, γ j 1 = P (j + 1)) (hγ : ∀ j < n, ∀ t ∈ Icc (0 : ℝ) 1, ‖γ j t‖ ≤ M) {θ : ℝ}
    (hθ : 0 ≤ θ) (hθ' : θ ≤ 2 * Real.pi) : ‖curve n P γ θ‖ ≤ M := by
  classical
  by_cases h : ∃ i, i < n ∧ σ n i θ ≠ 1
  · have hs := Nat.find_spec h
    rw [curve, sum_pieces_eq h0 h1 hs.1 (fun i hi => by
      by_contra hn; exact Nat.find_min h hi ⟨hi.trans hs.1, hn⟩)
      fun i hi hij => σ_order hij hi hθ hθ' hs.2]
    exact hγ _ hs.1 _ (σ_mem hs.1 hθ hθ')
  · push_neg at h
    rcases Nat.eq_zero_or_pos n with rfl | hn
    · simpa [curve] using hP 0
    · have hn' : n - 1 < n := by omega
      rw [curve, sum_pieces_eq h0 h1 hn' (fun i hi => h i (hi.trans hn')) fun i hi hij => absurd hij (by omega)]
      exact hγ _ hn' _ (σ_mem hn' hθ hθ')

theorem hasDerivAt_curve (h0 : ∀ j < n, γ j 0 = P j) (h1 : ∀ j < n, γ j 1 = P (j + 1))
    (hγ : ∀ j < n, ∀ t ∈ Icc (0 : ℝ) 1, HasDerivAt (γ j) (field (h j) (γ j t)) t) {θ : ℝ}
    (hθ : 0 ≤ θ) (hθ' : θ ≤ 2 * Real.pi) : HasDerivAt (curve n P γ)
      (∑ j ∈ Finset.range n, b n j (cexp (θ * I)) • field (h j) (curve n P γ θ)) θ := by
  have H : HasDerivAt (curve n P γ) (∑ j ∈ Finset.range n,
      b n j (cexp (θ * I)) • field (h j) (γ j (σ n j θ))) θ :=
    (HasDerivAt.fun_sum fun j hj => by
      rw [Finset.mem_range] at hj
      exact ((hγ j hj _ (σ_mem hj hθ hθ')).scomp θ (hasDerivAt_σ n j θ)).sub_const _).const_add _
  convert H using 1
  refine Finset.sum_congr rfl fun j hj => ?_
  rw [Finset.mem_range] at hj
  by_cases hb : b n j (cexp (θ * I)) = 0
  · rw [hb, zero_smul, zero_smul]
  · have hh := fun i (hi : i < n) => σ_of_b_ne_zero hj hθ hθ' hb hi
    rw [curve, sum_pieces_eq h0 h1 hj (fun i hi => (hh i (hi.trans hj)).1 hi) fun i hi => (hh i hi).2]

end curve

/-- **One turn of the circle runs through the whole list of flows.** For a finite list of Hamiltonians and
a radius `M` there is a scale such that, for every larger one, a single perturbation carries `p / N` to
`q / N` in one turn whenever the flows of the list, one after the other, carry `p` to `q` inside the ball
of radius `M`. Nothing moves during the first sixth of the turn, nor during its second half. -/
theorem exists_curve (L : List (ℝ × ℝ → ℝ)) (hL : ∀ f ∈ L, Good f) (M : ℝ) :
    ∃ N₀ : ℕ, 0 < N₀ ∧ ∀ N : ℕ, N₀ ≤ N → ∃ K : Perturbation, ∀ p q : ℝ × ℝ, ‖p‖ ≤ M → Path M L p q →
      ∃ z : ℝ → ℂ, (∀ θ ∈ Icc Real.pi (2 * Real.pi), z θ = toC ((N : ℝ)⁻¹ • q)) ∧
        (∀ θ ∈ Icc 0 (Real.pi / 3), z θ = toC ((N : ℝ)⁻¹ • p)) ∧
        ∀ θ ∈ Icc 0 (2 * Real.pi), ‖z θ‖ ≤ 1 / 2 ∧ HasDerivAt z (K.Y (cexp (θ * I), z θ)) θ := by
  have hg : ∀ j, Good (L.getD j 0) := fun j => by
    by_cases hj : j < L.length
    · rw [show L.getD j 0 = L[j] by simp [List.getD, hj]]; exact hL _ (List.getElem_mem hj)
    · rw [show L.getD j 0 = 0 by simp [List.getD, not_lt.1 hj]]
      exact ⟨contDiff_const, HasCompactSupport.zero⟩
  obtain ⟨N₁, hN₁, H⟩ := exists_perturbation (n := L.length) hg
  obtain ⟨N₂, hN₂⟩ := exists_nat_ge (4 * M)
  refine ⟨max N₁ N₂, lt_max_of_lt_left hN₁, fun N hN => ?_⟩
  obtain ⟨K, hK⟩ := H N ((le_max_left _ _).trans hN)
  have hN0 : (0 : ℝ) < N := by exact_mod_cast hN₁.trans_le ((le_max_left _ _).trans hN)
  have hNM : 4 * M ≤ N := hN₂.trans (by exact_mod_cast (le_max_right _ _).trans hN)
  refine ⟨K, fun p q hp hpq => ?_⟩
  obtain ⟨P, γ, hP0, hPn, hP, hγ⟩ := Path.pieces hpq hp
  set n := L.length with hn
  have h0 := fun j hj => (hγ j hj).1
  have h1 := fun j hj => (hγ j hj).2.1
  have hd := fun j hj t ht => ((hγ j hj).2.2 t ht).1
  have hb := fun j hj t ht => ((hγ j hj).2.2 t ht).2
  have hπ := Real.pi_pos
  refine ⟨fun θ => toC ((N : ℝ)⁻¹ • curve n P γ θ), fun θ hθ => ?_, fun θ hθ => ?_, fun θ hθ => ⟨?_, ?_⟩⟩
  · have : curve n P γ θ = q := by
      have e : ∑ j ∈ Finset.range n, (γ j (σ n j θ) - P j) = P n - P 0 := by
        rw [← Finset.sum_range_sub]
        exact Finset.sum_congr rfl fun j hj => by
          rw [Finset.mem_range] at hj
          rw [σ_eq_one hj hθ.1 hθ.2, h1 j hj]
      rw [curve, e, ← hPn]; abel
    simp only [this]
  · have : curve n P γ θ = p := by
      rw [curve, hP0, Finset.sum_eq_zero, add_zero]
      intro j hj
      rw [Finset.mem_range] at hj
      rw [σ_eq_zero hj hθ.1 hθ.2, h0 j hj, sub_self]
    simp only [this]
  · refine (norm_toC_le _).trans ?_
    have := norm_curve_le hP h0 h1 hb hθ.1 hθ.2
    rw [norm_smul, norm_inv, Real.norm_eq_abs, abs_of_pos hN0, inv_mul_eq_div]
    have : ‖curve n P γ θ‖ / N ≤ 1 / 4 := by rw [div_le_iff₀ hN0]; linarith
    linarith
  · have hs : scale N (cexp (θ * I), toC ((N : ℝ)⁻¹ • curve n P γ θ)) = curve n P γ θ := by
      rw [scale_apply]
      ext <;> simp [hN0.ne']
    have h2 := (hasDerivAt_curve h0 h1 hd hθ.1 hθ.2).const_smul (N : ℝ)⁻¹
    have h3 := (equivRealProdCLM.symm : ℝ × ℝ →L[ℝ] ℂ).hasFDerivAt.comp_hasDerivAt θ h2
    rw [Perturbation.Y, hK, halfField_ham hg hN0.ne', hs]
    simp only [toC_eq]
    exact h3

end MathlibExt.SliceFlow
