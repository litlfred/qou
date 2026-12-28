import QOU.Nuclear.FccOctahedralCavities
import Mathlib.Data.Set.Card
import Mathlib.Tactic.IntervalCases
import Mathlib.Tactic.Linarith

/-! # The octahedral holes of the face-centred cubic lattice: the whole statement -/

set_option autoImplicit false

namespace QOU.Nuclear.FccOctahedralCavities

open Finset

theorem mem_nbrs_iff (x : Pt) : x ∈ nbrs ↔ sqDist x 0 = 2 := by
  refine ⟨nbrs_sqDist_origin x, fun h => ?_⟩
  obtain ⟨a, b, c⟩ := x
  simp only [sqDist, Prod.fst_zero, Prod.snd_zero, sub_zero] at h
  have ha1 : -1 ≤ a := by nlinarith [sq_nonneg b, sq_nonneg c]
  have ha2 : a ≤ 1 := by nlinarith [sq_nonneg b, sq_nonneg c]
  have hb1 : -1 ≤ b := by nlinarith [sq_nonneg a, sq_nonneg c]
  have hb2 : b ≤ 1 := by nlinarith [sq_nonneg a, sq_nonneg c]
  have hc1 : -1 ≤ c := by nlinarith [sq_nonneg a, sq_nonneg b]
  have hc2 : c ≤ 1 := by nlinarith [sq_nonneg a, sq_nonneg b]
  interval_cases a <;> interval_cases b <;> interval_cases c <;>
    first | (exfalso; revert h; decide) | decide

/-- The nearest neighbours of `p`. -/
def nbrsAt (p : Pt) : Finset Pt := nbrs.map (addLeftEmbedding p)

theorem mem_nbrsAt {p x : Pt} : x ∈ nbrsAt p ↔ sqDist x p = 2 := by
  rw [nbrsAt, Finset.mem_map]
  constructor
  · rintro ⟨y, hy, rfl⟩
    rw [← (mem_nbrs_iff y).1 hy, ← sqDist_sub (addLeftEmbedding p y) p p]
    simp
  · intro h
    refine ⟨x - p, (mem_nbrs_iff _).2 ?_, by simp⟩
    rw [← h, ← sqDist_sub x p p, sub_self]

theorem sqDist_add (p a b : Pt) : sqDist (p + a) (p + b) = sqDist a b := by
  simp [sqDist]

/-- The cliques of `m` nearest neighbours of `p` are the translates of those of the origin. -/
theorem ncard_cliques (p : Pt) (m : ℕ) :
    {e : Finset Pt | e.card = m ∧ (∀ a ∈ e, sqDist a p = 2) ∧
        ∀ a ∈ e, ∀ b ∈ e, a ≠ b → sqDist a b = 2}.ncard
      = ((nbrs.powersetCard m).filter
          (fun e => ∀ a ∈ e, ∀ b ∈ e, a ≠ b → sqDist a b = 2)).card := by
  rw [← Set.ncard_coe_finset, ← Set.ncard_image_of_injective
    (((nbrs.powersetCard m).filter
      (fun e => ∀ a ∈ e, ∀ b ∈ e, a ≠ b → sqDist a b = 2) : Finset (Finset Pt)) :
        Set (Finset Pt)) (Finset.map_injective (addLeftEmbedding p))]
  congr 1
  ext e
  simp only [Set.mem_setOf_eq, Set.mem_image, Finset.mem_coe, Finset.mem_filter,
    Finset.mem_powersetCard]
  constructor
  · rintro ⟨h1, h2, h3⟩
    refine ⟨e.map (addLeftEmbedding (-p)), ⟨⟨fun x hx => ?_, by simpa using h1⟩, ?_⟩, ?_⟩
    · obtain ⟨y, hy, rfl⟩ := Finset.mem_map.1 hx
      rw [mem_nbrs_iff, ← h2 y hy, ← sqDist_add p]
      simp
    · intro a ha b hb hab
      obtain ⟨y, hy, rfl⟩ := Finset.mem_map.1 ha
      obtain ⟨z, hz, rfl⟩ := Finset.mem_map.1 hb
      rw [addLeftEmbedding_apply, addLeftEmbedding_apply, sqDist_add]
      exact h3 y hy z hz fun h => hab (by rw [h])
    · simp only [Finset.map_map]
      convert Finset.map_refl
      ext x : 1
      simp
  · rintro ⟨f, ⟨⟨h1, h2⟩, h3⟩, rfl⟩
    refine ⟨by simpa using h2, fun a ha => ?_, fun a ha b hb hab => ?_⟩
    · obtain ⟨y, hy, rfl⟩ := Finset.mem_map.1 ha
      rw [← (mem_nbrs_iff y).1 (h1 hy), ← sqDist_add p y 0]
      simp
    · obtain ⟨y, hy, rfl⟩ := Finset.mem_map.1 ha
      obtain ⟨z, hz, rfl⟩ := Finset.mem_map.1 hb
      rw [addLeftEmbedding_apply, addLeftEmbedding_apply, sqDist_add]
      exact h3 y hy z hz fun h => hab (by rw [h])

