import QOU.Transcendental.Confinement.LayerDecay

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# One small factor for each layer

`S i` are disjoint finite sets of links, and no plaquette of `Λ` meets two of them. With the other
links fixed, the layers are therefore independent. If `K` is bounded by `D` and satisfies the
hypotheses of `layer_decay` for every layer `i ∈ I`, then its mean gains a factor
`2 α ^ n / (1 - α)` for each layer (`layers_bound`).

The average of `K` over one layer satisfies the same hypotheses for the other layers, so the layers
can be averaged one after the other. This is how the spin models of dimension `d - 1` control a
lattice gauge theory of dimension `d` (B. Durhuus and J. Fröhlich, Comm. Math. Phys. 75 (1980) 103).

Archimedean step: T3 `layers_bound`
-/

namespace QOU.Transcendental.Confinement.HeatBath

open Finset LocalWeightRatio
open QOU.Transcendental.Confinement.CompactGaugeHaarModel

variable {E P G : Type*} [DecidableEq E] [DecidableEq P] [Group G] [TopologicalSpace G]
  [IsTopologicalGroup G] [CompactSpace G]

set_option maxHeartbeats 800000 in
/-- **Independent layers multiply.** -/
theorem layers_bound (M : LinkAverage E G) (LA : ∀ S, LayerAverage M S)
    {edges : P → Finset E} {star : E → Finset P} (hstar : ∀ k p, k ∈ edges p → p ∈ star k) {m : ℕ}
    (hm : ∀ k, (star k).card ≤ m) {w : P → C(E → G, ℝ)} {c : ℝ} (B : Coupling M edges w c)
    (hα : c * m < 1) {Λ : Finset P} {κ : Type*} [DecidableEq κ] (S : κ → Finset E)
    (h2 : ∀ i, ∀ p ∈ Λ, (edges p ∩ S i).card ≤ 2) (h : E → ℕ) (n : ℕ)
    (hlip : ∀ i, ∀ p ∈ Λ, ∀ k ∈ edges p, ∀ l ∈ edges p, k ∈ S i → l ∈ S i → h k ≤ h l + 1)
    (hdis : ∀ i j, i ≠ j → Disjoint (S i) (S j))
    (hone : ∀ p ∈ Λ, ∀ i j, i ≠ j → Disjoint (edges p) (S i) ∨ Disjoint (edges p) (S j))
    {ι : Type*} [Fintype ι] [Nonempty ι] (τ : κ → ι → E → G)
    (hc : ∀ i v j g, τ i v j * g = g * τ i v j) (hτ : ∀ i v j, j ∉ S i → τ i v j = 1)
    (hw : ∀ i v, ∀ p ∈ Λ, ∀ l ∈ edges p, l ∈ S i → h l < n → ∀ U, w p (τ i v * U) = w p U)
    (l₀ : κ → E) (hl₀ : ∀ i, h (l₀ i) = 0) (I : Finset κ) {K : C(E → G, ℝ)} {D : ℝ}
    (hD : ∀ U, |K U| ≤ D)
    (hK : ∀ i ∈ I, ∀ U U', (∀ j, j ∉ S i ∨ j = l₀ i → U j = U' j) → K U = K U')
    (hsum : ∀ i ∈ I, ∀ U, ∑ v, K (τ i v * U) = 0) :
    |M.I.mean ((∏ p ∈ Λ, w p) * K)| ≤
      D * (2 * ((c * m) ^ n / (1 - c * m))) ^ I.card * M.I.mean (∏ p ∈ Λ, w p) := by
  set W : C(E → G, ℝ) := ∏ p ∈ Λ, w p with hWdef
  have prodv : ∀ U, W U = ∏ p ∈ Λ, w p U := fun U => by
    rw [hWdef, ContinuousMap.coe_prod, Finset.prod_apply]
  have hWpos : ∀ U, 0 < W U := fun U => by rw [prodv]; exact prod_pos fun p _ => B.pos p U
  induction I using Finset.induction_on generalizing K D with
  | empty =>
    rw [card_empty, pow_zero, mul_one, ← M.I.smul]
    have key : ∀ X : C(E → G, ℝ), (∀ U, |X U| ≤ D) →
        M.I.mean (W * X) ≤ M.I.mean (algebraMap ℝ C(E → G, ℝ) D * W) := fun X hX => by
      have := M.I.nonneg (algebraMap ℝ C(E → G, ℝ) D * W - W * X) fun U => by
        change 0 ≤ D * W U - W U * X U
        nlinarith [mul_le_mul_of_nonneg_left (abs_le.1 (hX U)).2 (hWpos U).le]
      rw [map_sub] at this; linarith
    have k1 := key K hD
    have k2 := key (-K) fun U => by
      change |-(K U)| ≤ D
      rw [abs_neg]; exact hD U
    rw [mul_neg, map_neg] at k2
    exact abs_le.2 ⟨by linarith, k1⟩
  | insert i I hi ih =>
    let L := LA (S i)
    have hAW : ∀ U, 0 < L.A W U := L.pos W hWpos
    let K' : C(E → G, ℝ) := ⟨fun U => L.A (W * K) U / L.A W U,
      (L.A (W * K)).continuous.div (L.A W).continuous fun U => (hAW U).ne'⟩
    have small : ∀ U, |K' U| ≤ D * (2 * ((c * m) ^ n / (1 - c * m))) := fun U => by
      change |L.A (W * K) U / L.A W U| ≤ _
      rw [abs_div, abs_of_pos (hAW U), div_le_iff₀ (hAW U)]
      refine (layer_decay M L hstar hm B hα (h2 i) h n (hlip i) (τ i) (hc i) (hτ i) (hw i) (hl₀ i) hD
        (hK i (mem_insert_self _ _)) (hsum i (mem_insert_self _ _)) U).trans (le_of_eq ?_)
      ring
    -- averaging over the layer keeps the mean
    have mean : M.I.mean (W * K') = M.I.mean (W * K) := by
      rw [← L.I_A (W * K'), ← L.I_A (W * K), mul_comm W K', L.pull K' W fun U U' hU => by
        change L.A (W * K) U / L.A W U = L.A (W * K) U' / L.A W U'
        rw [L.indep _ U U' hU, L.indep W U U' hU]]
      congr 1
      ext U
      change L.A (W * K) U / L.A W U * L.A W U = L.A (W * K) U
      exact div_mul_cancel₀ _ (hAW U).ne'
    -- two observables that agree on a fibre have the same average there
    have fibre : ∀ (X Y : C(E → G, ℝ)) U, (∀ V, (∀ j, j ∉ S i → V j = U j) → X V = Y V) →
        L.A X U = L.A Y U := by
      have le : ∀ (X Y : C(E → G, ℝ)) U, (∀ V, (∀ j, j ∉ S i → V j = U j) → X V = Y V) →
          L.A X U ≤ L.A Y U := fun X Y U hXY => by
        have e : L.A Y = L.A (Y - X) + L.A X := by rw [← L.add, sub_add_cancel]
        have := L.nonneg (Y - X) U fun V hV => by
          change 0 ≤ Y V - X V
          rw [hXY V hV, sub_self]
        rw [e]
        change _ ≤ L.A (Y - X) U + L.A X U
        linarith
      exact fun X Y U hXY => le_antisymm (le X Y U hXY) (le Y X U fun V hV => (hXY V hV).symm)
    -- a change on another layer only multiplies the weight of this layer by a constant
    have move : ∀ j ≠ i, ∀ a : E → G, (∀ k, k ∉ S j → a k = 1) → ∀ U,
        K' (a * U) = L.A (W * shift a K) U / L.A W U := by
      intro j hj a ha U
      have ha' : ∀ k ∈ S i, a k = 1 := fun k hk =>
        ha k fun hk' => disjoint_left.1 (hdis j i hj) hk' hk
      let κ₀ : ℝ := ∏ p ∈ Λ, if Disjoint (edges p) (S i) then w p (a * U) / w p U else 1
      have hκ₀ : 0 < κ₀ := prod_pos fun p _ => by
        split_ifs
        exacts [div_pos (B.pos _ _) (B.pos _ _), zero_lt_one]
      have hκ : ∀ V, (∀ k, k ∉ S i → V k = U k) → W (a * V) = κ₀ * W V := by
        intro V hV
        rw [prodv, prodv, ← prod_mul_distrib]
        refine prod_congr rfl fun p hp => ?_
        split_ifs with hd
        · have e1 : w p V = w p U := B.loc p _ _ fun k hk => hV k (disjoint_left.1 hd hk)
          have e2 : w p (a * V) = w p (a * U) := B.loc p _ _ fun k hk => by
            rw [Pi.mul_apply, Pi.mul_apply, hV k (disjoint_left.1 hd hk)]
          rw [e1, e2, div_mul_cancel₀ _ (B.pos _ _).ne']
        · have hd' := (hone p hp i j hj.symm).resolve_left hd
          rw [one_mul]
          exact B.loc p _ _ fun k hk => by
            rw [Pi.mul_apply, ha k (disjoint_left.1 hd' hk), one_mul]
      have sh : ∀ X : C(E → G, ℝ), L.A (W * X) (a * U) = κ₀ * L.A (W * shift a X) U := by
        intro X
        rw [L.shift a fun k hk g => by rw [ha' k hk, one_mul, mul_one]]
        have : L.A (algebraMap ℝ C(E → G, ℝ) κ₀ * (W * shift a X)) U =
            κ₀ * L.A (W * shift a X) U := by
          rw [L.pull _ _ fun _ _ _ => rfl]; rfl
        rw [← this]
        refine fibre _ _ U fun V hV => ?_
        change W (a * V) * X (a * V) = κ₀ * (W V * X (a * V))
        rw [hκ V hV, mul_assoc]
      have s1 := sh K
      have s2 := sh 1
      rw [map_one, mul_one] at s2
      change L.A (W * K) (a * U) / L.A W (a * U) = _
      rw [s1, s2, mul_div_mul_left _ _ hκ₀.ne']
    have hne : ∀ j ∈ I, j ≠ i := fun j hj e => hi (e ▸ hj)
    have := ih small (fun j hj U U' hU => ?_) fun j hj U => ?_
    · rw [mean] at this
      refine this.trans (le_of_eq ?_)
      rw [card_insert_of_notMem hi]; ring
    · let a : E → G := fun k => U' k * (U k)⁻¹
      have e : a * U = U' := funext fun k => by simp [a]
      have ha : ∀ k, k ∉ S j ∨ k = l₀ j → a k = 1 := fun k hk => by simp [a, hU k hk]
      rw [← e, move j (hne j hj) a (fun k hk => ha k (Or.inl hk)) U]
      have hs : shift a K = K := ContinuousMap.ext fun V =>
        (hK j (mem_insert_of_mem hj) V (a * V) fun k hk => by rw [Pi.mul_apply, ha k hk, one_mul]).symm
      rw [hs]; rfl
    · rw [sum_congr rfl fun v _ => move j (hne j hj) (τ j v) (hτ j v) U, ← sum_div]
      have h0 : L.A 0 = 0 := by have := L.add 0 0; rw [add_zero] at this; exact left_eq_add.1 this
      have e : ∑ v, W * shift (τ j v) K = 0 := by
        rw [← mul_sum]
        have : ∑ v, shift (τ j v) K = 0 := by
          ext V
          rw [ContinuousMap.coe_sum, Finset.sum_apply]
          exact hsum j (mem_insert_of_mem hj) V
        rw [this, mul_zero]
      have e' := map_sum ({ toFun := L.A, map_zero' := h0, map_add' := L.add } :
        C(E → G, ℝ) →+ C(E → G, ℝ)) (fun v => W * shift (τ j v) K) univ
      rw [e, map_zero] at e'
      have e2 := congrArg (fun F : C(E → G, ℝ) => F U) e'
      beta_reduce at e2
      rw [ContinuousMap.coe_sum, Finset.sum_apply] at e2
      change (∑ v, L.A (W * shift (τ j v) K) U) / _ = 0
      have e3 : ∑ v, L.A (W * shift (τ j v) K) U = 0 := e2.symm
      rw [e3, zero_div]

end QOU.Transcendental.Confinement.HeatBath
