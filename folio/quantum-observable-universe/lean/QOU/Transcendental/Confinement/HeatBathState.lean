import MathlibExt.InfluenceComparison
import QOU.Transcendental.Confinement.HeatBathStep

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# States in equilibrium near an observable

A `State` is a normalised positive functional on the continuous functions of the links. It is in
equilibrium at the link `l` for the weight `W` if it does not change when an observable is replaced
by its average over `l` with weight `W` (`State.Balanced`).

The set of links may be infinite. The weight of a finite set `Λ` of plaquettes is
`W = ∏ p ∈ Λ, f (hol p U)`, with `f > 0` on a compact group and `r f a ≤ f b`. A plaquette has at
most `s + 1` links and a link lies in at most `m` plaquettes. Put `α = m s (1 - r) / (1 + r)`.
Let `F` depend only on a finite set `S₀` of links, and by at most `D` on each. If the state `ν` is
balanced for `W` at every link within `n` steps of `S₀`, then

  `|⟨F⟩_W - ν F| ≤ #S₀ D α ^ n / (1 - α)`   (`state_decay`).

The average over one link keeps `⟨F⟩_W`, and it keeps `ν F` where `ν` is balanced. So the two can
differ only through links that are `n` steps away, and each step costs a factor `α`
(`InfluenceComparison.gap_le`).

Archimedean step: T3 `state_decay`
-/

namespace QOU.Transcendental.Confinement.HeatBath

open Finset LocalWeightRatio InfluenceComparison
open QOU.Transcendental.Confinement.CompactGaugeHaarModel

variable {E P G : Type*} [DecidableEq E] [DecidableEq P] [Group G] [TopologicalSpace G]
  [IsTopologicalGroup G] [CompactSpace G]

/-- A normalised positive functional on the observables. -/
structure State (E G : Type*) [TopologicalSpace G] where
  /-- the functional -/
  φ : C(E → G, ℝ) →+ ℝ
  nonneg : ∀ f, 0 ≤ f → 0 ≤ φ f
  smul : ∀ (k : ℝ) (f), φ (algebraMap ℝ C(E → G, ℝ) k * f) = k * φ f
  one : φ 1 = 1

/-- The state does not change under the average over the link `l` with weight `W`: if `K'` is that
average of `K`, then `K'` and `K` have the same value. -/
def State.Balanced (ν : State E G) (M : LinkAverage E G) (W : C(E → G, ℝ)) (l : E) : Prop :=
  ∀ K K' : C(E → G, ℝ), (∀ U, K' U * M.m (slice l U W) = M.m (slice l U (W * K))) → ν.φ K' = ν.φ K

