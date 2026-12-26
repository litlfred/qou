import QOU.Core.AngledGluingSpan
import QOU.Core.CuspLinkCurve

/-!
# Walks around a cusp with a label

Let `a` be a function on the sides of the link triangles with values in an additive commutative group. A walk around a cusp has
as label the sum of `a` over the sides through which it leaves (`LabelReach`). If `a` has opposite values on the two copies of
a side, walks with labels can be composed and reversed. `LabelIdx` are the tiles of the developed link with the label of
a walk that reaches them.

If moreover the sum of `a` around each vertex is zero, the label does not change along steps between tiles at one point of
the plane (`eq_of_labelRel`).

-- Ref: [thurston1978] Ch. 4 (the developing map of a cusp link)
-/

set_option autoImplicit false

namespace QOU.Core.CuspLinkLabel

open QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing QOU.Core.CuspWalk QOU.Core.PlacedTetSides
open QOU.Core.QuaternionPoincare QOU.Core.EdgeCycleDevelop QOU.Core.CuspLinkTriangle
open QOU.Core.CuspLinkTiles QOU.Core.CuspLinkOrient QOU.Core.CuspLinkPoint

variable {n : ℕ} {A : Type*} [AddCommGroup A] (G : Gluing n) (pair : Fin n → Fin 4 → SL2C) (a : Side n → A)

/-- A walk around a cusp, with its holonomy and its label. -/
inductive LabelReach (c₀ : Fin n × Fin 4) : Fin n × Fin 4 → SL2C → A → Prop
  | base : LabelReach c₀ c₀ 1 0
  | step {c : Fin n × Fin 4} {h : SL2C} {b : A} (k : Fin 4) (hk : k ≠ c.2) : LabelReach c₀ c h b →
      LabelReach c₀ ((G.partner c.1 k).1, G.perm c.1 k c.2) (h * (pair c.1 k)⁻¹) (b + a (c.1, c.2, k))

