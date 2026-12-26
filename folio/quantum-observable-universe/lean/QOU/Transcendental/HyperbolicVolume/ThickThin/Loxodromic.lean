import QOU.Transcendental.HyperbolicVolume.ThickThin.Commute
import QOU.Transcendental.HyperbolicVolume.ThickThin.DevEq
import QOU.Core.HyperbolicVolume.SL2Conjugacy

/-!
# Points near a closed geodesic are near the thick part

Let `Γ` be discrete and act freely on `H³`, and let the points that all elements other than the identity move by a
deviation of at least `δ` lie in the translates of a compact set. A point `y` at which no parabolic element has
deviation less than `δ` is at a bounded distance from such a point.

**Why.** Suppose that a non-parabolic element is near the identity at `y`. The elements near the identity at `y`
commute, so they have the same axis. Move away from the axis, up to the point `y'` where the last of them has
deviation `δ`. At `y'` no element has deviation less than `δ`, so `y'` is in the translates of the compact set. Only
finitely many elements move a point of the compact set by a small distance, so the traces of these elements stay away
from `±2`. This bounds the distance of `y'` from the axis.

Archimedean step: T3 Kleinian.exists_thick_near
-/

set_option autoImplicit false

noncomputable section

namespace QOU.HyperbolicVolume

open QOU.FluidDynamics

