import QOU.Transcendental.MathlibExt.QAlien.Resolvent.ExistsDividedDifference

/-!
# The resolvents along a `q`-spiral depend meromorphically on the direction

For an invertible operator `M` on a finite-dimensional space, the operators `c^δ qⁿ - M`, `n ∈ ℤ`,
have a common denominator `p` near every direction `c ≠ 0`, and `p (c^δ qⁿ - M)⁻¹` is bounded
uniformly in `n`.

Archimedean step: T1 exists_resolvent_family
-/

set_option autoImplicit false

namespace MathlibExt.QAlien

open Set Metric Filter Topology Polynomial

variable {H : Type*} [NormedAddCommGroup H] [NormedSpace ℂ H]

/-- Near `c₀` there are operators `T c n` with `(c^δ qⁿ - M) T c n = p(c)`, holomorphic in `c` and
bounded uniformly in `n`. If `p(c) = 0`, then some `c^δ qⁿ` is an eigenvalue of `M`. -/
theorem exists_resolvent_family [FiniteDimensional ℂ H] {q : ℂ} (hq : 1 < ‖q‖) (M : (H →L[ℂ] H)ˣ)
    {δ : ℤ} (hδ : δ ≠ 0) {c₀ : ℂ} (hc₀ : c₀ ≠ 0) {D₀ : Set ℂ} (hD₀ : IsOpen D₀) (hcD : c₀ ∈ D₀) :
    ∃ ε > 0, closedBall c₀ ε ⊆ D₀ ∧ (0 : ℂ) ∉ closedBall c₀ ε ∧
      ∃ (p : ℂ → ℂ) (T : ℂ → ℤ → H →L[ℂ] H),
        DifferentiableOn ℂ p (ball c₀ ε) ∧ (∀ n, DifferentiableOn ℂ (fun c => T c n) (ball c₀ ε)) ∧
        (∃ C, ∀ c ∈ ball c₀ ε, ∀ n, ‖T c n‖ ≤ C) ∧
        (∀ c n, c ∈ ball c₀ ε → ((c ^ δ * q ^ n) • 1 - (M : H →L[ℂ] H)) * T c n = p c • 1) ∧
        (∀ c ∈ ball c₀ ε, p c = 0 → ∃ n : ℤ, ∃ X : H, X ≠ 0 ∧
          (M : H →L[ℂ] H) X = (c ^ δ * q ^ n) • X) ∧
        ∀ᶠ c in 𝓝[≠] c₀, p c ≠ 0 := by
  have hq0 : 0 < ‖q‖ := one_pos.trans hq
  let χ : ℂ[X] := minpoly ℂ ((M : H →L[ℂ] H) : H →ₗ[ℂ] H)
  have hχ0 : aeval (M : H →L[ℂ] H) χ = 0 := by
    refine ContinuousLinearMap.coe_injective ?_
    have h := map_aeval_eq_aeval_map (φ := RingHom.id ℂ)
      (ψ := (ContinuousLinearMap.toLinearMapRingHom : (H →L[ℂ] H) →+* (H →ₗ[ℂ] H))) (by ext; rfl) χ
      (M : H →L[ℂ] H)
    rw [Polynomial.map_id] at h
    exact h.trans (minpoly.aeval ℂ _)
  have hχr : ∀ ρ : ℂ, χ.eval ρ = 0 → ∃ X : H, X ≠ 0 ∧ (M : H →L[ℂ] H) X = ρ • X := fun ρ hρ => by
    obtain ⟨X, hX⟩ := (Module.End.hasEigenvalue_of_isRoot hρ).exists_hasEigenvector
    exact ⟨X, hX.2, hX.apply_eq_smul⟩
  have hχn : χ ≠ 0 := minpoly.ne_zero (Algebra.IsIntegral.isIntegral _)
  obtain ⟨Q, hQd, -, hQ⟩ := exists_dividedDifference (M : H →L[ℂ] H) χ
  simp only [hχ0, sub_zero] at hQ
  let g : ℂ → H →L[ℂ] H := fun ρ => (χ.eval ρ)⁻¹ • Q ρ
  have hχd : Differentiable ℂ fun ρ => χ.eval ρ := χ.differentiable
  -- the resolvent is bounded for small and for large `ρ`
  have hsmall : ∃ e > 0, ∃ C, ∀ ρ : ℂ, ‖ρ‖ < e → χ.eval ρ ≠ 0 ∧ ‖g ρ‖ ≤ C := by
    have h0 : χ.eval 0 ≠ 0 := fun h => by
      obtain ⟨X, hX, hMX⟩ := hχr 0 h
      rw [zero_smul] at hMX
      refine hX ?_
      have : ((M⁻¹ : (H →L[ℂ] H)ˣ) * M : H →L[ℂ] H) X = X := by rw [M.inv_mul]; rfl
      rw [← this, ContinuousLinearMap.mul_apply, hMX, map_zero]
    have hg : ContinuousAt g 0 := (hχd.continuous.continuousAt.inv₀ h0).smul
      hQd.continuous.continuousAt
    have h1 := (hχd.continuous.continuousAt.eventually_ne h0).and
      (hg.norm.eventually_lt continuousAt_const (lt_add_one ‖g 0‖))
    obtain ⟨e, he, h2⟩ := Metric.eventually_nhds_iff.1 h1
    exact ⟨e, he, _, fun ρ hρ => let h := h2 (by rwa [dist_zero_right]); ⟨h.1, h.2.le⟩⟩
  have hlarge : ∀ ρ : ℂ, ‖(M : H →L[ℂ] H)‖ + 1 < ‖ρ‖ → χ.eval ρ ≠ 0 ∧ ‖g ρ‖ ≤ 1 := fun ρ hρ => by
    have h1 : χ.eval ρ ≠ 0 := fun h => by
      obtain ⟨X, hX, hMX⟩ := hχr ρ h
      have h2 := (M : H →L[ℂ] H).le_opNorm X
      rw [hMX, norm_smul] at h2
      have := le_of_mul_le_mul_right h2 (norm_pos_iff.2 hX)
      linarith
    refine ⟨h1, ?_⟩
    have h2 : ρ • g ρ = 1 + (M : H →L[ℂ] H) * g ρ := by
      have h3 : (ρ • 1 - (M : H →L[ℂ] H)) * g ρ = 1 := by
        rw [mul_smul_comm, hQ, smul_smul, inv_mul_cancel₀ h1, one_smul]
      rw [sub_mul, smul_mul_assoc, one_mul, sub_eq_iff_eq_add] at h3
      exact h3
    have h4 : ‖ρ‖ * ‖g ρ‖ ≤ 1 + ‖(M : H →L[ℂ] H)‖ * ‖g ρ‖ := by
      rw [← norm_smul, h2]
      exact (norm_add_le _ _).trans (add_le_add ContinuousLinearMap.norm_id_le (norm_mul_le _ _))
    nlinarith [norm_nonneg (g ρ)]
  obtain ⟨e, he, C₁, hC₁⟩ := hsmall
  -- the neighbourhood of `c₀`
  obtain ⟨ε, hε, hball⟩ := nhds_basis_closedBall.mem_iff.1
    ((hD₀.inter isOpen_compl_singleton).mem_nhds (⟨hcD, hc₀⟩ : c₀ ∈ D₀ ∩ {0}ᶜ))
  have h0b : (0 : ℂ) ∉ closedBall c₀ ε := fun h => (hball h).2 rfl
  have hcne : ∀ c ∈ closedBall c₀ ε, c ≠ 0 := fun c hc h => h0b (h ▸ hc)
  have hK : IsCompact (closedBall c₀ ε) := isCompact_closedBall _ _
  have hpow : ∀ k : ℤ, ContinuousOn (fun c : ℂ => c ^ k) (closedBall c₀ ε) := fun k =>
    continuousOn_id.zpow₀ k fun c hc => Or.inl (hcne c hc)
  obtain ⟨A, hA⟩ := hK.exists_bound_of_continuousOn (hpow δ)
  obtain ⟨B, hB⟩ := hK.exists_bound_of_continuousOn (hpow (-δ))
  have hAp : 0 < A := (norm_pos_iff.2 (zpow_ne_zero δ hc₀)).trans_le
    (hA c₀ (mem_closedBall_self hε.le))
  have hBp : 0 < B := (norm_pos_iff.2 (zpow_ne_zero (-δ) hc₀)).trans_le
    (hB c₀ (mem_closedBall_self hε.le))
  obtain ⟨N₁, hN₁⟩ := pow_unbounded_of_one_lt (A / e) hq
  obtain ⟨N₂, hN₂⟩ := pow_unbounded_of_one_lt (B * (‖(M : H →L[ℂ] H)‖ + 1)) hq
  let ρ : ℂ → ℤ → ℂ := fun c n => c ^ δ * q ^ n
  let S : Finset ℤ := Finset.Ioo (-(N₁ : ℤ)) N₂
  have hout : ∀ c ∈ closedBall c₀ ε, ∀ n ∉ S, χ.eval (ρ c n) ≠ 0 ∧ ‖g (ρ c n)‖ ≤ max C₁ 1 := by
    intro c hc n hn
    rw [Finset.mem_Ioo, not_and_or, not_lt, not_lt] at hn
    rcases hn with hn | hn
    · refine (hC₁ (ρ c n) ?_).imp_right fun h => h.trans (le_max_left _ _)
      rw [norm_mul, norm_zpow q]
      have h1 : ‖q‖ ^ n ≤ (‖q‖ ^ N₁)⁻¹ := by
        rw [← zpow_natCast, ← zpow_neg]
        exact zpow_le_zpow_right₀ hq.le hn
      have h2 : A * (‖q‖ ^ N₁)⁻¹ < e := by
        rw [← div_eq_mul_inv, div_lt_iff₀ (pow_pos hq0 _), mul_comm]
        exact (div_lt_iff₀ he).1 hN₁
      exact (mul_le_mul (hA c hc) h1 (zpow_pos hq0 _).le hAp.le).trans_lt h2
    · refine (hlarge (ρ c n) ?_).imp_right fun h => h.trans (le_max_right _ _)
      rw [norm_mul, norm_zpow q]
      have h1 : ‖q‖ ^ N₂ ≤ ‖q‖ ^ n := by
        rw [← zpow_natCast]; exact zpow_le_zpow_right₀ hq.le hn
      have h2 : 1 ≤ B * ‖c ^ δ‖ := by
        have h3 : ‖c ^ (-δ)‖ * ‖c ^ δ‖ = 1 := by
          rw [← norm_mul, ← zpow_add₀ (hcne c hc), neg_add_cancel, zpow_zero, norm_one]
        rw [← h3]; exact mul_le_mul_of_nonneg_right (hB c hc) (norm_nonneg _)
      have h3 : B * (‖(M : H →L[ℂ] H)‖ + 1) < B * (‖c ^ δ‖ * ‖q‖ ^ n) :=
        calc B * (‖(M : H →L[ℂ] H)‖ + 1) < ‖q‖ ^ n := hN₂.trans_le h1
          _ = 1 * ‖q‖ ^ n := (one_mul _).symm
          _ ≤ B * ‖c ^ δ‖ * ‖q‖ ^ n := mul_le_mul_of_nonneg_right h2 (zpow_pos hq0 _).le
          _ = _ := mul_assoc _ _ _
      exact lt_of_mul_lt_mul_left h3 hBp.le
  have hρd : ∀ n, DifferentiableOn ℂ (fun c => ρ c n) (closedBall c₀ ε) := fun n c hc =>
    ((differentiableAt_zpow.2 (Or.inl (hcne c hc))).mul_const _).differentiableWithinAt
  have hχρ : ∀ n, DifferentiableOn ℂ (fun c => χ.eval (ρ c n)) (closedBall c₀ ε) := fun n =>
    hχd.comp_differentiableOn (hρd n)
  have hQρ : ∀ n, DifferentiableOn ℂ (fun c => Q (ρ c n)) (closedBall c₀ ε) := fun n =>
    hQd.comp_differentiableOn (hρd n)
  let p : ℂ → ℂ := fun c => ∏ n ∈ S, χ.eval (ρ c n)
  have hp : DifferentiableOn ℂ p (closedBall c₀ ε) :=
    DifferentiableOn.fun_finset_prod fun n _ => hχρ n
  let T : ℂ → ℤ → H →L[ℂ] H := fun c n =>
    if n ∈ S then (∏ m ∈ S.erase n, χ.eval (ρ c m)) • Q (ρ c n) else p c • g (ρ c n)
  have hT : ∀ n, DifferentiableOn ℂ (fun c => T c n) (closedBall c₀ ε) := fun n => by
    by_cases hn : n ∈ S
    · simp only [T, if_pos hn]
      exact (DifferentiableOn.fun_finset_prod fun m _ => hχρ m).smul (hQρ n)
    · simp only [T, if_neg hn]
      exact hp.smul (((hχρ n).inv fun c hc => (hout c hc n hn).1).smul (hQρ n))
  refine ⟨ε, hε, fun c hc => (hball hc).1, h0b, p, T, hp.mono ball_subset_closedBall,
    fun n => (hT n).mono ball_subset_closedBall, ?_, fun c n hc => ?_, fun c _ hpc => ?_, ?_⟩
  · obtain ⟨Cp, hCp⟩ := hK.exists_bound_of_continuousOn hp.continuousOn
    choose Cn hCn using fun n => hK.exists_bound_of_continuousOn (hT n).continuousOn
    refine ⟨max (Cp * max C₁ 1) (∑ n ∈ S, |Cn n|), fun c hc n => ?_⟩
    have hc := ball_subset_closedBall hc
    by_cases hn : n ∈ S
    · refine ((hCn n c hc).trans (le_abs_self _)).trans (le_trans ?_ (le_max_right _ _))
      exact Finset.single_le_sum (f := fun n => |Cn n|) (fun _ _ => abs_nonneg _) hn
    · refine le_trans ?_ (le_max_left _ _)
      simp only [T, if_neg hn, norm_smul]
      exact mul_le_mul (hCp c hc) (hout c hc n hn).2 (norm_nonneg _)
        ((norm_nonneg _).trans (hCp c hc))
  · have hc := ball_subset_closedBall hc
    by_cases hn : n ∈ S
    · simp only [T, if_pos hn]
      rw [mul_smul_comm, hQ, smul_smul, Finset.prod_erase_mul _ _ hn]
    · simp only [T, if_neg hn, g]
      rw [mul_smul_comm, mul_smul_comm, hQ, smul_smul (χ.eval _)⁻¹,
        inv_mul_cancel₀ (hout c hc n hn).1, one_smul]
  · obtain ⟨n, -, hn⟩ := Finset.prod_eq_zero_iff.1 hpc
    exact ⟨n, hχr _ hn⟩
  · have h1 : ∀ n : ℤ, ∀ᶠ c in 𝓝[≠] c₀, χ.eval (ρ c n) ≠ 0 := fun n => by
      have h2 : ∀ᶠ c in 𝓝[≠] c₀, ∀ r ∈ χ.roots.toFinset, ρ c n ≠ r := by
        refine (Finset.eventually_all _).2 fun r _ => ?_
        refine ((hasDerivAt_zpow δ c₀ (Or.inl hc₀)).mul_const (q ^ n)).eventually_ne ?_
        exact mul_ne_zero (mul_ne_zero (Int.cast_ne_zero.2 hδ) (zpow_ne_zero _ hc₀))
          (zpow_ne_zero _ (norm_pos_iff.1 hq0))
      refine h2.mono fun c hc h => hc _ ?_ rfl
      rw [Multiset.mem_toFinset, mem_roots hχn]
      exact h
    exact ((Finset.eventually_all S).2 fun n _ => h1 n).mono fun c hc =>
      Finset.prod_ne_zero_iff.2 hc

end MathlibExt.QAlien
