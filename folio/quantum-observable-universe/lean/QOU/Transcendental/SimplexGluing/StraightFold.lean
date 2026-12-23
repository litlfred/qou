import QOU.Core.RowTable
import QOU.Transcendental.SimplexGluing.StraightDrawing

/-!
# SimplexGluing: the folding of the last row, on the pillowcase

* `straight_fold_iff`: draw the last row by `straightDraw`. The triangles `0` and `2`, and `1` and `3`, are folded
  onto each other. The equivalence relation that this generates is the folding of the strips of `isFan_pillow`.

Archimedean step: T3 `straight_fold_iff`
-/

set_option autoImplicit false

open Set

namespace QOU.Core.SimplexGluing

open Point

/-- **The folding of the four triangles is the folding of the strips.** -/
theorem straight_fold_iff : IsClosed {z : Pillowcase ℝ | z.IsCorner} ∧ ∀ z z' : OpenPillow,
    Relation.EqvGen (fun z z' : OpenPillow => ∃ s, ∃ a : Point (Fin 3) ℝ 2,
      z.1 = Pillowcase.mk (straightDraw s a.coord) ∧
      z'.1 = Pillowcase.mk (straightDraw (foldφ₁ false s) (a.map (foldτ₁ false s)).coord)) z z' ↔
        isFan_pillow.1.fold z.1 z'.1 := by
  refine ⟨pillow_topology.2.2.2, ?_⟩
  obtain ⟨hF, -, circ⟩ := isFan_pillow
  have three : ∀ j : Fin 3, j = 0 ∨ j = 1 ∨ j = 2 := by decide
  let sw : Equiv.Perm (Fin 3) := Equiv.swap 1 2
  have ss : ∀ a : Point (Fin 3) ℝ 2, (a.map sw).map sw = a := fun a =>
    Point.ext (funext fun i => congrArg a.coord (by revert i; decide))
  set r : OpenPillow → OpenPillow → Prop := fun z z' => ∃ s, ∃ a : Point (Fin 3) ℝ 2,
    z.1 = Pillowcase.mk (straightDraw s a.coord) ∧
      z'.1 = Pillowcase.mk (straightDraw (foldφ₁ false s) (a.map (foldτ₁ false s)).coord) with hr
  -- The first strip of a pair, by its second coordinate.
  have eT : ∀ j u X, stripE (j, true) u X = Pillowcase.mk ((stripC j u - stripW j u X) / 2, stripW j u X) :=
    fun j u X => by
      change Pillowcase.mk ((stripC j u - stripW j u X) / 2, stripC j u - 2 * ((stripC j u - stripW j u X) / 2)) = _
      exact congrArg _ (Prod.ext rfl (by dsimp only; ring))
  have eF : ∀ j u X, stripE (j, false) u X = Pillowcase.mk (partner (stripC j u) (stripW j u X),
    stripC j u - 2 * partner (stripC j u) (stripW j u X)) := fun j u X => rfl
  have sum : ∀ a : Point (Fin 3) ℝ 2, a.coord 0 + a.coord 1 + a.coord 2 = 1 := fun a => by
    rw [← Fin.sum_univ_three]; exact a.sum_eq
  -- A point with given line and place.
  have slv : ∀ c w : ℝ, 0 ≤ c → c ≤ 3 → w ≤ c / 3 → -c ≤ w → c - 2 ≤ w → ∃ j u X, 0 ≤ u ∧ u ≤ 1 ∧ 0 ≤ X ∧ X ≤ 1 ∧
      stripC j u = c ∧ stripW j u X = w := by
    intro c w c0 c3 h1 h2 h3
    have lin : ∀ e k : ℝ, e ≤ w → w ≤ k → ∃ X, 0 ≤ X ∧ X ≤ 1 ∧ (1 - X) * k + X * e = w := fun e k a b => by
      rcases (a.trans b).eq_or_lt with h | h
      · exact ⟨0, le_rfl, zero_le_one, by linarith⟩
      · have p : 0 < k - e := by linarith
        refine ⟨(k - w) / (k - e), div_nonneg (by linarith) p.le, (div_le_one p).2 (by linarith), ?_⟩
        have := div_mul_cancel₀ (k - w) p.ne'
        linarith
    rcases le_total c 1 with h | h
    · obtain ⟨X, a, b, e⟩ := lin (-c) (c / 3) h2 h1
      exact ⟨0, c, X, c0, h, a, b, rfl, e⟩
    · rcases le_total c 2 with h' | h'
      · obtain ⟨X, a, b, e⟩ := lin (-(2 - c)) (c / 3) (by linarith) h1
        have hc : stripC 1 (2 - c) = c := by change 2 - (2 - c) = c; ring
        exact ⟨1, 2 - c, X, by linarith, by linarith, a, b, hc, by unfold stripW; rw [hc]; exact e⟩
      · obtain ⟨X, a, b, e⟩ := lin (c - 2) (c / 3) h3 h1
        have hc : stripC 2 (c - 2) = c := by change 2 + (c - 2) = c; ring
        exact ⟨2, c - 2, X, by linarith, by linarith, a, b, hc, by unfold stripW; rw [hc]; exact e⟩
  -- The two triangles of a pair lie on the two strips of a pair.
  have A0 : ∀ a : Point (Fin 3) ℝ 2, hF.fold (Pillowcase.mk (straightDraw 0 a.coord))
      (Pillowcase.mk (straightDraw 2 (a.map sw).coord)) := by
    intro a
    have as := sum a
    have a0 := a.nonneg 0
    have a1 := a.nonneg 1
    have a2 := a.nonneg 2
    obtain ⟨j, u, X, h0, h1, x0, x1, hc, hw⟩ := slv (2 * a.coord 0 + 3 * a.coord 1) (a.coord 1) (by linarith)
      (by linarith) (by linarith) (by linarith) (by linarith)
    refine .inr ⟨(j, true), (j, false), u, X, h0, h1, x0, x1, ?_, ?_, .inr (.inr fun _ _ _ => rfl)⟩
    · rw [eT, hc, hw]
      exact congrArg _ (Prod.ext (by change _ = a.coord 0 + a.coord 1; dsimp only; ring) rfl)
    · rw [eF, hc, hw]; rfl
  have A1 : ∀ a : Point (Fin 3) ℝ 2, hF.fold (Pillowcase.mk (straightDraw 1 a.coord))
      (Pillowcase.mk (straightDraw 3 (a.map sw).coord)) := by
    intro a
    have as := sum a
    have a0 := a.nonneg 0
    have a1 := a.nonneg 1
    have a2 := a.nonneg 2
    obtain ⟨j, u, X, h0, h1, x0, x1, hc, hw⟩ := slv (2 * a.coord 0 + a.coord 1) (-a.coord 1) (by linarith)
      (by linarith) (by linarith) (by linarith) (by linarith)
    refine .inr ⟨(j, true), (j, false), u, X, h0, h1, x0, x1, ?_, ?_, .inr (.inr fun _ _ _ => rfl)⟩
    · rw [eT, hc, hw]
      refine Pillowcase.mk_eq_iff.2 ⟨1, 0, .inr ⟨?_, ?_⟩⟩
      · change 2 * a.coord 2 + a.coord 0 + a.coord 1 = _; dsimp only; push_cast; linarith
      · change a.coord 1 = - -a.coord 1 + _; push_cast; ring
    · rw [eF, hc, hw]; rfl
  have rF : ∀ z z', r z z' → hF.fold z.1 z'.1 := by
    rintro z z' ⟨s, a, e, e'⟩
    rw [e, e']
    rcases (by decide : ∀ s : Fin 4, s = 0 ∨ s = 1 ∨ s = 2 ∨ s = 3) s with rfl | rfl | rfl | rfl
    · exact A0 a
    · exact A1 a
    · have := A0 (a.map sw); rw [ss] at this; exact hF.fold.symm' this
    · have := A1 (a.map sw); rw [ss] at this; exact hF.fold.symm' this
  -- The two strips of a pair are drawn by two triangles.
  have B : ∀ j u X, 0 ≤ u → u ≤ 1 → 0 ≤ X → X ≤ 1 → ∀ z z' : OpenPillow, z.1 = stripE (j, true) u X →
      z'.1 = stripE (j, false) u X → r z z' := by
    intro j u X h0 h1 x0 x1 z z' e e'
    have hb : stripW j u X ≤ stripC j u / 3 ∧ -stripC j u ≤ stripW j u X ∧ stripC j u - 2 ≤ stripW j u X := by
      unfold stripW
      rcases three j with rfl | rfl | rfl
      · change (1 - X) * (u / 3) + X * -u ≤ u / 3 ∧ -u ≤ (1 - X) * (u / 3) + X * -u ∧ u - 2 ≤ (1 - X) * (u / 3) + X * -u
        refine ⟨?_, ?_, ?_⟩ <;> nlinarith
      · change (1 - X) * ((2 - u) / 3) + X * -u ≤ (2 - u) / 3 ∧ -(2 - u) ≤ (1 - X) * ((2 - u) / 3) + X * -u ∧
          2 - u - 2 ≤ (1 - X) * ((2 - u) / 3) + X * -u
        refine ⟨?_, ?_, ?_⟩ <;> nlinarith
      · change (1 - X) * ((2 + u) / 3) + X * u ≤ (2 + u) / 3 ∧ -(2 + u) ≤ (1 - X) * ((2 + u) / 3) + X * u ∧
          2 + u - 2 ≤ (1 - X) * ((2 + u) / 3) + X * u
        refine ⟨?_, ?_, ?_⟩ <;> nlinarith
    rw [eT] at e
    rw [eF] at e'
    generalize stripW j u X = w at e e' hb
    generalize stripC j u = c at e e' hb
    obtain ⟨b1, b2, b3⟩ := hb
    have nc : ∀ m n : ℤ, (c - w) / 2 = m → w = n → False := fun m n h h' =>
      z.2 (by rw [e]; exact ⟨m, n, congrArg _ (Prod.ext h h')⟩)
    -- A point of the triangle with given coordinates.
    have pt : ∀ t : Fin 3 → ℝ, (∀ i, 0 ≤ t i) → t 0 + t 1 + t 2 = 1 → (∀ i, t i ≠ 1) →
        ∃ a : Point (Fin 3) ℝ 2, a.coord = t := fun t t0 ts tn =>
      ⟨Point.ofLt t t0 (by rw [Fin.sum_univ_three]; exact ts) (fun i => lt_of_le_of_ne (by
        have := t0 0; have := t0 1; have := t0 2
        rcases three i with rfl | rfl | rfl <;> linarith) (tn i)), rfl⟩
    rcases le_total 0 w with hw | hw
    · obtain ⟨a, ha⟩ := pt ![(c - 3 * w) / 2, w, 1 - (c - w) / 2]
        (fun i => by
          rcases three i with rfl | rfl | rfl
          · change 0 ≤ (c - 3 * w) / 2; linarith
          · exact hw
          · change 0 ≤ 1 - (c - w) / 2; linarith)
        (by change (c - 3 * w) / 2 + w + (1 - (c - w) / 2) = 1; ring)
        (fun i h => by
          rcases three i with rfl | rfl | rfl
          · change (c - 3 * w) / 2 = 1 at h
            exact nc 1 0 (by push_cast; linarith) (by push_cast; linarith)
          · change w = 1 at h
            exact nc 1 1 (by push_cast; linarith) (by push_cast; linarith)
          · change 1 - (c - w) / 2 = 1 at h
            exact nc 0 0 (by push_cast; linarith) (by push_cast; linarith))
      refine ⟨0, a, e.trans (congrArg _ ?_), e'.trans (congrArg _ ?_)⟩
      · rw [ha]
        exact Prod.ext (by change _ = (c - 3 * w) / 2 + w; dsimp only; ring) rfl
      · change _ = straightDraw 2 (a.coord ∘ sw)
        rw [ha]
        change _ = (partner (2 * ((c - 3 * w) / 2) + 3 * w) w,
          2 * ((c - 3 * w) / 2) + 3 * w - 2 * partner (2 * ((c - 3 * w) / 2) + 3 * w) w)
        rw [show 2 * ((c - 3 * w) / 2) + 3 * w = c by ring]
    · obtain ⟨a, ha⟩ := pt ![(c + w) / 2, -w, 1 - (c - w) / 2]
        (fun i => by
          rcases three i with rfl | rfl | rfl
          · change 0 ≤ (c + w) / 2; linarith
          · change 0 ≤ -w; linarith
          · change 0 ≤ 1 - (c - w) / 2; linarith)
        (by change (c + w) / 2 + -w + (1 - (c - w) / 2) = 1; ring)
        (fun i h => by
          rcases three i with rfl | rfl | rfl
          · change (c + w) / 2 = 1 at h
            exact nc 1 0 (by push_cast; linarith) (by push_cast; linarith)
          · change -w = 1 at h
            exact nc 1 (-1) (by push_cast; linarith) (by push_cast; linarith)
          · change 1 - (c - w) / 2 = 1 at h
            exact nc 0 0 (by push_cast; linarith) (by push_cast; linarith))
      refine ⟨1, a, e.trans (Pillowcase.mk_eq_iff.2 ?_), e'.trans (congrArg _ ?_)⟩
      · rw [ha]
        refine ⟨1, 0, .inr ⟨?_, ?_⟩⟩
        · change 2 * (1 - (c - w) / 2) + (c + w) / 2 + -w = _; dsimp only; push_cast; ring
        · change -w = _; dsimp only; push_cast; ring
      · change _ = straightDraw 3 (a.coord ∘ sw)
        rw [ha]
        change _ = (partner (2 * ((c + w) / 2) + -w) (- -w),
          2 * ((c + w) / 2) + -w - 2 * partner (2 * ((c + w) / 2) + -w) (- -w))
        rw [show 2 * ((c + w) / 2) + -w = c by ring, neg_neg]
  have B' : ∀ (i : Fin 3 × Bool) u X, 0 ≤ u → u ≤ 1 → 0 ≤ X → X ≤ 1 → ∀ z z' : OpenPillow, z.1 = stripE i u X →
      z'.1 = stripE (i.1, !i.2) u X → Relation.EqvGen r z z' := by
    rintro ⟨j, s⟩ u X h0 h1 x0 x1 z z' e e'
    cases s
    · exact .symm _ _ (.rel _ _ (B j u X h0 h1 x0 x1 z' z e' e))
    · exact .rel _ _ (B j u X h0 h1 x0 x1 z z' e e')
  intro z z'
  constructor
  · intro h
    induction h with
    | rel _ _ h => exact rF _ _ h
    | refl => exact hF.fold.refl' _
    | symm _ _ _ ih => exact hF.fold.symm' ih
    | trans _ _ _ _ _ ih ih' => exact hF.fold.trans' ih ih'
  · rintro (⟨c, -⟩ | ⟨i, i', u, X, h0, h1, x0, x1, e, e', p⟩)
    · exact absurd c z.2
    rcases p with rfl | p | p
    · -- The ends of the strips of one curve follow each other in a circle.
      have hu : ¬(u = 0 ∨ u = 1) := fun hu => z.2 (by
        rw [← e]; exact (hF.corner i u 1 h0 h1 zero_le_one le_rfl).2 (.inr ⟨hu, rfl⟩))
      have hn : ∀ i, ¬(stripE i u 1).IsCorner := fun i hc =>
        ((hF.corner i u 1 h0 h1 zero_le_one le_rfl).1 hc).elim (fun d => hu (hF.dead_end _ _ d)) fun h => hu h.1
      let P : Fin 3 × Bool → OpenPillow := fun i => ⟨stripE i u 1, hn i⟩
      obtain ⟨e1, e2, e3⟩ := circ u h0 h1
      have f1 : P (0, false) = P (1, false) := Subtype.ext e1
      have f2 : P (1, true) = P (2, true) := Subtype.ext e2
      have f3 : P (2, false) = P (0, true) := Subtype.ext e3
      have g : ∀ j, Relation.EqvGen r (P (j, true)) (P (j, false)) := fun j =>
        B' (j, true) u 1 h0 h1 zero_le_one le_rfl _ _ rfl rfl
      have g0 := g 0
      have g1 := (f1 ▸ g0).trans _ _ _ (.symm _ _ (g 1))
      have g2 := (f2 ▸ g1).trans _ _ _ (g 2)
      have all : ∀ i, Relation.EqvGen r (P (0, true)) (P i) := by
        rintro ⟨j, s⟩
        rcases three j with rfl | rfl | rfl <;> cases s
        · exact g0
        · exact .refl _
        · exact f1 ▸ g0
        · exact g1
        · exact g2
        · exact f2 ▸ g1
      have hz : z = P i := Subtype.ext e.symm
      have hz' : z' = P i' := Subtype.ext e'.symm
      rw [hz, hz']
      exact .trans _ _ _ (.symm _ _ (all i)) (all i')
    · have : z = z' := Subtype.ext (by rw [← e, ← e']; exact p X x0 x1)
      rw [this]; exact .refl _
    · exact B' i u X h0 h1 x0 x1 z z' e.symm (by rw [← e']; exact (p X x0 x1).symm)

end QOU.Core.SimplexGluing
