import Mathlib.Data.ZMod.Basic
import QOU.Core.AngledGluingCount
import QOU.Core.AngledGluingProduct
import QOU.Core.OctahedralEdges
import QOU.Core.FigureEightTable

/-!
# The gluing equations of the figure-eight knot complement

`figGluing` glues two tetrahedra to the complement of the figure-eight knot. Let `u` be a unit with `u ^ 6 = 1` in a commutative ring,
and give all six pairs of opposite edges the shape parameter `u`. Then the product is `1` around both edges (`edgeProd_figGluing`) and
along every closed normal curve in the link of the vertex (`curve_figGluing`).

**Why.** Six tetrahedra meet at each edge. The triangles of the link are drawn in the plane as equilateral triangles: `figSide t v k` is the
direction of the side in the face `k`, as a multiple of a sixth of a turn. The next side of a curve is the last one turned by a sixth of
a turn, to the left or to the right, and this holds in both tetrahedra. So a closed curve comes back to the same direction, and the
product is `1`.

`Word.figureEight_opp` checks the diagram: the word `0 0 1 0` has the planar-diagram code of the standard diagram of the figure-eight knot.
-/

set_option autoImplicit false

namespace QOU.Core.OctahedralGluing.Word

/-- **The diagram of the word `0 0 1 0` is the standard diagram of the figure-eight knot**, with planar-diagram code
`X[4,2,5,1] X[8,6,1,5] X[6,3,7,4] X[2,7,3,8]`, after a half turn of the names of the half-edges at three crossings. -/
theorem figureEight_opp : ∀ d : Fin 4 × Fin 4,
    QOU.Core.OctahedralGluing.figureEight.opp (d.1, d.2 + ![0, 2, 2, 2] d.1) =
      ((figureEight.diagram.opp d).1, (figureEight.diagram.opp d).2 + ![0, 2, 2, 2] (figureEight.diagram.opp d).1) := by
  decide

end QOU.Core.OctahedralGluing.Word

namespace QOU.Core.FigureEightComplement

open QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing QOU.Core.RileyIdealTriangulations

/-- One flag on each of the two edges. -/
def figEdges : Fin 2 → Flag 2 := ![(0, 0, 1), (0, 0, 2)]

/-- The directions of the sides of the triangles at the vertices, in sixths of a turn: `figSide t v k` is the side in the face `k` of the
triangle at the vertex `v` of the tetrahedron `t`. For `k = v` there is no side, and the value is not used. -/
def figSide : Fin 2 → Fin 4 → Fin 4 → ZMod 6 :=
  ![![![0, 0, 2, 4], ![0, 0, 4, 2], ![4, 0, 0, 2], ![0, 4, 2, 0]], ![![0, 1, 3, 5], ![3, 0, 1, 5], ![3, 5, 0, 1], ![1, 5, 3, 0]]]

theorem iterate_ne : ∀ φ : Flag 2, φ.2.1 ≠ φ.2.2 → ∀ j : Fin 6, 0 < j.1 → figGluing.next^[j] φ ≠ φ := by decide +kernel

theorem minimalPeriod_figGluing {φ : Flag 2} (hφ : φ.2.1 ≠ φ.2.2) : Function.minimalPeriod figGluing.next φ = 6 := by
  have hp : Function.IsPeriodicPt figGluing.next 6 φ :=
    (show ∀ φ : Flag 2, φ.2.1 ≠ φ.2.2 → figGluing.next^[6] φ = φ by decide +kernel) φ hφ
  refine le_antisymm (hp.minimalPeriod_le (by norm_num)) (not_lt.1 fun h => ?_)
  exact iterate_ne φ hφ ⟨_, h⟩ (hp.minimalPeriod_pos (by norm_num)) Function.iterate_minimalPeriod