/-- **Without short parabolic elements, the thick part is near.** -/
theorem Kleinian.exists_thick_near {Γ : Type*} [Group Γ] {φ : Γ →* SL2} (h : Kleinian φ) {A : Set H3} {δ : ℝ}
    (hA : Bornology.IsBounded A) (hδ1 : δ ≤ 1 / 100)
    (hthick : ∀ y, (∀ γ ≠ 1, δ ≤ dev (φ γ) y) → ∃ γ, smulH (φ γ) y ∈ A) :
    ∃ D : ℝ, ∀ y, (∀ γ, trE (ent (φ γ)) = 2 → γ ≠ 1 → δ ≤ dev (φ γ) y) →
      ∃ y', dist y y' ≤ D ∧ ∀ γ ≠ 1, δ ≤ dev (φ γ) y' := by
  -- the traces of the elements that move a point of `A` by a small distance
  have hW := h.finite_dist_le hA 4
  obtain ⟨m, hm, hmW⟩ : ∃ m : ℝ, 0 < m ∧ ∀ γ, (∃ y ∈ A, dist y (smulH (φ γ) y) ≤ 4) →
      trE (ent (φ γ)) ^ 2 ≠ 4 → m ≤ ‖trE (ent (φ γ)) ^ 2 - 4‖ := by
    have hW' := hW.subset (Set.sep_subset _ fun γ => trE (ent (φ γ)) ^ 2 ≠ 4)
    rcases Set.eq_empty_or_nonempty
      {γ ∈ {γ : Γ | ∃ y ∈ A, dist y (smulH (φ γ) y) ≤ 4} | trE (ent (φ γ)) ^ 2 ≠ 4} with h0 | h0
    · exact ⟨1, one_pos, fun γ h1 h2 => absurd (h0.subset ⟨h1, h2⟩) (Set.notMem_empty _)⟩
    · obtain ⟨g, hg, hmin⟩ := Set.exists_min_image _ (fun γ => ‖trE (ent (φ γ)) ^ 2 - 4‖) hW' h0
      exact ⟨_, norm_pos_iff.2 (sub_ne_zero.2 hg.2), fun γ h1 h2 => hmin γ ⟨h1, h2⟩⟩
  refine ⟨1 + 2 * (|δ| / m), fun y hy => ?_⟩
  by_cases hall : ∀ γ ≠ 1, δ ≤ dev (φ γ) y
  · exact ⟨y, by rw [dist_self]; positivity, hall⟩
  push_neg at hall
  obtain ⟨γ₀, h₀, hd₀⟩ := hall
  -- near the identity, the trace is not `-2`
  have htr : ∀ γ, γ ≠ 1 → dev (φ γ) y < δ → trE (ent (φ γ)) ^ 2 ≠ 4 := fun γ h1 hd e => by
    have e2 : (trE (ent (φ γ)) - 2) * (trE (ent (φ γ)) + 2) = 0 := by linear_combination e
    rcases mul_eq_zero.1 e2 with h2 | h2
    · exact absurd (hy γ (sub_eq_zero.1 h2) h1) (not_le.2 hd)
    · obtain ⟨k, -, hk⟩ := exists_frame y
      have e3 : trE (ent (k⁻¹ * φ γ * k)) = trE (ent (φ γ)) := by
        have := trE_conj k⁻¹ (φ γ)
        rwa [inv_inv] at this
      rw [hk, devE] at hd
      set u := ent (k⁻¹ * φ γ * k)
      have h3 : (e00 u - 1) + (e11 u - 1) = -4 := by
        rw [trE] at e3; linear_combination e3 + h2
      have h4 := norm_add_le (e00 u - 1) (e11 u - 1)
      rw [h3, norm_neg, show ‖(4 : ℂ)‖ = 4 by norm_num] at h4
      nlinarith [sq_nonneg ‖e01 u‖, sq_nonneg ‖e10 u‖, sq_nonneg (‖e00 u - 1‖ - ‖e11 u - 1‖)]
  have ht₀ := htr γ₀ h₀ hd₀
  obtain ⟨k, l, hl, e, el⟩ := exists_conj_Dm ht₀
  have hl' : l - l⁻¹ ≠ 0 := fun h0 => sub_ne_zero.2 ht₀ (by rw [← el, h0]; ring)
  let u : Γ → Mat2 ℂ := fun γ => ent (k⁻¹ * φ γ * k)
  -- the elements that commute with the first one are diagonal
  have hdiag : ∀ γ, φ γ₀ * φ γ = φ γ * φ γ₀ → e01 (u γ) = 0 ∧ e10 (u γ) = 0 := fun γ hc => by
    have hc' : Dm l hl * (k⁻¹ * φ γ * k) = k⁻¹ * φ γ * k * Dm l hl := by
      rw [← e]
      calc _ = k⁻¹ * (φ γ₀ * φ γ) * k := by group
        _ = k⁻¹ * (φ γ * φ γ₀) * k := by rw [hc]
        _ = _ := by group
    obtain ⟨-, h1, h2⟩ := (mul_comm_iff _ _).1 hc'
    have h1 : (l - l⁻¹) * e01 (u γ) = 0 * _ := h1
    have h2 : (l - l⁻¹) * e10 (u γ) = 0 * _ := h2
    rw [zero_mul] at h1 h2
    exact ⟨(mul_eq_zero.1 h1).resolve_left hl', (mul_eq_zero.1 h2).resolve_left hl'⟩
  let α : Γ → ℝ := fun γ => ‖e00 (u γ) - 1‖ ^ 2 + ‖e11 (u γ) - 1‖ ^ 2
  let β : Γ → ℝ := fun γ => ‖e00 (u γ) - e11 (u γ)‖ ^ 2
  have hα : ∀ γ, 0 ≤ α γ := fun γ => by positivity
  have hdev : ∀ γ, φ γ₀ * φ γ = φ γ * φ γ₀ → ∀ x : H3,
      dev (φ γ) (smulH k x) = α γ + β γ * (‖x.z‖ ^ 2 / x.t ^ 2) := fun γ hc x => by
    obtain ⟨h1, h2⟩ := hdiag γ hc
    have h3 := dev_smulH k (k⁻¹ * φ γ * k) x
    rw [show k * (k⁻¹ * φ γ * k) * k⁻¹ = φ γ by group] at h3
    rw [h3, dev_eq]
    show ‖e00 (u γ) - x.z * e10 (u γ) - 1‖ ^ 2 +
      ‖e01 (u γ) + (e00 (u γ) - e11 (u γ)) * x.z - e10 (u γ) * x.z ^ 2‖ ^ 2 / x.t ^ 2 +
      ‖e10 (u γ)‖ ^ 2 * x.t ^ 2 + ‖e10 (u γ) * x.z + e11 (u γ) - 1‖ ^ 2 = _
    rw [h1, h2, mul_zero, zero_mul, zero_mul, sub_zero, sub_zero, zero_add, zero_add, norm_zero, norm_mul]
    simp only [α, β]; ring
  have hβ : ∀ γ, φ γ₀ * φ γ = φ γ * φ γ₀ → β γ = ‖trE (ent (φ γ)) ^ 2 - 4‖ := fun γ hc => by
    obtain ⟨h1, h2⟩ := hdiag γ hc
    have hd : e00 (u γ) * e11 (u γ) - e01 (u γ) * e10 (u γ) = 1 := det_SL _
    have ht : trE (u γ) = trE (ent (φ γ)) := by
      have := trE_conj k⁻¹ (φ γ)
      rwa [inv_inv] at this
    rw [h1, zero_mul, sub_zero] at hd
    show ‖e00 (u γ) - e11 (u γ)‖ ^ 2 = _
    rw [← ht, trE, ← norm_pow]
    congr 1; linear_combination -4 * hd
  set x := smulH k⁻¹ y with hx
  have hyx : y = smulH k x := by rw [hx, ← smulH_mul, mul_inv_cancel, smulH_one]
  have ht := x.pos
  -- the last of the short elements
  let Z : Set Γ := {γ | γ ≠ 1 ∧ dev (φ γ) y < δ}
  have hZf : Z.Finite := (h.finite_dist_le (Bornology.isBounded_singleton (x := y)) 4).subset fun γ hγ =>
    ⟨y, rfl, dist_le_of_dev_le (hγ.2.le.trans (hδ1.trans (by norm_num)))⟩
  have hZc : ∀ γ ∈ Z, φ γ₀ * φ γ = φ γ * φ γ₀ := fun γ hγ =>
    h.commute_of_dev_le (hd₀.le.trans hδ1) (hγ.2.le.trans hδ1)
  have hZβ : ∀ γ ∈ Z, 0 < β γ := fun γ hγ => by
    rw [hβ γ (hZc γ hγ)]; exact norm_pos_iff.2 (sub_ne_zero.2 (htr γ hγ.1 hγ.2))
  obtain ⟨g, hg, hmax⟩ := Set.exists_max_image Z (fun γ => (δ - α γ) / β γ) hZf ⟨γ₀, h₀, hd₀⟩
  set s := (δ - α g) / β g with hs
  have hgβ := hZβ g hg
  have hsx : ‖x.z‖ ^ 2 / x.t ^ 2 < s := by
    have h1 := hg.2
    rw [hyx, hdev g (hZc g hg)] at h1
    rw [hs, lt_div_iff₀ hgβ]; linarith
  have hs0 : 0 ≤ s := le_trans (by positivity) hsx.le
  let x' : H3 := ⟨((√s * x.t : ℝ) : ℂ), x.t, ht⟩
  have hx' : ‖x'.z‖ ^ 2 / x'.t ^ 2 = s := by
    show ‖((√s * x.t : ℝ) : ℂ)‖ ^ 2 / x.t ^ 2 = s
    rw [Complex.norm_real, Real.norm_of_nonneg (by positivity), mul_pow, Real.sq_sqrt hs0]
    field_simp
  have hgd : dev (φ g) (smulH k x') = δ := by
    rw [hdev g (hZc g hg), hx', hs]; field_simp; ring
  have hthin : ∀ γ ≠ 1, δ ≤ dev (φ γ) (smulH k x') := fun γ hγ => by
    by_contra hlt
    have hlt := not_le.1 hlt
    have hc : φ g * φ γ = φ γ * φ g := h.commute_of_dev_le (hgd.le.trans hδ1) (hlt.le.trans hδ1)
    have hg4 := htr g hg.1 hg.2
    have hc₀ : φ γ₀ * φ γ = φ γ * φ γ₀ := by
      refine mul_comm_of_mul_comm (g := φ g) (fun e => hg4 ?_) (fun hn => hg4 ?_) (hZc g hg).symm hc
      · rw [e]; simp only [trE, ent_one, e00_one, e11_one]; norm_num
      · rw [trE, hn.1, hn.2.2.2]; norm_num
    rw [hdev γ hc₀, hx'] at hlt
    have hb : 0 ≤ β γ := by positivity
    have hγZ : γ ∈ Z := ⟨hγ, by
      rw [hyx, hdev γ hc₀]
      have := mul_le_mul_of_nonneg_left hsx.le hb
      linarith⟩
    have h1 := hmax γ hγZ
    rw [div_le_iff₀ (hZβ γ hγZ)] at h1
    have h1 : δ - α γ ≤ s * β γ := h1
    linarith
  refine ⟨smulH k x', ?_, hthin⟩
  -- the bound of the distance
  obtain ⟨γ', hγ'⟩ := hthick _ hthin
  have hmg : m ≤ β g := by
    have e1 : trE (ent (φ (γ' * g * γ'⁻¹))) = trE (ent (φ g)) := by
      rw [map_mul, map_mul, map_inv, trE_conj]
    rw [hβ g (hZc g hg), ← e1]
    refine hmW _ ⟨_, hγ', ?_⟩ (by rw [e1]; exact htr g hg.1 hg.2)
    have e2 : smulH (φ (γ' * g * γ'⁻¹)) (smulH (φ γ') (smulH k x')) =
        smulH (φ γ') (smulH (φ g) (smulH k x')) := by
      rw [← smulH_mul (φ (γ' * g * γ'⁻¹)), ← map_mul, inv_mul_cancel_right, map_mul, smulH_mul (φ γ')]
    rw [e2, dist_smulH]
    exact dist_le_of_dev_le (hgd.le.trans (hδ1.trans (by norm_num)))
  have hsm : s ≤ |δ| / m := by
    rw [hs, div_le_div_iff₀ hgβ hm]
    have := hα g
    have := le_abs_self δ
    have := abs_nonneg δ
    nlinarith
  have hzn : ‖x.z‖ ≤ √s * x.t := by
    refine le_of_sq_le_sq ?_ (by positivity)
    rw [mul_pow, Real.sq_sqrt hs0]
    exact ((div_lt_iff₀ (by positivity)).1 hsx).le
  have hz2 : ‖x.z - x'.z‖ ≤ 2 * (√s * x.t) := by
    refine (norm_sub_le _ _).trans ?_
    have : ‖x'.z‖ = √s * x.t := by
      show ‖((√s * x.t : ℝ) : ℂ)‖ = _
      rw [Complex.norm_real, Real.norm_of_nonneg (by positivity)]
    linarith
  have hcosh : Real.cosh (dist x x') ≤ 1 + 2 * s := by
    rw [H3.cosh_dist]
    have h1 : ‖x.z - x'.z‖ ^ 2 ≤ 4 * (s * x.t ^ 2) := by
      calc _ ≤ (2 * (√s * x.t)) ^ 2 := by gcongr
        _ = _ := by rw [mul_pow, mul_pow, Real.sq_sqrt hs0]; norm_num
    have h2 : x'.t = x.t := rfl
    rw [h2, sub_self]
    have : (‖x.z - x'.z‖ ^ 2 + 0 ^ 2) / (2 * x.t * x.t) ≤ 2 * s := by
      rw [div_le_iff₀ (by positivity)]; nlinarith
    linarith
  rw [hyx, dist_smulH]
  have h6 : dist x x' ≤ Real.cosh (dist x x') := by
    rw [Real.cosh_eq]
    have := Real.quadratic_le_exp_of_nonneg (dist_nonneg (x := x) (y := x'))
    have := Real.exp_pos (-dist x x')
    nlinarith [sq_nonneg (dist x x' - 1)]
  linarith

end QOU.HyperbolicVolume
