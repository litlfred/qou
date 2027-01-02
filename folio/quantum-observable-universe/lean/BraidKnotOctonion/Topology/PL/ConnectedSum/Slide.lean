/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.ConnectedSum.Corner

set_option autoImplicit false

/-!
# Sliding a small knotted arc past a vertex

A small arc on the edge `(a, b)` of a host link can be moved to the next edge `(b, c)`. So it can
be put on any edge of the component that carries it.

* `PolygonalLink.exists_unvertex` : a vertex `b` is removed when the triangle `m, m', b` of its two
  neighbours meets the rest of the link only in `m` and `m'`.
* `PolygonalLink.exists_shortcut` : after subdivision of the two edges at `b`, this is always
  possible.
* `Carries.next` : **the arc slides past the vertex.**

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set AffineMap Metric PolygonalLink

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

namespace PolygonalLink

variable {K N : PolygonalLink ℝ E} {a b c m m' : E}

/-- The edges of `K` without the two at the vertex `b`. -/
abbrev Rest (K : PolygonalLink ℝ E) (m b m' : E) : Type _ :=
  {e : E × E // e ∈ K.dedges ∧ e ≠ (m, b) ∧ e ≠ (b, m')}

instance : Finite (Rest K m b m') :=
  (K.dedges_finite.subset fun _ h => h.1 :
    {e : E × E | e ∈ K.dedges ∧ e ≠ (m, b) ∧ e ≠ (b, m')}.Finite).to_subtype

/-- **Removing a vertex.** -/
theorem exists_unvertex (h1 : (m, b) ∈ K.dedges) (h2 : (b, m') ∈ K.dedges) (hm : m ≠ m')
    (H : ∀ e : Rest K m b m', ∀ x ∈ convexHull ℝ {m, m', b}, x ∈ segment ℝ e.1.1 e.1.2 →
      (x = m ∧ x = e.1.2) ∨ (x = m' ∧ x = e.1.1)) :
    ∃ N : PolygonalLink ℝ E, IsDelta N K m m' b := by
  have hmb := dedges_ne h1
  have hbm := dedges_ne h2
  have sub : segment ℝ m m' ⊆ convexHull ℝ {m, m', b} :=
    segment_subset_convexHull (by simp) (by simp)
  let s : Option (Rest K m b m') → E := fun o => o.elim m fun e => e.1.1
  let t : Option (Rest K m b m') → E := fun o => o.elim m' fun e => e.1.2
  have S : EdgeSystem ℝ s t := by
    refine EdgeSystem.of_closed ?_ ?_ ?_ ?_
    · rintro (_ | e)
      · exact hm
      · exact dedges_ne (a := e.1.1) (b := e.1.2) e.2.1
    · rintro (_ | e) (_ | f) hij x hx hx'
      · exact absurd rfl hij
      · rcases H f x (sub hx) hx' with g | g
        · exact Or.inr g
        · exact Or.inl g
      · rcases H e x (sub hx') hx with g | g
        · exact Or.inl ⟨g.2, g.1⟩
        · exact Or.inr ⟨g.2, g.1⟩
      · exact dedges_meet e.2.1 f.2.1 (fun g => hij (congrArg some (Subtype.ext g))) hx hx'
    · rintro (_ | e)
      · obtain ⟨⟨f, hf⟩, e⟩ := K.edgeSystem.ends ⟨_, h2⟩
        change f.1 = m' at e
        exact ⟨some ⟨f, hf, fun g => hm (by rw [← e, g]), fun g => hbm (by rw [← e, g])⟩, e⟩
      · obtain ⟨⟨f, hf⟩, g⟩ := K.edgeSystem.ends ⟨_, e.2.1⟩
        change f.1 = e.1.2 at g
        by_cases f1 : f = (m, b)
        · exact ⟨none, by rw [f1] at g; exact g⟩
        · refine ⟨some ⟨f, hf, f1, fun f2 => e.2.2.1 ?_⟩, g⟩
          rw [f2] at g
          have he : (e.1.1, b) ∈ K.dedges := by
            have := e.2.1; rw [← Prod.mk.eta (p := e.1), ← g] at this; exact this
          exact Prod.ext (dedges_snd_unique he h1) g.symm
    · rintro (_ | e)
      · obtain ⟨⟨f, hf⟩, e⟩ := K.edgeSystem.starts ⟨_, h1⟩
        change f.2 = m at e
        exact ⟨some ⟨f, hf, fun g => hmb (by rw [← e, g]), fun g => hm (by rw [← e, g])⟩, e⟩
      · obtain ⟨⟨f, hf⟩, g⟩ := K.edgeSystem.starts ⟨_, e.2.1⟩
        change f.2 = e.1.1 at g
        by_cases f1 : f = (b, m')
        · exact ⟨none, by rw [f1] at g; exact g⟩
        · refine ⟨some ⟨f, hf, fun f2 => e.2.2.2 ?_, f1⟩, g⟩
          rw [f2] at g
          have he : (b, e.1.2) ∈ K.dedges := by
            have := e.2.1; rw [← Prod.mk.eta (p := e.1), ← g] at this; exact this
          exact Prod.ext g.symm (dedges_fst_unique he h2)
  obtain ⟨N, hN⟩ := S.exists_link
  have mem : ∀ e, e ∈ N.dedges ↔ e = (m, m') ∨ (e ∈ K.dedges ∧ e ≠ (m, b) ∧ e ≠ (b, m')) := by
    intro e
    rw [hN]
    constructor
    · rintro ⟨_ | f, rfl⟩
      · exact Or.inl rfl
      · exact Or.inr f.2
    · rintro (rfl | h)
      · exact ⟨none, rfl⟩
      · exact ⟨some ⟨e, h⟩, rfl⟩
  refine ⟨N, (mem _).2 (Or.inl rfl), fun e he x hx => ?_, ?_⟩
  · rcases (mem e).1 he with rfl | he
    · exact hx.2
    · rcases H ⟨e, he⟩ x hx.1 hx.2 with g | g
      · rw [g.1]; exact left_mem_segment ℝ _ _
      · rw [g.1]; exact right_mem_segment ℝ _ _
  · ext e
    simp only [mem_union, mem_diff, mem_singleton_iff, mem_insert_iff, mem]
    constructor
    · intro he
      by_cases e1 : e = (m, b)
      · exact Or.inr (Or.inl e1)
      · by_cases e2 : e = (b, m')
        · exact Or.inr (Or.inr e2)
        · refine Or.inl ⟨Or.inr ⟨he, e1, e2⟩, fun e3 => ?_⟩
          subst e3
          exact hbm (dedges_fst_unique h1 he)
    · rintro (⟨h | h, h'⟩ | rfl | rfl)
      · exact absurd h h'
      · exact h.1
      · exact h1
      · exact h2

/-- **Inserting a point on an edge is a Δ-replacement** with a flat triangle. -/
theorem exists_isDelta_insert (h : (a, b) ∈ N.dedges) (hm : m ∈ openSegment ℝ a b) :
    ∃ N' : PolygonalLink ℝ E, IsDelta N N' a b m := by
  obtain ⟨N', -, e⟩ := N.exists_insert h hm
  refine ⟨N', h, fun f _ x hx => ?_, e⟩
  refine convexHull_min ?_ (convex_segment a b) hx.1
  rintro y (rfl | rfl | rfl)
  exacts [left_mem_segment ℝ _ _, right_mem_segment ℝ _ _, openSegment_subset_segment ℝ _ _ hm]

/-- Two consecutive edges do not leave their common vertex in the same direction. -/
lemma not_same_ray (h1 : (a, b) ∈ N.dedges) (h2 : (b, c) ∈ N.dedges) {κ : ℝ} (hκ : 0 < κ) :
    c - b ≠ κ • (a - b) := by
  intro h
  have hab := dedges_ne h1
  have hne : ((a, b) : E × E) ≠ (b, c) := fun e => hab (congrArg Prod.fst e)
  have hv : a - b ≠ 0 := sub_ne_zero.2 hab
  obtain ⟨μ, h0, h1', h2'⟩ : ∃ μ : ℝ, 0 < μ ∧ μ < 1 ∧ μ ≤ κ :=
    ⟨min (1 / 2) κ, lt_min (by norm_num) hκ, (min_le_left _ _).trans_lt (by norm_num),
      min_le_right _ _⟩
  have hx : b + μ • (a - b) ∈ segment ℝ a b := ⟨μ, 1 - μ, h0.le, by linarith, by ring, by module⟩
  have hx' : b + μ • (a - b) ∈ segment ℝ b c := by
    refine ⟨1 - μ / κ, μ / κ, by rw [sub_nonneg]; exact (div_le_one hκ).2 h2',
      (div_pos h0 hκ).le, by ring, ?_⟩
    have : c = b + κ • (a - b) := by rw [← h]; abel
    rw [this, smul_add, smul_smul, div_mul_cancel₀ _ hκ.ne']; module
  rcases dedges_meet h1 h2 hne hx hx' with g | g
  · have : μ • (a - b) = 0 := by simpa using g.1
    exact (smul_ne_zero h0.ne' hv) this
  · have : (1 - μ) • (a - b) = 0 := by
      have g1 : b + μ • (a - b) - a = 0 := sub_eq_zero.2 g.1
      rw [← neg_eq_zero, ← g1]; module
    exact (smul_ne_zero (by linarith) hv) this

/-- A point of the small triangle on the far part `[a, m]` of the first edge is `m`. -/
lemma eq_of_mem_small {τ : ℝ} (hτ : 0 < τ) (hray : ∀ κ : ℝ, 0 < κ → c - b ≠ κ • (a - b))
    (hab : a ≠ b) {x : E}
    (hx : x ∈ convexHull ℝ {lineMap b a τ, lineMap b c τ, b})
    (hx' : x ∈ segment ℝ a (lineMap b a τ)) (hτ1 : τ ≤ 1) : x = lineMap b a τ := by
  have hs : ({lineMap b a τ, lineMap b c τ, b} : Set E) = {b, lineMap b a τ, lineMap b c τ} := by
    ext y; simp only [mem_insert_iff, mem_singleton_iff]; tauto
  rw [hs, mem_triangle] at hx
  obtain ⟨r, s, hr, hs0, hrs, e⟩ := hx
  obtain ⟨u, v, hu, hv, huv, e'⟩ := hx'
  obtain rfl : u = 1 - v := by linarith
  simp only [lineMap_apply_module'] at e e' ⊢
  -- `x = b + l (a - b)` with `l ≥ τ`
  set l := 1 - v + v * τ with hl
  have hlτ : τ ≤ l := by nlinarith
  have key : (s * τ) • (c - b) = (l - r * τ) • (a - b) := by
    have h0 : (1 - v) • a + v • (τ • (a - b) + b) =
        b + r • (τ • (a - b) + b - b) + s • (τ • (c - b) + b - b) := e'.trans e
    have h1 := sub_eq_zero.2 h0
    rw [← sub_eq_zero, ← neg_eq_zero, ← h1, hl]; module
  have hle : s * τ ≤ l - r * τ := by nlinarith
  rcases hs0.eq_or_lt with h0 | h0
  · subst h0
    rw [zero_mul, zero_smul] at key
    rcases eq_zero_or_eq_zero_of_smul_eq_zero key.symm with g | g
    · have : r = 1 := by
        have : r * τ = l := by linarith
        have : (1 - r) * τ ≤ 0 := by nlinarith
        nlinarith
      rw [e, this]; module
    · exact absurd g (sub_ne_zero.2 hab)
  · have hp : 0 < s * τ := mul_pos h0 hτ
    refine absurd ?_ (hray ((s * τ)⁻¹ * (l - r * τ)) (mul_pos (inv_pos.2 hp) (hp.trans_le hle)))
    rw [mul_smul, ← key, smul_smul, inv_mul_cancel₀ hp.ne', one_smul]

/-- **A shortcut at the vertex `b`**: points `m`, `m'` on the two edges at `b`, the link `K` with these
points inserted, and a link with the edge `(m, m')` from which `K` arises by a Δ-replacement. -/
theorem exists_shortcut (h1 : (a, b) ∈ N.dedges) (h2 : (b, c) ∈ N.dedges) :
    ∃ (m m' : E) (N₁ K N' : PolygonalLink ℝ E), IsDelta N N₁ a b m ∧ IsDelta N₁ K b c m' ∧
      IsDelta N' K m m' b := by
  have hab := dedges_ne h1
  have hbc := dedges_ne h2
  have e12 : ((a, b) : E × E) ≠ (b, c) := fun e => hab (congrArg Prod.fst e)
  -- a ball at `b` that the other edges do not enter
  let Z : Set E := ⋃ e : Rest N a b c, segment ℝ e.1.1 e.1.2
  have hZ : IsClosed Z := isClosed_iUnion_of_finite fun _ => isClosed_segment _ _
  have hbZ : b ∉ Z := by
    simp only [Z, mem_iUnion, not_exists]
    intro e he
    rcases dedges_meet h1 e.2.1 (fun g => e.2.2.1 g.symm) (right_mem_segment ℝ a b) he with g | g
    · have he' : (b, e.1.2) ∈ N.dedges := by
        have := e.2.1; rw [← Prod.mk.eta (p := e.1), ← g.2] at this; exact this
      exact e.2.2.2 (Prod.ext g.2.symm (dedges_fst_unique he' h2))
    · exact hab g.1.symm
  obtain ⟨δ, hδ, hd⟩ := exists_ball_point hZ hbZ
  obtain ⟨τ, hτ, hτ1, ha, hc⟩ : ∃ τ : ℝ, 0 < τ ∧ τ < 1 ∧ lineMap b a τ ∈ ball b δ ∧
      lineMap b c τ ∈ ball b δ := by
    have hC : (0 : ℝ) < ‖a - b‖ + ‖c - b‖ + 1 := by positivity
    refine ⟨min (1 / 2) (δ / (‖a - b‖ + ‖c - b‖ + 1)), lt_min (by norm_num) (div_pos hδ hC),
      (min_le_left _ _).trans_lt (by norm_num), ?_, ?_⟩ <;>
    · set τ := min (1 / 2) (δ / (‖a - b‖ + ‖c - b‖ + 1)) with hτ
      have t0 : 0 < τ := lt_min (by norm_num) (div_pos hδ hC)
      have t1 : τ * (‖a - b‖ + ‖c - b‖ + 1) ≤ δ := (le_div_iff₀ hC).1 (min_le_right _ _)
      rw [mem_ball, dist_eq_norm, lineMap_apply_module', add_sub_cancel_right, norm_smul,
        Real.norm_eq_abs, abs_of_pos t0]
      nlinarith [norm_nonneg (a - b), norm_nonneg (c - b)]
  set m := lineMap b a τ with hm
  set m' := lineMap b c τ with hm'
  have hmo : m ∈ openSegment ℝ a b := by
    rw [openSegment_symm]; exact mem_openSegment_iff_lineMap.2 ⟨τ, ⟨hτ, hτ1⟩, rfl⟩
  have hmo' : m' ∈ openSegment ℝ b c :=
    mem_openSegment_iff_lineMap.2 ⟨τ, ⟨hτ, hτ1⟩, rfl⟩
  have ray := fun (κ : ℝ) (hκ : 0 < κ) => not_same_ray h1 h2 hκ
  have ray' : ∀ κ : ℝ, 0 < κ → a - b ≠ κ • (c - b) := fun κ hκ g =>
    ray κ⁻¹ (inv_pos.2 hκ) (by rw [g, smul_smul, inv_mul_cancel₀ hκ.ne', one_smul])
  obtain ⟨N₁, hN₁⟩ : ∃ N₁, IsDelta N N₁ a b m := exists_isDelta_insert h1 hmo
  have e1 : ∀ e, e ∈ N₁.dedges ↔ (e ∈ N.dedges ∧ e ≠ (a, b)) ∨ e = (a, m) ∨ e = (m, b) := fun e => by
    rw [hN₁.eq]; rfl
  have h2' : (b, c) ∈ N₁.dedges := (e1 _).2 (Or.inl ⟨h2, e12.symm⟩)
  obtain ⟨K, hK⟩ : ∃ K, IsDelta N₁ K b c m' := exists_isDelta_insert h2' hmo'
  have hmb : (m, b) ≠ (b, c) := fun e => dedges_ne hN₁.cb (congrArg Prod.fst e)
  have k1 : (m, b) ∈ K.dedges := by rw [hK.eq]; exact Or.inl ⟨hN₁.cb, hmb⟩
  have mm : m ≠ m' := by
    intro e
    refine ray 1 one_pos ?_
    rw [hm, hm', lineMap_apply_module', lineMap_apply_module', add_left_inj] at e
    rw [one_smul]
    exact (smul_right_injective E hτ.ne' e).symm
  obtain ⟨N', hN'⟩ := exists_unvertex k1 hK.ac mm (by
    rintro ⟨e, he, he1, he2⟩ x hx hx'
    have hball : x ∈ ball b δ := (convexHull_min (by
      rintro y (rfl | rfl | rfl)
      exacts [ha, hc, mem_ball_self hδ]) (convex_ball b δ)) hx
    rw [hK.eq] at he
    rcases he with ⟨he, hebc⟩ | rfl | rfl
    · rcases (e1 e).1 he with ⟨he, heab⟩ | rfl | rfl
      · exact absurd (mem_iUnion.2 ⟨⟨e, he, heab, hebc⟩, hx'⟩) (Set.disjoint_left.1 hd hball)
      · have := eq_of_mem_small hτ ray hab hx hx' hτ1.le
        exact Or.inl ⟨this, this⟩
      · exact absurd rfl he1
    · exact absurd rfl he2
    · have hx2 : x ∈ convexHull ℝ {lineMap b c τ, lineMap b a τ, b} := by
        rwa [Set.insert_comm] at hx
      have := eq_of_mem_small hτ ray' hbc.symm hx2 (by rw [segment_symm]; exact hx') hτ1.le
      exact Or.inr ⟨this, this⟩)
  exact ⟨m, m', N₁, K, N', hN₁, hK, hN'⟩

end PolygonalLink

/-- **The arc slides past a vertex** to the next edge of its component. -/
theorem Carries.next [FiniteDimensional ℝ E] {M N : PolygonalLink ℝ E} {M₁ : ArcClass E}
    {a b c z z' : E}
    (h : Carries M M₁ N.dedges a b z) (h1 : (a, b) ∈ N.dedges) (h2 : (b, c) ∈ N.dedges)
    (hz : z ∈ openSegment ℝ a b) (hz' : z' ∈ openSegment ℝ b c) :
    Carries M M₁ N.dedges b c z' := by
  obtain ⟨m, m', N₁, K, N', d1, d2, d3⟩ := exists_shortcut h1 h2
  have mid : ∀ x y : E, lineMap x y (1 / 2 : ℝ) ∈ openSegment ℝ x y := fun x y =>
    lineMap_mem_open (by norm_num) (by norm_num)
  have ne : (m, b) ≠ (b, c) := fun e => dedges_ne d1.cb (congrArg Prod.fst e)
  have h3 := (carries_corner_iff' d1 hz (mid m b)).1 h
  have h4 := (carries_delta_iff d2 d1.cb ne (mid m b)).1 h3
  have h5 := (carries_corner_iff d3 (mid m m') (mid m b)).2 h4
  have h6 := (carries_corner_iff' d3 (mid m m') (mid b m')).1 h5
  have h7 := (carries_corner_iff d2 hz' (mid b m')).2 h6
  exact (carries_delta_iff d1 h2 (fun e => dedges_ne h1 (congrArg Prod.fst e).symm) hz').2 h7

end QOU.MathlibExt.PL
