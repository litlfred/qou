import QOU.Core.SurfaceBlock
import QOU.Transcendental.SimplexGluing.DrawnTriangle

/-!
# SimplexGluing: a row of four triangles drawn on the pillowcase

* `chainDraw`: the four triangles of the surface `Glue.chain` in the triangle `x, y ≥ 0`, `x + y ≤ 2`. The triangles 0
  and 1 together fill the triangle `(0,0)`, `(2,0)`, `(1,1)`, the triangles 2 and 3 the triangle `(0,0)`, `(0,2)`,
  `(1,1)`.
* `exists_chain_drawing`: this is a triangulation of the pillowcase without its corners, glued by `Glue.chain`.

Archimedean step: T3 `exists_chain_drawing`
-/

set_option autoImplicit false

open Set

namespace QOU.Core.SimplexGluing

open Point

/-- The width of the squeezed lines. -/
noncomputable def lineW (a : Fin 3 → ℝ) : ℝ := 1 - |a 0 - a 1|

/-- **A row of four triangles, drawn in a triangle.** -/
noncomputable def chainDraw (s : Fin 4) (a : Fin 3 → ℝ) : ℝ × ℝ :=
  ![(2 * a 1 + a 2, (lineW a - a 2) / 2), (2 * a 1 + a 2, (lineW a + a 2) / 2),
    ((lineW a + a 2) / 2, 2 * a 0 + a 2), ((lineW a - a 2) / 2, 2 * a 0 + a 2)] s

