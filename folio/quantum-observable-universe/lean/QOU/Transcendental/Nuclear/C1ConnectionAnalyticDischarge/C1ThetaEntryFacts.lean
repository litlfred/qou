import QOU.Transcendental.Nuclear.C1ConnectionAnalyticDischarge.QThetaCDivOrder

/-!
# The theta form of the entries of the connection matrix

The closed form is meromorphic and elliptic on the whole punctured plane.

Archimedean step: T3 c1ThetaEntry_facts
-/

set_option autoImplicit false
open Filter Topology Complex Metric
open QOU.QBeta.C1Poles

namespace QOU.QBeta.C1Analytic

/-- The theta form `c θ_P(z/t) θ_P(t z/T) / (θ_P(z) θ_P(z/T))` of an entry of the connection matrix. -/
noncomputable def c1ThetaEntry (P : ℝ) (c t T z : ℂ) : ℂ :=
  c * (qThetaC P (z / t) * qThetaC P ((t / T) * z)) / (qThetaC P z * qThetaC P (z / T))

/-- The theta form is meromorphic and `P²`-elliptic on the punctured plane and analytic off `-P^(2ℤ)` and `-T P^(2ℤ)`; for `t` not
real and `T` real its numerator has no real zero, so for `c ≠ 0` it has a pole at every point of the two orbits. -/
theorem c1ThetaEntry_facts {P : ℝ} (hP : 1 < P) (c : ℂ) {t T : ℂ} (ht : t ≠ 0) (hT : T ≠ 0) :
    MeromorphicOn (c1ThetaEntry P c t T) {(0 : ℂ)}ᶜ ∧
      (∀ z : ℂ, z ≠ 0 → c1ThetaEntry P c t T (((P ^ 2 : ℝ) : ℂ) * z) = c1ThetaEntry P c t T z) ∧
      (∀ z : ℂ, z ≠ 0 → (∀ k : ℤ, z ≠ -((P ^ (2 * k) : ℝ) : ℂ)) → (∀ k : ℤ, z ≠ -T * ((P ^ (2 * k) : ℝ) : ℂ)) →
        AnalyticAt ℂ (c1ThetaEntry P c t T) z) ∧
      (c ≠ 0 → t.im ≠ 0 → T.im = 0 → ∀ (z : ℂ) (k : ℤ), z = -((P ^ (2 * k) : ℝ) : ℂ) ∨ z = -T * ((P ^ (2 * k) : ℝ) : ℂ) →
        meromorphicOrderAt (c1ThetaEntry P c t T) z < 0) := by
  have hP0 : 0 < P := lt_trans zero_lt_one hP
  have hb : T / t ≠ 0 := div_ne_zero hT ht
  have e : c1ThetaEntry P c t T = fun z =>
      c * (qThetaC P (z / t) * qThetaC P (z / (T / t))) * (qThetaC P (z / 1) * qThetaC P (z / T))⁻¹ := by
    funext z; rw [c1ThetaEntry, div_eq_mul_inv, div_one, show t / T * z = z / (T / t) by field_simp]
  have an : ∀ {z : ℂ}, z ≠ 0 → AnalyticAt ℂ (fun z => c * (qThetaC P (z / t) * qThetaC P (z / (T / t)))) z := fun hz =>
    analyticAt_const.mul ((qThetaC_div_order hP ht hz).1.mul (qThetaC_div_order hP hb hz).1)
  have dn : ∀ {z : ℂ}, z ≠ 0 → AnalyticAt ℂ (fun z => qThetaC P (z / 1) * qThetaC P (z / T)) z := fun hz =>
    (qThetaC_div_order hP one_ne_zero hz).1.mul (qThetaC_div_order hP hT hz).1
  have mer : MeromorphicOn (c1ThetaEntry P c t T) {(0 : ℂ)}ᶜ := by
    intro z hz; rw [e]; exact (an hz).meromorphicAt.mul (dn hz).meromorphicAt.inv
  refine ⟨mer, fun z hz => ?_, fun z hz h1 h2 => ?_, fun hc hti hTi z k hk => ?_⟩
  · have hp : ((P ^ 2 : ℝ) : ℂ) ≠ 0 := by exact_mod_cast (pow_pos hP0 2).ne'
    rw [c1ThetaEntry, c1ThetaEntry, mul_div_assoc _ z t, mul_div_assoc _ z T, mul_left_comm (t / T), qThetaC_fe_p hP0 hz,
      qThetaC_fe_p hP0 (div_ne_zero hz ht), qThetaC_fe_p hP0 (div_ne_zero hz hT),
      qThetaC_fe_p hP0 (mul_ne_zero (div_ne_zero ht hT) hz)]
    rw [show c * (z / t * qThetaC P (z / t) * (t / T * z * qThetaC P (t / T * z))) =
        (z * (z / T)) * (c * (qThetaC P (z / t) * qThetaC P (t / T * z))) by field_simp,
      show z * qThetaC P z * (z / T * qThetaC P (z / T)) = (z * (z / T)) * (qThetaC P z * qThetaC P (z / T)) by ring]
    exact mul_div_mul_left _ _ (mul_ne_zero hz (div_ne_zero hz hT))
  · rw [e]
    refine (an hz).mul ((dn hz).inv (mul_ne_zero ?_ ?_))
    · rw [div_one]; exact fun h => (qThetaC_eq_zero_iff P hP z hz).mp h |>.elim h1
    · intro h
      obtain ⟨k, hk⟩ := (qThetaC_eq_zero_iff P hP _ (div_ne_zero hz hT)).mp h
      exact h2 k (by rw [div_eq_iff hT] at hk; rw [hk]; ring)
  · have pk : ∀ k : ℤ, (P ^ (2 * k) : ℝ) ≠ 0 := fun k => (zpow_pos hP0 _).ne'
    obtain ⟨T, rfl⟩ : ∃ r : ℝ, (r : ℂ) = T := ⟨T.re, Complex.ext rfl hTi.symm⟩
    have hTr : T ≠ 0 := by exact_mod_cast hT
    obtain ⟨x, hx, rfl⟩ : ∃ x : ℝ, x ≠ 0 ∧ (x : ℂ) = z := by
      rcases hk with rfl | rfl
      · exact ⟨-(P ^ (2 * k)), neg_ne_zero.mpr (pk k), by push_cast; ring⟩
      · exact ⟨-T * P ^ (2 * k), mul_ne_zero (neg_ne_zero.mpr hTr) (pk k), by push_cast; ring⟩
    have hz : (x : ℂ) ≠ 0 := by exact_mod_cast hx
    have n1 : qThetaC P (x / t) ≠ 0 := by
      intro h
      obtain ⟨j, hj⟩ := (qThetaC_eq_zero_iff P hP _ (div_ne_zero hz ht)).mp h
      rw [div_eq_iff ht] at hj
      have := congrArg Complex.im hj
      rw [← Complex.ofReal_neg, Complex.im_ofReal_mul, Complex.ofReal_im] at this
      exact mul_ne_zero (neg_ne_zero.mpr (pk j)) hti this.symm
    have n2 : qThetaC P (x / (T / t)) ≠ 0 := by
      intro h
      obtain ⟨j, hj⟩ := (qThetaC_eq_zero_iff P hP _ (div_ne_zero hz hb)).mp h
      have h3 : ((x / T : ℝ) : ℂ) * t = ((-(P ^ (2 * j)) : ℝ) : ℂ) := by
        rw [Complex.ofReal_neg, ← hj]; push_cast; field_simp
      have := congrArg Complex.im h3
      rw [Complex.im_ofReal_mul, Complex.ofReal_im] at this
      exact mul_ne_zero (div_ne_zero hx hTr) hti this
    have o1 := (qThetaC_div_order hP ht hz).2.2 n1
    have o2 := (qThetaC_div_order hP hb hz).2.2 n2
    have oN : meromorphicOrderAt (fun z => c * (qThetaC P (z / t) * qThetaC P (z / (T / t)))) (x : ℂ) = 0 := by
      have hne : c * (qThetaC P (x / t) * qThetaC P (x / (T / t))) ≠ 0 := mul_ne_zero hc (mul_ne_zero n1 n2)
      have h1 := (meromorphicOrderAt_eq_int_iff (n := 0) (an hz).meromorphicAt).mpr
        ⟨_, an hz, hne, Filter.Eventually.of_forall fun w => by simp⟩
      exact h1
    have oo : ∀ {a : ℂ}, a ≠ 0 → meromorphicOrderAt (fun w => qThetaC P (w / a)) (x : ℂ) = 0 ∨
        meromorphicOrderAt (fun w => qThetaC P (w / a)) (x : ℂ) = 1 := fun {a} ha => by
      by_cases h : qThetaC P (x / a) = 0
      · exact Or.inr ((qThetaC_div_order hP ha hz).2.1 h)
      · exact Or.inl ((qThetaC_div_order hP ha hz).2.2 h)
    have oD : meromorphicOrderAt (fun z => qThetaC P (z / 1) * qThetaC P (z / T)) (x : ℂ) = ((1 : ℤ) : WithTop ℤ) ∨
        meromorphicOrderAt (fun z => qThetaC P (z / 1) * qThetaC P (z / T)) (x : ℂ) = ((2 : ℤ) : WithTop ℤ) := by
      have hm := meromorphicOrderAt_mul (qThetaC_div_order hP one_ne_zero hz).1.meromorphicAt
        (qThetaC_div_order hP hT hz).1.meromorphicAt
      change meromorphicOrderAt ((fun z => qThetaC P (z / 1)) * fun z => qThetaC P (z / T)) (x : ℂ) = _ ∨
        meromorphicOrderAt ((fun z => qThetaC P (z / 1)) * fun z => qThetaC P (z / T)) (x : ℂ) = _
      rw [hm]
      rcases hk with h | h
      · rw [(qThetaC_div_order hP one_ne_zero hz).2.1 (by rw [div_one]; exact (qThetaC_eq_zero_iff P hP _ hz).mpr ⟨k, h⟩)]
        rcases oo hT with h | h <;> rw [h] <;> [exact Or.inl rfl; exact Or.inr rfl]
      · rw [(qThetaC_div_order hP hT hz).2.1 ((qThetaC_eq_zero_iff P hP _ (div_ne_zero hz hT)).mpr
          ⟨k, by rw [h, div_eq_iff hT]; ring⟩)]
        rcases oo one_ne_zero with h | h <;> rw [h] <;> [exact Or.inl rfl; exact Or.inr rfl]
    rw [e]
    change meromorphicOrderAt ((fun z => c * (qThetaC P (z / t) * qThetaC P (z / (T / t)))) *
      (fun z => qThetaC P (z / 1) * qThetaC P (z / T))⁻¹) (x : ℂ) < 0
    rw [meromorphicOrderAt_mul (an hz).meromorphicAt (dn hz).meromorphicAt.inv, oN, meromorphicOrderAt_inv, zero_add]
    rcases oD with h | h <;> rw [h]
    · exact (by decide : -((1 : ℤ) : WithTop ℤ) < 0)
    · exact (by decide : -((2 : ℤ) : WithTop ℤ) < 0)

end QOU.QBeta.C1Analytic
