import QOU.Core.FlipDrawing
import QOU.Transcendental.SimplexGluing.ChainDrawing
import QOU.Transcendental.SimplexGluing.PillowFlip

/-!
# SimplexGluing: one crossing is a shear of the pillowcase

The three flips of a crossing take a row of four triangles to a row of four triangles.

* `exists_crossing`: if the first row is drawn on the pillowcase by `chainDraw`, then after an isotopy the last row is
  drawn by `chainDraw` followed by the shear `(x, y) ↦ (x, y - x)`. The row after the first flip needs no isotopy, and
  its two new triangles have straight sides.

Archimedean step: T3 `exists_crossing`
-/

set_option autoImplicit false

open Set

namespace QOU.Core.SimplexGluing

open Point

/-- The row after the first flip. -/
noncomputable def flipDraw₁ (s : Fin 4) (a : Fin 3 → ℝ) : ℝ × ℝ :=
  ![(a 0 + a 1, a 1), (2 * a 2 + a 0 + a 1, a 1), chainDraw 2 a, chainDraw 3 a] s

/-- The row after the second flip. -/
noncomputable def flipDraw₂ (s : Fin 4) (a : Fin 3 → ℝ) : ℝ × ℝ :=
  ![(a 1 + a 2, 2 * a 0 + a 2), (2 * a 2 + a 0 + a 1, a 1),
    ((1 - |a 2 - a 0| + a 1) / 2, 2 - (1 - |a 2 - a 0| + a 1) / 2 - (2 * a 2 + a 1)),
    ((lineW a - a 2) / 2, 2 - (lineW a - a 2) / 2 - (2 * a 1 + a 2))] s