theorem onDifferentEdges_figEdges : OnDifferentEdges figGluing figEdges := by
  have he : ∀ a, (figEdges a).2.1 ≠ (figEdges a).2.2 := by decide
  have key : ∀ a b, a ≠ b → ∀ m : Fin 6, figGluing.next^[m] (figEdges a) ≠ figEdges b ∧
      figGluing.next^[m] (figEdges a) ≠ flip (figEdges b) := by decide
  intro a b hab
  constructor <;> intro hm <;> obtain ⟨m, hm, e⟩ := Finset.mem_image.1 hm <;>
    rw [Finset.mem_range, minimalPeriod_figGluing (he a)] at hm
  · exact (key a b hab ⟨m, hm⟩).1 e
  · exact (key a b hab ⟨m, hm⟩).2 e

/-- **The next side** of a curve is the last one after a sixth of a turn. -/
theorem figSide_next : ∀ (t : Fin 2) (v a b : Fin 4), a ≠ v → b ≠ v → a ≠ b →
    figSide (figGluing.partner t b).1 (figGluing.perm t b v) (figGluing.perm t b b) =
      figSide t v a + if inversions ![v, a, b, 2 - v - a - b] % 2 = 1 then 1 else -1 := by
  decide

/-- Along a closed normal curve the numbers of left and right turns differ by a multiple of six. -/
theorem sum_turn {s : ℕ → Seg 2} {N : ℕ} (h : IsClosedCurve figGluing s N) :
    ((∑ j ∈ Finset.range N, (s j).turn : ℤ) : ZMod 6) = 0 := by
  let f : Seg 2 → ZMod 6 := fun s => figSide s.tet s.v s.enter
  have hf : ∀ j, f (s (j + 1)) = f (s j) + ((s j).turn : ZMod 6) := fun j => by
    obtain ⟨h1, h2, h3⟩ := h.follows j
    show figSide _ _ _ = _
    rw [h1, h2, h3, figSide_next _ _ _ _ (s j).enter_ne (s j).exit_ne (s j).ne]
    congr 1
    show _ = (((if _ then _ else _ : ℤ)) : ZMod 6)
    split_ifs <;> simp
  have : ∀ m, f (s m) = f (s 0) + ((∑ j ∈ Finset.range m, (s j).turn : ℤ) : ZMod 6) := by
    intro m
    induction m with
    | zero => simp
    | succ m ih => rw [hf, ih, Finset.sum_range_succ, Int.cast_add, add_assoc]
  have e := this N
  rw [h.closed] at e
  exact left_eq_add.1 e

variable {R : Type*} [CommRing R]

/-- **The product around both edges is `1`.** -/
theorem edgeProd_figGluing (u : R) (hu : u ^ 6 = 1) {φ : Flag 2} (hφ : φ.2.1 ≠ φ.2.2) :
    edgeProd figGluing (fun _ => u) φ = 1 := by
  rw [edgeProd, Finset.prod_const, Finset.card_range, minimalPeriod_figGluing hφ, hu]

/-- **The product along every closed normal curve is `1`.** -/
theorem curve_figGluing (u : Rˣ) (hu : u ^ 6 = 1) {s : ℕ → Seg 2} {N : ℕ} (h : IsClosedCurve figGluing s N) :
    ∏ j ∈ Finset.range N, u ^ (s j).turn = 1 := by
  obtain ⟨k, hk⟩ := (ZMod.intCast_zmod_eq_zero_iff_dvd _ 6).1 (sum_turn h)
  have : ∀ m, ∏ j ∈ Finset.range m, u ^ (s j).turn = u ^ ∑ j ∈ Finset.range m, (s j).turn := fun m => by
    induction m with
    | zero => simp
    | succ m ih => rw [Finset.prod_range_succ, Finset.sum_range_succ, zpow_add, ih]
  rw [this, hk, zpow_mul, show u ^ ((6 : ℕ) : ℤ) = 1 by rw [zpow_natCast, hu], one_zpow]

end QOU.Core.FigureEightComplement
