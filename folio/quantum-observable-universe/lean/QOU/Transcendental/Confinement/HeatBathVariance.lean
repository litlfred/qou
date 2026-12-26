import QOU.Transcendental.Confinement.HeatBathStep

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# A variance bound for a lattice gauge theory, uniform in the volume

The weight is `W = ∏ p, f (hol p U)`, with `f > 0` on a compact group and `r f a ≤ f b`. Every
plaquette `p` uses `s` links and every link is used `m` times (`N k p` counts the uses). Put
`α = m (s - 1) (1 - r) / (1 + r)`. If `α < 1` and one link changes `F` by at most `D`, then

  `⟨F²⟩ - ⟨F⟩² ≤ (number of links) D² / (1 - α)`   (`heatBath_variance`),

where `⟨F⟩ = I (W F) / I W`. The one-link average with weight `W` is an orthogonal projection for
this mean, and it moves `F` by at most its dependence on that link. Averaging over the link `l`
changes the dependence on `k` by at most `c n (k, l)` times the dependence on `l`, where
`c = (1 - r) / (1 + r)` and `n (k, l)` counts the plaquettes through both. The rest is
`InfluenceVariance.variance_le`.

Archimedean step: T3 `heatBath_variance`
-/

namespace QOU.Transcendental.Confinement.HeatBath

open Finset LocalWeightRatio InfluenceVariance
open QOU.Transcendental.Confinement.CompactGaugeHaarModel

variable {E P G : Type*} [Fintype E] [DecidableEq E] [Fintype P] [Group G] [TopologicalSpace G]
  [IsTopologicalGroup G] [CompactSpace G]

