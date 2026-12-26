import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Topology.Order.Lattice
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# SimplexGluing: the flip in the trapezoid

The trapezoid `K` has the corners `(0,0)`, `(1,0)`, `(1,1)`, `(0,2)`. It is the image of the parallelogram with the
corners `(0,0)`, `(1,-1)`, `(1,1)`, `(0,2)` together with the triangle `(0,0)`, `(0,2)`, `(-1,1)` under `trapMap`,
which is linear on the part `y ≤ x` and squeezes the lines `y = const` in the rest.

* `exists_trapezoid_homeo`: a homeomorphism of the plane that is the identity off the open trapezoid `K` and that
  exchanges, up to the reflection `(x, y) ↦ (x, 2 - x - y)` of `K`, the two diagonals of the parallelogram.

Archimedean step: T3 `exists_trapezoid_homeo`
-/

set_option autoImplicit false

open Set

namespace QOU.Core.SimplexGluing

/-- The parallelogram with a triangle at its side, drawn in the trapezoid. -/
noncomputable def trapMap (x : ℝ × ℝ) : ℝ × ℝ :=
  ((x.1 + max x.1 (min x.2 (2 - x.2))) / 2, max x.2 ((x.1 + x.2) / 2))

/-- The open trapezoid. -/
def trapInt : Set (ℝ × ℝ) := {x | (0 < x.1 ∧ x.1 < 1) ∧ 0 < x.2 ∧ x.1 + x.2 < 2}

