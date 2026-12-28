import QOU.Nuclear.FccUpTetrahedraCounting
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
set_option autoImplicit false
/-!
# Every tetrahedron of nearest neighbours of the face-centred cubic lattice is `t(v)` or `-t(v)`
Two points of `ℤ³` are neighbours if the square of their distance is `2`. A finite set `X` contains at most `2 |X|` sets of four
points that are neighbours in pairs.
-/
namespace QOU.Nuclear.FccUpTetrahedraCounting
open Finset

/-- The square of the length. -/
def nsq (p : Pt) : ℤ := p.1 ^ 2 + p.2.1 ^ 2 + p.2.2 ^ 2

/-- Four points that are nearest neighbours in pairs. -/
def IsCell (S : Finset Pt) : Prop := S.card = 4 ∧ ∀ a ∈ S, ∀ b ∈ S, a ≠ b → nsq (a - b) = 2

/-- The points with coordinates in `{-1, 0, 1}`. -/
def box : Finset Pt := ({-1, 0, 1} : Finset ℤ) ×ˢ (({-1, 0, 1} : Finset ℤ) ×ˢ ({-1, 0, 1} : Finset ℤ))

theorem mem_box {p : Pt} (h : nsq p = 2) : p ∈ box := by
  obtain ⟨x, y, z⟩ := p
  simp only [nsq] at h
  have hc : ∀ t : ℤ, t ^ 2 ≤ 2 → t = -1 ∨ t = 0 ∨ t = 1 := fun t ht => by
    have h1 : t ≤ 1 := by nlinarith
    have h2 : -1 ≤ t := by nlinarith
    omega
  simp only [box, mem_product, mem_insert, mem_singleton]
  exact ⟨hc x (by nlinarith [sq_nonneg y, sq_nonneg z]), hc y (by nlinarith [sq_nonneg x, sq_nonneg z]),
    hc z (by nlinarith [sq_nonneg x, sq_nonneg y])⟩

/-- The neighbours of `0`. -/
def nbr : Finset Pt := box.filter fun p => nsq p = 2

theorem mem_nbr {p : Pt} (h : nsq p = 2) : p ∈ nbr := mem_filter.mpr ⟨mem_box h, h⟩

set_option maxRecDepth 100000 in
theorem cells_at_zero : ∀ a ∈ nbr, ∀ b ∈ nbr, nsq (a - b) = 2 → ∀ c ∈ nbr, nsq (a - c) = 2 → nsq (b - c) = 2 →
    ∃ w ∈ insert 0 nbr, (({0, a, b, c} : Finset Pt) = offsets.image (fun s => w + s) ∨
      ({0, a, b, c} : Finset Pt) = offsets.image (fun s => -(w + s))) := by
  decide

theorem verts_eq (v : Pt) : verts v = offsets.image (fun s => v + s) := by
  ext p; simp [verts]

/-- Every cell is `t(v)` or `-t(v)`. -/
theorem cell_cases {S : Finset Pt} (h : IsCell S) : ∃ v, S = verts v ∨ S = (verts v).image fun p => -p := by
  obtain ⟨h4, hd⟩ := h
  obtain ⟨p, a, b, c, h1, h2, h3, h5, h6, h7, rfl⟩ := card_eq_four.mp h4
  have q : ∀ x y : Pt, nsq (x - y) = 2 → nsq (y - x) = 2 := fun x y hxy => by
    rw [← hxy]; simp only [nsq, Prod.fst_sub, Prod.snd_sub]; ring
  have e : ∀ x y : Pt, (x - p) - (y - p) = x - y := fun x y => sub_sub_sub_cancel_right x y p
  obtain ⟨w, -, hw⟩ := cells_at_zero (a - p) (mem_nbr (q _ _ (hd p (by simp) a (by simp) h1)))
    (b - p) (mem_nbr (q _ _ (hd p (by simp) b (by simp) h2))) (by rw [e]; exact hd a (by simp) b (by simp) h5)
    (c - p) (mem_nbr (q _ _ (hd p (by simp) c (by simp) h3))) (by rw [e]; exact hd a (by simp) c (by simp) h6)
    (by rw [e]; exact hd b (by simp) c (by simp) h7)
  have hS : ({p, a, b, c} : Finset Pt) = ({0, a - p, b - p, c - p} : Finset Pt).image (fun x => p + x) := by
    simp [image_insert]
  rcases hw with hw | hw
  · refine ⟨p + w, Or.inl ?_⟩
    rw [hS, hw, verts_eq, image_image]
    exact image_congr fun s _ => by simp [add_assoc]
  · refine ⟨w - p, Or.inr ?_⟩
    rw [hS, hw, verts_eq, image_image, image_image]
    exact image_congr fun s _ => by simp only [Function.comp]; abel

