import MathlibExt.InfluenceComparison
import QOU.Transcendental.Confinement.LayerAverage

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# A layer with a central symmetry that is broken only far away

`S` is a finite set of links, and every plaquette of `Λ` contains at most two of them. So with the
other links fixed, the links in `S` form a spin model with pair interactions. Central factors `τ v`
on `S` change the weight only at links of level `n` or more. The observable `K` is bounded by `D`,
depends in `S` only on one link `l₀` of level `0`, and averages to `0` over the factors `τ v`. If a
link lies in at most `m` plaquettes and each has an influence of at most `c`, with `α = c m < 1`,
then the average of `K` over the layer is at most

  `2 D α ^ n / (1 - α)`   (`layer_decay`),

whatever the values of the other links.

The weight and its image under `τ v` give two states of the layer that agree on all averages over one
link below level `n`. `InfluenceComparison.gap_le` bounds the difference of the two means of `K`. The
sum of the differences over `v` is a multiple of the mean of `K`.

Archimedean step: T3 `layer_decay`
-/

namespace QOU.Transcendental.Confinement.HeatBath

open Finset LocalWeightRatio InfluenceComparison
open QOU.Transcendental.Confinement.CompactGaugeHaarModel

variable {E P G : Type*} [DecidableEq E] [DecidableEq P] [Group G] [TopologicalSpace G]
  [IsTopologicalGroup G] [CompactSpace G]