/-- **The flip in the trapezoid.** -/
theorem exists_trapezoid_homeo : ∃ h : ℝ × ℝ ≃ ℝ × ℝ, Continuous h ∧ Continuous h.symm ∧ (∀ x, x ∉ trapInt → h x = x) ∧
    ∀ x : ℝ × ℝ, x.1 ≤ 1 → -x.1 ≤ x.2 → x.2 ≤ 2 - x.1 → x.2 ≤ 2 + x.1 →
      ((0 ≤ (trapMap x).1 ∧ (trapMap x).1 ≤ 1) ∧ 0 ≤ (trapMap x).2 ∧ (trapMap x).1 + (trapMap x).2 ≤ 2) ∧
      h (trapMap x) = ((trapMap (x.1, 2 - x.2 - 2 * max x.1 0)).1,
        2 - (trapMap (x.1, 2 - x.2 - 2 * max x.1 0)).1 - (trapMap (x.1, 2 - x.2 - 2 * max x.1 0)).2) := by
  let w : ℝ → ℝ := fun y => min y (2 - y)
  let X : Set (ℝ × ℝ) := {x | x.1 ≤ 1 ∧ -x.1 ≤ x.2 ∧ x.2 ≤ 2 - x.1 ∧ x.2 ≤ 2 + x.1}
  let K : Set (ℝ × ℝ) := {x | (0 ≤ x.1 ∧ x.1 ≤ 1) ∧ 0 ≤ x.2 ∧ x.1 + x.2 ≤ 2}
  let ι : ℝ × ℝ → ℝ × ℝ := fun x => (min x.1 (2 * x.1 - w x.2), min x.2 (2 * x.2 - x.1))
  let ρ : ℝ × ℝ → ℝ × ℝ := fun x => (x.1, 2 - x.2 - 2 * max x.1 0)
  let σ : ℝ × ℝ → ℝ × ℝ := fun x => (x.1, 2 - x.1 - x.2)
  -- The formulas in the two parts.
  have w1 : ∀ y, w y ≤ y := fun y => min_le_left _ _
  have w2 : ∀ y, w y ≤ 2 - y := fun y => min_le_right _ _
  have w3 : ∀ {x y : ℝ}, x ≤ y → x ≤ 2 - y → x ≤ w y := fun h h' => le_min h h'
  have aB : ∀ x : ℝ × ℝ, x.2 ≤ x.1 → trapMap x = (x.1, (x.1 + x.2) / 2) := fun x h => by
    have := w1 x.2
    refine Prod.ext ?_ (max_eq_right (by linarith))
    change (x.1 + max x.1 (w x.2)) / 2 = x.1
    rw [max_eq_left (by linarith)]; ring
  have aC : ∀ x : ℝ × ℝ, x.1 ≤ x.2 → x.2 ≤ 2 - x.1 → trapMap x = ((x.1 + w x.2) / 2, x.2) := fun x h h' => by
    refine Prod.ext ?_ (max_eq_left (by linarith))
    change (x.1 + max x.1 (w x.2)) / 2 = _
    rw [max_eq_right (w3 h (by linarith))]
  have iB : ∀ x : ℝ × ℝ, x.2 ≤ x.1 → ι x = (x.1, 2 * x.2 - x.1) := fun x h => by
    have := w1 x.2
    exact Prod.ext (min_eq_left (by linarith)) (min_eq_right (by linarith))
  have iC : ∀ x : ℝ × ℝ, x.1 ≤ x.2 → x.1 + x.2 ≤ 2 → ι x = (2 * x.1 - w x.2, x.2) := fun x h h' => by
    have := w3 h (by linarith)
    exact Prod.ext (min_eq_right (by linarith)) (min_eq_left (by linarith))
  -- `trapMap` and `ι` are inverse to each other.
  have aK : ∀ x ∈ X, trapMap x ∈ K ∧ ι (trapMap x) = x := by
    rintro x ⟨h1, h2, h3, h4⟩
    rcases le_total x.2 x.1 with h | h
    · rw [aB x h, iB _ (by dsimp only; linarith)]
      exact ⟨⟨⟨by dsimp only; linarith, h1⟩, by dsimp only; linarith, by dsimp only; linarith⟩,
        Prod.ext rfl (by dsimp only; ring)⟩
    · have a := w1 x.2
      have b := w2 x.2
      have c := w3 h (by linarith)
      have d : -x.1 ≤ w x.2 := w3 h2 (by linarith)
      rw [aC x h h3, iC _ (by dsimp only; linarith) (by dsimp only; linarith)]
      exact ⟨⟨⟨by dsimp only; linarith, by dsimp only; linarith⟩, by dsimp only; linarith, by dsimp only; linarith⟩,
        Prod.ext (by dsimp only; ring) rfl⟩
  have iX : ∀ x ∈ K, ι x ∈ X ∧ trapMap (ι x) = x := by
    rintro x ⟨⟨h1, h2⟩, h3, h4⟩
    rcases le_total x.2 x.1 with h | h
    · rw [iB x h, aB _ (by dsimp only; linarith)]
      exact ⟨⟨h2, by dsimp only; linarith, by dsimp only; linarith, by dsimp only; linarith⟩,
        Prod.ext rfl (by dsimp only; ring)⟩
    · have a := w1 x.2
      have b := w2 x.2
      have c := w3 h (by linarith)
      rw [iC x h h4, aC _ (by dsimp only; linarith) (by dsimp only; linarith)]
      exact ⟨⟨by dsimp only; linarith, by dsimp only; linarith, by dsimp only; linarith, by dsimp only; linarith⟩,
        Prod.ext (by dsimp only; ring) rfl⟩
  have ρX : ∀ x ∈ X, ρ x ∈ X ∧ ρ (ρ x) = x := by
    rintro x ⟨h1, h2, h3, h4⟩
    refine ⟨?_, Prod.ext rfl (by change 2 - (2 - x.2 - 2 * max x.1 0) - 2 * max x.1 0 = x.2; ring)⟩
    change x.1 ≤ 1 ∧ -x.1 ≤ 2 - x.2 - 2 * max x.1 0 ∧ 2 - x.2 - 2 * max x.1 0 ≤ 2 - x.1 ∧
      2 - x.2 - 2 * max x.1 0 ≤ 2 + x.1
    rcases le_total x.1 0 with h | h
    · rw [max_eq_right h]; exact ⟨h1, by linarith, by linarith, by linarith⟩
    · rw [max_eq_left h]; exact ⟨h1, by linarith, by linarith, by linarith⟩
  have σK : ∀ x ∈ K, σ x ∈ K := by
    rintro x ⟨⟨h1, h2⟩, h3, h4⟩
    exact ⟨⟨h1, h2⟩, by change 0 ≤ 2 - x.1 - x.2; linarith, by change x.1 + (2 - x.1 - x.2) ≤ 2; linarith⟩
  have σσ : ∀ x, σ (σ x) = x := fun x => Prod.ext rfl (by change 2 - x.1 - (2 - x.1 - x.2) = x.2; ring)
  have σU : ∀ x, σ x ∈ trapInt ↔ x ∈ trapInt := fun x => by
    change ((0 < x.1 ∧ x.1 < 1) ∧ 0 < 2 - x.1 - x.2 ∧ x.1 + (2 - x.1 - x.2) < 2) ↔
      ((0 < x.1 ∧ x.1 < 1) ∧ 0 < x.2 ∧ x.1 + x.2 < 2)
    refine and_congr_right fun _ => ⟨fun ⟨a, b⟩ => ⟨by linarith, by linarith⟩, fun ⟨a, b⟩ => ⟨by linarith, by linarith⟩⟩
  -- The homeomorphism on the closed trapezoid.
  let H : ℝ × ℝ → ℝ × ℝ := fun x => σ (trapMap (ρ (ι x)))
  have HK : ∀ x ∈ K, H x ∈ K := fun x hx => σK _ (aK _ (ρX _ (iX x hx).1).1).1
  have HH : ∀ x ∈ K, σ (H (σ (H x))) = x := fun x hx => by
    have h1 := iX x hx
    have h2 := ρX _ h1.1
    have h3 := aK _ h2.1
    change σ (σ (trapMap (ρ (ι (σ (σ (trapMap (ρ (ι x))))))))) = x
    rw [σσ, σσ, h3.2, h2.2, h1.2]
  have cw : Continuous w := continuous_id.min (continuous_const.sub continuous_id)
  have cH : Continuous H := by
    have cι : Continuous ι := (continuous_fst.min ((continuous_const.mul continuous_fst).sub
      (cw.comp continuous_snd))).prodMk (continuous_snd.min ((continuous_const.mul continuous_snd).sub continuous_fst))
    have ca : Continuous trapMap :=
      ((continuous_fst.add (continuous_fst.max (cw.comp continuous_snd))).div_const 2).prodMk
      (continuous_snd.max ((continuous_fst.add continuous_snd).div_const 2))
    have cρ : Continuous ρ := continuous_fst.prodMk ((continuous_const.sub continuous_snd).sub
      (continuous_const.mul (continuous_fst.max continuous_const)))
    have cσ : Continuous σ := continuous_fst.prodMk ((continuous_const.sub continuous_fst).sub continuous_snd)
    exact cσ.comp (ca.comp (cρ.comp cι))
  -- On the boundary it is the identity.
  have bd : ∀ x ∈ K, x ∉ trapInt → H x = x := by
    rintro x ⟨⟨h1, h2⟩, h3, h4⟩ hn
    have : x.1 = 0 ∨ x.1 = 1 ∨ x.2 = 0 ∨ x.1 + x.2 = 2 := by
      by_contra hc
      simp only [not_or] at hc
      exact hn ⟨⟨lt_of_le_of_ne h1 (Ne.symm hc.1), lt_of_le_of_ne h2 hc.2.1⟩, lt_of_le_of_ne h3 (Ne.symm hc.2.2.1),
        lt_of_le_of_ne h4 hc.2.2.2⟩
    obtain ⟨a, b⟩ := x
    dsimp only at h1 h2 h3 h4 this
    have fin : ∀ {u v p q : ℝ}, ι (a, b) = (u, v) → trapMap (u, 2 - v - 2 * max u 0) = (p, q) → p = a → 2 - p - q = b →
        H (a, b) = (a, b) := by
      intro u v p q e1 e2 e3 e4
      change σ (trapMap (ρ (ι (a, b)))) = _
      rw [e1]
      change σ (trapMap (u, 2 - v - 2 * max u 0)) = _
      rw [e2]
      exact Prod.ext e3 e4
    have ws : ∀ y, w (2 - y) = w y := fun y => by
      change min (2 - y) (2 - (2 - y)) = min y (2 - y)
      rw [min_comm, show 2 - (2 - y) = y by ring]
    rcases this with rfl | rfl | rfl | h5
    · have a0 := w3 h3 (by linarith)
      have a1 := w1 b
      refine fin (u := -w b) (v := b) (p := 0) (q := 2 - b) ?_ ?_ rfl (by ring)
      · rw [iC _ h3 h4]; exact Prod.ext (by dsimp only; ring) rfl
      · rw [max_eq_right (by linarith), aC _ (by dsimp only; linarith) (by dsimp only; linarith)]
        exact Prod.ext (by dsimp only; rw [show 2 - b - 2 * 0 = 2 - b by ring, ws]; ring) (by dsimp only; ring)
    · refine fin (u := 1) (v := 2 * b - 1) (p := 1) (q := 1 - b) ?_ ?_ rfl (by ring)
      · rw [iB _ (by dsimp only; linarith)]
      · rw [max_eq_left zero_le_one, aB _ (by dsimp only; linarith)]
        exact Prod.ext rfl (by dsimp only; ring)
    · refine fin (u := a) (v := -a) (p := a) (q := 2 - a) ?_ ?_ rfl (by ring)
      · rw [iB _ (by dsimp only; linarith)]
        exact Prod.ext rfl (by dsimp only; ring)
      · rw [max_eq_left h1, show 2 - -a - 2 * a = 2 - a by ring,
          aC _ (by dsimp only; linarith) (by dsimp only; linarith)]
        refine Prod.ext ?_ rfl
        dsimp only
        rw [ws, show w a = a from min_eq_left (by linarith)]; ring
    · have wb : w b = a := (min_eq_right (by linarith)).trans (by linarith)
      refine fin (u := a) (v := b) (p := a) (q := 0) ?_ ?_ rfl (by linarith)
      · rw [iC _ (by dsimp only; linarith) h4]
        exact Prod.ext (by dsimp only; rw [wb]; ring) rfl
      · rw [max_eq_left h1, aB _ (by dsimp only; linarith)]
        exact Prod.ext rfl (by dsimp only; linarith)
  -- Extend it by the identity.
  have hUK : trapInt ⊆ K := fun x ⟨⟨a, b⟩, c, d⟩ => ⟨⟨a.le, b.le⟩, c.le, d.le⟩
  have cK : IsClosed K := ((isClosed_le continuous_const continuous_fst).inter
    (isClosed_le continuous_fst continuous_const)).inter ((isClosed_le continuous_const continuous_snd).inter
      (isClosed_le (continuous_fst.add continuous_snd) continuous_const))
  have oU : IsOpen trapInt := ((isOpen_lt continuous_const continuous_fst).inter
    (isOpen_lt continuous_fst continuous_const)).inter ((isOpen_lt continuous_const continuous_snd).inter
      (isOpen_lt (continuous_fst.add continuous_snd) continuous_const))
  have ex : ∀ x, ∃ y, (x ∉ trapInt → y = x) ∧ (x ∈ K → y = H x) := fun x => by
    by_cases hx : x ∈ trapInt
    · exact ⟨H x, fun h => absurd hx h, fun _ => rfl⟩
    · exact ⟨x, fun _ => rfl, fun h => (bd x h hx).symm⟩
  choose h h1 h2 using ex
  have ch : Continuous h := by
    rw [← continuousOn_univ, show (univ : Set (ℝ × ℝ)) = K ∪ trapIntᶜ from
      (eq_univ_of_forall fun x => by
        by_cases a : x ∈ trapInt
        · exact .inl (hUK a)
        · exact .inr a).symm]
    exact (cH.continuousOn.congr fun x hx => h2 x hx).union_of_isClosed (continuousOn_id.congr fun x hx => h1 x hx)
      cK oU.isClosed_compl
  have hh : ∀ x, σ (h (σ (h x))) = x := fun x => by
    by_cases hx : x ∈ trapInt
    · have hx' := hUK hx
      rw [h2 x hx', h2 _ (σK _ (HK x hx')), HH x hx']
    · rw [h1 x hx, h1 _ fun a => hx ((σU x).1 a), σσ]
  have hh' : ∀ x, h (σ (h (σ x))) = x := fun x => by
    have := congrArg σ (hh (σ x))
    rwa [σσ, σσ] at this
  have cσ : Continuous σ := continuous_fst.prodMk ((continuous_const.sub continuous_fst).sub continuous_snd)
  refine ⟨⟨h, fun x => σ (h (σ x)), hh, hh'⟩, ch, cσ.comp (ch.comp cσ), fun x hx => h1 x hx, fun x a b c d => ?_⟩
  have hx := aK x ⟨a, b, c, d⟩
  refine ⟨hx.1, ?_⟩
  change h (trapMap x) = σ (trapMap (ρ x))
  rw [h2 _ hx.1]
  change σ (trapMap (ρ (ι (trapMap x)))) = _
  rw [hx.2]

end QOU.Core.SimplexGluing