/-- **One crossing is a shear.** -/
theorem exists_crossing {Z : Type*} {ν M₁ M₂ M₃ : Fin 4 → Point (Fin 3) ℝ 2 → Z} {q₀ q₁ q₂ : Point (Fin 4) ℝ 2 → Z}
    (h₀ : FlipMaps 0 1 q₀ ν M₁)
    (h₁ : FlipMaps 2 0 q₁ (fun s (a : Point (Fin 3) ℝ 2) => M₁ s (a.map (Glue.blockρ false 0 s))) M₂)
    (h₂ : FlipMaps 1 0 q₂ (fun s (a : Point (Fin 3) ℝ 2) => M₂ s (a.map (Glue.blockρ false 1 s))) M₃)
    (f₀ : ∀ p p', foot p = foot p' → q₀ p = q₀ p') (f₁ : ∀ p p', foot p = foot p' → q₁ p = q₁ p')
    (f₂ : ∀ p p', foot p = foot p' → q₂ p = q₂ p') {h : Z → OpenPillow}
    (hν : ∀ s (a : Point (Fin 3) ℝ 2), (h (ν s a)).1 = Pillowcase.mk (chainDraw s a.coord)) :
    (∀ s (a : Point (Fin 3) ℝ 2), (h (M₁ s a)).1 = Pillowcase.mk (flipDraw₁ s a.coord)) ∧
      ∃ W : OpenPillow ≃ OpenPillow, Continuous W ∧ Continuous W.symm ∧ IsotopicMaps (id : OpenPillow → OpenPillow) W ∧
        (∀ s (a : Point (Fin 3) ℝ 2), (W (h (M₂ s a))).1 = Pillowcase.mk (flipDraw₂ s a.coord)) ∧
        ∀ s (a : Point (Fin 3) ℝ 2), (W (h (M₃ s (a.map (Glue.blockρ false 2 s))))).1 =
          Pillowcase.mk ((chainDraw s a.coord).1, (chainDraw s a.coord).2 - (chainDraw s a.coord).1) := by
  have sum : ∀ a : Point (Fin 3) ℝ 2, a.coord 0 + a.coord 1 + a.coord 2 = 1 := fun a => by
    rw [← Fin.sum_univ_three]; exact a.sum_eq
  have four : ∀ s : Fin 4, s = 0 ∨ s = 1 ∨ s = 2 ∨ s = 3 := by decide
  have d0 : ∀ a, chainDraw 0 a = (2 * a 1 + a 2, (lineW a - a 2) / 2) := fun _ => rfl
  have d1 : ∀ a, chainDraw 1 a = (2 * a 1 + a 2, (lineW a + a 2) / 2) := fun _ => rfl
  have d2 : ∀ a, chainDraw 2 a = ((lineW a + a 2) / 2, 2 * a 0 + a 2) := fun _ => rfl
  have d3 : ∀ a, chainDraw 3 a = ((lineW a - a 2) / 2, 2 * a 0 + a 2) := fun _ => rfl
  -- The square of the first and of the third flip.
  let σ : (Fin 4 → ℝ) → ℝ × ℝ := fun p => (2 * p 1 + p 2 + p 3, (1 - |p 0 - p 1| + p 3 - p 2) / 2)
  have hσ : ∀ (p : Fin 4 → ℝ) (m : ℝ), σ ![p 0 + m, p 1 + m, p 2 - m, p 3 - m] = σ p := fun p m => by
    change (2 * (p 1 + m) + (p 2 - m) + (p 3 - m), (1 - |p 0 + m - (p 1 + m)| + (p 3 - m) - (p 2 - m)) / 2) = σ p
    rw [add_sub_add_right_eq_sub]
    exact Prod.ext (by change _ = 2 * p 1 + p 2 + p 3; ring)
      (by change _ = (1 - |p 0 - p 1| + p 3 - p 2) / 2; ring)
  have ab0 : ∀ {x : ℝ}, 0 ≤ x → |x - 0| = x := fun h => by rw [sub_zero, abs_of_nonneg h]
  have ab1 : ∀ {x : ℝ}, 0 ≤ x → |0 - x| = x := fun h => by rw [zero_sub, abs_neg, abs_of_nonneg h]
  -- The first flip.
  have c1 := h₀.drawn f₀ (fun z => (h z).1) (σ := fun p => Pillowcase.mk (σ p.coord))
    (fun p => congrArg _ (by rw [foot_coord]; exact hσ _ _)) (fun a => (hν 0 a).trans (congrArg _ (by
      rw [d0]
      exact Prod.ext (by change _ = 2 * a.coord 1 + a.coord 2 + 0; ring)
        (by change _ = (1 - |a.coord 0 - a.coord 1| + 0 - a.coord 2) / 2; rw [lineW]; ring))))
    (fun a => (hν 1 a).trans (congrArg _ (by
      rw [(face_coords a).1, d1]
      exact Prod.ext (by change _ = 2 * a.coord 1 + 0 + a.coord 2; ring)
        (by change _ = (1 - |a.coord 0 - a.coord 1| + a.coord 2 - 0) / 2; rw [lineW]; ring))))
  have m1 : ∀ s (a : Point (Fin 3) ℝ 2), (h (M₁ s a)).1 = Pillowcase.mk (flipDraw₁ s a.coord) := by
    intro s a
    have as := sum a
    rcases four s with rfl | rfl | rfl | rfl
    · refine (c1.1 a).trans (congrArg _ ?_)
      rw [(face_coords a).2.1]
      refine Prod.ext ?_ ?_
      · change 2 * 0 + a.coord 0 + a.coord 1 = a.coord 0 + a.coord 1; ring
      · change (1 - |a.coord 2 - 0| + a.coord 1 - a.coord 0) / 2 = a.coord 1
        rw [ab0 (a.nonneg 2)]; linarith
    · refine (c1.2 a).trans (congrArg _ ?_)
      rw [(face_coords a).2.2]
      refine Prod.ext rfl ?_
      change (1 - |0 - a.coord 2| + a.coord 1 - a.coord 0) / 2 = a.coord 1
      rw [ab1 (a.nonneg 2)]; linarith
    · rw [h₀.other 2 a (by decide) (by decide)]; exact hν 2 a
    · rw [h₀.other 3 a (by decide) (by decide)]; exact hν 3 a
  refine ⟨m1, ?_⟩
  obtain ⟨W, cW, cW', iW, W1, W2⟩ := exists_pillow_flip
  -- `trapMap` in its two parts.
  have mw : ∀ y : ℝ, min y (2 - y) = 1 - |y - 1| := fun y => by
    rcases le_total y 1 with h | h
    · rw [min_eq_left (by linarith), abs_of_nonpos (by linarith)]; ring
    · rw [min_eq_right (by linarith), abs_of_nonneg (by linarith)]; ring
  have tC : ∀ {x y : ℝ}, x ≤ 1 - |y - 1| → trapMap (x, y) = ((1 - |y - 1| + x) / 2, y) := fun {x y} hx => by
    have h1 := hx
    rw [← mw] at h1
    have h2 := h1.trans (min_le_left _ _)
    refine Prod.ext ?_ (max_eq_left (by dsimp only; linarith))
    change (x + max x (min y (2 - y))) / 2 = _
    rw [max_eq_right h1, mw, add_comm]
  have tB : ∀ {x y : ℝ}, y ≤ x → trapMap (x, y) = (x, (x + y) / 2) := fun {x y} hx => by
    have h1 : min y (2 - y) ≤ x := (min_le_left _ _).trans hx
    refine Prod.ext ?_ (max_eq_right (by dsimp only; linarith))
    change (x + max x (min y (2 - y))) / 2 = x
    rw [max_eq_left h1]; ring
  have width : ∀ {x y z : ℝ}, 0 ≤ x → 0 ≤ y → 0 ≤ z → x + y + z = 1 → z ≤ 1 - |x - y| := fun {x y z} hx hy hz e => by
    rcases abs_cases (x - y) with ⟨h, -⟩ | ⟨h, -⟩ <;> rw [h] <;> linarith
  -- The second flip.
  have hτ : ∀ (p : Fin 4 → ℝ) (m : ℝ), (p 1 + m + (p 3 - m), p 1 + m + 2 * (p 2 - m) - (p 3 - m)) =
      (p 1 + p 3, p 1 + 2 * p 2 - p 3) := fun p m => Prod.ext (by ring) (by ring)
  have c2 := h₁.drawn f₁ (fun z => (h z).1)
    (σ := fun p => Pillowcase.mk (trapMap (p.coord 1 + p.coord 3, p.coord 1 + 2 * p.coord 2 - p.coord 3)))
    (fun p => congrArg (fun x => Pillowcase.mk (trapMap x)) (by rw [foot_coord]; exact hτ _ _))
    (fun a => (m1 2 _).trans (congrArg _ (by
      change chainDraw 2 ![a.coord 2, a.coord 0, a.coord 1] = trapMap (a.coord 1 + 0, a.coord 1 + 2 * a.coord 2 - 0)
      have as := sum a
      have e : a.coord 1 + 2 * a.coord 2 - 0 - 1 = a.coord 2 - a.coord 0 := by linarith
      rw [d2, tC (by rw [e]; linarith [width (a.nonneg 2) (a.nonneg 0) (a.nonneg 1) (by linarith)]), e]
      exact Prod.ext (by change (1 - |a.coord 2 - a.coord 0| + a.coord 1) / 2 = _; ring)
        (by change 2 * a.coord 2 + a.coord 1 = _; ring))))
    (fun a => (m1 0 _).trans (congrArg _ (by
      rw [(face_coords a).1]
      change (a.coord 2 + a.coord 1, a.coord 1) = trapMap (a.coord 1 + a.coord 2, a.coord 1 + 2 * 0 - a.coord 2)
      rw [tB (by linarith [a.nonneg 2])]
      exact Prod.ext (by ring) (by ring))))
  have m2 : ∀ s (a : Point (Fin 3) ℝ 2), (W (h (M₂ s a))).1 = Pillowcase.mk (flipDraw₂ s a.coord) := by
    intro s a
    have as := sum a
    have a0 := a.nonneg 0
    have a1 := a.nonneg 1
    have a2 := a.nonneg 2
    rcases four s with rfl | rfl | rfl | rfl
    · have e := c2.2 a
      (try dsimp only at e)
      rw [(face_coords a).2.2] at e
      change _ = Pillowcase.mk (trapMap (a.coord 2 + a.coord 1, a.coord 2 + 2 * a.coord 0 - a.coord 1)) at e
      refine (W1 _ _ (by dsimp only; linarith) (by dsimp only; linarith) (by dsimp only; linarith)
        (by dsimp only; linarith) e).trans (congrArg _ ?_)
      dsimp only
      rw [max_eq_left (by linarith), tB (by linarith)]
      exact Prod.ext (by change a.coord 2 + a.coord 1 = a.coord 1 + a.coord 2; ring)
        (by change _ = 2 * a.coord 0 + a.coord 2; dsimp only; linarith)
    · have e : (h (M₂ 1 a)).1 = Pillowcase.mk (flipDraw₁ 1 a.coord) := by
        rw [h₁.other 1 a (by decide) (by decide)]
        exact m1 1 a
      rw [W2 (flipDraw₁ 1 a.coord) _ (by change 1 ≤ 2 * a.coord 2 + a.coord 0 + a.coord 1; linarith) a1
        (by change 2 * a.coord 2 + a.coord 0 + a.coord 1 + a.coord 1 ≤ 2; linarith) e, e]
      rfl
    · have e := c2.1 a
      (try dsimp only at e)
      rw [(face_coords a).2.1] at e
      change _ = Pillowcase.mk (trapMap (0 + a.coord 1, 0 + 2 * a.coord 0 - a.coord 1)) at e
      refine (W1 _ _ (by dsimp only; linarith) (by dsimp only; linarith) (by dsimp only; linarith)
        (by dsimp only; linarith) e).trans (congrArg _ ?_)
      dsimp only
      have e' : 2 - (0 + 2 * a.coord 0 - a.coord 1) - 2 * (0 + a.coord 1) - 1 = a.coord 2 - a.coord 0 := by linarith
      rw [max_eq_left (by linarith), tC (by
        rw [e']; linarith [width a2 a0 a1 (by linarith)]), e']
      refine Prod.ext ?_ ?_
      · change _ = (1 - |a.coord 2 - a.coord 0| + a.coord 1) / 2; dsimp only; ring
      · change _ = 2 - (1 - |a.coord 2 - a.coord 0| + a.coord 1) / 2 - (2 * a.coord 2 + a.coord 1)
        dsimp only; linarith
    · have e' : 2 * a.coord 0 + a.coord 2 - 1 = a.coord 0 - a.coord 1 := by linarith
      have e : (h (M₂ 3 a)).1 = Pillowcase.mk (trapMap (-a.coord 2, 2 * a.coord 0 + a.coord 2)) := by
        rw [h₁.other 3 a (by decide) (by decide)]
        refine (m1 3 a).trans (congrArg _ ?_)
        rw [tC (by rw [e']; linarith [width a0 a1 a2 as]), e']
        exact Prod.ext (by change (1 - |a.coord 0 - a.coord 1| - a.coord 2) / 2 = _; ring) rfl
      refine (W1 _ _ (by dsimp only; linarith) (by dsimp only; linarith) (by dsimp only; linarith)
        (by dsimp only; linarith) e).trans (congrArg _ ?_)
      dsimp only
      have e2 : 2 - (2 * a.coord 0 + a.coord 2) - 2 * 0 - 1 = -(a.coord 0 - a.coord 1) := by linarith
      rw [max_eq_right (by linarith), tC (by
        rw [e2, abs_neg]; linarith [width a0 a1 a2 as]), e2, abs_neg]
      refine Prod.ext ?_ ?_
      · change _ = (1 - |a.coord 0 - a.coord 1| - a.coord 2) / 2; dsimp only; ring
      · change _ = 2 - (1 - |a.coord 0 - a.coord 1| - a.coord 2) / 2 - (2 * a.coord 1 + a.coord 2)
        dsimp only; linarith
  refine ⟨W, cW, cW', iW, m2, ?_⟩
  -- The third flip.
  let A : ℝ × ℝ → ℝ × ℝ := fun x => (x.1, x.2 - x.1)
  have neg : ∀ {x y : ℝ × ℝ}, x.1 + y.1 = 2 → x.2 + y.2 = 0 → Pillowcase.mk x = Pillowcase.mk y := fun {x y} e1 e2 =>
    Pillowcase.mk_eq_iff.2 ⟨1, 0, .inr ⟨by push_cast; linarith, by push_cast; linarith⟩⟩
  have c3 := h₂.drawn f₂ (fun z => (W (h z)).1)
    (σ := fun p => Pillowcase.mk (A (σ ![p.coord 2, p.coord 3, p.coord 1, p.coord 0])))
    (fun p => congrArg (fun x => Pillowcase.mk (A x)) (by
      rw [foot_coord]
      have := hσ ![p.coord 2, p.coord 3, p.coord 1, p.coord 0] (-min (p.coord 2) (p.coord 3))
      refine Eq.trans (congrArg σ (funext fun i => ?_)) this
      obtain rfl | rfl | rfl | rfl := four i
      · exact sub_eq_add_neg _ _
      · exact sub_eq_add_neg _ _
      · exact (sub_neg_eq_add _ _).symm
      · exact (sub_neg_eq_add _ _).symm))
    (fun a => (m2 1 _).trans (neg (by
      have as := sum a
      change 2 * a.coord 2 + a.coord 0 + a.coord 1 + (2 * 0 + a.coord 1 + a.coord 0) = 2; linarith) (by
      have as := sum a
      change a.coord 1 + ((1 - |a.coord 2 - 0| + a.coord 0 - a.coord 1) / 2 - (2 * 0 + a.coord 1 + a.coord 0)) = 0
      rw [ab0 (a.nonneg 2)]; linarith)))
    (fun a => (m2 0 _).trans (neg (by
      have as := sum a
      rw [(face_coords a).1]
      change a.coord 0 + a.coord 1 + (2 * a.coord 2 + a.coord 1 + a.coord 0) = 2; linarith) (by
      have as := sum a
      rw [(face_coords a).1]
      change 2 * a.coord 2 + a.coord 1 +
        ((1 - |0 - a.coord 2| + a.coord 0 - a.coord 1) / 2 - (2 * a.coord 2 + a.coord 1 + a.coord 0)) = 0
      rw [ab1 (a.nonneg 2)]; linarith)))
  intro s a
  have as := sum a
  rcases four s with rfl | rfl | rfl | rfl
  · refine (c3.2 a).trans (congrArg (fun x => Pillowcase.mk (A x)) ?_)
    rw [(face_coords a).2.2, d0]
    exact Prod.ext (by change 2 * a.coord 1 + a.coord 2 + 0 = _; ring)
      (by change (1 - |a.coord 0 - a.coord 1| + 0 - a.coord 2) / 2 = _; rw [lineW]; ring)
  · refine (c3.1 a).trans (congrArg (fun x => Pillowcase.mk (A x)) ?_)
    rw [(face_coords a).2.1, d1]
    exact Prod.ext (by change 2 * a.coord 1 + 0 + a.coord 2 = _; ring)
      (by change (1 - |a.coord 0 - a.coord 1| + a.coord 2 - 0) / 2 = _; rw [lineW]; ring)
  · rw [h₂.other 2 _ (by decide) (by decide)]
    refine (m2 2 _).trans (congrArg _ ?_)
    rw [d2]
    change ((1 - |a.coord 1 - a.coord 0| + a.coord 2) / 2,
      2 - (1 - |a.coord 1 - a.coord 0| + a.coord 2) / 2 - (2 * a.coord 1 + a.coord 2)) = _
    rw [abs_sub_comm, lineW]
    exact Prod.ext rfl (by dsimp only; linarith)
  · rw [h₂.other 3 _ (by decide) (by decide)]
    refine (m2 3 _).trans (congrArg _ ?_)
    rw [d3]
    change ((lineW a.coord - a.coord 2) / 2, 2 - (lineW a.coord - a.coord 2) / 2 - (2 * a.coord 1 + a.coord 2)) = _
    exact Prod.ext rfl (by dsimp only; linarith)

end QOU.Core.SimplexGluing