set_option maxHeartbeats 800000 in
/-- **The average over a layer is small, uniformly in the links outside the layer.** -/
theorem layer_decay (M : LinkAverage E G) {S : Finset E} (L : LayerAverage M S)
    {edges : P → Finset E} {star : E → Finset P} (hstar : ∀ k p, k ∈ edges p → p ∈ star k) {m : ℕ}
    (hm : ∀ k, (star k).card ≤ m) {w : P → C(E → G, ℝ)} {c : ℝ} (B : Coupling M edges w c)
    (hα : c * m < 1) {Λ : Finset P} (h2 : ∀ p ∈ Λ, (edges p ∩ S).card ≤ 2) (h : E → ℕ) (n : ℕ)
    (hlip : ∀ p ∈ Λ, ∀ k ∈ edges p, ∀ l ∈ edges p, k ∈ S → l ∈ S → h k ≤ h l + 1)
    {ι : Type*} [Fintype ι] [Nonempty ι] (τ : ι → E → G) (hc : ∀ v j g, τ v j * g = g * τ v j)
    (hτ : ∀ v j, j ∉ S → τ v j = 1)
    (hw : ∀ v, ∀ p ∈ Λ, ∀ l ∈ edges p, l ∈ S → h l < n → ∀ U, w p (τ v * U) = w p U)
    {K : C(E → G, ℝ)} {l₀ : E} (hl₀ : h l₀ = 0) {D : ℝ} (hD : ∀ U, |K U| ≤ D)
    (hK : ∀ U U', (∀ j, j ∉ S ∨ j = l₀ → U j = U' j) → K U = K U')
    (hsum : ∀ U, ∑ v, K (τ v * U) = 0) (U : E → G) :
    |L.A ((∏ p ∈ Λ, w p) * K) U| ≤
      2 * D * ((c * m) ^ n / (1 - c * m)) * L.A (∏ p ∈ Λ, w p) U := by
  have hc0 : 0 ≤ c := B.nonneg
  have hD0 : 0 ≤ D := (abs_nonneg _).trans (hD 1)
  set α := c * m with hαdef
  have hα0 : 0 ≤ α := by positivity
  set W : C(E → G, ℝ) := ∏ p ∈ Λ, w p with hWdef
  have prodv : ∀ (A : Finset P) U, (∏ p ∈ A, w p) U = ∏ p ∈ A, w p U := fun A U => by
    rw [ContinuousMap.coe_prod, Finset.prod_apply]
  have hWpos : ∀ U, 0 < W U := fun U => by rw [prodv]; exact prod_pos fun p _ => B.pos p U
  have hZ : 0 < L.A W U := L.pos W hWpos U
  set b := B.bath Λ with hb
  -- linearity
  have Asmul : ∀ (k : ℝ) F, L.A (algebraMap ℝ C(E → G, ℝ) k * F) = algebraMap ℝ C(E → G, ℝ) k * L.A F :=
    fun k F => L.pull _ _ fun _ _ _ => rfl
  have Asub : ∀ F F', L.A (F - F') = L.A F - L.A F' := fun F F' => by
    rw [eq_sub_iff_add_eq, ← L.add, sub_add_cancel]
  -- monotonicity on the fibre through `U`
  have close : ∀ (a : C(E → G, ℝ)) (x t : ℝ), (∀ V, (∀ j, j ∉ S → V j = U j) → |a V - x| ≤ t) →
      |L.A (W * a) U - x * L.A W U| ≤ t * L.A W U := by
    intro a x t hat
    have e1 : ∀ k : ℝ, L.A (algebraMap ℝ C(E → G, ℝ) k * W) U = k * L.A W U := fun k => by
      rw [Asmul]; rfl
    have p1 := L.nonneg (algebraMap ℝ C(E → G, ℝ) (x + t) * W - W * a) U fun V hV => by
      change 0 ≤ (x + t) * W V - W V * a V
      nlinarith [mul_le_mul_of_nonneg_left (abs_le.1 (hat V hV)).2 (hWpos V).le]
    have p2 := L.nonneg (W * a - algebraMap ℝ C(E → G, ℝ) (x - t) * W) U fun V hV => by
      change 0 ≤ W V * a V - (x - t) * W V
      nlinarith [mul_le_mul_of_nonneg_left (abs_le.1 (hat V hV)).1 (hWpos V).le]
    rw [Asub] at p1 p2
    change 0 ≤ L.A _ U - L.A _ U at p1
    change 0 ≤ L.A _ U - L.A _ U at p2
    rw [e1] at p1 p2
    exact abs_le.2 ⟨by linarith, by linarith⟩
  -- the influences
  let J : E → E → ℝ := fun k l => if k = l then 0 else shared edges Λ k l * c
  let C : E → E → ℝ := fun k l => if k ∈ S ∧ l ∈ S then J k l else 0
  have hJ : ∀ k l, 0 ≤ J k l := fun k l => by
    change 0 ≤ ite _ _ _
    split_ifs
    · exact le_rfl
    · positivity
  have hC : ∀ k l, 0 ≤ C k l := fun k l => by
    change 0 ≤ ite _ _ _
    split_ifs
    exacts [hJ k l, le_rfl]
  have eC : ∀ (φ : E → ℝ), ∀ l ∈ S, ∑ k ∈ S, φ k * C k l = ∑ k ∈ S, φ k * J k l := fun φ l hl =>
    sum_congr rfl fun k hk => by rw [show C k l = J k l from if_pos ⟨hk, hl⟩]
  have hcolJ : ∀ l ∈ S, ∑ k ∈ S, J k l ≤ α := by
    intro l hlS
    let N : E → Λ → ℕ := fun k p => if k ∈ edges p.1 then 1 else 0
    have e1 : ∑ k ∈ S, J k l = c * ((∑ k ∈ S.erase l, shared edges Λ k l : ℕ) : ℝ) := by
      rw [Nat.cast_sum, mul_sum, ← sum_erase S (f := fun k => J k l) (a := l) (if_pos rfl)]
      refine sum_congr rfl fun k hk => ?_
      rw [show J k l = shared edges Λ k l * c from if_neg (ne_of_mem_erase hk), mul_comm]
    have e2 : ∑ k ∈ S.erase l, shared edges Λ k l ≤ m := by
      change ∑ k ∈ S.erase l, ∑ p : Λ, N k p * N l p ≤ m
      rw [sum_comm]
      calc ∑ p : Λ, ∑ k ∈ S.erase l, N k p * N l p
          ≤ ∑ p : Λ, if p.1 ∈ star l then 1 else 0 := by
            refine sum_le_sum fun p _ => ?_
            by_cases hl : l ∈ edges p.1
            · rw [if_pos (hstar l _ hl)]
              have : ∀ k ∈ S.erase l, N k p * N l p = if k ∈ edges p.1 then 1 else 0 := fun k _ => by
                simp [N, hl]
              rw [sum_congr rfl this, ← card_filter]
              have h1 : (S.erase l).filter (· ∈ edges p.1) ⊆ (edges p.1 ∩ S).erase l := fun k hk => by
                have := mem_filter.1 hk
                exact mem_erase.2 ⟨ne_of_mem_erase this.1,
                  mem_inter.2 ⟨this.2, mem_of_mem_erase this.1⟩⟩
              have h3 := card_le_card h1
              rw [card_erase_of_mem (mem_inter.2 ⟨hl, hlS⟩)] at h3
              have := h2 p.1 p.2; omega
            · have : ∀ k ∈ S.erase l, N k p * N l p = 0 := fun k _ => by simp [N, hl]
              rw [sum_eq_zero this]; exact Nat.zero_le _
        _ = ∑ p ∈ Λ, if p ∈ star l then 1 else 0 :=
            sum_coe_sort Λ fun p => if p ∈ star l then 1 else 0
        _ = (Λ.filter (· ∈ star l)).card := by rw [← card_filter]
        _ ≤ m := (card_le_card fun p hp => (mem_filter.1 hp).2).trans (hm l)
    rw [e1, hαdef]
    exact mul_le_mul_of_nonneg_left (Nat.cast_le.2 e2) hc0
  have hcol : ∀ l ∈ S, ∑ k ∈ S, C k l ≤ α := fun l hl => by
    have := eC (fun _ => 1) l hl
    simp only [one_mul] at this
    rw [this]; exact hcolJ l hl
  have hlipC : ∀ k l, C k l ≠ 0 → h k ≤ h l + 1 := by
    intro k l hkl
    have hS : k ∈ S ∧ l ∈ S := by
      by_contra hn; exact hkl (if_neg hn)
    have h1 : shared edges Λ k l ≠ 0 := fun h0 => hkl (by
      change ite _ (ite _ _ _) _ = _
      rw [h0, Nat.cast_zero, zero_mul, ite_self, ite_self])
    obtain ⟨p, -, hp⟩ := exists_ne_zero_of_sum_ne_zero h1
    have hk : k ∈ edges p.1 := by by_contra hk; exact hp (by simp [hk])
    have hl : l ∈ edges p.1 := by by_contra hl; exact hp (by simp [hl])
    exact hlip p.1 p.2 k hk l hl hS.1 hS.2
  -- averaging over a link below level `n` keeps both means
  have Qeq : ∀ l F V, b.Q l F V * M.m (slice l V W) = M.m (slice l V (W * F)) := fun l F V => by
    rw [b.Q_apply, div_mul_cancel₀ _ (M.m_pos _ fun g => hWpos _).ne']
  have bal : ∀ l ∈ S, ∀ F, L.A (W * b.Q l F) = L.A (W * F) := fun l hl F => by
    rw [← L.step l hl (W * b.Q l F), ← L.step l hl (W * F)]
    congr 1
    ext V
    rw [M.A_apply, M.A_apply, ← Qeq l F V, ← M.m_smul]
    congr 1
    ext g
    change W (upd l g V) * b.Q l F (upd l g V) = b.Q l F V * W (upd l g V)
    rw [b.ind l F (upd l g V) V fun j hj => upd_ne hj g V, mul_comm]
  have balτ : ∀ v, ∀ l ∈ S, h l < n → ∀ F,
      L.A (W * shift (τ v) (b.Q l F)) = L.A (W * shift (τ v) F) := fun v l hl hln F => by
    rw [← L.step l hl (W * shift (τ v) (b.Q l F)), ← L.step l hl (W * shift (τ v) F)]
    congr 1
    ext V
    have hs : ∀ g, upd l g (τ v * V) = τ v * upd l g V := fun g => by
      funext j
      by_cases hj : j = l
      · simp only [upd, hj, if_true, Pi.mul_apply]
        rw [← mul_assoc, ← mul_assoc, hc]
      · simp [upd, hj]
    -- the two weights are proportional on the link `l`
    have hκ : ∃ κ : ℝ, 0 < κ ∧ ∀ g, W (τ v * upd l g V) = κ * W (upd l g V) := by
      refine ⟨∏ p ∈ Λ, if l ∈ edges p then 1 else w p (τ v * V) / w p V,
        prod_pos fun p _ => ?_, fun g => ?_⟩
      · split_ifs
        exacts [zero_lt_one, div_pos (B.pos _ _) (B.pos _ _)]
      · rw [prodv, prodv, ← prod_mul_distrib]
        refine prod_congr rfl fun p hp => ?_
        split_ifs with hlp
        · rw [one_mul, hw v p hp l hlp hl hln]
        · have e : ∀ X : E → G, w p (upd l g X) = w p X := fun X =>
            B.loc p _ _ fun j hj => upd_ne (fun e => hlp (by rw [← e]; exact hj)) g X
          rw [← hs, e, e, div_mul_cancel₀ _ (B.pos _ _).ne']
    obtain ⟨κ, hκ0, hκ⟩ := hκ
    have s1 : slice l (τ v * V) W = algebraMap ℝ C(G, ℝ) κ * slice l V W := by
      ext g
      change W (upd l g (τ v * V)) = κ * W (upd l g V)
      rw [hs, hκ]
    have s2 : slice l (τ v * V) (W * F) =
        algebraMap ℝ C(G, ℝ) κ * slice l V (W * shift (τ v) F) := by
      ext g
      change W (upd l g (τ v * V)) * F (upd l g (τ v * V)) =
        κ * (W (upd l g V) * F (τ v * upd l g V))
      rw [hs, hκ, mul_assoc]
    have q := Qeq l F (τ v * V)
    rw [s1, s2, M.m_smul, M.m_smul, mul_left_comm] at q
    have q' := mul_left_cancel₀ hκ0.ne' q
    rw [M.A_apply, M.A_apply, ← q', ← M.m_smul]
    congr 1
    ext g
    change W (upd l g V) * b.Q l F (τ v * upd l g V) = b.Q l F (τ v * V) * W (upd l g V)
    rw [b.ind l F (τ v * upd l g V) (τ v * V) fun j hj => by
      rw [Pi.mul_apply, Pi.mul_apply, upd_ne hj], mul_comm]
  -- the dependence of an observable on each link
  let R : C(E → G, ℝ) → (E → ℝ) → Prop := fun F d =>
    (∀ k, 0 ≤ d k) ∧ ∀ k U U', (∀ j, j ≠ k → U j = U' j) → |F U - F U'| ≤ d k
  -- on the fibre through `U` the variation is at most the sum over `S`
  have var : ∀ F d, R F d → ∀ V V' : E → G, (∀ j, j ∉ S → V j = V' j) →
      |F V - F V'| ≤ ∑ k ∈ S, d k := by
    intro F d hF V V' hV
    let F' : (E → G) → ℝ := fun X => F fun j => if j ∈ S then X j else V j
    have := abs_sub_le_sum_finset (S := S) F' d
      (fun X X' hX => congrArg F (funext fun j => by split_ifs with hj <;> [exact hX j hj; rfl]))
      (fun k X X' hX => hF.2 k _ _ fun j hj => by split_ifs <;> [exact hX j hj; rfl]) V V'
    have e1 : (fun j => if j ∈ S then V j else V j) = V := funext fun j => by split_ifs <;> rfl
    have e2 : (fun j => if j ∈ S then V' j else V j) = V' := funext fun j => by
      split_ifs with hj <;> [rfl; exact hV j hj]
    change |F (fun j => if j ∈ S then V j else V j) - F fun j => if j ∈ S then V' j else V j| ≤ _
      at this
    rwa [e1, e2] at this
  have hψ0 : ∀ k, 0 ≤ 1 / (1 - α) * α ^ (n - h k) := fun k =>
    mul_nonneg (div_nonneg zero_le_one (by linarith)) (pow_nonneg hα0 _)
  have fib : ∀ v V, (∀ j, j ∉ S → V j = U j) → ∀ j, j ∉ S → (τ v * V) j = U j := fun v V hV j hj => by
    rw [Pi.mul_apply, hτ v j hj, one_mul, hV j hj]
  have gap : ∀ v, |L.A (W * K) U / L.A W U - L.A (W * shift (τ v) K) U / L.A W U| ≤
      2 * D * (α ^ n / (1 - α)) := by
    intro v
    have main := gap_le (S := S) (C := J) hα hα0 hcolJ (b := fun l => if h l < n then 0 else 1)
      (ψ := fun k => 1 / (1 - α) * α ^ (n - h k))
      (fun l hl => by
        rw [← eC _ l hl]; exact potential hC hα hα0 hcol h n hlipC l hl) hψ0
      (fun F => |L.A (W * F) U / L.A W U - L.A (W * shift (τ v) F) U / L.A W U|) R b.Q
      (fun F d h => h.1) ?_ ?_ ?_ (f := K) (d := fun k => if k = l₀ ∨ k ∉ S then 2 * D else 0) ?_
    · refine main.trans ?_
      have e : ∀ k ∈ S, 1 / (1 - α) * α ^ (n - h k) * (if k = l₀ ∨ k ∉ S then 2 * D else 0) =
          if k = l₀ then 1 / (1 - α) * α ^ n * (2 * D) else 0 := fun k hk => by
        by_cases hkl : k = l₀
        · rw [if_pos (Or.inl hkl), if_pos hkl, hkl, hl₀, Nat.sub_zero]
        · rw [if_neg (not_or.2 ⟨hkl, not_not.2 hk⟩), if_neg hkl, mul_zero]
      rw [sum_congr rfl e, sum_ite_eq']
      have : 0 ≤ 1 / (1 - α) * α ^ n * (2 * D) :=
        mul_nonneg (mul_nonneg (div_nonneg zero_le_one (by linarith)) (pow_nonneg hα0 _))
          (by linarith)
      split_ifs
      · exact le_of_eq (by ring)
      · refine this.trans (le_of_eq (by ring))
    · intro F d l hl hF
      beta_reduce
      rw [bal l hl F]
      split_ifs with hln
      · rw [balτ v l hl hln F, zero_mul, zero_add]
      · rw [one_mul, add_comm]
        refine (abs_sub_le _ (L.A (W * shift (τ v) (b.Q l F)) U / L.A W U) _).trans
          (add_le_add le_rfl ?_)
        rw [← sub_div, abs_div, abs_of_pos hZ, div_le_iff₀ hZ]
        have := close (shift (τ v) (b.Q l F) - shift (τ v) F) 0 (d l) fun V _ => by
          change |b.Q l F (τ v * V) - F (τ v * V) - 0| ≤ d l
          rw [sub_zero, abs_sub_comm]
          exact b.dist l F _ (hF.2 l) (τ v * V)
        rwa [mul_sub, Asub, zero_mul, sub_zero] at this
    · intro F d l _ hF
      refine ⟨fun k => add_nonneg (by split_ifs <;> [exact le_rfl; exact hF.1 k])
        (mul_nonneg (hJ k l) (hF.1 l)), fun k V V' hV => ?_⟩
      by_cases hk : k = l
      · subst hk
        rw [b.ind k F V V' hV, sub_self, abs_zero]
        exact add_nonneg (by rw [if_pos rfl]) (mul_nonneg (hJ k k) (hF.1 k))
      · refine (b.infl F d hF.1 hF.2 k l hk V V' hV).trans (le_of_eq ?_)
        simp only [J, if_neg hk]
    · intro F d hF
      set t := ∑ k ∈ S, d k
      -- both means lie in an interval of length `t`
      have q : ∀ V V', (∀ j, j ∉ S → V j = U j) → (∀ j, j ∉ S → V' j = U j) → |F V - F V'| ≤ t :=
        fun V V' hV hV' => var F d hF V V' fun j hj => (hV j hj).trans (hV' j hj).symm
      set x := L.A (W * shift (τ v) F) U / L.A W U with hx
      have p1 : ∀ V, (∀ j, j ∉ S → V j = U j) → |F V - x| ≤ t := fun V hV => by
        have := close (shift (τ v) F) (F V) t fun V' hV' => q _ _ (fib v V' hV') hV
        rw [abs_sub_comm, hx, div_sub' hZ.ne', abs_div, abs_of_pos hZ, div_le_iff₀ hZ, mul_comm (L.A W U)]
        exact this
      have p2 := close F x t p1
      change |L.A (W * F) U / L.A W U - x| ≤ t
      rw [div_sub' hZ.ne', abs_div, abs_of_pos hZ, div_le_iff₀ hZ, mul_comm (L.A W U)]
      exact p2
    · refine ⟨fun k => by beta_reduce; split_ifs <;> [linarith; exact le_rfl], fun k V V' hV => ?_⟩
      beta_reduce
      split_ifs with hk
      · have a1 := abs_le.1 (hD V)
        have a2 := abs_le.1 (hD V')
        exact abs_le.2 ⟨by linarith, by linarith⟩
      · rw [not_or, not_not] at hk
        rw [hK V V' fun j hj => hV j fun e => hj.elim (fun h => h (e ▸ hk.2)) fun h => hk.1 (e ▸ h),
          sub_self, abs_zero]
  -- the sum over the central factors
  have Asum : ∀ (s : Finset ι) (f : ι → C(E → G, ℝ)), L.A (∑ v ∈ s, f v) = ∑ v ∈ s, L.A (f v) := by
    have h0 : L.A 0 = 0 := by have := L.add 0 0; rw [add_zero] at this; exact left_eq_add.1 this
    intro s f
    exact map_sum ({ toFun := L.A, map_zero' := h0, map_add' := L.add } : C(E → G, ℝ) →+ C(E → G, ℝ)) f s
  have zero : ∑ v, L.A (W * shift (τ v) K) U / L.A W U = 0 := by
    have e : ∑ v, W * shift (τ v) K = 0 := by
      rw [← mul_sum]
      have : ∑ v, shift (τ v) K = 0 := by
        ext V
        rw [ContinuousMap.coe_sum, Finset.sum_apply]
        exact hsum V
      rw [this, mul_zero]
    have e' := congrArg (fun F : C(E → G, ℝ) => F U) (Asum univ fun v => W * shift (τ v) K)
    have h0 : L.A 0 = 0 := by have := L.add 0 0; rw [add_zero] at this; exact left_eq_add.1 this
    beta_reduce at e'
    rw [e, h0, ContinuousMap.coe_sum, Finset.sum_apply] at e'
    rw [← sum_div, ← e']; simp
  set x := L.A (W * K) U / L.A W U with hx
  have hN : (0 : ℝ) < Fintype.card ι := Nat.cast_pos.2 Fintype.card_pos
  have tot : (Fintype.card ι : ℝ) * |x| ≤ Fintype.card ι * (2 * D * (α ^ n / (1 - α))) := by
    have e : (Fintype.card ι : ℝ) * x = ∑ v, (x - L.A (W * shift (τ v) K) U / L.A W U) := by
      rw [sum_sub_distrib, zero, sub_zero, sum_const, card_univ, nsmul_eq_mul]
    rw [← abs_of_pos hN, ← abs_mul, abs_of_pos hN, e]
    refine (abs_sum_le_sum_abs _ _).trans ((sum_le_sum fun v _ => gap v).trans (le_of_eq ?_))
    rw [sum_const, card_univ, nsmul_eq_mul]
  have := le_of_mul_le_mul_left tot hN
  rwa [hx, abs_div, abs_of_pos hZ, div_le_iff₀ hZ] at this

end QOU.Transcendental.Confinement.HeatBath
