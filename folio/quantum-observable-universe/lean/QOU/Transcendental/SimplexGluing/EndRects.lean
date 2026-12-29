import QOU.Core.EndStrip
import QOU.Core.EndTable
import QOU.Transcendental.SimplexGluing.TriangleCharts
import Mathlib.Tactic.FinCases
import Mathlib.Topology.Maps.Proper.Basic

/-!
# SimplexGluing: a triangulated surface in the coordinates of a folded end

* `exists_end_rects`: if `ν` triangulates `Z` by four triangles glued by `endFun`, then `Z` is glued from the four
  rectangles `EndTile s` by `EndGlue`. The points with the same coordinates in the rectangles `s` and `s + 2` are the
  points with the same barycentric coordinates in the triangles `s` and `s + 2`.

Archimedean step: T3 `exists_end_rects`
-/

set_option autoImplicit false

open Set Topology

namespace QOU.Core.SimplexGluing

/-- **A triangulated surface in the coordinates of a folded end.** -/
theorem exists_end_rects {Z : Type*} [TopologicalSpace Z] {ν : Fin 4 → Point (Fin 3) ℝ 2 → Z} (hν : IsMarked ν)
    (rν : Respects ℝ (Glue.ofFun endFun) ν) (pν : ∀ s, IsProperMap (ν s)) :
    ∃ G : Fin 4 → ℝ × ℝ → Z, (∀ s, Continuous fun d : {d : ℝ × ℝ // EndTile s d} => G s d) ∧
      (∀ s, IsClosedMap fun d : {d : ℝ × ℝ // EndTile s d} => G s d) ∧ (∀ z, ∃ s d, EndTile s d ∧ G s d = z) ∧
      (∀ s d s' d', EndTile s d → EndTile s' d' → EndGlue (s, d) (s', d') → G s d = G s' d') ∧
      (∀ s d s' d', EndTile s d → EndTile s' d' → G s d = G s' d' →
        (s, d) = (s', d') ∨ EndGlue (s, d) (s', d') ∨ EndGlue (s', d') (s, d)) ∧
      ∀ z z', (∃ s d, EndTile s d ∧ G s d = z ∧ G (s + 2) d = z') ↔ ∃ s a, z = ν s a ∧ z' = ν (s + 2) a := by
  obtain ⟨⟨e₁, c₁, c₁', h₁⟩, e₀, c₀, c₀', h₀⟩ := exists_triangle_charts
  have odd : ∀ {s : Fin 4}, ¬(s = 0 ∨ s = 2) → s = 1 ∨ s = 3 := fun {s} => by revert s; decide
  have sum : ∀ p : Point (Fin 3) ℝ 2, p.coord 0 + p.coord 1 + p.coord 2 = 1 := fun p => by
    rw [← Fin.sum_univ_three]; exact p.sum_eq
  -- The coordinates on the triangle `s`.
  have ex : ∀ s : Fin 4, ∃ c : {d : ℝ × ℝ // EndTile s d} ≃ Point (Fin 3) ℝ 2, Continuous c ∧ Continuous c.symm ∧
      (s = 1 ∨ s = 3 → ∀ d, (c d).coord 0 = d.1.2 ∧ (c d).coord 1 = (1 - d.1.2) * (1 - d.1.1) ∧
        (c d).coord 2 = (1 - d.1.2) * d.1.1) ∧
      (s = 0 ∨ s = 2 → ∀ d, (c d).coord 1 = d.1.2 * (1 - |d.1.1 - 1|) ∧
        (c d).coord 2 - (c d).coord 0 = d.1.1 - 1) := by
    intro s
    by_cases hs : s = 0 ∨ s = 2
    · let i := Equiv.subtypeEquivRight fun d : ℝ × ℝ => (endTile_even hs (a := d.1) (b := d.2))
      refine ⟨i.trans e₀, c₀.comp (Continuous.subtype_mk continuous_subtype_val _),
        (Continuous.subtype_mk continuous_subtype_val _).comp c₀', fun h => ?_, fun _ d => h₀ (i d)⟩
      rcases hs with rfl | rfl <;> exact absurd h (by decide)
    · let i := Equiv.subtypeEquivRight fun d : ℝ × ℝ => (endTile_odd (odd hs) (a := d.1) (b := d.2))
      exact ⟨i.trans e₁, c₁.comp (Continuous.subtype_mk continuous_subtype_val _),
        (Continuous.subtype_mk continuous_subtype_val _).comp c₁', fun _ d => h₁ (i d), fun h => absurd h hs⟩
  choose c cc cc' co ce using ex
  have par : ∀ s : Fin 4, s = 0 ∨ s = 1 ∨ s = 2 ∨ s = 3 := by decide
  obtain ⟨z₀⟩ : Nonempty Z := ⟨ν 0 (c 0 ⟨(1, 0), (endTile_even (.inl rfl)).2 (by norm_num)⟩)⟩
  obtain ⟨G, hG⟩ : ∃ G : Fin 4 → ℝ × ℝ → Z, ∀ s d (h : EndTile s d), G s d = ν s (c s ⟨d, h⟩) := by
    have : ∀ s d, ∃ z, ∀ h : EndTile s d, z = ν s (c s ⟨d, h⟩) := fun s d => by
      by_cases h : EndTile s d
      · exact ⟨ν s (c s ⟨d, h⟩), fun _ => rfl⟩
      · exact ⟨z₀, fun h' => absurd h' h⟩
    choose G hG using this
    exact ⟨G, hG⟩
  -- Points of a triangle are equal if two coordinates are.
  have pext : ∀ {p q : Point (Fin 3) ℝ 2}, p.coord 1 = q.coord 1 →
      p.coord 2 - p.coord 0 = q.coord 2 - q.coord 0 → p = q := by
    intro p q h1 h2
    have s1 := sum p
    have s2 := sum q
    refine Point.ext (funext fun i => ?_)
    fin_cases i
    · change p.coord 0 = q.coord 0; linarith
    · exact h1
    · change p.coord 2 = q.coord 2; linarith
  have two : ∀ s d (h : EndTile s d) (h' : EndTile (s + 2) d), c (s + 2) ⟨d, h'⟩ = c s ⟨d, h⟩ := by
    intro s d h h'
    by_cases hs : s = 0 ∨ s = 2
    · have hs' : s + 2 = 0 ∨ s + 2 = 2 := by rcases hs with rfl | rfl <;> decide
      obtain ⟨a1, a2⟩ := ce s hs ⟨d, h⟩
      obtain ⟨b1, b2⟩ := ce (s + 2) hs' ⟨d, h'⟩
      exact pext (b1.trans a1.symm) (b2.trans a2.symm)
    · have hs' : s + 2 = 1 ∨ s + 2 = 3 := by rcases odd hs with rfl | rfl <;> decide
      obtain ⟨a0, a1, a2⟩ := co s (odd hs) ⟨d, h⟩
      obtain ⟨b0, b1, b2⟩ := co (s + 2) hs' ⟨d, h'⟩
      exact pext (b1.trans a1.symm) (by rw [a0, a2, b0, b2])
  have t2 : ∀ {s : Fin 4} {d : ℝ × ℝ}, EndTile s d → EndTile (s + 2) d := by
    rintro s ⟨a, b⟩ h
    by_cases hs : s = 0 ∨ s = 2
    · have hs' : s + 2 = 0 ∨ s + 2 = 2 := by rcases hs with rfl | rfl <;> decide
      exact (endTile_even hs').2 ((endTile_even hs).1 h)
    · have hs' : s + 2 = 1 ∨ s + 2 = 3 := by rcases odd hs with rfl | rfl <;> decide
      exact (endTile_odd hs').2 ((endTile_odd (odd hs)).1 h)
  have s12 : ∀ p : Point (Fin 3) ℝ 2, (p.map (Equiv.swap 1 2)).coord 0 = p.coord 0 ∧
      (p.map (Equiv.swap 1 2)).coord 1 = p.coord 2 ∧ (p.map (Equiv.swap 1 2)).coord 2 = p.coord 1 := fun p =>
    ⟨congrArg p.coord (by decide : (Equiv.swap 1 2).symm (0 : Fin 3) = 0),
      congrArg p.coord (by decide : (Equiv.swap 1 2).symm (1 : Fin 3) = 2),
      congrArg p.coord (by decide : (Equiv.swap 1 2).symm (2 : Fin 3) = 1)⟩
  have m1 : ∀ p : Point (Fin 3) ℝ 2, p.map 1 = p := fun p => rfl
  -- The three sides of the rectangles.
  have evA : ∀ {s : Fin 4} {x y : ℝ} (hs : s = 0 ∨ s = 2) (h : EndTile s (x, y)), (c s ⟨(x, y), h⟩).coord 0 = 0 →
      y = 1 ∧ (c s ⟨(x, y), h⟩).coord 1 = 2 - x ∧ (c s ⟨(x, y), h⟩).coord 2 = x - 1 := by
    intro s x y hs h h0
    obtain ⟨a1, a2⟩ := ce s hs ⟨_, h⟩
    have s1 := sum (c s ⟨(x, y), h⟩)
    have n2 := (c s ⟨(x, y), h⟩).nonneg 2
    have hx := ((endTile_even hs).1 h).1.2
    dsimp only at a1 a2
    rw [h0] at a2 s1
    rw [abs_of_nonneg (by linarith)] at a1
    refine ⟨mul_right_cancel₀ (by linarith : 2 - x ≠ 0) ?_, by linarith, by linarith⟩
    linarith
  have evB : ∀ {s : Fin 4} {x y : ℝ} (hs : s = 0 ∨ s = 2) (h : EndTile s (x, y)), (c s ⟨(x, y), h⟩).coord 1 = 0 →
      y = 0 := by
    intro s x y hs h h0
    obtain ⟨a1, -⟩ := ce s hs ⟨_, h⟩
    obtain ⟨x1, x2⟩ := ((endTile_even hs).1 h).1
    have : |x - 1| < 1 := abs_lt.2 ⟨by linarith, by linarith⟩
    dsimp only at a1
    rw [h0] at a1
    exact (mul_eq_zero.1 a1.symm).resolve_right (by linarith)
  have evH : ∀ {s : Fin 4} {x y : ℝ} (hs : s = 0 ∨ s = 2) (h : EndTile s (x, y)), (c s ⟨(x, y), h⟩).coord 2 = 0 →
      y = 1 ∧ (c s ⟨(x, y), h⟩).coord 0 = 1 - x ∧ (c s ⟨(x, y), h⟩).coord 1 = x := by
    intro s x y hs h h0
    obtain ⟨a1, a2⟩ := ce s hs ⟨_, h⟩
    have s1 := sum (c s ⟨(x, y), h⟩)
    have n0 := (c s ⟨(x, y), h⟩).nonneg 0
    have hx := ((endTile_even hs).1 h).1.1
    dsimp only at a1 a2
    rw [h0] at a2 s1
    rw [abs_of_nonpos (by linarith)] at a1
    refine ⟨mul_right_cancel₀ hx.ne' ?_, by linarith, by linarith⟩
    linarith
  have odA : ∀ {s : Fin 4} {x y : ℝ} (hs : s = 1 ∨ s = 3) (h : EndTile s (x, y)), (c s ⟨(x, y), h⟩).coord 0 = 0 →
      y = 0 ∧ (c s ⟨(x, y), h⟩).coord 1 = 1 - x ∧ (c s ⟨(x, y), h⟩).coord 2 = x := by
    intro s x y hs h h0
    obtain ⟨a0, a1, a2⟩ := co s hs ⟨_, h⟩
    have hy : y = 0 := a0.symm.trans h0
    dsimp only at a1 a2
    exact ⟨hy, a1.trans (by rw [hy]; ring), a2.trans (by rw [hy]; ring)⟩
  have odB : ∀ {s : Fin 4} {x y : ℝ} (hs : s = 1 ∨ s = 3) (h : EndTile s (x, y)), (c s ⟨(x, y), h⟩).coord 1 = 0 →
      x = 1 ∧ (c s ⟨(x, y), h⟩).coord 0 = y ∧ (c s ⟨(x, y), h⟩).coord 2 = 1 - y := by
    intro s x y hs h h0
    obtain ⟨a0, a1, a2⟩ := co s hs ⟨_, h⟩
    have hy := ((endTile_odd hs).1 h).2.1.2
    dsimp only at a0 a1 a2
    have hx : x = 1 := by
      have := (mul_eq_zero.1 (a1.symm.trans h0)).resolve_left (by linarith)
      linarith
    exact ⟨hx, a0, a2.trans (by rw [hx]; ring)⟩
  have odH : ∀ {s : Fin 4} {x y : ℝ} (hs : s = 1 ∨ s = 3) (h : EndTile s (x, y)), (c s ⟨(x, y), h⟩).coord 2 = 0 →
      x = 0 ∧ (c s ⟨(x, y), h⟩).coord 0 = y ∧ (c s ⟨(x, y), h⟩).coord 1 = 1 - y := by
    intro s x y hs h h0
    obtain ⟨a0, a1, a2⟩ := co s hs ⟨_, h⟩
    have hy := ((endTile_odd hs).1 h).2.1.2
    dsimp only at a0 a1 a2
    have hx : x = 0 := (mul_eq_zero.1 (a2.symm.trans h0)).resolve_left (by linarith)
    exact ⟨hx, a0, a1.trans (by rw [hx]; ring)⟩
  refine ⟨G, fun s => ?_, fun s => ?_, fun z => ?_, ?_, ?_, fun z z' => ?_⟩
  · exact ((pν s).continuous.comp (cc s)).congr fun d => (hG s d.1 d.2).symm
  · have h1 : IsClosedMap (c s) := (⟨c s, cc s, cc' s⟩ : _ ≃ₜ _).isClosedMap
    intro U hU
    have : (fun d : {d : ℝ × ℝ // EndTile s d} => G s d) = ν s ∘ c s := funext fun d => hG s d.1 d.2
    rw [this, image_comp]
    exact (pν s).isClosedMap _ (h1 _ hU)
  · obtain ⟨s, a, rfl⟩ := hν.surj z
    refine ⟨s, ((c s).symm a).1, ((c s).symm a).2, ?_⟩
    rw [hG s _ ((c s).symm a).2]
    exact congrArg _ ((c s).apply_symm_apply a)
  · rintro s ⟨x, y⟩ s' ⟨x', y'⟩ ht ht' h
    rw [hG _ _ ht, hG _ _ ht']
    -- One side of a triangle.
    have side : ∀ k σ, endFun s k = (s', σ) → (c s ⟨(x, y), ht⟩).coord k = 0 →
        c s' ⟨(x', y'), ht'⟩ = (c s ⟨(x, y), ht⟩).map σ → ν s (c s ⟨(x, y), ht⟩) = ν s' (c s' ⟨(x', y'), ht'⟩) :=
      fun k σ hE h0 e => by rw [e]; exact rν s k s' σ hE _ h0
    rw [endGlue_iff] at h
    rcases h with ⟨rfl, rfl, rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl, rfl, rfl⟩ |
      ⟨rfl, rfl, rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl, rfl, rfl⟩
    · obtain ⟨a0, a1, a2⟩ := co 1 (.inl rfl) ⟨_, ht⟩
      obtain ⟨b1, b2⟩ := ce 0 (.inl rfl) ⟨_, ht'⟩
      have hy := ((endTile_odd (.inl rfl)).1 ht).2.1.1
      dsimp only at a0 a1 a2 b1 b2
      refine side 2 1 rfl (by rw [a2]; ring) ?_
      rw [m1]
      refine pext ?_ (by rw [b2, a2, a0]; ring)
      rw [b1, a1, show 1 - y - 1 = -y by ring, abs_neg, abs_of_nonneg hy]; ring
    · obtain ⟨a0, a1, a2⟩ := co 1 (.inl rfl) ⟨_, ht⟩
      obtain ⟨b1, b2⟩ := ce 2 (.inr rfl) ⟨_, ht'⟩
      have hy := ((endTile_odd (.inl rfl)).1 ht).2.1.1
      dsimp only at a0 a1 a2 b1 b2
      refine side 1 (Equiv.swap 1 2) rfl (by rw [a1]; ring) ?_
      obtain ⟨k0, k1, k2⟩ := s12 (c 1 ⟨(1, y), ht⟩)
      refine pext ?_ (by rw [b2, k2, k0, a1, a0]; ring)
      rw [b1, k1, a2, show 1 - y - 1 = -y by ring, abs_neg, abs_of_nonneg hy]; ring
    · obtain ⟨a0, a1, a2⟩ := co 1 (.inl rfl) ⟨_, ht⟩
      obtain ⟨b1, b2⟩ := ce 0 (.inl rfl) ⟨_, ht'⟩
      have hx := ((endTile_odd (.inl rfl)).1 ht).1.1
      dsimp only at a0 a1 a2 b1 b2
      refine side 0 1 rfl a0 ?_
      rw [m1]
      refine pext ?_ (by rw [b2, a2, a0]; ring)
      rw [b1, a1, show 1 + x - 1 = x by ring, abs_of_nonneg hx]; ring
    · obtain ⟨a0, a1, a2⟩ := co 3 (.inr rfl) ⟨_, ht⟩
      obtain ⟨b1, b2⟩ := ce 2 (.inr rfl) ⟨_, ht'⟩
      have hx := ((endTile_odd (.inr rfl)).1 ht).1.1
      dsimp only at a0 a1 a2 b1 b2
      refine side 0 1 rfl a0 ?_
      rw [m1]
      refine pext ?_ (by rw [b2, a2, a0]; ring)
      rw [b1, a1, show 1 + x - 1 = x by ring, abs_of_nonneg hx]; ring
    · obtain ⟨a0, a1, a2⟩ := co 3 (.inr rfl) ⟨_, ht⟩
      obtain ⟨b0, b1, b2⟩ := co 3 (.inr rfl) ⟨_, ht'⟩
      dsimp only at a0 a1 a2 b0 b1 b2
      refine side 2 (Equiv.swap 1 2) rfl (by rw [a2]; ring) ?_
      obtain ⟨k0, k1, k2⟩ := s12 (c 3 ⟨(0, y'), ht⟩)
      exact pext (by rw [b1, k1, a2]; ring) (by rw [b2, b0, k2, k0, a1, a0]; ring)
    · obtain ⟨a1, a2⟩ := ce 0 (.inl rfl) ⟨_, ht⟩
      obtain ⟨b1, b2⟩ := ce 2 (.inr rfl) ⟨_, ht'⟩
      dsimp only at a1 a2 b1 b2
      refine side 1 1 rfl (by rw [a1]; ring) ?_
      rw [m1]
      exact pext (b1.trans a1.symm) (b2.trans a2.symm)
  · rintro s ⟨x, y⟩ s' ⟨x', y'⟩ ht ht' h
    rw [hG _ _ ht, hG _ _ ht'] at h
    rcases endFun_isSurf.rel (endFun_isSurf.rel_of_eq hν rν h) with e | ⟨k, σ, hE, h0, e⟩
    · obtain ⟨rfl, e⟩ := Prod.mk.inj e
      exact .inl (congrArg (Prod.mk s) (congrArg Subtype.val ((c s).injective e)))
    · right
      dsimp only at hE h0 e
      rw [endGlue_iff, endGlue_iff]
      obtain ⟨rfl, rfl⟩ : (endFun s k).1 = s' ∧ (endFun s k).2 = σ := Prod.mk.inj hE
      clear hE h
      have fin3 := (by decide : ∀ k : Fin 3, k = 0 ∨ k = 1 ∨ k = 2) k
      rcases par s with rfl | rfl | rfl | rfl <;> rcases fin3 with rfl | rfl | rfl
      · have e : c 1 ⟨(x', y'), ht'⟩ = (c 0 ⟨(x, y), ht⟩).map 1 := e
        have k0 := congrArg (fun p => Point.coord p 0) e
        have k1 := congrArg (fun p => Point.coord p 1) e
        have k2 := congrArg (fun p => Point.coord p 2) e
        rw [m1] at k0 k1 k2
        (try dsimp only at k0 k1 k2)
        obtain ⟨u, u1, u2⟩ := evA (.inl rfl) ht h0
        obtain ⟨v, v1, v2⟩ := odA (.inl rfl) ht' (k0.trans h0)
        exact .inr (.inr (.inr (.inl ⟨rfl, rfl, by linarith, by linarith, by linarith⟩)))
      · have e : c 2 ⟨(x', y'), ht'⟩ = (c 0 ⟨(x, y), ht⟩).map 1 := e
        have k0 := congrArg (fun p => Point.coord p 0) e
        have k1 := congrArg (fun p => Point.coord p 1) e
        have k2 := congrArg (fun p => Point.coord p 2) e
        rw [m1] at k0 k1 k2
        (try dsimp only at k0 k1 k2)
        have u := evB (.inl rfl) ht h0
        have v := evB (.inr rfl) ht' (k1.trans h0)
        have w1 := (ce 0 (.inl rfl) ⟨_, ht⟩).2
        have w2 := (ce 2 (.inr rfl) ⟨_, ht'⟩).2
        dsimp only at w1 w2
        exact .inl (.inr (.inr (.inr (.inr (.inr ⟨rfl, rfl, by linarith, by linarith, by linarith⟩)))))
      · have e : c 1 ⟨(x', y'), ht'⟩ = (c 0 ⟨(x, y), ht⟩).map 1 := e
        have k0 := congrArg (fun p => Point.coord p 0) e
        have k1 := congrArg (fun p => Point.coord p 1) e
        have k2 := congrArg (fun p => Point.coord p 2) e
        rw [m1] at k0 k1 k2
        (try dsimp only at k0 k1 k2)
        obtain ⟨u, u1, u2⟩ := evH (.inl rfl) ht h0
        obtain ⟨v, v1, v2⟩ := odH (.inl rfl) ht' (k2.trans h0)
        exact .inr (.inl ⟨rfl, rfl, by linarith, by linarith, by linarith⟩)
      · have e : c 0 ⟨(x', y'), ht'⟩ = (c 1 ⟨(x, y), ht⟩).map 1 := e
        have k0 := congrArg (fun p => Point.coord p 0) e
        have k1 := congrArg (fun p => Point.coord p 1) e
        have k2 := congrArg (fun p => Point.coord p 2) e
        rw [m1] at k0 k1 k2
        (try dsimp only at k0 k1 k2)
        obtain ⟨u, u1, u2⟩ := odA (.inl rfl) ht h0
        obtain ⟨v, v1, v2⟩ := evA (.inl rfl) ht' (k0.trans h0)
        exact .inl (.inr (.inr (.inl ⟨rfl, rfl, by linarith, by linarith, by linarith⟩)))
      · have e : c 2 ⟨(x', y'), ht'⟩ = (c 1 ⟨(x, y), ht⟩).map (Equiv.swap 1 2) := e
        obtain ⟨k0, k1, k2⟩ := s12 (c 1 ⟨(x, y), ht⟩)
        rw [← e] at k0 k1 k2
        obtain ⟨u, u1, u2⟩ := odB (.inl rfl) ht h0
        obtain ⟨v, v1, v2⟩ := evH (.inr rfl) ht' (k2.trans h0)
        exact .inl (.inr (.inl ⟨rfl, rfl, by linarith, by linarith, by linarith⟩))
      · have e : c 0 ⟨(x', y'), ht'⟩ = (c 1 ⟨(x, y), ht⟩).map 1 := e
        have k0 := congrArg (fun p => Point.coord p 0) e
        have k1 := congrArg (fun p => Point.coord p 1) e
        have k2 := congrArg (fun p => Point.coord p 2) e
        rw [m1] at k0 k1 k2
        (try dsimp only at k0 k1 k2)
        obtain ⟨u, u1, u2⟩ := odH (.inl rfl) ht h0
        obtain ⟨v, v1, v2⟩ := evH (.inl rfl) ht' (k2.trans h0)
        exact .inl (.inl ⟨rfl, rfl, by linarith, by linarith, by linarith⟩)
      · have e : c 3 ⟨(x', y'), ht'⟩ = (c 2 ⟨(x, y), ht⟩).map 1 := e
        have k0 := congrArg (fun p => Point.coord p 0) e
        have k1 := congrArg (fun p => Point.coord p 1) e
        have k2 := congrArg (fun p => Point.coord p 2) e
        rw [m1] at k0 k1 k2
        (try dsimp only at k0 k1 k2)
        obtain ⟨u, u1, u2⟩ := evA (.inr rfl) ht h0
        obtain ⟨v, v1, v2⟩ := odA (.inr rfl) ht' (k0.trans h0)
        exact .inr (.inr (.inr (.inr (.inl ⟨rfl, rfl, by linarith, by linarith, by linarith⟩))))
      · have e : c 0 ⟨(x', y'), ht'⟩ = (c 2 ⟨(x, y), ht⟩).map 1 := e
        have k0 := congrArg (fun p => Point.coord p 0) e
        have k1 := congrArg (fun p => Point.coord p 1) e
        have k2 := congrArg (fun p => Point.coord p 2) e
        rw [m1] at k0 k1 k2
        (try dsimp only at k0 k1 k2)
        have u := evB (.inr rfl) ht h0
        have v := evB (.inl rfl) ht' (k1.trans h0)
        have w1 := (ce 2 (.inr rfl) ⟨_, ht⟩).2
        have w2 := (ce 0 (.inl rfl) ⟨_, ht'⟩).2
        dsimp only at w1 w2
        exact .inr (.inr (.inr (.inr (.inr (.inr ⟨rfl, rfl, by linarith, by linarith, by linarith⟩)))))
      · have e : c 1 ⟨(x', y'), ht'⟩ = (c 2 ⟨(x, y), ht⟩).map (Equiv.swap 1 2) := e
        obtain ⟨k0, k1, k2⟩ := s12 (c 2 ⟨(x, y), ht⟩)
        rw [← e] at k0 k1 k2
        obtain ⟨u, u1, u2⟩ := evH (.inr rfl) ht h0
        obtain ⟨v, v1, v2⟩ := odB (.inl rfl) ht' (k1.trans h0)
        exact .inr (.inr (.inl ⟨rfl, rfl, by linarith, by linarith, by linarith⟩))
      · have e : c 2 ⟨(x', y'), ht'⟩ = (c 3 ⟨(x, y), ht⟩).map 1 := e
        have k0 := congrArg (fun p => Point.coord p 0) e
        have k1 := congrArg (fun p => Point.coord p 1) e
        have k2 := congrArg (fun p => Point.coord p 2) e
        rw [m1] at k0 k1 k2
        (try dsimp only at k0 k1 k2)
        obtain ⟨u, u1, u2⟩ := odA (.inr rfl) ht h0
        obtain ⟨v, v1, v2⟩ := evA (.inr rfl) ht' (k0.trans h0)
        exact .inl (.inr (.inr (.inr (.inl ⟨rfl, rfl, by linarith, by linarith, by linarith⟩))))
      · have e : c 3 ⟨(x', y'), ht'⟩ = (c 3 ⟨(x, y), ht⟩).map (Equiv.swap 1 2) := e
        obtain ⟨k0, k1, k2⟩ := s12 (c 3 ⟨(x, y), ht⟩)
        rw [← e] at k0 k1 k2
        obtain ⟨u, u1, u2⟩ := odB (.inr rfl) ht h0
        obtain ⟨v, v1, v2⟩ := odH (.inr rfl) ht' (k2.trans h0)
        exact .inr (.inr (.inr (.inr (.inr (.inl ⟨rfl, rfl, by linarith, by linarith, by linarith⟩)))))
      · have e : c 3 ⟨(x', y'), ht'⟩ = (c 3 ⟨(x, y), ht⟩).map (Equiv.swap 1 2) := e
        obtain ⟨k0, k1, k2⟩ := s12 (c 3 ⟨(x, y), ht⟩)
        rw [← e] at k0 k1 k2
        obtain ⟨u, u1, u2⟩ := odH (.inr rfl) ht h0
        obtain ⟨v, v1, v2⟩ := odB (.inr rfl) ht' (k1.trans h0)
        exact .inl (.inr (.inr (.inr (.inr (.inl ⟨rfl, rfl, by linarith, by linarith, by linarith⟩)))))
  · constructor
    · rintro ⟨s, d, ht, rfl, rfl⟩
      exact ⟨s, c s ⟨d, ht⟩, hG _ _ ht, (hG _ _ (t2 ht)).trans (by rw [two s d ht])⟩
    · rintro ⟨s, a, rfl, rfl⟩
      have ht := ((c s).symm a).2
      refine ⟨s, ((c s).symm a).1, ht, ?_, ?_⟩
      · rw [hG _ _ ht]; exact congrArg _ ((c s).apply_symm_apply a)
      · rw [hG _ _ (t2 ht), two s _ ht]; exact congrArg _ ((c s).apply_symm_apply a)

end QOU.Core.SimplexGluing