variable {G pair a} {c₀ c₁ c : Fin n × Fin 4} {g h : SL2C} {b b' : A}

theorem LabelReach.toCuspReach (r : LabelReach G pair a c₀ c h b) : CuspReach G pair c₀ c h := by
  induction r with
  | base => exact .base
  | step k hk _ ih => exact .step k hk ih

theorem LabelReach.trans (r : LabelReach G pair a c₀ c₁ g b) (r' : LabelReach G pair a c₁ c h b') :
    LabelReach G pair a c₀ c (g * h) (b + b') := by
  induction r' with
  | base => simpa using r
  | step k hk _ ih => rw [← mul_assoc, ← add_assoc]; exact .step k hk ih

theorem LabelReach.symm (hwf : G.WellFormed) (hpp : ∀ i k, pair (G.partner i k).1 (G.partner i k).2 = (pair i k)⁻¹)
    (ha : ∀ d : Side n, d.2.1 ≠ d.2.2 → a (AngledGluing.cross G d) = -a d) (r : LabelReach G pair a c₀ c h b) :
    LabelReach G pair a c c₀ h⁻¹ (-b) := by
  induction r with
  | base => simpa using (LabelReach.base : LabelReach G pair a c₀ c₀ 1 0)
  | @step c h b k hk _ ih =>
    have hinj := perm_injective hwf c.1 k
    have hk' : (G.partner c.1 k).2 ≠ G.perm c.1 k c.2 := by
      rw [← hwf.2.2.1]; exact fun e => hk (hinj e)
    have s := LabelReach.step (G := G) (pair := pair) (a := a) (c₀ := ((G.partner c.1 k).1, G.perm c.1 k c.2)) _ hk' .base
    simp only at s
    rw [hwf.2.1, hwf.2.2.2.1, hpp, inv_inv, one_mul, zero_add] at s
    have e := ha (c.1, c.2, k) hk.symm
    simp only [AngledGluing.cross] at e
    rw [hwf.2.2.1] at e
    rw [e] at s
    have := s.trans ih
    rwa [← neg_add_rev, show pair c.1 k * h⁻¹ = (h * (pair c.1 k)⁻¹)⁻¹ by rw [mul_inv_rev, inv_inv]] at this

variable (G pair a c₀) in
/-- The tiles with the label of a walk that reaches them. -/
abbrev LabelIdx := {p : LinkIdx G pair c₀ × A // LabelReach G pair a c₀ p.1.1.1 p.1.1.2 p.2}

/-- The labelled tile across a side. -/
def labelCross (j : LabelIdx G pair a c₀) (k : Fin 4) (hk : k ≠ j.1.1.1.1.2) : LabelIdx G pair a c₀ :=
  ⟨(linkCross j.1.1 k hk, j.1.2 + a (j.1.1.1.1.1, j.1.1.1.1.2, k)), .step k hk j.2⟩

variable (W : Fin n × Fin 4 → ℂ × ℂ) (g₀ : SL2C)

/-- One crossing between two labelled tiles that contain `y`. -/
def labelStep (y : ℂ) (j j' : LabelIdx G pair a c₀) : Prop :=
  y ∈ linkTile W g₀ j.1.1 ∧ y ∈ linkTile W g₀ j'.1.1 ∧ ∃ k, ∃ hk : k ≠ j.1.1.1.1.2, j' = labelCross j k hk

/-- Joined by crossings through tiles that contain `y`. -/
def labelRel (y : ℂ) : LabelIdx G pair a c₀ → LabelIdx G pair a c₀ → Prop := Relation.EqvGen (labelStep W g₀ y)

theorem labelRel.toLinkRel {y : ℂ} {j j' : LabelIdx G pair a c₀} (r : labelRel W g₀ y j j') :
    linkRel W g₀ y j.1.1 j'.1.1 := by
  induction r with
  | rel _ _ h => obtain ⟨h1, h2, k, hk, rfl⟩ := h; exact .rel _ _ ⟨h1, h2, k, hk, rfl⟩
  | refl => exact .refl _
  | symm _ _ _ ih => exact .symm _ _ ih
  | trans _ _ _ _ _ i1 i2 => exact .trans _ _ _ i1 i2

theorem linkCross_congr' {j j' : LinkIdx G pair c₀} {k k' : Fin 4} (hk : k ≠ j.1.1.2) (hk' : k' ≠ j'.1.1.2)
    (h1 : j = j') (h2 : k = k') : linkCross j k hk = linkCross j' k' hk' := by
  subst h1; subst h2; rfl

theorem labelCross_back (hwf : G.WellFormed) (hpp : ∀ i k, pair (G.partner i k).1 (G.partner i k).2 = (pair i k)⁻¹)
    (ha : ∀ d : Side n, d.2.1 ≠ d.2.2 → a (AngledGluing.cross G d) = -a d) (j : LabelIdx G pair a c₀) (k : Fin 4)
    (hk : k ≠ j.1.1.1.1.2) : ∃ hk', labelCross (labelCross j k hk) (G.partner j.1.1.1.1.1 k).2 hk' = j := by
  have hinj := perm_injective hwf j.1.1.1.1.1 k
  have hk' : (G.partner j.1.1.1.1.1 k).2 ≠ (linkCross j.1.1 k hk).1.1.2 := by
    rw [← hwf.2.2.1]; exact fun e => hk (hinj e)
  refine ⟨hk', Subtype.ext (Prod.ext (linkCross_back hwf hpp j.1.1 k hk hk') ?_)⟩
  have e := ha (j.1.1.1.1.1, j.1.1.1.1.2, k) hk.symm
  simp only [AngledGluing.cross] at e
  rw [hwf.2.2.1] at e
  change j.1.2 + a (j.1.1.1.1.1, j.1.1.1.1.2, k) + a ((G.partner j.1.1.1.1.1 k).1, G.perm _ k _, (G.partner _ k).2) = _
  rw [e, add_neg_cancel_right]

theorem labelStep.symm (hwf : G.WellFormed) (hpp : ∀ i k, pair (G.partner i k).1 (G.partner i k).2 = (pair i k)⁻¹)
    (ha : ∀ d : Side n, d.2.1 ≠ d.2.2 → a (AngledGluing.cross G d) = -a d) {y : ℂ} {j j' : LabelIdx G pair a c₀}
    (s : labelStep W g₀ y j j') : labelStep W g₀ y j' j := by
  obtain ⟨h1, h2, k, hk, rfl⟩ := s
  obtain ⟨hk', e⟩ := labelCross_back hwf hpp ha j k hk
  exact ⟨h2, h1, _, hk', e.symm⟩

/-- A relation of tiles lifts to the labels. -/
theorem exists_labelRel (hwf : G.WellFormed) (hpp : ∀ i k, pair (G.partner i k).1 (G.partner i k).2 = (pair i k)⁻¹)
    {y : ℂ} {j j' : LinkIdx G pair c₀}
    (r : linkRel W g₀ y j j') : (∀ u : LabelIdx G pair a c₀, u.1.1 = j → ∃ u', labelRel W g₀ y u u' ∧ u'.1.1 = j') ∧
      ∀ u : LabelIdx G pair a c₀, u.1.1 = j' → ∃ u', labelRel W g₀ y u u' ∧ u'.1.1 = j := by
  have fwd : ∀ {j j' : LinkIdx G pair c₀}, linkStep W g₀ y j j' → ∀ u : LabelIdx G pair a c₀, u.1.1 = j →
      ∃ u', labelRel W g₀ y u u' ∧ u'.1.1 = j' := by
    rintro j _ ⟨h1, h2, k, hk, rfl⟩ u rfl
    exact ⟨labelCross u k hk, .rel _ _ ⟨h1, h2, k, hk, rfl⟩, rfl⟩
  induction r with
  | rel j j' h =>
    refine ⟨fwd h, fwd ?_⟩
    obtain ⟨k, hk, e⟩ := linkStep_back W g₀ hwf hpp h
    exact ⟨h.2.1, h.1, k, hk, e⟩
  | refl => exact ⟨fun u hu => ⟨u, .refl _, hu⟩, fun u hu => ⟨u, .refl _, hu⟩⟩
  | symm _ _ _ ih => exact ⟨ih.2, ih.1⟩
  | trans _ _ _ _ _ i1 i2 =>
    refine ⟨fun u hu => ?_, fun u hu => ?_⟩
    · obtain ⟨u1, r1, h1⟩ := i1.1 u hu
      obtain ⟨u2, r2, h2⟩ := i2.1 u1 h1
      exact ⟨u2, .trans _ _ _ r1 r2, h2⟩
    · obtain ⟨u1, r1, h1⟩ := i2.2 u hu
      obtain ⟨u2, r2, h2⟩ := i1.2 u1 h1
      exact ⟨u2, .trans _ _ _ r1 r2, h2⟩

/-- **The weights of a point of a tile.** -/
theorem exists_weight {j : LinkIdx G pair c₀} (ho : LinkOriented W g₀ j) {y : ℂ} (hy : y ∈ linkTile W g₀ j) :
    ∃ x, IsWeight j.1.1.2 x ∧ linkPoint W g₀ j x = y := by
  have hc : ∀ m : Fin 4, linkEdge m (linkCorners m).2.2 = ((linkCorners m).1, (linkCorners m).2.1) := by decide
  have hd' : ∀ m k : Fin 4, k ≠ m → k = (linkCorners m).1 ∨ k = (linkCorners m).2.1 ∨ k = (linkCorners m).2.2 := by decide
  have hne : ∀ m : Fin 4, (linkCorners m).1 ≠ (linkCorners m).2.1 ∧ (linkCorners m).1 ≠ (linkCorners m).2.2 ∧
    (linkCorners m).2.1 ≠ (linkCorners m).2.2 := by decide
  obtain ⟨n1, n2, n3⟩ := linkCorners_ne j.1.1.2
  obtain ⟨m1, m2, m3⟩ := hne j.1.1.2
  replace hd' := hd' j.1.1.2
  unfold LinkOriented at ho
  obtain ⟨h1, h2, h3⟩ := hy
  have hs := PlaneTriangle.side_sum (linkVertex W g₀ j (linkCorners j.1.1.2).1) (linkVertex W g₀ j (linkCorners j.1.1.2).2.1)
    (linkVertex W g₀ j (linkCorners j.1.1.2).2.2) y
  have hsum := fun x : Fin 4 → ℝ => sum_link x j.1.1.2 _ n3
  have hpt := fun (x : Fin 4 → ℝ) h h' => linkPoint_eq W g₀ (j := j) (x := x) h h' _ n3
  rw [hc] at hsum hpt
  generalize linkVertex W g₀ j (linkCorners j.1.1.2).1 = p at *
  generalize linkVertex W g₀ j (linkCorners j.1.1.2).2.1 = q at *
  generalize linkVertex W g₀ j (linkCorners j.1.1.2).2.2 = r at *
  generalize (linkCorners j.1.1.2).1 = u at *
  generalize (linkCorners j.1.1.2).2.1 = v at *
  generalize (linkCorners j.1.1.2).2.2 = w at *
  generalize hD : PlaneTriangle.cross (q - p) (r - p) = D at *
  replace hsum : ∀ x : Fin 4 → ℝ, ∑ k, x k = x j.1.1.2 + (x u + x v + x w) := hsum
  replace hpt : ∀ x : Fin 4 → ℝ, x j.1.1.2 = 0 → ∑ k, x k = 1 → linkPoint W g₀ j x = p + (x v : ℂ) * (q - p) + (x w : ℂ) * (r - p) := hpt
  let x : Fin 4 → ℝ := fun k => if k = u then PlaneTriangle.cross (r - q) (y - q) / D else if k = v then
    PlaneTriangle.cross (p - r) (y - r) / D else if k = w then PlaneTriangle.cross (q - p) (y - p) / D else 0
  have xu : x u = PlaneTriangle.cross (r - q) (y - q) / D := if_pos rfl
  have xv : x v = PlaneTriangle.cross (p - r) (y - r) / D := (if_neg m1.symm).trans (if_pos rfl)
  have xw : x w = PlaneTriangle.cross (q - p) (y - p) / D := 
    (if_neg m2.symm).trans ((if_neg m3.symm).trans (if_pos rfl))
  have xm : x j.1.1.2 = 0 := (if_neg n1.symm).trans ((if_neg n2.symm).trans (if_neg n3.symm))
  have x1 : ∑ k, x k = 1 := by
    rw [hsum, xm, xu, xv, xw, zero_add, ← add_div, ← add_div, div_eq_one_iff_eq ho.ne', ← hs]
    ring
  refine ⟨x, ⟨fun k => ?_, xm, x1⟩, ?_⟩
  · obtain rfl | hk := eq_or_ne k j.1.1.2
    · rw [xm]
    · obtain rfl | rfl | rfl := hd' k hk
      · rw [xu]; positivity
      · rw [xv]; positivity
      · rw [xw]; positivity
  · rw [hpt x xm x1, xv, xw]
    have hD0 : (D : ℂ) ≠ 0 := by exact_mod_cast ho.ne'
    push_cast
    field_simp
    rw [← hD]
    apply Complex.ext <;> simp [PlaneTriangle.cross] <;> ring

end QOU.Core.CuspLinkLabel