set_option maxHeartbeats 800000 in
/-- **A row of four triangles triangulates the pillowcase without its corners.** -/
theorem exists_chain_drawing : (∀ s, Continuous (chainDraw s)) ∧
    ∃ ν : Fin 4 → Point (Fin 3) ℝ 2 → OpenPillow, (∀ s, IsProperMap (ν s)) ∧ IsMarked ν ∧
    Respects ℝ Glue.chain ν ∧ ∀ s a, (ν s a).1 = Pillowcase.mk (chainDraw s a.coord) := by
  -- The coordinates.
  have sum : ∀ a : Point (Fin 3) ℝ 2, a.coord 0 + a.coord 1 + a.coord 2 = 1 := fun a => by
    rw [← Fin.sum_univ_three]; exact a.sum_eq
  have two : ∀ (a : Point (Fin 3) ℝ 2) {j k : Fin 3}, a.coord j = 0 → a.coord k = 0 → j = k := fun a j k h h' =>
    Point.zero_unique h h'
  have W : ∀ a : Point (Fin 3) ℝ 2, (lineW a.coord = 1 - (a.coord 0 - a.coord 1) ∧ a.coord 1 ≤ a.coord 0) ∨
      (lineW a.coord = 1 - (a.coord 1 - a.coord 0) ∧ a.coord 0 ≤ a.coord 1) := fun a => by
    rcases le_total (a.coord 1) (a.coord 0) with h | h
    · exact .inl ⟨by rw [lineW, abs_of_nonneg (by linarith)], h⟩
    · exact .inr ⟨by rw [lineW, abs_of_nonpos (by linarith)]; ring, h⟩
  have cw : Continuous lineW := continuous_const.sub (((continuous_apply 0).sub (continuous_apply 1)).abs)
  have cD : ∀ s, Continuous (chainDraw s) := by
    have c2 : Continuous fun a : Fin 3 → ℝ => a 2 := continuous_apply 2
    have c1 : ∀ i, Continuous fun a : Fin 3 → ℝ => 2 * a i + a 2 := fun i =>
      (continuous_const.mul (continuous_apply i)).add c2
    intro s
    fin_cases s
    · exact (c1 1).prodMk ((cw.sub c2).div_const 2)
    · exact (c1 1).prodMk ((cw.add c2).div_const 2)
    · exact ((cw.add c2).div_const 2).prodMk (c1 0)
    · exact ((cw.sub c2).div_const 2).prodMk (c1 0)
  have d0 : ∀ a, chainDraw 0 a = (2 * a 1 + a 2, (lineW a - a 2) / 2) := fun _ => rfl
  have d1 : ∀ a, chainDraw 1 a = (2 * a 1 + a 2, (lineW a + a 2) / 2) := fun _ => rfl
  have d2 : ∀ a, chainDraw 2 a = ((lineW a + a 2) / 2, 2 * a 0 + a 2) := fun _ => rfl
  have d3 : ∀ a, chainDraw 3 a = ((lineW a - a 2) / 2, 2 * a 0 + a 2) := fun _ => rfl
  have four : ∀ s : Fin 4, s = 0 ∨ s = 1 ∨ s = 2 ∨ s = 3 := by decide
  -- The vertices go to corners, nothing else does.
  have hv : ∀ s (a : Fin 3 → ℝ), (∃ i, a i = 1 ∧ ∀ j, j ≠ i → a j = 0) →
      (Pillowcase.mk (chainDraw s a)).IsCorner := by
    rintro s a ⟨i, hi, h0⟩
    have cor : ∀ {x : ℝ × ℝ} (m n : ℤ), x.1 = m → x.2 = n → (Pillowcase.mk x).IsCorner := fun m n h1 h2 =>
      ⟨m, n, congrArg _ (Prod.ext h1 h2)⟩
    obtain rfl | rfl | rfl := (by decide : ∀ i : Fin 3, i = 0 ∨ i = 1 ∨ i = 2) i
    · have h1 := h0 1 (by decide)
      have h2 := h0 2 (by decide)
      have w : lineW a = 0 := by rw [lineW, hi, h1, sub_zero, abs_one, sub_self]
      rcases four s with rfl | rfl | rfl | rfl
      · rw [d0, w, h1, h2]; exact cor 0 0 (by norm_num) (by norm_num)
      · rw [d1, w, h1, h2]; exact cor 0 0 (by norm_num) (by norm_num)
      · rw [d2, w, hi, h2]; exact cor 0 2 (by norm_num) (by norm_num)
      · rw [d3, w, hi, h2]; exact cor 0 2 (by norm_num) (by norm_num)
    · have h1 := h0 0 (by decide)
      have h2 := h0 2 (by decide)
      have w : lineW a = 0 := by rw [lineW, hi, h1, zero_sub, abs_neg, abs_one, sub_self]
      rcases four s with rfl | rfl | rfl | rfl
      · rw [d0, w, hi, h2]; exact cor 2 0 (by norm_num) (by norm_num)
      · rw [d1, w, hi, h2]; exact cor 2 0 (by norm_num) (by norm_num)
      · rw [d2, w, h1, h2]; exact cor 0 0 (by norm_num) (by norm_num)
      · rw [d3, w, h1, h2]; exact cor 0 0 (by norm_num) (by norm_num)
    · have h1 := h0 0 (by decide)
      have h2 := h0 1 (by decide)
      have w : lineW a = 1 := by rw [lineW, h1, h2, sub_zero, abs_zero, sub_zero]
      rcases four s with rfl | rfl | rfl | rfl
      · rw [d0, w, hi, h2]; exact cor 1 0 (by norm_num) (by norm_num)
      · rw [d1, w, hi, h2]; exact cor 1 1 (by norm_num) (by norm_num)
      · rw [d2, w, hi, h1]; exact cor 1 1 (by norm_num) (by norm_num)
      · rw [d3, w, hi, h1]; exact cor 0 1 (by norm_num) (by norm_num)
  -- Two coordinates are not both zero.
  have pos : ∀ a : Point (Fin 3) ℝ 2, 0 < a.coord 0 + a.coord 1 ∧ 0 < a.coord 0 + a.coord 2 ∧
      0 < a.coord 1 + a.coord 2 := by
    intro a
    have key : ∀ {j k : Fin 3}, j ≠ k → 0 < a.coord j + a.coord k := fun {j k} hjk => by
      refine lt_of_le_of_ne (add_nonneg (a.nonneg j) (a.nonneg k)) fun h => hjk ?_
      exact two a (by linarith [a.nonneg j, a.nonneg k]) (by linarith [a.nonneg j, a.nonneg k])
    exact ⟨key (by decide), key (by decide), key (by decide)⟩
  have hD : ∀ s (a : Point (Fin 3) ℝ 2), ¬(Pillowcase.mk (chainDraw s a.coord)).IsCorner := by
    intro s a hc
    obtain ⟨m, n, e⟩ := Pillowcase.isCorner_mk.1 hc
    have a0 := a.nonneg 0
    have a1 := a.nonneg 1
    have a2 := a.nonneg 2
    have as := sum a
    obtain ⟨p1, p2, p3⟩ := pos a
    -- One coordinate is `1`, the other one is not integral.
    have key : ∀ {m n : ℤ} {t : ℝ}, 0 < t → t < 2 → t = m → (t = 1 → 0 < (n : ℝ) ∧ (n : ℝ) < 1) → False := by
      intro m n t t0 t2 tm h
      have m0 : 0 < m := by exact_mod_cast tm ▸ t0
      have m2 : m < 2 := by exact_mod_cast tm ▸ t2
      obtain rfl : m = 1 := by omega
      obtain ⟨n0, n1⟩ := h (by rw [tm]; norm_num)
      have : 0 < n := by exact_mod_cast n0
      have : n < 1 := by exact_mod_cast n1
      omega
    rcases four s with rfl | rfl | rfl | rfl
    · rw [d0] at e
      obtain ⟨e1, e2⟩ := Prod.mk.inj e
      refine key (n := n) (t := 2 * a.coord 1 + a.coord 2) (by linarith) (by linarith) e1 fun h => ?_
      rw [← e2]
      rcases W a with ⟨w, o⟩ | ⟨w, o⟩ <;> rw [w] <;> constructor <;> linarith
    · rw [d1] at e
      obtain ⟨e1, e2⟩ := Prod.mk.inj e
      refine key (n := n) (t := 2 * a.coord 1 + a.coord 2) (by linarith) (by linarith) e1 fun h => ?_
      rw [← e2]
      rcases W a with ⟨w, o⟩ | ⟨w, o⟩ <;> rw [w] <;> constructor <;> linarith
    · rw [d2] at e
      obtain ⟨e1, e2⟩ := Prod.mk.inj e
      refine key (n := m) (t := 2 * a.coord 0 + a.coord 2) (by linarith) (by linarith) e2 fun h => ?_
      rw [← e1]
      rcases W a with ⟨w, o⟩ | ⟨w, o⟩ <;> rw [w] <;> constructor <;> linarith
    · rw [d3] at e
      obtain ⟨e1, e2⟩ := Prod.mk.inj e
      refine key (n := m) (t := 2 * a.coord 0 + a.coord 2) (by linarith) (by linarith) e2 fun h => ?_
      rw [← e1]
      rcases W a with ⟨w, o⟩ | ⟨w, o⟩ <;> rw [w] <;> constructor <;> linarith
  choose ν pν hν using fun s => exists_drawn_triangle (cD s) (hv s) (hD s)
  have cν : ∀ {s s' a a'}, ν s a = ν s' a' ↔
      PillowRel (chainDraw s a.coord) (chainDraw s' a'.coord) := fun {s s' a a'} => by
    rw [← Pillowcase.mk_eq_iff, ← hν, ← hν, Subtype.ext_iff]
  -- The gluing.
  have sw : ∀ a : Point (Fin 3) ℝ 2, (a.map (Equiv.swap 0 1)).coord 0 = a.coord 1 ∧
      (a.map (Equiv.swap 0 1)).coord 1 = a.coord 0 ∧ (a.map (Equiv.swap 0 1)).coord 2 = a.coord 2 := fun a =>
    ⟨rfl, rfl, rfl⟩
  have lsw : ∀ a : Point (Fin 3) ℝ 2, lineW (a.map (Equiv.swap 0 1)).coord = lineW a.coord := fun a => by
    rw [lineW, lineW, (sw a).1, (sw a).2.1, abs_sub_comm]
  have rν : Respects ℝ Glue.chain ν := by
    intro s k s' σ e a ha
    refine cν.2 ?_
    have as := sum a
    have hk : (k = 2 ∧ (s', σ) = (![1, 0, 3, 2] s, 1)) ∨
        ((k = 0 ∨ k = 1) ∧ (s', σ) = (![0, 2, 1, 3] s, Equiv.swap 0 1)) := by
      have e' : Glue.chainFun s k = (s', σ) := e
      rw [← e']
      clear e e' ha
      revert s k; decide
    rcases hk with ⟨rfl, h⟩ | ⟨hk, h⟩
    · obtain ⟨rfl, rfl⟩ := Prod.mk.inj h
      have h0 : ∀ s, chainDraw (![1, 0, 3, 2] s) a.coord = chainDraw s a.coord := fun s => by
        rcases four s with rfl | rfl | rfl | rfl
        · change chainDraw 1 _ = _; simp only [d0, d1, ha, sub_zero, add_zero]
        · change chainDraw 0 _ = _; simp only [d0, d1, ha, sub_zero, add_zero]
        · change chainDraw 3 _ = _; simp only [d2, d3, ha, sub_zero, add_zero]
        · change chainDraw 2 _ = _; simp only [d2, d3, ha, sub_zero, add_zero]
      change PillowRel _ (chainDraw (![1, 0, 3, 2] s) a.coord)
      rw [h0]
      exact .refl _
    · obtain ⟨rfl, rfl⟩ := Prod.mk.inj h
      obtain ⟨s0, s1, s2⟩ := sw a
      -- The width is the last coordinate.
      have w2 : lineW a.coord = a.coord 2 := by
        rcases W a with ⟨w, h⟩ | ⟨w, h⟩ <;> rw [w] <;> rcases hk with rfl | rfl <;>
          linarith [a.nonneg 0, a.nonneg 1, a.nonneg 2]
      rcases four s with rfl | rfl | rfl | rfl
      · change PillowRel _ (chainDraw 0 _)
        rw [d0, d0, lsw, s1, s2, w2]
        exact ⟨1, 0, .inr ⟨by dsimp only; push_cast; linarith, by dsimp only; push_cast; ring⟩⟩
      · change PillowRel _ (chainDraw 2 _)
        rw [d1, d2, lsw, s0, s2, w2]
        rcases hk with rfl | rfl
        · exact ⟨1, 1, .inr ⟨by dsimp only; push_cast; linarith, by dsimp only; push_cast; linarith⟩⟩
        · exact ⟨0, 0, .inl ⟨by dsimp only; push_cast; linarith, by dsimp only; push_cast; linarith⟩⟩
      · change PillowRel _ (chainDraw 1 _)
        rw [d1, d2, lsw, s1, s2, w2]
        rcases hk with rfl | rfl
        · exact ⟨0, 0, .inl ⟨by dsimp only; push_cast; linarith, by dsimp only; push_cast; linarith⟩⟩
        · exact ⟨1, 1, .inr ⟨by dsimp only; push_cast; linarith, by dsimp only; push_cast; linarith⟩⟩
      · change PillowRel _ (chainDraw 3 _)
        rw [d3, d3, lsw, s0, s2, w2]
        exact ⟨0, 1, .inr ⟨by dsimp only; push_cast; ring, by dsimp only; push_cast; linarith⟩⟩
  -- The points of the triangle, and its sides.
  have rng : ∀ s (a : Point (Fin 3) ℝ 2), 0 ≤ (chainDraw s a.coord).1 ∧ 0 ≤ (chainDraw s a.coord).2 ∧
      (chainDraw s a.coord).1 + (chainDraw s a.coord).2 ≤ 2 ∧
      ((s = 0 ∨ s = 1) ∧ (chainDraw s a.coord).2 ≤ (chainDraw s a.coord).1 ∨
        (s = 2 ∨ s = 3) ∧ (chainDraw s a.coord).1 ≤ (chainDraw s a.coord).2) := by
    intro s a
    have a0 := a.nonneg 0
    have a1 := a.nonneg 1
    have a2 := a.nonneg 2
    have as := sum a
    rcases four s with rfl | rfl | rfl | rfl
    · rw [d0]; dsimp only
      rcases W a with ⟨w, h⟩ | ⟨w, h⟩ <;> rw [w] <;>
        exact ⟨by linarith, by linarith, by linarith, .inl ⟨.inl rfl, by linarith⟩⟩
    · rw [d1]; dsimp only
      rcases W a with ⟨w, h⟩ | ⟨w, h⟩ <;> rw [w] <;>
        exact ⟨by linarith, by linarith, by linarith, .inl ⟨.inr rfl, by linarith⟩⟩
    · rw [d2]; dsimp only
      rcases W a with ⟨w, h⟩ | ⟨w, h⟩ <;> rw [w] <;>
        exact ⟨by linarith, by linarith, by linarith, .inr ⟨.inl rfl, by linarith⟩⟩
    · rw [d3]; dsimp only
      rcases W a with ⟨w, h⟩ | ⟨w, h⟩ <;> rw [w] <;>
        exact ⟨by linarith, by linarith, by linarith, .inr ⟨.inr rfl, by linarith⟩⟩
  have side0 : ∀ s (a : Point (Fin 3) ℝ 2), (chainDraw s a.coord).2 = 0 →
      s = 0 ∧ lineW a.coord = a.coord 2 ∧ (a.coord 0 = 0 ∨ a.coord 1 = 0) := by
    intro s a h
    have a0 := a.nonneg 0
    have a1 := a.nonneg 1
    have a2 := a.nonneg 2
    have as := sum a
    obtain ⟨p1, p2, p3⟩ := pos a
    rcases four s with rfl | rfl | rfl | rfl
    · rw [d0] at h; dsimp only at h
      refine ⟨rfl, by linarith, ?_⟩
      rcases W a with ⟨w, o⟩ | ⟨w, o⟩ <;> rw [w] at h
      · exact .inr (by linarith)
      · exact .inl (by linarith)
    · rw [d1] at h; dsimp only at h
      exfalso
      rcases W a with ⟨w, o⟩ | ⟨w, o⟩ <;> rw [w] at h <;> linarith
    · rw [d2] at h; dsimp only at h; linarith
    · rw [d3] at h; dsimp only at h; linarith
  have side1 : ∀ s (a : Point (Fin 3) ℝ 2), (chainDraw s a.coord).1 = 0 →
      s = 3 ∧ lineW a.coord = a.coord 2 ∧ (a.coord 0 = 0 ∨ a.coord 1 = 0) := by
    intro s a h
    have a0 := a.nonneg 0
    have a1 := a.nonneg 1
    have a2 := a.nonneg 2
    have as := sum a
    obtain ⟨p1, p2, p3⟩ := pos a
    rcases four s with rfl | rfl | rfl | rfl
    · rw [d0] at h; dsimp only at h; linarith
    · rw [d1] at h; dsimp only at h; linarith
    · rw [d2] at h; dsimp only at h
      exfalso
      rcases W a with ⟨w, o⟩ | ⟨w, o⟩ <;> rw [w] at h <;> linarith
    · rw [d3] at h; dsimp only at h
      refine ⟨rfl, by linarith, ?_⟩
      rcases W a with ⟨w, o⟩ | ⟨w, o⟩ <;> rw [w] at h
      · exact .inr (by linarith)
      · exact .inl (by linarith)
  have side2 : ∀ s (a : Point (Fin 3) ℝ 2), (chainDraw s a.coord).1 = (chainDraw s a.coord).2 →
      (s = 1 ∧ a.coord 1 = 0) ∨ (s = 2 ∧ a.coord 0 = 0) := by
    intro s a h
    have a0 := a.nonneg 0
    have a1 := a.nonneg 1
    have a2 := a.nonneg 2
    have as := sum a
    obtain ⟨p1, p2, p3⟩ := pos a
    rcases four s with rfl | rfl | rfl | rfl
    · rw [d0] at h; dsimp only at h
      exfalso
      rcases W a with ⟨w, o⟩ | ⟨w, o⟩ <;> rw [w] at h <;> linarith
    · rw [d1] at h; dsimp only at h
      refine .inl ⟨rfl, ?_⟩
      rcases W a with ⟨w, o⟩ | ⟨w, o⟩ <;> rw [w] at h <;> linarith
    · rw [d2] at h; dsimp only at h
      refine .inr ⟨rfl, ?_⟩
      rcases W a with ⟨w, o⟩ | ⟨w, o⟩ <;> rw [w] at h <;> linarith
    · rw [d3] at h; dsimp only at h
      exfalso
      rcases W a with ⟨w, o⟩ | ⟨w, o⟩ <;> rw [w] at h <;> linarith
  have side3 : ∀ s (a : Point (Fin 3) ℝ 2), (chainDraw s a.coord).1 + (chainDraw s a.coord).2 = 2 →
      (s = 1 ∧ a.coord 0 = 0) ∨ (s = 2 ∧ a.coord 1 = 0) := by
    intro s a h
    have a0 := a.nonneg 0
    have a1 := a.nonneg 1
    have a2 := a.nonneg 2
    have as := sum a
    obtain ⟨p1, p2, p3⟩ := pos a
    rcases four s with rfl | rfl | rfl | rfl
    · rw [d0] at h; dsimp only at h
      exfalso
      rcases W a with ⟨w, o⟩ | ⟨w, o⟩ <;> rw [w] at h <;> linarith
    · rw [d1] at h; dsimp only at h
      refine .inl ⟨rfl, ?_⟩
      rcases W a with ⟨w, o⟩ | ⟨w, o⟩ <;> rw [w] at h <;> linarith
    · rw [d2] at h; dsimp only at h
      refine .inr ⟨rfl, ?_⟩
      rcases W a with ⟨w, o⟩ | ⟨w, o⟩ <;> rw [w] at h <;> linarith
    · rw [d3] at h; dsimp only at h
      exfalso
      rcases W a with ⟨w, o⟩ | ⟨w, o⟩ <;> rw [w] at h <;> linarith
  -- The gluing, as relations.
  have ext3 : ∀ {a a' : Point (Fin 3) ℝ 2}, a.coord 0 = a'.coord 0 → a.coord 1 = a'.coord 1 →
      a.coord 2 = a'.coord 2 → a = a' := fun h0 h1 h2 => Point.ext (funext fun i => by
    obtain rfl | rfl | rfl := (by decide : ∀ i : Fin 3, i = 0 ∨ i = 1 ∨ i = 2) i <;> assumption)
  have glueS : ∀ {s : Fin 4} {a a' : Point (Fin 3) ℝ 2}, (a.coord 0 = 0 ∨ a.coord 1 = 0) → a.coord 0 = a'.coord 1 →
      a.coord 1 = a'.coord 0 → a.coord 2 = a'.coord 2 → Glue.Rel Glue.chain (s, a) (![0, 2, 1, 3] s, a') := by
    intro s a a' h h0 h1 h2
    have : a' = a.map (Equiv.swap 0 1) := ext3 h1.symm h0.symm h2.symm
    rw [this]
    rcases h with h | h
    · exact Relation.EqvGen.rel _ _ (.mk (G := Glue.chain) (k := 0) rfl h)
    · exact Relation.EqvGen.rel _ _ (.mk (G := Glue.chain) (k := 1) rfl h)
  have glueD : ∀ {s : Fin 4} {a a' : Point (Fin 3) ℝ 2}, a.coord 2 = 0 → a = a' →
      Glue.Rel Glue.chain (s, a) (![1, 0, 3, 2] s, a') := by
    rintro s a _ h rfl
    exact Relation.EqvGen.rel _ _ (.mk (G := Glue.chain) (k := 2) (σ := 1) rfl h)
  -- Points with the same place.
  have same : ∀ s (a : Point (Fin 3) ℝ 2) s' a', chainDraw s a.coord = chainDraw s' a'.coord →
      ((s = 0 ∨ s = 1) ∧ (s' = 0 ∨ s' = 1) ∨ (s = 2 ∨ s = 3) ∧ (s' = 2 ∨ s' = 3)) →
        Glue.Rel Glue.chain (s, a) (s', a') := by
    intro s a s' a' e h
    have a2 := a.nonneg 2
    have a2' := a'.nonneg 2
    have as := sum a
    have as' := sum a'
    rcases h with ⟨h, h'⟩ | ⟨h, h'⟩
    · have key : 2 * a.coord 1 + a.coord 2 = 2 * a'.coord 1 + a'.coord 2 := by
        have := congrArg Prod.fst e
        rcases h with rfl | rfl <;> rcases h' with rfl | rfl <;> exact this
      have w : lineW a.coord = lineW a'.coord := by
        rw [lineW, lineW, show a.coord 0 - a.coord 1 = a'.coord 0 - a'.coord 1 by linarith]
      have e2 := congrArg Prod.snd e
      rcases h with rfl | rfl <;> rcases h' with rfl | rfl
      · rw [d0, d0] at e2; dsimp only at e2
        rw [ext3 (a := a) (a' := a') (by linarith) (by linarith) (by linarith)]; exact Glue.Rel.refl _
      · rw [d0, d1] at e2; dsimp only at e2
        exact glueD (s := 0) (by linarith) (ext3 (by linarith) (by linarith) (by linarith))
      · rw [d0, d1] at e2; dsimp only at e2
        exact glueD (s := 1) (by linarith) (ext3 (by linarith) (by linarith) (by linarith))
      · rw [d1, d1] at e2; dsimp only at e2
        rw [ext3 (a := a) (a' := a') (by linarith) (by linarith) (by linarith)]; exact Glue.Rel.refl _
    · have key : 2 * a.coord 0 + a.coord 2 = 2 * a'.coord 0 + a'.coord 2 := by
        have := congrArg Prod.snd e
        rcases h with rfl | rfl <;> rcases h' with rfl | rfl <;> exact this
      have w : lineW a.coord = lineW a'.coord := by
        rw [lineW, lineW, show a.coord 0 - a.coord 1 = a'.coord 0 - a'.coord 1 by linarith]
      have e2 := congrArg Prod.fst e
      rcases h with rfl | rfl <;> rcases h' with rfl | rfl
      · rw [d2, d2] at e2; dsimp only at e2
        rw [ext3 (a := a) (a' := a') (by linarith) (by linarith) (by linarith)]; exact Glue.Rel.refl _
      · rw [d2, d3] at e2; dsimp only at e2
        exact glueD (s := 2) (by linarith) (ext3 (by linarith) (by linarith) (by linarith))
      · rw [d2, d3] at e2; dsimp only at e2
        exact glueD (s := 3) (by linarith) (ext3 (by linarith) (by linarith) (by linarith))
      · rw [d3, d3] at e2; dsimp only at e2
        rw [ext3 (a := a) (a' := a') (by linarith) (by linarith) (by linarith)]; exact Glue.Rel.refl _
  -- The width on the sides.
  have wS : ∀ a : Point (Fin 3) ℝ 2, a.coord 0 = 0 ∨ a.coord 1 = 0 → lineW a.coord = a.coord 2 := by
    intro a hk
    have as := sum a
    rcases W a with ⟨w, h⟩ | ⟨w, h⟩ <;> rw [w] <;> rcases hk with hk | hk <;>
      linarith [a.nonneg 0, a.nonneg 1, a.nonneg 2]
  have fib : ∀ s (a : Point (Fin 3) ℝ 2) s' a', ν s a = ν s' a' → Glue.Rel Glue.chain (s, a) (s', a') := by
    intro s a s' a' e
    obtain ⟨x1, x2, x3, x4⟩ := rng s a
    obtain ⟨y1, y2, y3, y4⟩ := rng s' a'
    have as := sum a
    have as' := sum a'
    rcases (cν.1 e).eq_or_fold x1 x2 x3 y1 y2 y3 with h | ⟨h, h', h2⟩ | ⟨h, h', h2⟩ | ⟨h, h', h2⟩
    · rcases x4 with ⟨x4, x5⟩ | ⟨x4, x5⟩ <;> rcases y4 with ⟨y4, y5⟩ | ⟨y4, y5⟩
      · exact same _ _ _ _ h (.inl ⟨x4, y4⟩)
      · rw [← h] at y5
        have e1 := le_antisymm y5 x5
        have e2 : (chainDraw s' a'.coord).1 = (chainDraw s' a'.coord).2 := by rw [← h]; exact e1
        obtain ⟨rfl, f1⟩ : s = 1 ∧ a.coord 1 = 0 := by
          rcases side2 _ _ e1 with h | h
          · exact h
          · rw [h.1] at x4; exact absurd x4 (by decide)
        obtain ⟨rfl, f2⟩ : s' = 2 ∧ a'.coord 0 = 0 := by
          rcases side2 _ _ e2 with h | h
          · rw [h.1] at y4; exact absurd y4 (by decide)
          · exact h
        have g := congrArg Prod.fst h
        rw [d1, d2, wS a' (.inl f2)] at g; dsimp only at g
        exact glueS (s := 1) (.inr f1) (by linarith) (by linarith) (by linarith)
      · rw [← h] at y5
        have e1 := le_antisymm x5 y5
        have e2 : (chainDraw s' a'.coord).1 = (chainDraw s' a'.coord).2 := by rw [← h]; exact e1
        obtain ⟨rfl, f1⟩ : s = 2 ∧ a.coord 0 = 0 := by
          rcases side2 _ _ e1 with h | h
          · rw [h.1] at x4; exact absurd x4 (by decide)
          · exact h
        obtain ⟨rfl, f2⟩ : s' = 1 ∧ a'.coord 1 = 0 := by
          rcases side2 _ _ e2 with h | h
          · exact h
          · rw [h.1] at y4; exact absurd y4 (by decide)
        have g := congrArg Prod.fst h
        rw [d1, d2, wS a (.inl f1)] at g; dsimp only at g
        exact glueS (s := 2) (.inl f1) (by linarith) (by linarith) (by linarith)
      · exact same _ _ _ _ h (.inr ⟨x4, y4⟩)
    · obtain ⟨rfl, w, f⟩ := side0 _ _ h
      obtain ⟨rfl, w', f'⟩ := side0 _ _ h'
      rw [d0, d0] at h2; dsimp only at h2
      have g : a.coord 2 = a'.coord 2 := by
        rw [← w, ← w', lineW, lineW, show a.coord 0 - a.coord 1 = -(a'.coord 0 - a'.coord 1) by linarith, abs_neg]
      exact glueS (s := 0) f (by linarith) (by linarith) g
    · obtain ⟨rfl, w, f⟩ := side1 _ _ h
      obtain ⟨rfl, w', f'⟩ := side1 _ _ h'
      rw [d3, d3] at h2; dsimp only at h2
      have g : a.coord 2 = a'.coord 2 := by
        rw [← w, ← w', lineW, lineW, show a.coord 0 - a.coord 1 = -(a'.coord 0 - a'.coord 1) by linarith, abs_neg]
      exact glueS (s := 3) f (by linarith) (by linarith) g
    · rcases side3 _ _ h with ⟨rfl, f⟩ | ⟨rfl, f⟩ <;> rcases side3 _ _ h' with ⟨rfl, f'⟩ | ⟨rfl, f'⟩
      · rw [d1, d1] at h2; dsimp only at h2
        linarith [(pos a).1, a'.nonneg 1, a.nonneg 1]
      · rw [d1, d2, wS a' (.inr f')] at h2; dsimp only at h2
        exact glueS (s := 1) (.inl f) (by linarith) (by linarith) (by linarith)
      · rw [d1, d2, wS a (.inr f)] at h2; dsimp only at h2
        exact glueS (s := 2) (.inr f) (by linarith) (by linarith) (by linarith)
      · rw [d2, d2, wS a (.inr f), wS a' (.inr f')] at h2; dsimp only at h2
        linarith [(pos a).1, a'.nonneg 0, a.nonneg 0]
  have hs : ∀ z, ∃ s a, ν s a = z := by
    rintro ⟨z, hz⟩
    obtain ⟨x, rfl⟩ := Quot.exists_rep z
    obtain ⟨y, r, y1, y2, y3⟩ := PillowRel.exists_mem_triangle x
    have e : Pillowcase.mk x = Pillowcase.mk y := Pillowcase.mk_eq_iff.2 r
    change ¬(Pillowcase.mk x).IsCorner at hz
    -- A point of a triangle with given coordinates.
    have key : ∀ s (a : Fin 3 → ℝ), (∀ i, 0 ≤ a i) → a 0 + a 1 + a 2 = 1 → chainDraw s a = y →
        ∃ s a, ν s a = ⟨Pillowcase.mk x, hz⟩ := by
      intro s a a0 as ha
      have lt : ∀ i, a i < 1 := fun i => by
        by_contra hi
        refine hz ?_
        rw [e, ← ha]
        refine hv s a ⟨i, ?_⟩
        have := a0 0
        have := a0 1
        have := a0 2
        obtain rfl | rfl | rfl := (by decide : ∀ i : Fin 3, i = 0 ∨ i = 1 ∨ i = 2) i <;>
          refine ⟨by linarith, fun j hj => ?_⟩ <;>
          obtain rfl | rfl | rfl := (by decide : ∀ i : Fin 3, i = 0 ∨ i = 1 ∨ i = 2) j <;>
          first | exact absurd rfl hj | linarith
      refine ⟨s, Point.ofLt a a0 (by rw [Fin.sum_univ_three]; exact as) lt, Subtype.ext ?_⟩
      rw [hν]
      exact (congrArg _ ha).trans e.symm
    have cons : ∀ {p q r : ℝ}, 0 ≤ p → 0 ≤ q → 0 ≤ r → ∀ i, 0 ≤ (![p, q, r] : Fin 3 → ℝ) i := fun h1 h2 h3 i => by
      fin_cases i <;> assumption
    have sm1 : ∀ p r : ℝ, (![1 - p - r, p, r] : Fin 3 → ℝ) 0 + (![1 - p - r, p, r] : Fin 3 → ℝ) 1 +
        (![1 - p - r, p, r] : Fin 3 → ℝ) 2 = 1 := fun p r => by
      change 1 - p - r + p + r = 1; ring
    have sm2 : ∀ p r : ℝ, (![p, 1 - p - r, r] : Fin 3 → ℝ) 0 + (![p, 1 - p - r, r] : Fin 3 → ℝ) 1 +
        (![p, 1 - p - r, r] : Fin 3 → ℝ) 2 = 1 := fun p r => by
      change p + (1 - p - r) + r = 1; ring
    have ab : ∀ t : ℝ, (|1 - t| = 1 - t ∧ t ≤ 1) ∨ (|1 - t| = t - 1 ∧ 1 ≤ t) := fun t => by
      rcases le_total t 1 with h | h
      · exact .inl ⟨abs_of_nonneg (by linarith), h⟩
      · exact .inr ⟨by rw [abs_of_nonpos (by linarith)]; ring, h⟩
    obtain ⟨x, y⟩ := y
    dsimp only at y1 y2 y3
    rcases le_total y x with h | h
    · -- The triangles 0 and 1.
      have lw : ∀ r : ℝ, lineW ![1 - (x - r) / 2 - r, (x - r) / 2, r] = 1 - |1 - x| := fun r => by
        change 1 - |1 - (x - r) / 2 - r - (x - r) / 2| = _
        rw [show 1 - (x - r) / 2 - r - (x - r) / 2 = 1 - x by ring]
      rcases le_total (1 - |1 - x|) (2 * y) with h' | h'
      · refine key 1 ![1 - (x - (2 * y - (1 - |1 - x|))) / 2 - (2 * y - (1 - |1 - x|)),
          (x - (2 * y - (1 - |1 - x|))) / 2, 2 * y - (1 - |1 - x|)] (cons ?_ ?_ ?_) ?_ ?_
        · rcases ab x with ⟨a, b⟩ | ⟨a, b⟩ <;> rw [a] <;> linarith
        · rcases ab x with ⟨a, b⟩ | ⟨a, b⟩ <;> rw [a] <;> linarith
        · linarith
        · exact sm1 _ _
        · rw [d1, lw]
          refine Prod.ext ?_ ?_
          · change 2 * ((x - (2 * y - (1 - |1 - x|))) / 2) + (2 * y - (1 - |1 - x|)) = x; ring
          · change (1 - |1 - x| + (2 * y - (1 - |1 - x|))) / 2 = y; ring
      · refine key 0 ![1 - (x - ((1 - |1 - x|) - 2 * y)) / 2 - ((1 - |1 - x|) - 2 * y),
          (x - ((1 - |1 - x|) - 2 * y)) / 2, (1 - |1 - x|) - 2 * y] (cons ?_ ?_ ?_) ?_ ?_
        · rcases ab x with ⟨a, b⟩ | ⟨a, b⟩ <;> rw [a] <;> linarith
        · rcases ab x with ⟨a, b⟩ | ⟨a, b⟩ <;> rw [a] <;> linarith
        · linarith
        · exact sm1 _ _
        · rw [d0, lw]
          refine Prod.ext ?_ ?_
          · change 2 * ((x - ((1 - |1 - x|) - 2 * y)) / 2) + ((1 - |1 - x|) - 2 * y) = x; ring
          · change (1 - |1 - x| - ((1 - |1 - x|) - 2 * y)) / 2 = y; ring
    · -- The triangles 2 and 3.
      have lw : ∀ r : ℝ, lineW ![(y - r) / 2, 1 - (y - r) / 2 - r, r] = 1 - |1 - y| := fun r => by
        change 1 - |(y - r) / 2 - (1 - (y - r) / 2 - r)| = _
        rw [show (y - r) / 2 - (1 - (y - r) / 2 - r) = -(1 - y) by ring, abs_neg]
      rcases le_total (1 - |1 - y|) (2 * x) with h' | h'
      · refine key 2 ![(y - (2 * x - (1 - |1 - y|))) / 2,
          1 - (y - (2 * x - (1 - |1 - y|))) / 2 - (2 * x - (1 - |1 - y|)), 2 * x - (1 - |1 - y|)]
            (cons ?_ ?_ ?_) ?_ ?_
        · rcases ab y with ⟨a, b⟩ | ⟨a, b⟩ <;> rw [a] <;> linarith
        · rcases ab y with ⟨a, b⟩ | ⟨a, b⟩ <;> rw [a] <;> linarith
        · linarith
        · exact sm2 _ _
        · rw [d2, lw]
          refine Prod.ext ?_ ?_
          · change (1 - |1 - y| + (2 * x - (1 - |1 - y|))) / 2 = x; ring
          · change 2 * ((y - (2 * x - (1 - |1 - y|))) / 2) + (2 * x - (1 - |1 - y|)) = y; ring
      · refine key 3 ![(y - ((1 - |1 - y|) - 2 * x)) / 2,
          1 - (y - ((1 - |1 - y|) - 2 * x)) / 2 - ((1 - |1 - y|) - 2 * x), (1 - |1 - y|) - 2 * x]
            (cons ?_ ?_ ?_) ?_ ?_
        · rcases ab y with ⟨a, b⟩ | ⟨a, b⟩ <;> rw [a] <;> linarith
        · rcases ab y with ⟨a, b⟩ | ⟨a, b⟩ <;> rw [a] <;> linarith
        · linarith
        · exact sm2 _ _
        · rw [d3, lw]
          refine Prod.ext ?_ ?_
          · change (1 - |1 - y| - ((1 - |1 - y|) - 2 * x)) / 2 = x; ring
          · change 2 * ((y - ((1 - |1 - y|) - 2 * x)) / 2) + ((1 - |1 - y|) - 2 * x) = y; ring
  exact ⟨cD, ν, pν, Glue.chain_isSurf.isMarked (fun s a s' a' => ⟨fib s a s' a', rν.of_rel⟩) hs, rν, hν⟩

end QOU.Core.SimplexGluing