/-- **Variance bound, uniform in the volume, for a weight that varies little.** -/
theorem heatBath_variance (M : LinkAverage E G) {N : E → P → ℕ} {hol : P → (E → G) → G}
    (hN : Uses N hol) {m s : ℕ} (hm : ∀ k, ∑ p, N k p = m) (hs : ∀ p, ∑ k, N k p = s) {f : G → ℝ}
    {r : ℝ} (hf : ∀ a, 0 < f a) (hr0 : 0 < r) (hr1 : r ≤ 1) (hr : ∀ a b, r * f a ≤ f b)
    (hα : (1 - r) / (1 + r) * (m * (s - 1)) < 1) (W : C(E → G, ℝ))
    (hW : ∀ U, W U = ∏ p, f (hol p U)) (F : C(E → G, ℝ)) {D : ℝ} (hD : 0 ≤ D)
    (hF : ∀ k U U', (∀ j, j ≠ k → U j = U' j) → |F U - F U'| ≤ D) :
    M.I.mean (W * (F * F)) / M.I.mean W - (M.I.mean (W * F) / M.I.mean W) ^ 2 ≤
      Fintype.card E * D ^ 2 / (1 - (1 - r) / (1 + r) * (m * (s - 1))) := by
  have hWpos : ∀ U, 0 < W U := fun U => by rw [hW]; exact prod_pos fun p _ => hf _
  have hZ : 0 < M.I.mean W := M.I_pos W hWpos
  have hc : 0 ≤ (1 - r) / (1 + r) := div_nonneg (by linarith) (by linarith)
  -- monotonicity of the mean
  have monoI : ∀ A B : C(E → G, ℝ), (∀ U, A U ≤ B U) → M.I.mean A ≤ M.I.mean B := fun A B h => by
    have := M.I.nonneg (B - A) fun U => sub_nonneg.2 (h U)
    rw [map_sub] at this; linarith
  obtain ⟨Q, -, Qind, proj, dist, infl⟩ := bath M hN hf hr0 hr1 hr W hW
  -- the variance
  let V : C(E → G, ℝ) → ℝ := fun K =>
    M.I.mean (W * (K * K)) / M.I.mean W - (M.I.mean (W * K) / M.I.mean W) ^ 2
  let B : C(E → G, ℝ) → (E → ℝ) → Prop := fun K d =>
    (∀ k, 0 ≤ d k) ∧ ∀ k U U', (∀ j, j ≠ k → U j = U' j) → |K U - K U'| ≤ d k
  have hCn : ∀ k l, 0 ≤ inf N m ((1 - r) / (1 + r)) k l := inf_nonneg hc hm
  refine variance_le (C := inf N m ((1 - r) / (1 + r))) (inf_symm m _) hCn (inf_row hm hs) hα
    V B Q (fun K d h => h.1) (fun K d d' h hd => ⟨fun k => (h.1 k).trans (hd k),
      fun k U U' hU => (h.2 k U U' hU).trans (hd k)⟩) ?_ ?_ ?_ ⟨fun _ => hD, hF⟩
  · -- one average lowers the variance by at most `d l ^ 2`
    intro K d l h
    have e1 : M.I.mean (W * Q l K) = M.I.mean (W * K) := by
      have := proj l K 1 fun _ _ _ => rfl
      rwa [mul_one, mul_one] at this
    have e2 := proj l K (Q l K) (Qind l K)
    have e3 : M.I.mean (W * ((K - Q l K) * (K - Q l K))) =
        M.I.mean (W * (K * K)) - M.I.mean (W * (Q l K * Q l K)) := by
      rw [show W * ((K - Q l K) * (K - Q l K)) = W * (K * K) - W * (K * Q l K) -
        W * (K * Q l K) + W * (Q l K * Q l K) by ring, map_add, map_sub, map_sub, ← e2]
      ring
    have e4 : M.I.mean (W * ((K - Q l K) * (K - Q l K))) ≤ d l ^ 2 * M.I.mean W := by
      rw [← M.I.smul]
      refine monoI _ _ fun U => ?_
      change W U * ((K U - Q l K U) * (K U - Q l K U)) ≤ d l ^ 2 * W U
      have h1 := dist l K (d l) (h.2 l) U
      have h2 : (K U - Q l K U) ^ 2 ≤ d l ^ 2 := sq_le_sq' (abs_le.1 h1).1 (abs_le.1 h1).2
      nlinarith [mul_le_mul_of_nonneg_left h2 (hWpos U).le]
    have e5 := (div_le_iff₀ hZ).2 e4
    rw [e3, sub_div] at e5
    change M.I.mean (W * (K * K)) / M.I.mean W - (M.I.mean (W * K) / M.I.mean W) ^ 2 ≤
      d l ^ 2 + (M.I.mean (W * (Q l K * Q l K)) / M.I.mean W -
        (M.I.mean (W * Q l K) / M.I.mean W) ^ 2)
    rw [e1]; linarith
  · -- the dependence on each link after one average
    intro K d l h
    refine ⟨fun k => add_nonneg (by split_ifs <;> [exact le_rfl; exact h.1 k])
      (mul_nonneg (hCn k l) (h.1 l)), fun k U U' hU => ?_⟩
    by_cases hk : k = l
    · subst hk
      rw [Qind k K U U' hU, sub_self, abs_zero]
      change 0 ≤ (if k = k then 0 else d k) + _
      rw [if_pos rfl, zero_add]
      exact mul_nonneg (hCn k k) (h.1 k)
    · refine (infl K d h.1 h.2 k l hk U U' hU).trans (le_of_eq ?_)
      simp only [LocalWeightRatio.inf, if_neg hk]; ring
  · -- the total variation bounds the variance
    intro K d h
    have h1 := abs_sub_le_sum (fun U => K U) d h.2
    set S := ∑ k, d k with hS
    let a := K 1
    have h2 : M.I.mean (W * (K * K)) - 2 * a * M.I.mean (W * K) + a ^ 2 * M.I.mean W ≤
        S ^ 2 * M.I.mean W := by
      rw [← M.I.smul, ← M.I.smul, ← M.I.smul, ← map_sub, ← map_add]
      refine monoI _ _ fun U => ?_
      change W U * (K U * K U) - 2 * a * (W U * K U) + a ^ 2 * W U ≤ S ^ 2 * W U
      have h3 : (K U - a) ^ 2 ≤ S ^ 2 := sq_le_sq' (abs_le.1 (h1 U 1)).1 (abs_le.1 (h1 U 1)).2
      nlinarith [mul_le_mul_of_nonneg_left h3 (hWpos U).le]
    have h4 := div_le_div_of_nonneg_right h2 hZ.le
    rw [mul_div_cancel_right₀ _ hZ.ne', add_div, sub_div, mul_div_cancel_right₀ _ hZ.ne',
      mul_div_assoc] at h4
    change M.I.mean (W * (K * K)) / M.I.mean W - (M.I.mean (W * K) / M.I.mean W) ^ 2 ≤ S ^ 2
    nlinarith [sq_nonneg (M.I.mean (W * K) / M.I.mean W - a)]

end QOU.Transcendental.Confinement.HeatBath
