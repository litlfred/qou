import QOU.Transcendental.HyperbolicVolume.ThickThin.DistOfEntries
import QOU.Transcendental.HyperbolicVolume.ThickThin.Kleinian

/-!
# The lemma of Shimizu

Let `Γ` be discrete and contain, up to conjugation, the translation `z ↦ z + β`. If the lower left entry `c` of an
element of `Γ` is not zero, then `|β| |c| ≥ 1`.

**Why.** Conjugate the translation by the element, then by the result, and so on. The lower left entries satisfy
`|β| |cₙ₊₁| = (|β| |cₙ|)²`. If `|β| |c| < 1`, they decrease strictly, and the other entries stay bounded. So there
are infinitely many elements of `Γ` in a compact set, a contradiction.

Archimedean step: T3 Kleinian.one_le_mul
-/

set_option autoImplicit false

noncomputable section

namespace QOU.HyperbolicVolume

open QOU.FluidDynamics

/-- **The lemma of Shimizu.** -/
theorem Kleinian.one_le_mul {Γ : Type*} [Group Γ] {φ : Γ →* SL2} (h : Kleinian φ) {γ γ' : Γ} {k : SL2}
    {β : ℂ} (hb : β ≠ 0) (e : k⁻¹ * φ γ * k = Tm β) (hc : e10 (ent (k⁻¹ * φ γ' * k)) ≠ 0) :
    1 ≤ ‖β‖ * ‖e10 (ent (k⁻¹ * φ γ' * k))‖ := by
  by_contra hlt
  have hlt := not_le.1 hlt
  let δ : ℕ → Γ := fun n => Nat.rec γ' (fun _ g => g * γ * g⁻¹) n
  obtain ⟨A, hAδ⟩ : ∃ A : ℕ → SL2, ∀ n, A n = k⁻¹ * φ (δ n) * k := ⟨_, fun _ => rfl⟩
  have h0 : A 0 = k⁻¹ * φ γ' * k := hAδ 0
  rw [← h0] at hc hlt
  have hA : ∀ n, ent (A (n + 1)) =
      ofE (1 - e00 (ent (A n)) * e10 (ent (A n)) * β) (e00 (ent (A n)) ^ 2 * β) (-(e10 (ent (A n)) ^ 2 * β))
        (1 + e00 (ent (A n)) * e10 (ent (A n)) * β) := fun n => by
    have : A (n + 1) = A n * Tm β * (A n)⁻¹ := by
      rw [hAδ, hAδ, ← e, show δ (n + 1) = δ n * γ * (δ n)⁻¹ from rfl]
      rw [map_mul, map_mul, map_inv]; group
    rw [this]; exact ent_conj_Tm (A n) β
  have ea : ∀ n, e00 (ent (A (n + 1))) = 1 - e00 (ent (A n)) * e10 (ent (A n)) * β := fun n => by rw [hA]; rfl
  have eb : ∀ n, e01 (ent (A (n + 1))) = e00 (ent (A n)) ^ 2 * β := fun n => by rw [hA]; rfl
  have ec : ∀ n, e10 (ent (A (n + 1))) = -(e10 (ent (A n)) ^ 2 * β) := fun n => by rw [hA]; rfl
  have ed : ∀ n, e11 (ent (A (n + 1))) = 1 + e00 (ent (A n)) * e10 (ent (A n)) * β := fun n => by rw [hA]; rfl
  set q := ‖β‖ * ‖e10 (ent (A 0))‖ with hq
  have hβ : 0 < ‖β‖ := norm_pos_iff.2 hb
  have hq0 : 0 ≤ q := by positivity
  -- the lower left entries decrease
  have c1 : ∀ n, e10 (ent (A n)) ≠ 0 ∧ ‖β‖ * ‖e10 (ent (A n))‖ ≤ q := fun n => by
    induction n with
    | zero => exact ⟨hc, le_rfl⟩
    | succ n ih =>
      refine ⟨by rw [ec]; exact neg_ne_zero.2 (mul_ne_zero (pow_ne_zero 2 ih.1) hb), ?_⟩
      rw [ec, norm_neg, norm_mul, norm_pow]
      have h0 : 0 ≤ ‖β‖ * ‖e10 (ent (A n))‖ := by positivity
      nlinarith [ih.2]
  have c2 : ∀ n, ‖e10 (ent (A (n + 1)))‖ < ‖e10 (ent (A n))‖ := fun n => by
    rw [ec, norm_neg, norm_mul, norm_pow]
    have h0 : 0 < ‖e10 (ent (A n))‖ := norm_pos_iff.2 (c1 n).1
    nlinarith [(c1 n).2]
  have hanti : StrictAnti fun n => ‖e10 (ent (A n))‖ := strictAnti_nat_of_succ_lt c2
  have hδ : Function.Injective δ := fun m n hmn => hanti.injective (by
    show ‖e10 (ent (A m))‖ = ‖e10 (ent (A n))‖
    rw [hAδ, hAδ, hmn])
  -- the other entries are bounded
  set R := max ‖e00 (ent (A 0))‖ (1 / (1 - q)) with hR
  have hR0 : 0 ≤ R := (norm_nonneg _).trans (le_max_left _ _)
  have hR1 : 1 + R * q ≤ R := by
    have : 1 / (1 - q) ≤ R := le_max_right _ _
    rw [div_le_iff₀ (by linarith)] at this
    linarith
  have hac : ∀ n, ‖e00 (ent (A n))‖ ≤ R → ‖e00 (ent (A n)) * e10 (ent (A n)) * β‖ ≤ R * q := fun n hn => by
    rw [norm_mul, norm_mul, mul_assoc, mul_comm ‖e10 _‖]
    exact mul_le_mul hn (c1 n).2 (by positivity) hR0
  have a1 : ∀ n, ‖e00 (ent (A n))‖ ≤ R := fun n => by
    induction n with
    | zero => exact le_max_left _ _
    | succ n ih =>
      rw [ea]
      refine (norm_sub_le _ _).trans (le_trans ?_ hR1)
      rw [norm_one]
      exact add_le_add le_rfl (hac n ih)
  let C := max R (max (R ^ 2 * ‖β‖) ‖e10 (ent (A 0))‖)
  have hd : ∀ n, dist (smulH k basePt) (smulH (φ (δ (n + 1))) (smulH k basePt)) ≤
      4 * (C + 1) ^ 2 + 4 * C := fun n => by
    have e1 : smulH (φ (δ (n + 1))) (smulH k basePt) = smulH k (smulH (A (n + 1)) basePt) := by
      rw [← smulH_mul, ← smulH_mul, hAδ]; congr 1; group
    rw [e1, dist_smulH]
    refine dist_le_of_entries_le ((a1 _).trans (le_max_left _ _)) (le_max_of_le_right (le_max_of_le_left ?_))
      (le_max_of_le_right (le_max_of_le_right (hanti.antitone (Nat.zero_le _)))) (le_max_of_le_left ?_)
    · rw [eb, norm_mul, norm_pow]
      have := a1 n
      gcongr
    · rw [ed]
      refine (norm_add_le _ _).trans (le_trans ?_ hR1)
      rw [norm_one]
      exact add_le_add le_rfl (hac n (a1 n))
  have hfin := h.finite_dist_le (Bornology.isBounded_singleton (x := smulH k basePt))
  refine Set.infinite_of_injective_forall_mem (f := fun n => δ (n + 1))
    (fun m n hmn => Nat.succ_injective (hδ hmn)) (fun n => ?_) (hfin (4 * (C + 1) ^ 2 + 4 * C))
  exact ⟨_, rfl, hd n⟩

end QOU.HyperbolicVolume
