import QOU.Core.CuspLinkCoord

/-!
# A straight line through the tiles of a developed cusp link

Let `L s = z₀ + s τ` be a line in the plane that meets no corner of a tile. When it enters a tile through a side, it leaves
it through another side (`exists_exit`), and enters the tile across that side. So a line that enters some tile gives a
sequence of tiles (`exists_lineWalk`), with increasing parameters `t i` at which it enters the tile `J i`. Between `t i` and
`t (i + 1)` the line is strictly inside this tile (`LineWalk.pos`), and no tile comes twice (`LineWalk.J_ne`).

-- Ref: [futer-gueritaud-angled] D. Futer, F. Guéritaud, From angled triangulations to hyperbolic
--   structures, Definition 2.2.
-/

set_option autoImplicit false

namespace QOU.Core.CuspLinkLine

open QOU.Core.IdealGluingCombinatorics QOU.Core.CuspWalk QOU.Core.QuaternionPoincare
open QOU.Core.CuspLinkTiles QOU.Core.CuspLinkCoord QOU.Core.CuspLinkPoint

/-- **Affine functions with sum one do not all stay positive**: along a line that does not stand still, a first weight comes
to zero. -/
theorem exists_exit {m : Fin 4} {A B : Fin 4 → ℝ} (hB : ∑ k, B k = 0) (hm : B m = 0) (h0 : ∃ k, B k ≠ 0) {s₀ : ℝ}
    (h : ∀ k, k ≠ m → 0 < A k + s₀ * B k ∨ A k + s₀ * B k = 0 ∧ 0 < B k) :
    ∃ k, k ≠ m ∧ ∃ s₁, s₀ < s₁ ∧ B k < 0 ∧ A k + s₁ * B k = 0 ∧ ∀ a, a ≠ m → 0 ≤ A a + s₁ * B a := by
  have hne : (Finset.univ.filter fun k => B k < 0).Nonempty := by
    by_contra hc
    rw [Finset.not_nonempty_iff_eq_empty, Finset.filter_eq_empty_iff] at hc
    obtain ⟨k, hk⟩ := h0
    exact hk ((Finset.sum_eq_zero_iff_of_nonneg fun a ha => not_lt.1 (hc ha)).1 hB k (Finset.mem_univ k))
  obtain ⟨k, hk, hmin⟩ := Finset.exists_min_image _ (fun k => -A k / B k) hne
  have hk0 : B k < 0 := (Finset.mem_filter.1 hk).2
  have hkm : k ≠ m := fun e => by rw [e, hm] at hk0; exact lt_irrefl _ hk0
  have hs : s₀ < -A k / B k := by
    rw [lt_div_iff_of_neg hk0]
    obtain h1 | h1 := h k hkm
    · linarith
    · exact absurd h1.2 (not_lt.2 hk0.le)
  refine ⟨k, hkm, -A k / B k, hs, hk0, by rw [div_mul_cancel₀ _ hk0.ne]; ring, fun a ha => ?_⟩
  obtain hB' | hB' := lt_or_ge (B a) 0
  · have h2 := hmin a (Finset.mem_filter.2 ⟨Finset.mem_univ a, hB'⟩)
    rw [le_div_iff_of_neg hB'] at h2
    linarith
  · have h1 : 0 ≤ A a + s₀ * B a := by obtain h1 | h1 := h a ha; exacts [h1.le, h1.1.ge]
    nlinarith

/-- Positive affine functions stay positive for a short time. -/
theorem exists_pos_of_affine {P : Fin 4 → Prop} {A : Fin 4 → ℝ} (h : ∀ a, P a → 0 < A a) (B : Fin 4 → ℝ) :
    ∃ δ > 0, ∀ r, |r| ≤ δ → ∀ a, P a → 0 < A a + r * B a := by
  have : ∀ a, ∃ δ > 0, P a → ∀ r, |r| ≤ δ → 0 < A a + r * B a := fun a => by
    by_cases ha : P a
    · have h0 := h a ha
      refine ⟨A a / (2 * (1 + |B a|)), by positivity, fun _ r hr => ?_⟩
      rw [le_div_iff₀ (by positivity)] at hr
      have h1 := neg_abs_le (r * B a)
      rw [abs_mul] at h1
      nlinarith [abs_nonneg r, abs_nonneg (B a)]
    · exact ⟨1, one_pos, fun h => absurd h ha⟩
  choose δ h1 h2 using this
  obtain ⟨b, -, hb⟩ := Finset.exists_min_image Finset.univ δ Finset.univ_nonempty
  exact ⟨δ b, h1 b, fun r hr a ha => h2 a ha r (hr.trans (hb a (Finset.mem_univ a)))⟩

variable {n : ℕ} {G : Gluing n} {pair : Fin n → Fin 4 → SL2C} {c₀ : Fin n × Fin 4}
  (W : Fin n × Fin 4 → ℂ × ℂ) (g₀ : SL2C) (z₀ τ : ℂ)

/-- The weights along the line. -/
noncomputable def lw (j : LinkIdx G pair c₀) (s : ℝ) : Fin 4 → ℝ := coord W g₀ j (z₀ + s * τ)

/-- The speed of the weights along the line. -/
noncomputable def slope (j : LinkIdx G pair c₀) (k : Fin 4) : ℝ := coord W g₀ j (z₀ + τ) k - coord W g₀ j z₀ k

/-- The line meets no corner of a tile: at most one of the three weights is zero. -/
def Generic (G : Gluing n) (pair : Fin n → Fin 4 → SL2C) (c₀ : Fin n × Fin 4) : Prop :=
  ∀ (j : LinkIdx G pair c₀) (s : ℝ) (k k' : Fin 4), k ≠ j.1.1.2 → k' ≠ j.1.1.2 → k ≠ k' →
    lw W g₀ z₀ τ j s k = 0 → lw W g₀ z₀ τ j s k' ≠ 0

/-- The line enters the tile `j` through the side `k` at the parameter `s`. -/
structure Entry (j : LinkIdx G pair c₀) (k : Fin 4) (s : ℝ) : Prop where
  ne : k ≠ j.1.1.2
  zero : lw W g₀ z₀ τ j s k = 0
  slope_pos : 0 < slope W g₀ z₀ τ j k
  pos : ∀ a, a ≠ j.1.1.2 → a ≠ k → 0 < lw W g₀ z₀ τ j s a

variable {W g₀ z₀ τ}

theorem lw_eq (j : LinkIdx G pair c₀) (s : ℝ) (k : Fin 4) :
    lw W g₀ z₀ τ j s k = coord W g₀ j z₀ k + s * slope W g₀ z₀ τ j k := coord_line _ _ _ _

theorem lw_sub (j : LinkIdx G pair c₀) (s s' : ℝ) (k : Fin 4) :
    lw W g₀ z₀ τ j s' k = lw W g₀ z₀ τ j s k + (s' - s) * slope W g₀ z₀ τ j k := by
  rw [lw_eq, lw_eq]; ring

section

variable (T : IsTiledLink G pair c₀ W g₀)
include T

/-- From a point of the tile that is not on its way out the line leaves the tile through a side. -/
theorem exists_leave (hτ : τ ≠ 0) (hg : Generic W g₀ z₀ τ G pair c₀) {j : LinkIdx G pair c₀} {s : ℝ}
    (h : ∀ k, k ≠ j.1.1.2 → 0 < lw W g₀ z₀ τ j s k ∨ lw W g₀ z₀ τ j s k = 0 ∧ 0 < slope W g₀ z₀ τ j k) :
    ∃ k, k ≠ j.1.1.2 ∧ ∃ s₁, s < s₁ ∧ slope W g₀ z₀ τ j k < 0 ∧ lw W g₀ z₀ τ j s₁ k = 0 ∧
      ∀ a, a ≠ j.1.1.2 → a ≠ k → 0 < lw W g₀ z₀ τ j s₁ a := by
  simp only [lw_eq] at h
  have h0 : ∃ k, slope W g₀ z₀ τ j k ≠ 0 := by
    by_contra hc
    push_neg at hc
    have := coord_injective (T.oriented j) (funext fun k => sub_eq_zero.1 (hc k))
    exact hτ (by simpa using this)
  have h1 : ∑ k, slope W g₀ z₀ τ j k = 0 := by
    simp only [slope]
    rw [Finset.sum_sub_distrib, sum_coord (T.oriented j), sum_coord (T.oriented j), sub_self]
  obtain ⟨k, hk, s₁, hs, hk0, hz, ha⟩ := exists_exit h1 (by simp only [slope, coord_apex, sub_self]) h0 h
  rw [← lw_eq] at hz
  refine ⟨k, hk, s₁, hs, hk0, hz, fun a ham hak => ?_⟩
  have h2 := ha a ham
  rw [← lw_eq] at h2
  exact h2.lt_of_ne (hg j s₁ k a hk ham hak.symm hz).symm

/-- **Behind the side the line enters the next tile.** -/
theorem Entry.cross {j : LinkIdx G pair c₀} {k : Fin 4} (hk : k ≠ j.1.1.2) {s : ℝ} (hs : slope W g₀ z₀ τ j k < 0)
    (h0 : lw W g₀ z₀ τ j s k = 0) (h : ∀ a, a ≠ j.1.1.2 → a ≠ k → 0 < lw W g₀ z₀ τ j s a) :
    Entry W g₀ z₀ τ (linkCross j k hk) (G.partner j.1.1.1 k).2 s := by
  have hinj := AngledGluing.perm_injective T.wf j.1.1.1 k
  have hsurj := Finite.injective_iff_surjective.1 hinj
  have hc : ∀ a, lw W g₀ z₀ τ (linkCross j k hk) s (G.perm j.1.1.1 k a) = lw W g₀ z₀ τ j s a := T.coord_cross hk h0
  have hk' : (G.partner j.1.1.1 k).2 = G.perm j.1.1.1 k k := (T.wf.2.2.1 _ _).symm
  have hpos : ∀ a, a ≠ (linkCross j k hk).1.1.2 → a ≠ (G.partner j.1.1.1 k).2 →
      0 < lw W g₀ z₀ τ (linkCross j k hk) s a := fun a ha ha' => by
    obtain ⟨b, rfl⟩ := hsurj a
    rw [hc]
    exact h b (fun e => ha (congrArg _ e)) fun e => ha' (by rw [e, hk'])
  have hz : lw W g₀ z₀ τ (linkCross j k hk) s (G.partner j.1.1.1 k).2 = 0 := by rw [hk', hc, h0]
  have hne : (G.partner j.1.1.1 k).2 ≠ (linkCross j k hk).1.1.2 := by
    rw [hk']; exact fun e => hk (hinj e)
  refine ⟨hne, hz, ?_, hpos⟩
  -- a little before `s` the line is strictly inside `j`, so not in the next tile
  by_contra hc0
  rw [not_lt] at hc0
  have small' : ∀ (j' : LinkIdx G pair c₀) (P : Fin 4 → Prop), (∀ a, P a → 0 < lw W g₀ z₀ τ j' s a) →
      ∃ δ > 0, ∀ r, 0 ≤ r → r ≤ δ → ∀ a, P a → 0 < lw W g₀ z₀ τ j' (s - r) a := fun j' P hP => by
    obtain ⟨δ, hδ, h1⟩ := exists_pos_of_affine hP (slope W g₀ z₀ τ j')
    refine ⟨δ, hδ, fun r hr hr' a ha => ?_⟩
    have h2 := h1 (-r) (by rwa [abs_neg, abs_of_nonneg hr]) a ha
    rw [lw_sub j' s (s - r) a]
    linarith
  obtain ⟨δ, hδ, h1⟩ := small' j (fun a => a ≠ j.1.1.2 ∧ a ≠ k) fun a ha => h a ha.1 ha.2
  obtain ⟨δ', hδ', h2⟩ := small' (linkCross j k hk) (fun a => a ≠ (linkCross j k hk).1.1.2 ∧ a ≠ (G.partner j.1.1.1 k).2)
    fun a ha => hpos a ha.1 ha.2
  have hr : 0 < min δ δ' := lt_min hδ hδ'
  have m1 : ∀ a, a ≠ j.1.1.2 → 0 < lw W g₀ z₀ τ j (s - min δ δ') a := fun a ha => by
    obtain rfl | hak := eq_or_ne a k
    · rw [lw_sub j s, h0]; nlinarith
    · exact h1 _ hr.le (min_le_left _ _) a ⟨ha, hak⟩
  have m2 : z₀ + ((s - min δ δ' : ℝ) : ℂ) * τ ∈ linkTile W g₀ (linkCross j k hk) := by
    rw [mem_linkTile_iff (T.oriented _)]
    intro a
    change 0 ≤ lw W g₀ z₀ τ (linkCross j k hk) (s - min δ δ') a
    obtain rfl | ha := eq_or_ne a (linkCross j k hk).1.1.2
    · exact (coord_apex _ _ _ _).ge
    obtain rfl | hak := eq_or_ne a (G.partner j.1.1.1 k).2
    · rw [lw_sub _ s, hz]; nlinarith
    · exact (h2 _ hr.le (min_le_right _ _) a ⟨ha, hak⟩).le
  have m3 := linkPoint_notMem_cross W g₀ T.wf T.vtx (T.oriented j) (x := lw W g₀ z₀ τ j (s - min δ δ'))
    ⟨fun a => ?_, coord_apex _ _ _ _, sum_coord (T.oriented j) _⟩ k hk (m1 k hk)
  · rw [lw, linkPoint_coord (T.oriented j)] at m3
    exact m3 m2
  · obtain rfl | ha := eq_or_ne a j.1.1.2
    · exact (coord_apex _ _ _ _).ge
    · exact (m1 a ha).le

end

variable (W g₀ z₀ τ) in
/-- **The tiles that a line crosses.** The line enters the tile `J i` through the side `kin i` at the parameter `t i`, and leaves it
through the side `kout i` at the parameter `t (i + 1)`. -/
structure LineWalk (G : Gluing n) (pair : Fin n → Fin 4 → SL2C) (c₀ : Fin n × Fin 4) where
  J : ℕ → LinkIdx G pair c₀
  kin : ℕ → Fin 4
  kout : ℕ → Fin 4
  t : ℕ → ℝ
  lt : ∀ i, t i < t (i + 1)
  entry : ∀ i, Entry W g₀ z₀ τ (J i) (kin i) (t i)
  kout_ne : ∀ i, kout i ≠ (J i).1.1.2
  out_slope : ∀ i, slope W g₀ z₀ τ (J i) (kout i) < 0
  out_zero : ∀ i, lw W g₀ z₀ τ (J i) (t (i + 1)) (kout i) = 0
  out_pos : ∀ i a, a ≠ (J i).1.1.2 → a ≠ kout i → 0 < lw W g₀ z₀ τ (J i) (t (i + 1)) a
  hJ : ∀ i, J (i + 1) = linkCross (J i) (kout i) (kout_ne i)
  hkin : ∀ i, kin (i + 1) = (G.partner (J i).1.1.1 (kout i)).2

/-- **A line that enters a tile crosses a sequence of tiles.** -/
theorem exists_lineWalk (T : IsTiledLink G pair c₀ W g₀) (hτ : τ ≠ 0) (hg : Generic W g₀ z₀ τ G pair c₀)
    {j : LinkIdx G pair c₀} {k : Fin 4} {s : ℝ} (h : Entry W g₀ z₀ τ j k s) :
    ∃ L : LineWalk W g₀ z₀ τ G pair c₀, L.J 0 = j ∧ L.t 0 = s := by
  let E := {p : LinkIdx G pair c₀ × Fin 4 × ℝ // Entry W g₀ z₀ τ p.1 p.2.1 p.2.2}
  have hE : ∀ p : E, ∃ k, ∃ hk : k ≠ p.1.1.1.1.2, ∃ s₁, p.1.2.2 < s₁ ∧ slope W g₀ z₀ τ p.1.1 k < 0 ∧
      lw W g₀ z₀ τ p.1.1 s₁ k = 0 ∧ ∀ a, a ≠ p.1.1.1.1.2 → a ≠ k → 0 < lw W g₀ z₀ τ p.1.1 s₁ a := fun p => by
    obtain ⟨k, hk, h1⟩ := exists_leave T hτ hg (j := p.1.1) (s := p.1.2.2) fun a ha => by
      obtain rfl | hak := eq_or_ne a p.1.2.1
      · exact .inr ⟨p.2.zero, p.2.slope_pos⟩
      · exact .inl (p.2.pos a ha hak)
    exact ⟨k, hk, h1⟩
  choose out hout s₁ hs₁ h1 h2 h3 using hE
  let next : E → E := fun p => ⟨(linkCross p.1.1 (out p) (hout p), (G.partner p.1.1.1.1.1 (out p)).2, s₁ p),
    Entry.cross T (hout p) (h1 p) (h2 p) (h3 p)⟩
  let q : ℕ → E := fun i => next^[i] ⟨(j, k, s), h⟩
  have hq : ∀ i, q (i + 1) = next (q i) := fun i => Function.iterate_succ_apply' _ _ _
  have ht : ∀ i, (q (i + 1)).1.2.2 = s₁ (q i) := fun i => by rw [hq]
  exact ⟨{
    J := fun i => (q i).1.1
    kin := fun i => (q i).1.2.1
    kout := fun i => out (q i)
    t := fun i => (q i).1.2.2
    lt := fun i => by rw [ht]; exact hs₁ _
    entry := fun i => (q i).2
    kout_ne := fun i => hout _
    out_slope := fun i => h1 _
    out_zero := fun i => by rw [ht]; exact h2 _
    out_pos := fun i a => by rw [ht]; exact h3 _ a
    hJ := fun i => by rw [hq]
    hkin := fun i => by rw [hq] }, rfl, rfl⟩

namespace LineWalk

variable (L : LineWalk W g₀ z₀ τ G pair c₀)

theorem strictMono : StrictMono L.t := strictMono_nat_of_lt_succ L.lt

/-- The three weights of the line in the tile are at least zero between entering and leaving. -/
theorem nonneg (i : ℕ) {s : ℝ} (h1 : L.t i ≤ s) (h2 : s ≤ L.t (i + 1)) (a : Fin 4) : 0 ≤ lw W g₀ z₀ τ (L.J i) s a := by
  obtain rfl | ha := eq_or_ne a (L.J i).1.1.2
  · exact (coord_apex _ _ _ _).ge
  have e1 : 0 ≤ lw W g₀ z₀ τ (L.J i) (L.t i) a := by
    obtain rfl | h := eq_or_ne a (L.kin i)
    exacts [(L.entry i).zero.ge, ((L.entry i).pos a ha h).le]
  have e2 : 0 ≤ lw W g₀ z₀ τ (L.J i) (L.t (i + 1)) a := by
    obtain rfl | h := eq_or_ne a (L.kout i)
    exacts [(L.out_zero i).ge, (L.out_pos i a ha h).le]
  rw [lw_sub _ s] at e1 e2
  obtain h | h := le_total 0 (slope W g₀ z₀ τ (L.J i) a) <;> nlinarith

/-- **Between entering and leaving, the line is strictly inside the tile.** -/
theorem pos (i : ℕ) {s : ℝ} (h1 : L.t i < s) (h2 : s < L.t (i + 1)) (a : Fin 4) (ha : a ≠ (L.J i).1.1.2) :
    0 < lw W g₀ z₀ τ (L.J i) s a := by
  have e1 : 0 ≤ lw W g₀ z₀ τ (L.J i) (L.t i) a := L.nonneg i le_rfl (L.lt i).le a
  have e2 : 0 ≤ lw W g₀ z₀ τ (L.J i) (L.t (i + 1)) a := L.nonneg i (L.lt i).le le_rfl a
  have e3 : 0 < lw W g₀ z₀ τ (L.J i) (L.t i) a ∨ 0 < lw W g₀ z₀ τ (L.J i) (L.t (i + 1)) a := by
    obtain rfl | h := eq_or_ne a (L.kin i)
    · refine .inr (L.out_pos i _ ha fun e => ?_)
      have := (L.entry i).slope_pos
      rw [e] at this
      exact lt_asymm this (L.out_slope i)
    · exact .inl ((L.entry i).pos a ha h)
  have l1 := lw_sub (W := W) (g₀ := g₀) (z₀ := z₀) (τ := τ) (L.J i) s (L.t i) a
  have l2 := lw_sub (W := W) (g₀ := g₀) (z₀ := z₀) (τ := τ) (L.J i) s (L.t (i + 1)) a
  obtain h | h := lt_trichotomy 0 (slope W g₀ z₀ τ (L.J i) a)
  · nlinarith
  · obtain h | h := h
    · rw [← h] at l1 l2
      obtain e3 | e3 := e3 <;> linarith
    · nlinarith

theorem mem (T : IsTiledLink G pair c₀ W g₀) (i : ℕ) {s : ℝ} (h1 : L.t i ≤ s) (h2 : s ≤ L.t (i + 1)) :
    z₀ + s * τ ∈ linkTile W g₀ (L.J i) := (mem_linkTile_iff (T.oriented _)).2 (L.nonneg i h1 h2)

/-- The parameters at which the line is in a tile of the walk. -/
theorem le_of_mem (T : IsTiledLink G pair c₀ W g₀) (i : ℕ) {s : ℝ} (h : z₀ + s * τ ∈ linkTile W g₀ (L.J i)) :
    L.t i ≤ s ∧ s ≤ L.t (i + 1) := by
  have h1 := (mem_linkTile_iff (T.oriented _)).1 h
  have a1 := h1 (L.kin i)
  have a2 := h1 (L.kout i)
  change 0 ≤ lw W g₀ z₀ τ (L.J i) s _ at a1 a2
  rw [lw_sub _ (L.t i), (L.entry i).zero, zero_add] at a1
  rw [lw_sub _ (L.t (i + 1)), L.out_zero, zero_add] at a2
  have b1 := (L.entry i).slope_pos
  have b2 := L.out_slope i
  constructor <;> nlinarith

/-- **No tile comes twice.** -/
theorem J_injective (T : IsTiledLink G pair c₀ W g₀) : Function.Injective L.J := by
  have key : ∀ i k, i < k → L.J i ≠ L.J k := fun i k hik e => by
    have h1 := L.mem T k (L.lt k).le le_rfl
    rw [← e] at h1
    have h2 := (L.le_of_mem T i h1).2
    have h3 := L.strictMono.monotone (Nat.succ_le_of_lt hik)
    exact absurd (L.lt k) (not_lt.2 (h2.trans h3))
  intro i k e
  obtain h | h | h := lt_trichotomy i k
  exacts [absurd e (key i k h), h, absurd e.symm (key k i h)]

end LineWalk

end QOU.Core.CuspLinkLine