/-- **The octahedral holes, every item.** `Λ` is the set of integer points with even coordinate sum,
nearest neighbours have squared distance `2`, and `O(c)` is the set of the six points `c ± e_i` for a
point `c` with odd coordinate sum. (a) `O(c)` lies in `Λ`, and two different points of it are nearest
neighbours, or opposite with squared distance `4`. (b) Every point of `Λ` has `12` nearest
neighbours, all in `Λ`, and lies in `24` triangles, in `8` tetrahedra and in `6` octahedra `O(c)`;
and `1 - 12/2 + 24/3 - 8/4 = 1`, which becomes `0` after subtracting `6/6`. -/
theorem fcc_octahedral_holes_every_item :
    (∀ c : Pt, csum c % 2 = 1 → (octVerts c).card = 6 ∧ (∀ p ∈ octVerts c, csum p % 2 = 0) ∧
      ∀ a ∈ octVerts c, ∀ b ∈ octVerts c, a ≠ b →
        sqDist a b = 2 ∨ (sqDist a b = 4 ∧ b - c = -(a - c))) ∧
    (∀ p : Pt, csum p % 2 = 0 →
      {x : Pt | csum x % 2 = 0 ∧ sqDist x p = 2}.ncard = 12 ∧
      {e : Finset Pt | e.card = 2 ∧ (∀ a ∈ e, sqDist a p = 2) ∧
        ∀ a ∈ e, ∀ b ∈ e, a ≠ b → sqDist a b = 2}.ncard = 24 ∧
      {e : Finset Pt | e.card = 3 ∧ (∀ a ∈ e, sqDist a p = 2) ∧
        ∀ a ∈ e, ∀ b ∈ e, a ≠ b → sqDist a b = 2}.ncard = 8 ∧
      {c : Pt | csum c % 2 = 1 ∧ p ∈ octVerts c}.ncard = 6) ∧
    (1 : ℚ) - 12 / 2 + 24 / 3 - 8 / 4 = 1 ∧ (1 : ℚ) - 12 / 2 + 24 / 3 - 8 / 4 - 6 / 6 = 0 := by
  refine ⟨fun c hc => ⟨card_octVerts c, fun p hp => octVerts_mem_fcc hc hp,
    fun a ha b hb hab => octVerts_adj_or_opp ha hb hab⟩, fun p hp => ⟨?_, ?_, ?_, ?_⟩,
    by norm_num, by norm_num⟩
  · have e : {x : Pt | csum x % 2 = 0 ∧ sqDist x p = 2} = (nbrsAt p : Set Pt) := by
      ext x
      simp only [Set.mem_setOf_eq, Finset.mem_coe, mem_nbrsAt, and_iff_right_iff_imp]
      intro h
      obtain ⟨y, hy, rfl⟩ := Finset.mem_map.1 (mem_nbrsAt.2 h)
      have : ∀ s ∈ nbrs, csum s % 2 = 0 := by decide
      have h1 := this y hy
      rw [addLeftEmbedding_apply, csum_add]
      omega
    rw [e, Set.ncard_coe_finset, nbrsAt, Finset.card_map, card_nbrs]
  · rw [ncard_cliques]; exact card_starTriangles
  · rw [ncard_cliques]; exact card_starTets
  · have e : {c : Pt | csum c % 2 = 1 ∧ p ∈ octVerts c}
        = (octOffsets.image (fun s => p - s) : Set Pt) := by
      ext c
      rw [Set.mem_setOf_eq, Finset.mem_coe, ← mem_octVerts_iff_centre, and_iff_right_iff_imp]
      intro h
      have h1 := octOffsets_csum_odd _ (mem_octVerts.1 h)
      have h2 := csum_add (p - c) c
      rw [sub_add_cancel] at h2
      omega
    rw [e, Set.ncard_coe_finset, card_octCentres]

end QOU.Nuclear.FccOctahedralCavities
