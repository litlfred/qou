import QOU.Transcendental.Nuclear.C1ConnectionAnalyticDischarge.C1ThetaEntryFacts
import QOU.Transcendental.Nuclear.C1ConnectionAnalyticDischarge.C1ChiClosedFormOrders
import QOU.Transcendental.Nuclear.C1ConnectionAnalyticDischarge.ConnChiC1ConnMatrixEqClosedForm

/-!
# The connection matrix of the ramified binding operator: every item

One theorem for the page `c1-theta-zero-locus-and-pole-divisor`. Here `p = P²` and `q = P⁴`, so that `θ_p = qThetaC P`.

Archimedean step: T3 c1_connection_every_item
-/

set_option autoImplicit false
open Filter Topology Complex Metric
open QOU.QBeta.C1Poles

namespace QOU.QBeta.C1Analytic

/-- **The connection matrix of the ramified binding operator, every item.** -/
theorem c1_connection_every_item {P T : ℝ} {t₁ t₂ : ℂ} (hP1 : 1 < P) (hP5 : P ^ 4 < 5) (hT0 : 0 < T)
    (hTeq : T ^ 2 * P ^ 6 = P ^ 4 - 1) (ht₂ : t₂ ^ 2 + (((P ^ 4 : ℝ) : ℂ) - 1) * t₂ + (((P ^ 4 : ℝ) : ℂ) - 1) = 0)
    (ht₁ : t₁ = (starRingEnd ℂ) t₂) :
    let p : ℂ := ((P ^ 2 : ℝ) : ℂ)
    let q : ℂ := ((P ^ 4 : ℝ) : ℂ)
    let D : Set ℂ := ball (0 : ℂ) (P ^ 2)⁻¹ \ {(0 : ℂ)}
    let M : ℂ → Fin 2 → Fin 2 → ℂ := c1ConnMatrix P t₁ t₂ T
    let α : ℂ := t₂ / T
    -- the theta series
    (∀ w : ℂ, qThetaC P w = ∑' n : ℤ, (P : ℂ) ^ (-(n * (n + 1))) * w ^ n) ∧
    -- 1. zeros on the negative orbit
    (∀ k : ℤ, qThetaC P (-((P ^ (2 * k) : ℝ) : ℂ)) = 0) ∧
    -- 2. holomorphy, functional equation, logarithmic derivative, contour increment
    (DifferentiableOn ℂ (qThetaC P) {(0 : ℂ)}ᶜ ∧ (∀ w : ℂ, w ≠ 0 → qThetaC P (p * w) = w * qThetaC P w) ∧
      (∀ w : ℂ, w ≠ 0 → qThetaC P w ≠ 0 →
        p * deriv (qThetaC P) (p * w) / qThetaC P (p * w) = 1 / w + deriv (qThetaC P) w / qThetaC P w) ∧
      ∀ ρ : ℝ, 0 < ρ → (∀ z : ℂ, ‖z‖ = ρ → qThetaC P z ≠ 0) →
        (∮ z in C((0 : ℂ), P ^ 2 * ρ), deriv (qThetaC P) z / qThetaC P z) =
          2 * Real.pi * Complex.I + ∮ z in C((0 : ℂ), ρ), deriv (qThetaC P) z / qThetaC P z) ∧
    -- 3. the zeros are the negative orbit, and all are simple
    ((∀ w : ℂ, w ≠ 0 → (qThetaC P w = 0 ↔ ∃ k : ℤ, w = -((P ^ (2 * k) : ℝ) : ℂ))) ∧
      ∀ k : ℤ, analyticOrderAt (qThetaC P) (-((P ^ (2 * k) : ℝ) : ℂ)) = 1) ∧
    -- 4. the two series
    ((∀ t : ℂ, t = t₁ ∨ t = t₂ →
        AnalyticOnNhd ℂ (zeroSideSeries p q t) (ball (0 : ℂ) 1) ∧ (∀ z : ℂ, zeroSideSeries p q t (-z) = zeroSideSeries p q t z) ∧
          (∀ z : ℂ, zeroSideSeries p q t z = ∑' k : ℕ, C1Series.zeroSideCoeff p q t k * z ^ k) ∧
          C1Series.zeroSideCoeff p q t 0 = 1 ∧ C1Series.zeroSideCoeff p q t 1 = 0) ∧
      (∀ S : ℂ, S = T ∨ S = -T →
        Differentiable ℂ (infSideSeries p S) ∧ (∀ u : ℂ, infSideSeries p S u = ∑' k : ℕ, C1Series.infSideCoeff p S k * u ^ k) ∧
          C1Series.infSideCoeff p S 0 = 1) ∧
      ∀ u : ℂ, infSideSeries p (-T) (-u) = infSideSeries p T u) ∧
    -- the theta-normalised solutions
    ((∀ t : ℂ, t = t₁ ∨ t = t₂ →
        (∀ z : ℂ, c1ZeroSol P t z = qThetaC P z / qThetaC P (z / t) * zeroSideSeries p q t z) ∧
          MeromorphicOn (c1ZeroSol P t) (ball (0 : ℂ) 1 \ {(0 : ℂ)}) ∧
          ∀ z : ℂ, z ≠ 0 → ‖z‖ < (P ^ 2)⁻¹ ^ 2 → qThetaC P (z / t) ≠ 0 →
            (p ^ 4 * z ^ 2 - 1) * c1ZeroSol P t (p * (p * z)) = (p ^ 2 - 1) * c1ZeroSol P t (p * z) + (p ^ 2 - 1) * c1ZeroSol P t z) ∧
      ∀ S : ℂ, S = T ∨ S = -T →
        (∀ z : ℂ, c1InfSol P S z = infSideSeries p S z⁻¹ / qThetaC P (z / S)) ∧ MeromorphicOn (c1InfSol P S) {(0 : ℂ)}ᶜ ∧
          ∀ z : ℂ, z ≠ 0 → qThetaC P (z / S) ≠ 0 →
            (p ^ 4 * z ^ 2 - 1) * c1InfSol P S (p * (p * z)) = (p ^ 2 - 1) * c1InfSol P S (p * z) + (p ^ 2 - 1) * c1InfSol P S z) ∧
    -- the two determinants do not vanish identically; the connection matrix is meromorphic and elliptic
    ((∀ z ∈ D, qThetaC P z ≠ 0 → qThetaC P (z / t₁) ≠ 0 → qThetaC P (z / t₂) ≠ 0 → (c1FundZero P t₁ t₂ z).det ≠ 0) ∧
      (∀ y : ℝ, y ≠ 0 → (c1FundInf P T (y * Complex.I)).det ≠ 0) ∧
      (∀ z : ℂ, M z = (c1FundZero P t₁ t₂ z)⁻¹ * c1FundInf P T z) ∧
      (∀ i j : Fin 2, MeromorphicOn (fun z => M z i j) D) ∧
      ∀ z : ℂ, z ≠ 0 → ‖z‖ < (P ^ 2)⁻¹ ^ 2 → qThetaC P (z / t₁) ≠ 0 → qThetaC P (z / t₂) ≠ 0 → qThetaC P (z / T) ≠ 0 →
        qThetaC P (z / -T) ≠ 0 → M (p * z) = M z) ∧
    -- 5. the theta form of the entries, on the whole punctured plane, with its poles
    (∃ c₀₀ c₁₀ : ℂ, c₀₀ ≠ 0 ∧ c₁₀ ≠ 0 ∧
      (∀ z ∈ D, qThetaC P z ≠ 0 → qThetaC P (z / t₁) ≠ 0 → qThetaC P (z / t₂) ≠ 0 →
        M z 0 0 = c1ThetaEntry P c₀₀ t₁ T z ∧ M z 0 1 = c1ThetaEntry P c₀₀ t₁ (-T) z ∧
          M z 1 0 = c1ThetaEntry P c₁₀ t₂ T z ∧ M z 1 1 = c1ThetaEntry P c₁₀ t₂ (-T) z) ∧
      ∀ c t S : ℂ, (c = c₀₀ ∧ t = t₁ ∨ c = c₁₀ ∧ t = t₂) → (S = T ∨ S = -T) →
        (∀ z : ℂ, c1ThetaEntry P c t S z = c * (qThetaC P (z / t) * qThetaC P (t / S * z)) / (qThetaC P z * qThetaC P (z / S))) ∧
          MeromorphicOn (c1ThetaEntry P c t S) {(0 : ℂ)}ᶜ ∧
          (∀ z : ℂ, z ≠ 0 → c1ThetaEntry P c t S (p * z) = c1ThetaEntry P c t S z) ∧
          (∀ z : ℂ, z ≠ 0 → (∀ k : ℤ, z ≠ -((P ^ (2 * k) : ℝ) : ℂ)) → (∀ k : ℤ, z ≠ -S * ((P ^ (2 * k) : ℝ) : ℂ)) →
            AnalyticAt ℂ (c1ThetaEntry P c t S) z) ∧
          ∀ (z : ℂ) (k : ℤ), z = -((P ^ (2 * k) : ℝ) : ℂ) ∨ z = -S * ((P ^ (2 * k) : ℝ) : ℂ) →
            meromorphicOrderAt (c1ThetaEntry P c t S) z < 0) ∧
    -- 6. the cross-ratio
    (‖α‖ = P ^ 3 ∧ (starRingEnd ℂ) α = t₁ / T ∧ P ^ 2 < P ^ 3 ∧ P ^ 3 < P ^ 4 ∧
      ({-α, (starRingEnd ℂ) α, α, -(starRingEnd ℂ) α} : Finset ℂ).card = 4 ∧
      (∀ z : ℂ, c1ChiClosedForm P α z = qThetaC P (z / α) * qThetaC P (-z / (starRingEnd ℂ) α) /
        (qThetaC P (-z / α) * qThetaC P (z / (starRingEnd ℂ) α))) ∧
      (∀ z ∈ D, qThetaC P z ≠ 0 → qThetaC P (z / t₁) ≠ 0 → qThetaC P (z / t₂) ≠ 0 → qThetaC P (z / T) ≠ 0 →
        qThetaC P (z / -T) ≠ 0 → qThetaC P (-z / α) ≠ 0 → qThetaC P (z / (starRingEnd ℂ) α) ≠ 0 →
          M z 0 0 * M z 1 1 / (M z 0 1 * M z 1 0) = c1ChiClosedForm P α z) ∧
      MeromorphicOn (c1ChiClosedForm P α) {(0 : ℂ)}ᶜ ∧
      (∀ z : ℂ, z ≠ 0 → c1ChiClosedForm P α (p * z) = c1ChiClosedForm P α z) ∧
      (∀ z : ℂ, z = -α ∨ z = (starRingEnd ℂ) α → meromorphicOrderAt (c1ChiClosedForm P α) z = 1) ∧
      (∀ z : ℂ, z = α ∨ z = -(starRingEnd ℂ) α → meromorphicOrderAt (c1ChiClosedForm P α) z = -1) ∧
      ∀ z : ℂ, P ^ 2 ≤ ‖z‖ → ‖z‖ ≤ P ^ 4 → z ≠ -α → z ≠ (starRingEnd ℂ) α → z ≠ α → z ≠ -(starRingEnd ℂ) α →
        meromorphicOrderAt (c1ChiClosedForm P α) z = 0) := by
  intro p q D M α
  have hP0 : 0 < P := lt_trans zero_lt_one hP1
  have hq1 : 1 < P ^ 4 := one_lt_pow₀ hP1 (by norm_num)
  have hP2 : 1 < P ^ 2 := one_lt_pow₀ hP1 (by norm_num)
  have hn : ‖p‖ = P ^ 2 := by
    change ‖((P ^ 2 : ℝ) : ℂ)‖ = _
    rw [Complex.norm_real, Real.norm_eq_abs, abs_of_pos (by positivity)]
  have hp1 : 1 < ‖p‖ := by rw [hn]; exact hP2
  have hpq : p ^ 2 - 1 = ((P ^ 4 - 1 : ℝ) : ℂ) := by change ((P ^ 2 : ℝ) : ℂ) ^ 2 - 1 = _; push_cast; ring
  have hp2 : p ^ 2 ≠ 1 := fun h => by
    rw [h, sub_self] at hpq
    exact (sub_pos.mpr hq1).ne' (by exact_mod_cast hpq.symm)
  have i₂ : C1ZeroSide.zeroSideIndicial ((P ^ 4 : ℝ) : ℂ) t₂ = 0 := ht₂
  obtain ⟨re₂, im₂, nm₂⟩ := zeroSideIndicial_root_structure hq1 hP5 i₂
  have hsum : t₁ + t₂ = -(((P ^ 4 : ℝ) : ℂ) - 1) := by
    rw [ht₁, add_comm, Complex.add_conj, re₂]; push_cast; ring
  have hprod : t₁ * t₂ = ((P ^ 4 : ℝ) : ℂ) - 1 := by
    rw [ht₁, mul_comm, Complex.mul_conj, Complex.normSq_eq_norm_sq, nm₂]; push_cast; ring
  have hfac := (C1ZeroSide.vieta ((P ^ 4 : ℝ) : ℂ) t₁ t₂).mpr ⟨hsum, hprod⟩
  have i₁ : C1ZeroSide.zeroSideIndicial ((P ^ 4 : ℝ) : ℂ) t₁ = 0 := by rw [hfac t₁, sub_self, zero_mul]
  have t2n : t₂ ≠ 0 := fun h => im₂ (by rw [h, Complex.zero_im])
  have t1n : t₁ ≠ 0 := by rw [ht₁]; exact (map_ne_zero _).mpr t2n
  have im₁ : t₁.im ≠ 0 := by rw [ht₁, Complex.conj_im]; exact neg_ne_zero.mpr im₂
  have hne : t₁ ≠ t₂ := fun h => by
    have := congrArg Complex.im h
    rw [ht₁, Complex.conj_im] at this
    exact im₂ (by linarith)
  have Tn : (T : ℂ) ≠ 0 := by exact_mod_cast hT0.ne'
  have hT : (T : ℂ) ^ 2 * ((P ^ 2 : ℝ) : ℂ) ^ 3 = ((P ^ 2 : ℝ) : ℂ) ^ 2 - 1 := by
    have h := congrArg (fun x : ℝ => (x : ℂ)) hTeq
    push_cast at h ⊢
    linear_combination h
  have hT' : (-(T : ℂ)) ^ 2 * ((P ^ 2 : ℝ) : ℂ) ^ 3 = ((P ^ 2 : ℝ) : ℂ) ^ 2 - 1 := by rw [neg_sq]; exact hT
  have tn : ∀ {t : ℂ}, t = t₁ ∨ t = t₂ → t ≠ 0 := by rintro t (rfl | rfl) <;> assumption
  have ti : ∀ {t : ℂ}, t = t₁ ∨ t = t₂ → C1ZeroSide.zeroSideIndicial ((P ^ 4 : ℝ) : ℂ) t = 0 := by
    rintro t (rfl | rfl) <;> assumption
  have Sn : ∀ {S : ℂ}, S = T ∨ S = -T → S ≠ 0 := by
    rintro S (rfl | rfl)
    · exact Tn
    · exact neg_ne_zero.mpr Tn
  have ST : ∀ {S : ℂ}, S = T ∨ S = -T → S ^ 2 * ((P ^ 2 : ℝ) : ℂ) ^ 3 = ((P ^ 2 : ℝ) : ℂ) ^ 2 - 1 := by
    rintro S (rfl | rfl) <;> assumption
  have Si : ∀ {S : ℂ}, S = T ∨ S = -T → S.im = 0 := by rintro S (rfl | rfl) <;> simp
  -- values of `θ` off the real axis
  have thI : ∀ x : ℝ, x ≠ 0 → qThetaC P (x * Complex.I) ≠ 0 := fun x hx h => by
    obtain ⟨k, hk⟩ := (qThetaC_eq_zero_iff P hP1 _ (mul_ne_zero (by exact_mod_cast hx) Complex.I_ne_zero)).mp h
    have := congrArg Complex.im hk
    rw [Complex.im_ofReal_mul, Complex.I_im, mul_one, Complex.neg_im, Complex.ofReal_im, neg_zero] at this
    exact hx this
  have ev : ∀ {a z : ℂ}, a ≠ 0 → z ≠ 0 → ∀ᶠ w in 𝓝[≠] z, qThetaC P (w / a) ≠ 0 := fun {a z} ha hz => by
    obtain ⟨h1, h2, h3⟩ := qThetaC_div_order hP1 ha hz
    refine (meromorphicOrderAt_ne_top_iff_eventually_ne_zero h1.meromorphicAt).mp ?_
    by_cases h : qThetaC P (z / a) = 0
    · rw [h2 h]; exact WithTop.coe_ne_top (a := (1 : ℤ))
    · rw [h3 h]; exact WithTop.coe_ne_top (a := (0 : ℤ))
  obtain ⟨c₀, c₁, h0, h1, hcl⟩ := c1ConnMatrix_theta_closedForm hP1 hP5 hfac hne (Complex.ofReal_im T) hT
  have ent : ∀ z ∈ D, qThetaC P z ≠ 0 → qThetaC P (z / t₁) ≠ 0 → qThetaC P (z / t₂) ≠ 0 →
      M z 0 0 = c1ThetaEntry P c₀ t₁ T z ∧ M z 0 1 = c1ThetaEntry P c₀ t₁ (-T) z ∧
        M z 1 0 = c1ThetaEntry P c₁ t₂ T z ∧ M z 1 1 = c1ThetaEntry P c₁ t₂ (-T) z := fun z hz a1 a2 a3 => by
    obtain ⟨e1, e2, e3, e4⟩ := hcl z hz a1 a2 a3
    refine ⟨e1, ?_, e3, ?_⟩
    · rw [c1ThetaEntry, div_neg]; exact e2
    · rw [c1ThetaEntry, div_neg]; exact e4
  have hopen : IsOpen D := isOpen_ball.sdiff isClosed_singleton
  have merM : ∀ i j : Fin 2, MeromorphicOn (fun z => M z i j) D := fun i j z hz => by
    have hz0 : z ≠ 0 := hz.2
    have hev : ∀ᶠ w in 𝓝[≠] z, M w 0 0 = c1ThetaEntry P c₀ t₁ T w ∧ M w 0 1 = c1ThetaEntry P c₀ t₁ (-T) w ∧
        M w 1 0 = c1ThetaEntry P c₁ t₂ T w ∧ M w 1 1 = c1ThetaEntry P c₁ t₂ (-T) w := by
      filter_upwards [nhdsWithin_le_nhds (hopen.mem_nhds hz), ev one_ne_zero hz0, ev t1n hz0, ev t2n hz0] with w b0 b1 b2 b3
      exact ent w b0 (by rwa [div_one] at b1) b2 b3
    have mm : ∀ c t S : ℂ, t ≠ 0 → S ≠ 0 → MeromorphicAt (c1ThetaEntry P c t S) z := fun c t S ht hS =>
      (c1ThetaEntry_facts hP1 c ht hS).1 z hz0
    fin_cases i <;> fin_cases j
    · exact (mm c₀ t₁ T t1n Tn).congr (hev.mono fun w hw => hw.1.symm)
    · exact (mm c₀ t₁ (-T) t1n (neg_ne_zero.mpr Tn)).congr (hev.mono fun w hw => hw.2.1.symm)
    · exact (mm c₁ t₂ T t2n Tn).congr (hev.mono fun w hw => hw.2.2.1.symm)
    · exact (mm c₁ t₂ (-T) t2n (neg_ne_zero.mpr Tn)).congr (hev.mono fun w hw => hw.2.2.2.symm)
  obtain ⟨a1, a2, a3, a4, -, -⟩ := c1ChiClosedForm_fundamental_annulus_order_two hP1 hP5 hT0 hTeq i₂
  obtain ⟨b1, b2, b3, b4, b5⟩ := c1ChiClosedForm_orders hP1 hP5 hT0 hTeq i₂
  have hfe : ∀ w : ℂ, w ≠ 0 → qThetaC P (p * w) = w * qThetaC P w := fun w hw => qThetaC_fe_p hP0 hw
  have hpz : (P : ℂ) ^ (2 : ℤ) = p := by change _ = ((P ^ 2 : ℝ) : ℂ); push_cast; norm_cast
  have mor : ∀ k : ℤ, -((P ^ (2 * k) : ℝ) : ℂ) ≠ 0 := fun k => neg_ne_zero.mpr (by exact_mod_cast (zpow_pos hP0 _).ne')
  refine ⟨fun w => rfl, fun k => (qThetaC_eq_zero_iff P hP1 _ (mor k)).mpr ⟨k, rfl⟩,
    ⟨differentiableOn_qThetaC P hP1, hfe, fun w hw h => ?_, fun ρ hρ h => qTheta_winding_step P hP1 ρ hρ h⟩,
    ⟨fun w hw => qThetaC_eq_zero_iff P hP1 w hw, qThetaC_analyticOrderAt_neg_zpow P hP1⟩,
    ⟨fun t ht => ⟨analyticOnNhd_zeroSideSeries p q t (tn ht) hp1, zeroSideSeries_neg p q t, fun z => rfl, rfl, rfl⟩,
      fun S hS => ⟨differentiable_infSideSeries p S hp1 hp2, fun u => rfl, rfl⟩, infSideSeries_neg_T p T⟩,
    ⟨fun t ht => ⟨fun z => rfl, meromorphicOn_c1ZeroSol hP1 (tn ht), fun z h1 h2 h3 =>
        c1ZeroSol_satisfiesRamifiedC1 hP1 hP5 (ti ht) h1 h2 h3⟩,
      fun S hS => ⟨fun z => rfl, meromorphicOn_c1InfSol hP1 (Sn hS), fun z h1 h2 => c1InfSol_satisfiesRamifiedC1 hP1 (ST hS) h1 h2⟩⟩,
    ⟨fun z hz h1 h2 h3 => ?_, fun y hy => ?_, fun z => rfl, merM, fun z h1 h2 h3 h4 h5 h6 =>
      c1ConnMatrix_elliptic hP1 hP5 hfac hT h1 h2 h3 h4 h5 h6⟩,
    ⟨c₀, c₁, h0, h1, ent, fun c t S hc hS => ?_⟩,
    a1, ?_, a2, a3, a4, fun z => rfl, fun z hz h1 h2 h3 h4 h5 h6 h7 => ?_, b1, b2, b3, b4, b5⟩
  · have := logDeriv_qThetaC_functional_equation P hP1 w hw h
    rw [hpz] at this; exact this
  · rw [det_c1FundZero_eq hP1 t1n t2n hz.2 h2 h3]
    exact mul_ne_zero (div_ne_zero (pow_ne_zero 2 h1) (mul_ne_zero h2 h3)) (zeroCasoratianBracket_ne_zero hP1 hP5 hfac hne hz.1)
  · have yn : (y : ℂ) * Complex.I ≠ 0 := mul_ne_zero (by exact_mod_cast hy) Complex.I_ne_zero
    rw [det_c1FundInf_eq hP1 Tn yn]
    have e1 : ((y : ℂ) * Complex.I)⁻¹ = ((-y⁻¹ : ℝ) : ℂ) * Complex.I := by
      rw [mul_inv, Complex.inv_I]; push_cast; ring
    have e2 : (y : ℂ) * Complex.I / T = ((y / T : ℝ) : ℂ) * Complex.I := by push_cast; ring
    have e3 : (y : ℂ) * Complex.I / -T = ((-(y / T) : ℝ) : ℂ) * Complex.I := by rw [div_neg, e2]; push_cast; ring
    rw [e1, e2, e3]
    have yT : y / T ≠ 0 := div_ne_zero hy hT0.ne'
    exact div_ne_zero (mul_ne_zero (neg_ne_zero.mpr (div_ne_zero Tn yn)) (infCasoratianBracket_ne_zero_imag hP1 hT _))
      (mul_ne_zero (thI _ yT) (thI _ (neg_ne_zero.mpr yT)))
  · have ht : t ≠ 0 := by rcases hc with ⟨-, rfl⟩ | ⟨-, rfl⟩ <;> assumption
    have hi : t.im ≠ 0 := by rcases hc with ⟨-, rfl⟩ | ⟨-, rfl⟩ <;> assumption
    have hc0 : c ≠ 0 := by rcases hc with ⟨rfl, -⟩ | ⟨rfl, -⟩ <;> assumption
    obtain ⟨f1, f2, f3, f4⟩ := c1ThetaEntry_facts hP1 c ht (Sn hS)
    exact ⟨fun z => rfl, f1, f2, f3, f4 hc0 hi (Si hS)⟩
  · change (starRingEnd ℂ) (t₂ / T) = _
    rw [map_div₀, Complex.conj_ofReal, ht₁]
  · have := connChi_c1ConnMatrix_eq_closedForm hP1 hP5 hfac ht₁.symm (Complex.ofReal_im T) hT z hz h1 h2 h3 h4 h5 h6 h7
    rw [QOU.QBeta.C1ConnectionAlgebra.connChi, Ring.inverse_eq_inv', ← div_eq_mul_inv] at this
    exact this

end QOU.QBeta.C1Analytic
