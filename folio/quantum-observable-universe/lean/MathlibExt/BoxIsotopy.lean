import Mathlib.Geometry.Manifold.PartitionOfUnity
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Analysis.Calculus.FDeriv.Prod
import Mathlib.Analysis.Calculus.Deriv.Prod
import Mathlib.Data.Finset.Sort

/-!
# Disjoint boxes and Hamiltonian fields in the plane

The Hamiltonian field of a function on the plane, closed boxes, and pairwise disjointness of a finite
family of boxes. That two such families with the same areas are carried to each other by Hamiltonian flows
is proved in `QOU/Transcendental/MathlibExt/ReebFlow/BoxIsotopy/`.
-/

open Set Topology
open scoped ContDiff Manifold

noncomputable section

namespace MathlibExt.BoxIsotopy

/-- The Hamiltonian vector field `(∂h/∂y, -∂h/∂x)`. -/
def field (h : ℝ × ℝ → ℝ) (p : ℝ × ℝ) : ℝ × ℝ :=
  (fderiv ℝ h p (0, 1), -fderiv ℝ h p (1, 0))

/-- A smooth function with compact support. -/
def Good (h : ℝ × ℝ → ℝ) : Prop := ContDiff ℝ ∞ h ∧ HasCompactSupport h

variable {M : ℝ}

theorem field_neg (h : ℝ × ℝ → ℝ) (p : ℝ × ℝ) : field (fun x => -h x) p = -field h p := by
  simp [field]

/-- A box: its lower left corner, its width and its height. -/
@[ext] structure Box where
  x : ℝ
  y : ℝ
  w : ℝ
  h : ℝ

/-- The point of the box with relative coordinates `s, t`. -/
def Box.pt (b : Box) (s t : ℝ) : ℝ × ℝ := (b.x + s * b.w, b.y + t * b.h)

/-- The box as a closed set. -/
def Box.set (b : Box) : Set (ℝ × ℝ) := Icc b.x (b.x + b.w) ×ˢ Icc b.y (b.y + b.h)

theorem Box.pt_mem {b : Box} (hw : 0 ≤ b.w) (hh : 0 ≤ b.h) {s t : ℝ} (hs : s ∈ Icc (0 : ℝ) 1)
    (ht : t ∈ Icc (0 : ℝ) 1) : b.pt s t ∈ b.set := by
  simp only [Box.pt, Box.set, mem_prod, mem_Icc]
  refine ⟨⟨?_, ?_⟩, ?_, ?_⟩ <;> nlinarith [hs.1, hs.2, ht.1, ht.2]

variable {ι : Type*}

theorem field_linear (u v : ℝ) (p : ℝ × ℝ) : field (fun p => u * p.2 - v * p.1) p = (u, v) := by
  have h : HasFDerivAt (fun p : ℝ × ℝ => u * p.2 - v * p.1)
      (u • ContinuousLinearMap.snd ℝ ℝ ℝ - v • ContinuousLinearMap.fst ℝ ℝ ℝ) p :=
    ((hasFDerivAt_snd).const_mul u).sub ((hasFDerivAt_fst).const_mul v)
  simp [field, h.fderiv]

theorem field_mul (m c d : ℝ) (p : ℝ × ℝ) :
    field (fun p => m * ((p.1 - c) * (p.2 - d))) p = (m * (p.1 - c), -(m * (p.2 - d))) := by
  have h : HasFDerivAt (fun p : ℝ × ℝ => m * ((p.1 - c) * (p.2 - d)))
      (m • ((p.1 - c) • ContinuousLinearMap.snd ℝ ℝ ℝ + (p.2 - d) • ContinuousLinearMap.fst ℝ ℝ ℝ)) p :=
    (((hasFDerivAt_fst).sub_const c).mul ((hasFDerivAt_snd).sub_const d)).const_mul m
  simp [field, h.fderiv]

/-! ### Parking -/

/-- Two boxes are separated by a vertical or a horizontal line. -/
def Sep (b c : Box) : Prop :=
  b.x + b.w < c.x ∨ c.x + c.w < b.x ∨ b.y + b.h < c.y ∨ c.y + c.h < b.y

theorem Sep.disjoint {b c : Box} (h : Sep b c) : Disjoint b.set c.set := by
  rw [Set.disjoint_left]
  rintro ⟨x, y⟩ h1 h2
  simp only [Box.set, mem_prod, mem_Icc] at h1 h2
  rcases h with h | h | h | h <;> linarith [h1.1.1, h1.1.2, h1.2.1, h1.2.2, h2.1.1, h2.1.2, h2.2.1, h2.2.2]

theorem sep_of_disjoint {b c : Box} (hb : 0 ≤ b.w ∧ 0 ≤ b.h) (hc : 0 ≤ c.w ∧ 0 ≤ c.h)
    (h : Disjoint b.set c.set) : Sep b c := by
  by_contra hn
  simp only [Sep, not_or, not_lt] at hn
  obtain ⟨h1, h2, h3, h4⟩ := hn
  have h' := Set.disjoint_left.1 h
  refine @h' (max b.x c.x, max b.y c.y) ?_ ?_ <;>
  · simp only [Box.set, mem_prod, mem_Icc, le_max_left, le_max_right, true_and, max_le_iff]
    refine ⟨⟨?_, ?_⟩, ?_, ?_⟩ <;> linarith [hb.1, hb.2, hc.1, hc.2]

/-- The parking position: the boxes stand in a row, one in each column of width `W`. -/
def park (e : ι → ℕ) (X Y W : ℝ) (b : ι → Box) : ι → Box :=
  fun i => ⟨X + e i * W, Y, (b i).w, (b i).h⟩

theorem column_sep {e : ι → ℕ} (he : Function.Injective e) {i j : ι} (hij : j ≠ i) {X W w w' : ℝ}
    (hw : w < W) (hw' : w' < W) (h0 : 0 ≤ W) :
    X + e i * W + w < X + e j * W ∨ X + e j * W + w' < X + e i * W := by
  rcases lt_or_gt_of_ne (fun h => hij (he h) : e j ≠ e i) with h | h
  · right
    have : ((e j + 1 : ℕ) : ℝ) ≤ e i := by exact_mod_cast h
    push_cast at this; nlinarith
  · left
    have : ((e i + 1 : ℕ) : ℝ) ≤ e j := by exact_mod_cast h
    push_cast at this; nlinarith

end MathlibExt.BoxIsotopy
