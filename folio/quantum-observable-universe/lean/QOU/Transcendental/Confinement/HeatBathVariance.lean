import MathlibExt.InfluenceVariance
import QOU.Transcendental.Confinement.HeatBathAverage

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
  -- monotonicity of the two means
  have monoI : ∀ A B : C(E → G, ℝ), (∀ U, A U ≤ B U) → M.I.mean A ≤ M.I.mean B := fun A B h => by
    have := M.I.nonneg (B - A) fun U => sub_nonneg.2 (h U)
    rw [map_sub] at this; linarith
  have monom : ∀ a b : C(G, ℝ), (∀ g, a g ≤ b g) → M.m a ≤ M.m b := fun a b h => by
    have := M.m_nonneg (b - a) fun U => sub_nonneg.2 (h U)
    rw [map_sub] at this; linarith
  have Apos : ∀ l U, 0 < M.A l W U := fun l U => by
    rw [M.A_apply]; exact M.m_pos _ fun g => hWpos _
  -- a factor that ignores the link comes out of the one-link mean
  have pull : ∀ l (H K : C(E → G, ℝ)), (∀ U U', (∀ j, j ≠ l → U j = U' j) → H U = H U') →
      M.A l (H * K) = H * M.A l K := fun l H K h => by
    ext U
    have e : slice l U (H * K) = algebraMap ℝ C(G, ℝ) (H U) * slice l U K := by
      ext g
      change H (upd l g U) * K (upd l g U) = H U * K (upd l g U)
      rw [h _ U fun j hj => upd_ne hj g U]
    change M.A l (H * K) U = H U * M.A l K U
    rw [M.A_apply, M.A_apply, e, M.m_smul]
  -- the heat bath
  let Q : E → C(E → G, ℝ) → C(E → G, ℝ) := fun l K =>
    ⟨fun U => M.A l (W * K) U / M.A l W U,
      (M.A l (W * K)).continuous.div (M.A l W).continuous fun U => (Apos l U).ne'⟩
  have Qind : ∀ l K U U', (∀ j, j ≠ l → U j = U' j) → Q l K U = Q l K U' := fun l K U U' h => by
    change M.A l (W * K) U / M.A l W U = M.A l (W * K) U' / M.A l W U'
    rw [M.indep l _ U U' h, M.indep l _ U U' h]
  have proj : ∀ l (K H : C(E → G, ℝ)), (∀ U U', (∀ j, j ≠ l → U j = U' j) → H U = H U') →
      M.I.mean (W * (Q l K * H)) = M.I.mean (W * (K * H)) := fun l K H h => by
    rw [← M.I_A l (W * (Q l K * H)), ← M.I_A l (W * (K * H)), mul_comm W (Q l K * H),
      pull l (Q l K * H) W fun U U' hU => by
        change Q l K U * H U = Q l K U' * H U'; rw [Qind l K U U' hU, h U U' hU],
      show W * (K * H) = H * (W * K) by ring, pull l H (W * K) h]
    congr 1
    ext U
    change M.A l (W * K) U / M.A l W U * H U * M.A l W U = H U * M.A l (W * K) U
    have := (Apos l U).ne'
    field_simp
  have dist : ∀ l (K : C(E → G, ℝ)) (d : ℝ),
      (∀ U U', (∀ j, j ≠ l → U j = U' j) → |K U - K U'| ≤ d) → ∀ U, |K U - Q l K U| ≤ d := by
    intro l K d h U
    have hw := Apos l U
    have hs' : ∀ g, |K (upd l g U) - K U| ≤ d := fun g => h _ _ fun j hj => upd_ne hj g U
    have h1 : M.A l (W * K) U ≤ (K U + d) * M.A l W U := by
      rw [M.A_apply, M.A_apply, ← M.m_smul]
      refine monom _ _ fun g => ?_
      change W (upd l g U) * K (upd l g U) ≤ (K U + d) * W (upd l g U)
      rw [mul_comm]
      exact mul_le_mul_of_nonneg_right (by linarith [(abs_le.1 (hs' g)).2]) (hWpos _).le
    have h2 : (K U - d) * M.A l W U ≤ M.A l (W * K) U := by
      rw [M.A_apply, M.A_apply, ← M.m_smul]
      refine monom _ _ fun g => ?_
      change (K U - d) * W (upd l g U) ≤ W (upd l g U) * K (upd l g U)
      rw [mul_comm (W _)]
      exact mul_le_mul_of_nonneg_right (by linarith [(abs_le.1 (hs' g)).1]) (hWpos _).le
    have h3 : Q l K U ≤ K U + d := (div_le_iff₀ hw).2 h1
    have h4 : K U - d ≤ Q l K U := (le_div_iff₀ hw).2 h2
    exact abs_le.2 ⟨by linarith, by linarith⟩
  -- the influence of the link `k` on the average over the link `l`
  have infl : ∀ (K : C(E → G, ℝ)) (d : E → ℝ), (∀ k, 0 ≤ d k) →
      (∀ k U U', (∀ j, j ≠ k → U j = U' j) → |K U - K U'| ≤ d k) → ∀ k l, k ≠ l →
      ∀ U U', (∀ j, j ≠ k → U j = U' j) →
        |Q l K U - Q l K U'| ≤ d k + common N k l * ((1 - r) / (1 + r)) * d l := by
    intro K d hd h k l hkl U U' hU
    obtain ⟨κ, hκ, hw⟩ := weight_ratio (N := N) (hol := hol) hN hf hr0 hr1 hr (l := l) hU
    set R := r ^ common N k l with hR
    have hR0 : 0 < R := pow_pos hr0 _
    have hR1 : R ≤ 1 := pow_le_one₀ hr0.le hr1
    let w := slice l U W
    let w' := slice l U' W
    let u := slice l U K
    let u' := slice l U' K
    have hw1 : ∀ g, R * (κ * w g) ≤ w' g := fun g => by
      change R * (κ * W (upd l g U)) ≤ W (upd l g U')
      rw [hW, hW]; exact (hw g).1
    have hw2 : ∀ g, R * w' g ≤ κ * w g := fun g => by
      change R * W (upd l g U') ≤ κ * W (upd l g U)
      rw [hW, hW]; exact (hw g).2
    have wpos : ∀ g, 0 < w g := fun g => hWpos _
    have wpos' : ∀ g, 0 < w' g := fun g => hWpos _
    have z0 : 0 < M.m w := M.m_pos _ wpos
    have z0' : 0 < M.m w' := M.m_pos _ wpos'
    have eQ : Q l K U = M.m (w * u) / M.m w := by
      change M.A l (W * K) U / M.A l W U = _; rw [M.A_apply, M.A_apply]; rfl
    have eQ' : Q l K U' = M.m (w' * u') / M.m w' := by
      change M.A l (W * K) U' / M.A l W U' = _; rw [M.A_apply, M.A_apply]; rfl
    -- first change the function
    have a1 : |M.m (w * u) / M.m w - M.m (w * u') / M.m w| ≤ d k := by
      have huu : ∀ g, |u g - u' g| ≤ d k := fun g =>
        h k _ _ fun j hj => by rw [upd, upd, hU j hj]
      have b1 : M.m (w * u) - M.m (w * u') ≤ d k * M.m w := by
        rw [← map_sub, ← M.m_smul]
        refine monom _ _ fun g => ?_
        change w g * u g - w g * u' g ≤ d k * w g
        nlinarith [mul_le_mul_of_nonneg_left (abs_le.1 (huu g)).2 (wpos g).le]
      have b2 : M.m (w * u') - M.m (w * u) ≤ d k * M.m w := by
        rw [← map_sub, ← M.m_smul]
        refine monom _ _ fun g => ?_
        change w g * u' g - w g * u g ≤ d k * w g
        nlinarith [mul_le_mul_of_nonneg_left (abs_le.1 (huu g)).1 (wpos g).le]
      rw [← sub_div, abs_div, abs_of_pos z0, div_le_iff₀ z0]
      exact abs_le.2 ⟨by linarith, b1⟩
    -- then change the weight
    have a2 : |M.m (w * u') / M.m w - M.m (w' * u') / M.m w'| ≤ (1 - R) / (1 + R) * d l := by
      obtain ⟨g₀, -, h₀⟩ := isCompact_univ.exists_isMinOn Set.univ_nonempty u'.continuous.continuousOn
      have c1 : ∀ g, 0 ≤ u' g - u' g₀ := fun g => sub_nonneg.2 (h₀ (Set.mem_univ g))
      have c2 : ∀ g, 0 ≤ u' g₀ + d l - u' g := fun g => by
        have := (abs_le.1 (h l (upd l g U') (upd l g₀ U') fun j hj => by
          rw [upd_ne hj, upd_ne hj])).2
        change u' g - u' g₀ ≤ d l at this
        linarith
      -- integrals against the distances to the two ends
      let up : C(G, ℝ) := u' - algebraMap ℝ C(G, ℝ) (u' g₀)
      let dn : C(G, ℝ) := algebraMap ℝ C(G, ℝ) (u' g₀ + d l) - u'
      have eup : ∀ v : C(G, ℝ), M.m (v * up) = M.m (v * u') - u' g₀ * M.m v := fun v => by
        rw [← M.m_smul, ← map_sub]; congr 1; ring
      have edn : ∀ v : C(G, ℝ), M.m (v * dn) = (u' g₀ + d l) * M.m v - M.m (v * u') := fun v => by
        rw [← M.m_smul, ← map_sub]; congr 1; ring
      have low : ∀ x : C(G, ℝ), (∀ g, 0 ≤ x g) → R * (κ * M.m (w * x)) ≤ M.m (w' * x) :=
        fun x hx => by
          rw [← M.m_smul, ← M.m_smul]
          refine monom _ _ fun g => ?_
          change R * (κ * (w g * x g)) ≤ w' g * x g
          have := mul_le_mul_of_nonneg_right (hw1 g) (hx g)
          linarith
      have high : ∀ x : C(G, ℝ), (∀ g, 0 ≤ x g) → R * M.m (w' * x) ≤ κ * M.m (w * x) :=
        fun x hx => by
          rw [← M.m_smul, ← M.m_smul]
          refine monom _ _ fun g => ?_
          change R * (w' g * x g) ≤ κ * (w g * x g)
          have := mul_le_mul_of_nonneg_right (hw2 g) (hx g)
          linarith
      exact abs_avg_sub_avg hR0 hR1 hκ (hd l) z0 z0'
        (M.m_nonneg (w * up) fun g => mul_nonneg (wpos g).le (c1 g))
        (M.m_nonneg (w * dn) fun g => mul_nonneg (wpos g).le (c2 g))
        (M.m_nonneg (w' * up) fun g => mul_nonneg (wpos' g).le (c1 g))
        (M.m_nonneg (w' * dn) fun g => mul_nonneg (wpos' g).le (c2 g))
        (eup w) (edn w) (eup w') (edn w') (low up c1) (high up c1) (low dn c2) (high dn c2)
    have a3 : (1 - R) / (1 + R) * d l ≤ common N k l * ((1 - r) / (1 + r)) * d l :=
      mul_le_mul_of_nonneg_right (influence_pow hr0 hr1 _) (hd l)
    rw [eQ, eQ']
    exact (abs_sub_le _ (M.m (w * u') / M.m w) _).trans (add_le_add a1 (a2.trans a3))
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