/-- `t(v)` and `-t(v)` are cells. -/
theorem isCell_verts (v : Pt) : IsCell (verts v) ∧ IsCell ((verts v).image fun p => -p) := by
  have hoff : ∀ s ∈ offsets, ∀ t ∈ offsets, s ≠ t → nsq (s - t) = 2 := by decide
  have hneg : ∀ x : Pt, nsq (-x) = nsq x := fun x => by simp only [nsq, Prod.fst_neg, Prod.snd_neg]; ring
  have h1 : IsCell (verts v) := by
    refine ⟨card_verts v, fun a ha b hb hab => ?_⟩
    rw [mem_verts] at ha hb
    have := hoff _ ha _ hb fun h => hab (sub_left_injective h)
    rwa [sub_sub_sub_cancel_right] at this
  refine ⟨h1, by rw [card_image_of_injective _ neg_injective]; exact card_verts v, ?_⟩
  intro a ha b hb hab
  obtain ⟨x, hx, rfl⟩ := mem_image.mp ha
  obtain ⟨y, hy, rfl⟩ := mem_image.mp hb
  have := h1.2 x hx y hy fun h => hab (by rw [h])
  rw [← this, ← hneg (x - y)]; congr 1; abel

/-- **The cells in a finite set.** The sets of four pairwise neighbours are exactly the `t(v)` and the `-t(v)`, and a finite set `X`
contains at most `2 |X|` of them. -/
theorem cells_every_item :
    (∀ S : Finset Pt, IsCell S ↔ ∃ v, S = verts v ∨ S = (verts v).image fun p => -p) ∧
    ∀ X : Finset Pt, ((X.powersetCard 4).filter fun S => ∀ a ∈ S, ∀ b ∈ S, a ≠ b → nsq (a - b) = 2).card ≤ 2 * X.card := by
  refine ⟨fun S => ⟨cell_cases, ?_⟩, fun X => ?_⟩
  · rintro ⟨v, rfl | rfl⟩
    exacts [(isCell_verts v).1, (isCell_verts v).2]
  · have hsub : ((X.powersetCard 4).filter fun S => ∀ a ∈ S, ∀ b ∈ S, a ≠ b → nsq (a - b) = 2) ⊆
        X.image verts ∪ (X.image fun p => (verts (-p)).image fun x => -x) := by
      intro S hS
      obtain ⟨h1, h2⟩ := mem_filter.mp hS
      obtain ⟨h3, h4⟩ := mem_powersetCard.mp h1
      obtain ⟨v, rfl | rfl⟩ := cell_cases ⟨h4, h2⟩
      · exact mem_union_left _ (mem_image_of_mem _ (h3 (self_mem_verts v)))
      · refine mem_union_right _ (mem_image.mpr ⟨-v, h3 (mem_image_of_mem _ (self_mem_verts v)), ?_⟩)
        rw [neg_neg]
    calc _ ≤ _ := card_le_card hsub
      _ ≤ _ := card_union_le _ _
      _ ≤ X.card + X.card := Nat.add_le_add card_image_le card_image_le
      _ = _ := (two_mul _).symm
end QOU.Nuclear.FccUpTetrahedraCounting