/-- **A state that is balanced near `F` is close to the finite-volume mean of `F`.** -/
theorem state_decay (M : LinkAverage E G) {edges : P → Finset E} {star : E → Finset P}
    (hstar : ∀ k p, k ∈ edges p → p ∈ star k) {m s : ℕ} (hm : ∀ k, (star k).card ≤ m)
    (hs : ∀ p, (edges p).card ≤ s + 1) {hol : P → (E → G) → G}
    (hhol : ∀ p U U', (∀ j ∈ edges p, U j = U' j) → hol p U = hol p U') {f : G → ℝ} {r : ℝ}
    (hf : ∀ a, 0 < f a) (hr0 : 0 < r) (hr1 : r ≤ 1) (hr : ∀ a b, r * f a ≤ f b)
    (hα : (1 - r) / (1 + r) * (m * s) < 1) {w : P → C(E → G, ℝ)}
    (hw : ∀ p U, w p U = f (hol p U)) {F : C(E → G, ℝ)} {S₀ : Finset E} {D : ℝ} (hD : 0 ≤ D)
    (hF0 : ∀ U U', (∀ j ∈ S₀, U j = U' j) → F U = F U')
    (hF : ∀ k U U', (∀ j, j ≠ k → U j = U' j) → |F U - F U'| ≤ D) (n : ℕ) (Λ : Finset P)
    (ν : State E G) (hν : ∀ l ∈ grow star edges S₀ n, ν.Balanced M (∏ p ∈ Λ, w p) l) :
    |M.I.mean ((∏ p ∈ Λ, w p) * F) / M.I.mean (∏ p ∈ Λ, w p) - ν.φ F| ≤
      S₀.card * D * (((1 - r) / (1 + r) * (m * s)) ^ n / (1 - (1 - r) / (1 + r) * (m * s))) := by
  set c := (1 - r) / (1 + r) with hcdef
  have hc : 0 ≤ c := div_nonneg (by linarith) (by linarith)
  set α := c * (m * s) with hαdef
  have hα0 : 0 ≤ α := by positivity
  set W : C(E → G, ℝ) := ∏ p ∈ Λ, w p with hWdef
  have prodv : ∀ (A : Finset P) U, (∏ p ∈ A, w p) U = ∏ p ∈ A, f (hol p U) := fun A U => by
    rw [ContinuousMap.coe_prod, Finset.prod_apply]; exact prod_congr rfl fun p _ => hw p U
  have hW : ∀ U, W U = ∏ p : Λ, f (hol p.1 U) := fun U => by
    rw [prodv, ← prod_coe_sort Λ fun p => f (hol p U)]
  have hWpos : ∀ U, 0 < W U := fun U => by rw [prodv]; exact prod_pos fun p _ => hf _
  let N : E → Λ → ℕ := fun k p => if k ∈ edges p.1 then 1 else 0
  have hN : Uses N fun p : Λ => hol p.1 := fun k p h U U' hU => hhol _ _ _ fun j hj => hU j fun e => by
    subst e; simp [N, hj] at h
  let B := bath M hN hf hr0 hr1 hr W hW
  let S : Finset E := S₀ ∪ Λ.biUnion edges
  let C : E → E → ℝ := fun k l => if k = l then 0 else common N k l * c
  have hC : ∀ k l, 0 ≤ C k l := fun k l => by
    change 0 ≤ ite _ _ _
    split_ifs
    · exact le_rfl
    · positivity
  have hcol : ∀ l ∈ S, ∑ k ∈ S, C k l ≤ α := by
    intro l _
    have e1 : ∑ k ∈ S, C k l = c * ((∑ k ∈ S.erase l, common N k l : ℕ) : ℝ) := by
      rw [Nat.cast_sum, mul_sum, ← sum_erase S (f := fun k => C k l) (a := l) (if_pos rfl)]
      refine sum_congr rfl fun k hk => ?_
      rw [show C k l = common N k l * c from if_neg (ne_of_mem_erase hk), mul_comm]
    have e2 : ∑ k ∈ S.erase l, common N k l ≤ m * s := by
      simp only [common]
      rw [sum_comm]
      calc ∑ p : Λ, ∑ k ∈ S.erase l, N k p * N l p
          ≤ ∑ p : Λ, if p.1 ∈ star l then s else 0 := by
            refine sum_le_sum fun p _ => ?_
            by_cases hl : l ∈ edges p.1
            · rw [if_pos (hstar l _ hl)]
              have : ∀ k ∈ S.erase l, N k p * N l p = if k ∈ edges p.1 then 1 else 0 := fun k _ => by
                simp [N, hl]
              rw [sum_congr rfl this, ← card_filter]
              have h1 : (S.erase l).filter (· ∈ edges p.1) ⊆ (edges p.1).erase l := fun k hk => by
                have := mem_filter.1 hk
                exact mem_erase.2 ⟨ne_of_mem_erase this.1, this.2⟩
              have h2 := card_le_card h1
              rw [card_erase_of_mem hl] at h2
              have := hs p.1; omega
            · have : ∀ k ∈ S.erase l, N k p * N l p = 0 := fun k _ => by simp [N, hl]
              rw [sum_eq_zero this]; exact Nat.zero_le _
        _ = ∑ p ∈ Λ, if p ∈ star l then s else 0 :=
            sum_coe_sort Λ fun p => if p ∈ star l then s else 0
        _ = (Λ.filter (· ∈ star l)).card * s := by rw [← sum_filter, sum_const, smul_eq_mul]
        _ ≤ m * s := Nat.mul_le_mul_right _ ((card_le_card fun p hp => (mem_filter.1 hp).2).trans
            (hm l))
    rw [e1, hαdef, ← Nat.cast_mul]
    exact mul_le_mul_of_nonneg_left (Nat.cast_le.2 e2) hc
  -- the level of a link
  let h := level star edges S₀ n
  have hlip : ∀ k l, C k l ≠ 0 → h k ≤ h l + 1 := by
    intro k l hkl
    have h1 : common N k l ≠ 0 := fun h0 => hkl (by
      change ite _ _ _ = _
      rw [h0, Nat.cast_zero, zero_mul, ite_self])
    obtain ⟨p, -, hp⟩ := exists_ne_zero_of_sum_ne_zero h1
    have hk : k ∈ edges p.1 := by by_contra hk; exact hp (by simp [N, hk])
    have hl : l ∈ edges p.1 := by by_contra hl; exact hp (by simp [N, hl])
    exact level_le_succ star edges hstar S₀ n hk hl
  -- the two means
  have hZ : 0 < M.I.mean W := M.I_pos W hWpos
  have closeν : ∀ (a b : C(E → G, ℝ)) (d : ℝ), (∀ U, |a U - b U| ≤ d) → |ν.φ a - ν.φ b| ≤ d := by
    intro a b d hab
    have up : ∀ a b : C(E → G, ℝ), (∀ U, a U - b U ≤ d) → ν.φ a - ν.φ b ≤ d := fun a b h => by
      have := ν.nonneg (algebraMap ℝ C(E → G, ℝ) d * 1 - (a - b)) fun U => by
        change 0 ≤ d * 1 - (a U - b U)
        linarith [h U]
      rw [map_sub, ν.smul, ν.one, map_sub] at this
      linarith
    have h1 := up a b fun U => (abs_le.1 (hab U)).2
    have h2 := up b a fun U => by linarith [(abs_le.1 (hab U)).1]
    exact abs_le.2 ⟨by linarith, h1⟩
  have monoI : ∀ A B : C(E → G, ℝ), (∀ U, A U ≤ B U) → M.I.mean A ≤ M.I.mean B := fun A B h => by
    have := M.I.nonneg (B - A) fun U => sub_nonneg.2 (h U)
    rw [map_sub] at this; linarith
  have close : ∀ X : C(E → G, ℝ), (∀ U, 0 < X U) → ∀ (a b : C(E → G, ℝ)) (d : ℝ),
      (∀ U, |a U - b U| ≤ d) → |M.I.mean (X * a) / M.I.mean X - M.I.mean (X * b) / M.I.mean X| ≤ d := by
    intro X hX a b d hab
    have hx := M.I_pos X hX
    rw [← sub_div, abs_div, abs_of_pos hx, div_le_iff₀ hx, ← map_sub]
    refine abs_le.2 ⟨?_, ?_⟩
    · rw [← neg_mul, ← M.I.smul]
      refine monoI _ _ fun U => ?_
      change -d * X U ≤ X U * a U - X U * b U
      nlinarith [mul_le_mul_of_nonneg_left (abs_le.1 (hab U)).1 (hX U).le]
    · rw [← M.I.smul]
      refine monoI _ _ fun U => ?_
      change X U * a U - X U * b U ≤ d * X U
      nlinarith [mul_le_mul_of_nonneg_left (abs_le.1 (hab U)).2 (hX U).le]
  let μ : C(E → G, ℝ) → ℝ := fun K => M.I.mean (W * K) / M.I.mean W
  have hWS : ∀ U U', (∀ j ∈ S, U j = U' j) → W U = W U' := fun U U' hU => by
    rw [prodv, prodv]
    exact prod_congr rfl fun p hp => by
      rw [hhol p U U' fun j hj => hU j (mem_union_right _ (mem_biUnion.2 ⟨p, hp, hj⟩))]
  let R : C(E → G, ℝ) → (E → ℝ) → Prop := fun K d =>
    (∀ k, 0 ≤ d k) ∧ (∀ k U U', (∀ j, j ≠ k → U j = U' j) → |K U - K U'| ≤ d k) ∧
      ∀ U U', (∀ j ∈ S, U j = U' j) → K U = K U'
  have main := gap_le (S := S) (C := C) hα hα0 hcol (b := fun l => if h l < n then 0 else 1)
    (ψ := fun k => 1 / (1 - α) * α ^ (n - h k)) (potential hC hα hα0 hcol h n hlip)
    (fun k => mul_nonneg (div_nonneg zero_le_one (by linarith)) (pow_nonneg hα0 _))
    (fun K => |μ K - ν.φ K|) R B.Q (fun K d h => h.1) ?_ ?_ ?_
    (f := F) (d := fun k => if k ∈ S₀ then D else 0) ?_
  · refine main.trans (le_of_eq ?_)
    have e : ∀ k ∈ S, 1 / (1 - α) * α ^ (n - h k) * (if k ∈ S₀ then D else 0) =
        if k ∈ S₀ then 1 / (1 - α) * α ^ n * D else 0 := fun k _ => by
      split_ifs with hk
      · rw [show h k = 0 from level_zero star edges n hk, Nat.sub_zero]
      · rw [mul_zero]
    rw [sum_congr rfl e, ← sum_filter, sum_const, nsmul_eq_mul,
      show S.filter (· ∈ S₀) = S₀ from by
        ext k; simp only [S, mem_filter, mem_union]; tauto]
    ring
  · -- one average
    intro K d l _ hK
    have e1 : μ (B.Q l K) = μ K := by
      have := B.proj l K 1 fun _ _ _ => rfl
      rw [mul_one, mul_one] at this
      change M.I.mean _ / _ = M.I.mean _ / _
      rw [this]
    have e2 : |ν.φ K - ν.φ (B.Q l K)| ≤ (if h l < n then 0 else 1) * d l := by
      split_ifs with hl
      · rw [hν l (mem_of_level_lt star edges hl) K (B.Q l K) fun U => by
          rw [B.Q_apply, div_mul_cancel₀ _ (M.m_pos _ fun g => hWpos _).ne'], sub_self, abs_zero,
          zero_mul]
      · rw [one_mul]
        exact closeν _ _ _ (B.dist l K _ (hK.2.1 l))
    change |μ K - ν.φ K| ≤ _ + |μ (B.Q l K) - ν.φ (B.Q l K)|
    rw [e1, add_comm]
    refine (abs_sub_le _ (ν.φ (B.Q l K)) _).trans (add_le_add le_rfl ?_)
    rw [abs_sub_comm]; exact e2
  · -- the dependence on each link after one average
    intro K d l _ hK
    refine ⟨fun k => add_nonneg (by split_ifs <;> [exact le_rfl; exact hK.1 k])
      (mul_nonneg (hC k l) (hK.1 l)), fun k U U' hU => ?_, fun U U' hU => ?_⟩
    · by_cases hk : k = l
      · subst hk
        rw [B.ind k K U U' hU, sub_self, abs_zero]
        exact add_nonneg (by rw [if_pos rfl]) (mul_nonneg (hC k k) (hK.1 k))
      · refine (B.infl K d hK.1 hK.2.1 k l hk U U' hU).trans (le_of_eq ?_)
        simp only [C, if_neg hk]; rfl
    · have e : ∀ X : C(E → G, ℝ), (∀ U U', (∀ j ∈ S, U j = U' j) → X U = X U') →
          slice l U X = slice l U' X := fun X hX => by
        ext g
        exact hX _ _ fun j hj => by rw [upd, upd, hU j hj]
      rw [B.Q_apply, B.Q_apply, e W hWS, e (W * K) fun U U' hU => by
        change W U * K U = W U' * K U'
        rw [hWS U U' hU, hK.2.2 U U' hU]]
  · -- the total variation bounds the gap
    intro K d hK
    have h1 := abs_sub_le_sum_finset (fun U => K U) d hK.2.2 hK.2.1
    set t := ∑ k ∈ S, d k
    have up : ∀ X : C(E → G, ℝ), (∀ U, 0 < X U) → ∀ U,
        |M.I.mean (X * K) / M.I.mean X - K U| ≤ t := fun X hX U => by
      have := close X hX K (algebraMap ℝ C(E → G, ℝ) (K U)) t fun U' => h1 U' U
      rwa [mul_comm X (algebraMap _ _ _), M.I.smul, mul_div_cancel_right₀ _ (M.I_pos X hX).ne'] at this
    have h2 : ∀ U, |μ K - K U| ≤ t := up W hWpos
    -- compare `ν K` with the constant `μ K`
    have h3 := closeν (algebraMap ℝ C(E → G, ℝ) (μ K) * 1) K t fun U => by
      change |μ K * 1 - K U| ≤ t
      rw [mul_one]; exact h2 U
    rwa [ν.smul, ν.one, mul_one] at h3
  · refine ⟨fun k => by beta_reduce; split_ifs <;> [exact hD; exact le_rfl], fun k U U' hU => ?_, fun U U' hU =>
      hF0 U U' fun j hj => hU j (mem_union_left _ hj)⟩
    beta_reduce
    split_ifs with hk
    · exact hF k U U' hU
    · rw [hF0 U U' fun j hj => hU j fun e => hk (e ▸ hj), sub_self, abs_zero]

end QOU.Transcendental.Confinement.HeatBath
