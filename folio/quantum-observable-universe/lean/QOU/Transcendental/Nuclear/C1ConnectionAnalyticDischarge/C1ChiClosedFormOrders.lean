import QOU.Transcendental.Nuclear.C1ConnectionAnalyticDischarge.QThetaCDivOrder
import QOU.Transcendental.Nuclear.C1ConnectionAnalyticDischarge

/-!
# The connection cross-ratio has two simple zeros and two simple poles

In the fundamental annulus `P² ≤ |z| ≤ P⁴` the cross-ratio has order `1` at `-α` and `conj α`, order `-1` at `α` and `-conj α`, and
order `0` at every other point.

Archimedean step: T3 c1ChiClosedForm_orders
-/

set_option autoImplicit false
open Filter Topology Complex Metric
open QOU.QBeta.C1Poles

namespace QOU.QBeta.C1Analytic

/-- **Exact elliptic order two.** The cross-ratio is meromorphic and `P²`-elliptic on the punctured plane; in the fundamental annulus
its divisor is `(-α) + (conj α) - (α) - (-conj α)`. -/
theorem c1ChiClosedForm_orders {P T : ℝ} {t₂ : ℂ} (hP1 : 1 < P) (hP5 : P ^ 4 < 5) (hT_pos : 0 < T) (hT_eq : T ^ 2 * P ^ 6 = P ^ 4 - 1)
    (ht₂ : C1ZeroSide.zeroSideIndicial ((P ^ 4 : ℝ) : ℂ) t₂ = 0) :
    let α : ℂ := t₂ / (T : ℂ)
    MeromorphicOn (c1ChiClosedForm P α) {(0 : ℂ)}ᶜ ∧
      (∀ z : ℂ, z ≠ 0 → c1ChiClosedForm P α (((P ^ 2 : ℝ) : ℂ) * z) = c1ChiClosedForm P α z) ∧
      (∀ z : ℂ, z = -α ∨ z = (starRingEnd ℂ) α → meromorphicOrderAt (c1ChiClosedForm P α) z = 1) ∧
      (∀ z : ℂ, z = α ∨ z = -(starRingEnd ℂ) α → meromorphicOrderAt (c1ChiClosedForm P α) z = -1) ∧
      ∀ z : ℂ, P ^ 2 ≤ ‖z‖ → ‖z‖ ≤ P ^ 4 → z ≠ -α → z ≠ (starRingEnd ℂ) α → z ≠ α → z ≠ -(starRingEnd ℂ) α →
        meromorphicOrderAt (c1ChiClosedForm P α) z = 0 := by
  intro α
  obtain ⟨hn, h23, h34, hcard, hN, hD⟩ := c1ChiClosedForm_fundamental_annulus_order_two hP1 hP5 hT_pos hT_eq ht₂
  have hP0 : 0 < P := lt_trans zero_lt_one hP1
  have hα : α ≠ 0 := norm_pos_iff.mp (by rw [show ‖α‖ = P ^ 3 from hn]; positivity)
  have hc : (starRingEnd ℂ) α ≠ 0 := (map_ne_zero _).mpr hα
  have hnα := neg_ne_zero.mpr hα
  have hnc := neg_ne_zero.mpr hc
  have dv : ∀ z b : ℂ, -z / b = z / -b := fun z b => by rw [div_neg, neg_div]
  have e : c1ChiClosedForm P α = fun z => (qThetaC P (z / α) * qThetaC P (z / -(starRingEnd ℂ) α)) *
      (qThetaC P (z / -α) * qThetaC P (z / (starRingEnd ℂ) α))⁻¹ := by
    funext z; rw [c1ChiClosedForm, dv, dv, div_eq_mul_inv]
  have an : ∀ {b z : ℂ}, b ≠ 0 → z ≠ 0 → MeromorphicAt (fun w => qThetaC P (w / b)) z := fun hb hz =>
    (qThetaC_div_order hP1 hb hz).1.meromorphicAt
  have mer : MeromorphicOn (c1ChiClosedForm P α) {(0 : ℂ)}ᶜ := by
    intro z hz; rw [e]
    exact ((an hα hz).mul (an hnc hz)).mul ((an hnα hz).mul (an hc hz)).inv
  have ord : ∀ z : ℂ, z ≠ 0 → meromorphicOrderAt (c1ChiClosedForm P α) z =
      meromorphicOrderAt (fun w => qThetaC P (w / α)) z + meromorphicOrderAt (fun w => qThetaC P (w / -(starRingEnd ℂ) α)) z +
        -(meromorphicOrderAt (fun w => qThetaC P (w / -α)) z + meromorphicOrderAt (fun w => qThetaC P (w / (starRingEnd ℂ) α)) z) := by
    intro z hz
    rw [e]
    change meromorphicOrderAt (((fun w => qThetaC P (w / α)) * fun w => qThetaC P (w / -(starRingEnd ℂ) α)) *
      ((fun w => qThetaC P (w / -α)) * fun w => qThetaC P (w / (starRingEnd ℂ) α))⁻¹) z = _
    rw [meromorphicOrderAt_mul ((an hα hz).mul (an hnc hz)) ((an hnα hz).mul (an hc hz)).inv, meromorphicOrderAt_inv,
      meromorphicOrderAt_mul (an hα hz) (an hnc hz), meromorphicOrderAt_mul (an hnα hz) (an hc hz)]
  -- the four points are distinct
  have hcard : ({-α, (starRingEnd ℂ) α, α, -(starRingEnd ℂ) α} : Finset ℂ).card = 4 := hcard
  have d4 : -α ≠ (starRingEnd ℂ) α ∧ -α ≠ α ∧ α ≠ (starRingEnd ℂ) α := by
    refine ⟨fun h => ?_, fun h => ?_, fun h => ?_⟩
    · have : ({-α, (starRingEnd ℂ) α, α, -(starRingEnd ℂ) α} : Finset ℂ).card ≤ 2 := by
        rw [← h, neg_neg]
        refine le_trans (Finset.card_le_card (t := {-α, α}) ?_) (Finset.card_insert_le _ _)
        intro x hx; simp only [Finset.mem_insert, Finset.mem_singleton] at hx ⊢; tauto
      omega
    · exact hα (by linear_combination (-1 / 2 : ℂ) * h)
    · have : ({-α, (starRingEnd ℂ) α, α, -(starRingEnd ℂ) α} : Finset ℂ).card ≤ 2 := by
        rw [← h]
        refine le_trans (Finset.card_le_card (t := {-α, α}) ?_) (Finset.card_insert_le _ _)
        intro x hx; simp only [Finset.mem_insert, Finset.mem_singleton] at hx ⊢; tauto
      omega
  have one : qThetaC P (-1) = 0 := (qThetaC_eq_zero_iff P hP1 _ (neg_ne_zero.mpr one_ne_zero)).mpr ⟨0, by simp⟩
  have o1 : ∀ {z b : ℂ}, b ≠ 0 → z = -b → meromorphicOrderAt (fun w => qThetaC P (w / b)) z = 1 := fun {z b} hb h => by
    subst h
    exact (qThetaC_div_order hP1 hb (neg_ne_zero.mpr hb)).2.1 (by rw [neg_div, div_self hb]; exact one)
  have o0 : ∀ {z b : ℂ}, b ≠ 0 → z ≠ 0 → qThetaC P (z / b) ≠ 0 → meromorphicOrderAt (fun w => qThetaC P (w / b)) z = 0 :=
    fun hb hz h => (qThetaC_div_order hP1 hb hz).2.2 h
  have nz : ∀ {z : ℂ}, P ^ 2 ≤ ‖z‖ → z ≠ 0 := fun h => norm_pos_iff.mp (lt_of_lt_of_le (by positivity) h)
  have nc : ‖(starRingEnd ℂ) α‖ = P ^ 3 := by rw [Complex.norm_conj]; exact hn
  have na : ‖α‖ = P ^ 3 := hn
  have numne : ∀ {z : ℂ}, P ^ 2 ≤ ‖z‖ → ‖z‖ ≤ P ^ 4 → z ≠ -α → z ≠ (starRingEnd ℂ) α →
      qThetaC P (z / α) ≠ 0 ∧ qThetaC P (z / -(starRingEnd ℂ) α) ≠ 0 := fun {z} h1 h2 h3 h4 => by
    have := mt (hN z h1 h2).mp (by tauto)
    rw [← dv]; exact mul_ne_zero_iff.mp this
  have denne : ∀ {z : ℂ}, P ^ 2 ≤ ‖z‖ → ‖z‖ ≤ P ^ 4 → z ≠ α → z ≠ -(starRingEnd ℂ) α →
      qThetaC P (z / -α) ≠ 0 ∧ qThetaC P (z / (starRingEnd ℂ) α) ≠ 0 := fun {z} h1 h2 h3 h4 => by
    have := mt (hD z h1 h2).mp (by tauto)
    rw [← dv]; exact mul_ne_zero_iff.mp this
  -- `θ (z / b)` for `z` one of the four points other than `-b`
  have key : ∀ {z b : ℂ}, ‖z‖ = P ^ 3 → ‖b‖ = P ^ 3 → z ≠ -b → qThetaC P (z / b) ≠ 0 := fun {z b} hz hb hne h => by
    have hb0 : b ≠ 0 := norm_pos_iff.mp (by rw [hb]; positivity)
    have hz0 : z ≠ 0 := norm_pos_iff.mp (by rw [hz]; positivity)
    obtain ⟨k, hk⟩ := (qThetaC_eq_zero_iff P hP1 _ (div_ne_zero hz0 hb0)).mp h
    have h1 := congrArg norm hk
    rw [norm_div, hz, hb, div_self (by positivity), norm_neg, Complex.norm_real, Real.norm_eq_abs, abs_of_pos (zpow_pos hP0 _)] at h1
    rw [← h1, Complex.ofReal_one, div_eq_iff hb0] at hk
    exact hne (by rw [hk]; ring)
  have nn : ∀ {b : ℂ}, ‖b‖ = P ^ 3 → ‖-b‖ = P ^ 3 := fun h => by rw [norm_neg]; exact h
  have z0 : ∀ {z : ℂ}, ‖z‖ = P ^ 3 → z ≠ 0 := fun h => norm_pos_iff.mp (by rw [h]; positivity)
  have kk : ∀ {z b : ℂ}, ‖z‖ = P ^ 3 → ‖b‖ = P ^ 3 → z ≠ -b → meromorphicOrderAt (fun w => qThetaC P (w / b)) z = 0 :=
    fun hz hb h => o0 (z0 hb) (z0 hz) (key hz hb h)
  obtain ⟨d1, d2, d3⟩ := d4
  have d5 : (starRingEnd ℂ) α ≠ -(starRingEnd ℂ) α := fun h => hc (by linear_combination (1 / 2 : ℂ) * h)
  have a1 : -((1 : ℤ) : WithTop ℤ) = ((-1 : ℤ) : WithTop ℤ) := rfl
  refine ⟨mer, fun z hz => ?_, ?_, ?_, fun z h1 h2 h3 h4 h5 h6 => ?_⟩
  · have s : ∀ b : ℂ, b ≠ 0 → qThetaC P (((P ^ 2 : ℝ) : ℂ) * z / b) = z / b * qThetaC P (z / b) := fun b hb => by
      rw [mul_div_assoc, qThetaC_fe_p hP0 (div_ne_zero hz hb)]
    rw [e]
    simp only [s _ hα, s _ hc, s _ hnα, s _ hnc]
    rw [show z / α * qThetaC P (z / α) * (z / -(starRingEnd ℂ) α * qThetaC P (z / -(starRingEnd ℂ) α)) =
        (z / α * (z / -(starRingEnd ℂ) α)) * (qThetaC P (z / α) * qThetaC P (z / -(starRingEnd ℂ) α)) by ring,
      show z / -α * qThetaC P (z / -α) * (z / (starRingEnd ℂ) α * qThetaC P (z / (starRingEnd ℂ) α)) =
        (z / α * (z / -(starRingEnd ℂ) α)) * (qThetaC P (z / -α) * qThetaC P (z / (starRingEnd ℂ) α)) by
          rw [div_neg, div_neg]; ring,
      ← div_eq_mul_inv, ← div_eq_mul_inv]
    exact mul_div_mul_left _ _ (mul_ne_zero (div_ne_zero hz hα) (div_ne_zero hz hnc))
  · rintro z (rfl | rfl)
    · rw [ord _ hnα, o1 hα rfl, kk (nn na) (nn nc) (by rw [neg_neg]; exact d1), kk (nn na) (nn na) (by rw [neg_neg]; exact d2),
        kk (nn na) nc (fun h => d3 (neg_injective h))]
      rfl
    · rw [ord _ hc, kk nc na (fun h => d1 h.symm), o1 hnc (neg_neg _).symm, kk nc (nn na) (by rw [neg_neg]; exact d3.symm),
        kk nc nc d5]
      rfl
  · rintro z (rfl | rfl)
    · rw [ord _ hα, kk na na (fun h => d2 h.symm), kk na (nn nc) (by rw [neg_neg]; exact d3), o1 hnα (neg_neg _).symm,
        kk na nc (fun h => d1 (by linear_combination -h))]
      rfl
    · rw [ord _ hnc, kk (nn nc) na (fun h => d3 (neg_injective h).symm), kk (nn nc) (nn nc) (by rw [neg_neg]; exact d5.symm),
        kk (nn nc) (nn na) (by rw [neg_neg]; exact fun h => d1 (by linear_combination h)), o1 hc rfl]
      rfl
  · obtain ⟨n1, n2⟩ := numne h1 h2 h3 h4
    obtain ⟨n3, n4⟩ := denne h1 h2 h5 h6
    rw [ord _ (nz h1), o0 hα (nz h1) n1, o0 hnc (nz h1) n2, o0 hnα (nz h1) n3, o0 hc (nz h1) n4]
    rfl

end QOU.QBeta.C1Analytic
