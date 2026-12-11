import Mathlib.Data.Finset.Powerset
import Mathlib.Data.Fintype.Fin
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Data.Matrix.Mul
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# The tetrahedron flip pairs opposite edges; the window element of a matrix block

1. **Flip = opposite-edge exchange** (`flip_faces_partition`, `flip_diagonals_opposite`). In a
   tetrahedron on `Fin 4`, the two faces containing an edge `e` and the two faces containing
   its complement `eᶜ` (the opposite edge) are disjoint and together are all four faces. So the
   2–2 flip of a square, which trades one pair of faces for the other, replaces the diagonal `e`
   by the opposite edge `eᶜ`: the pairing used by the tetrahedron's self-duality
   (`CellDiracDuality.tet_self_dual`). The fold of `prop:high-energy-impact-folding-rebound`
   (hinge `v₁v₂`, spine `v₀v₃`) is the case `e = {1,2}`.
2. **The window element of `Mat(n)` under the trace `t · tr`** (`window_eq`). The dual basis of
   the matrix units `E_ij` for the pairing `(x, y) ↦ t · tr(xy)` is `t⁻¹ E_ji`, and
   `∑ E_ij (t⁻¹ E_ji) = (n / t) · 1`. For a semisimple algebra `⊕_λ Mat(d_λ)` with trace
   `∑ t_λ tr_λ`, this element is `(d_λ / t_λ) · 1` on block `λ`; it is a scalar exactly when the
   ratios agree (`window_scalar_iff`), i.e. when `t_λ ∝ d_λ`.

   *Reading, not proved here:* in the Fukuma–Hosono–Kawai lattice state sum (triangles carry the
   trace of a product, dual edges carry the inverse pairing), a 1 → 3 split inserts this element
   (Lauda–Pfeiffer's window element). Snyder proves 1 → 3 invariance from the normalisation
   `Tr(1) = dim A`, which is the case `t_λ ∝ d_λ`. Linear algebra over a field; no physical input.

## References
* M. Fukuma, S. Hosono, H. Kawai, Commun. Math. Phys. 161 (1994) 157–176, arXiv:hep-th/9212154.
* N. Snyder, *Mednykh's formula via lattice topological quantum field theories*, arXiv:math/0703073.
-/

namespace MathlibExt.Electrical.TetFlipWindow

/-! ## 1. The flip -/

/-- The four faces of the tetrahedron on `Fin 4`. -/
def faces : Finset (Finset (Fin 4)) := (Finset.univ : Finset (Fin 4)).powersetCard 3

/-- The faces containing an edge `e`. -/
def facesOn (e : Finset (Fin 4)) : Finset (Finset (Fin 4)) := faces.filter (fun f => e ⊆ f)

/-- **The flip exchanges an edge with its opposite edge.** For every edge `e`, the two faces on
`e` and the two faces on `eᶜ` are disjoint, two each, and together all four faces. -/
theorem flip_faces_partition :
    ∀ e ∈ (Finset.univ : Finset (Fin 4)).powersetCard 2,
      (facesOn e).card = 2 ∧ (facesOn eᶜ).card = 2 ∧
      Disjoint (facesOn e) (facesOn eᶜ) ∧ facesOn e ∪ facesOn eᶜ = faces := by
  decide

/-- **The two diagonals of a flipped square are opposite edges.** If two faces share the edge
`e`, the other two faces share exactly `eᶜ`. -/
theorem flip_diagonals_opposite :
    ∀ e ∈ (Finset.univ : Finset (Fin 4)).powersetCard 2,
      ∀ f ∈ facesOn eᶜ, ∀ g ∈ facesOn eᶜ, f ≠ g → f ∩ g = eᶜ := by
  decide

/-! ### Every Pachner move is "simplex ↔ complementary simplex"

In dimension `d` the Pachner moves live in the boundary of the `(d+1)`-simplex, whose facets are
`univ.erase x` for the `d + 2` vertices `x`. A move replaces the facets containing a simplex `A` by
the facets containing its complement `Aᶜ`: `1 → 3` (`A` a vertex, `Aᶜ` a triangle) and the edge
flip (`A`, `Aᶜ` opposite edges) in dimension 2; `1 → 4` and `2 → 3` (`A` a face, `Aᶜ` an edge) in
dimension 3. The two sets of facets are complementary and their sizes are `|Aᶜ|` and `|A|`. -/

/-- A facet `univ.erase x` contains `A` iff `x ∉ A`. -/
theorem subset_erase_iff {m : ℕ} (A : Finset (Fin m)) (x : Fin m) :
    A ⊆ Finset.univ.erase x ↔ x ∉ A := by
  constructor
  · intro h hx; exact (Finset.mem_erase.mp (h hx)).1 rfl
  · intro hx y hy
    exact Finset.mem_erase.mpr ⟨fun h => hx (h ▸ hy), Finset.mem_univ y⟩

/-- **Pachner move = complement duality.** Every facet of the simplex boundary contains exactly
one of `A` and `Aᶜ`. -/
theorem pachner_complement {m : ℕ} (A : Finset (Fin m)) (x : Fin m) :
    (A ⊆ Finset.univ.erase x ↔ ¬ (Aᶜ ⊆ Finset.univ.erase x)) := by
  rw [subset_erase_iff, subset_erase_iff, Finset.mem_compl, not_not]

/-- The tetrahedra of the 4-simplex boundary on `Fin 5`. -/
def tets : Finset (Finset (Fin 5)) := (Finset.univ : Finset (Fin 5)).powersetCard 4

/-- **The 2 → 3 move.** The two tetrahedra on the face `{0,1,2}` and the three on the opposite
edge `{3,4}` are disjoint and together are all five tetrahedra. -/
theorem two_three_complement :
    (tets.filter (fun f => ({0, 1, 2} : Finset (Fin 5)) ⊆ f)).card = 2 ∧
    (tets.filter (fun f => ({3, 4} : Finset (Fin 5)) ⊆ f)).card = 3 ∧
    Disjoint (tets.filter (fun f => ({0, 1, 2} : Finset (Fin 5)) ⊆ f))
      (tets.filter (fun f => ({3, 4} : Finset (Fin 5)) ⊆ f)) ∧
    tets.filter (fun f => ({0, 1, 2} : Finset (Fin 5)) ⊆ f) ∪
      tets.filter (fun f => ({3, 4} : Finset (Fin 5)) ⊆ f) = tets := by
  decide

/-- The corpus fold: hinge `{1,2}`, spine `{0,3}`, opposite edges. -/
theorem fold_hinge_spine_opposite : ({1, 2} : Finset (Fin 4))ᶜ = {0, 3} := by decide

/-! ## 2. The window element -/

variable {K : Type*} [Field K] {n : Type*} [Fintype n] [DecidableEq n]

/-- Matrix unit `E_ij`. -/
def unit (i j : n) : Matrix n n K := Matrix.of fun a b => if a = i ∧ b = j then 1 else 0

/-- **Window element of `Mat(n)` for the trace `t · tr`.** -/
theorem window_eq (t : K) :
    ∑ i : n, ∑ j : n, unit i j * (t⁻¹ • unit j i) = ((Fintype.card n : K) * t⁻¹) • (1 : Matrix n n K) := by
  ext a b
  simp only [Matrix.sum_apply, Matrix.mul_apply, Matrix.smul_apply, unit, Matrix.of_apply,
    Matrix.one_apply, smul_eq_mul]
  by_cases hab : a = b
  · subst hab
    simp only [mul_ite, mul_one, mul_zero, ite_mul, zero_mul, ite_and, Finset.sum_ite_eq,
      Finset.sum_ite_eq', Finset.mem_univ, if_true, Finset.sum_const, Finset.card_univ,
      nsmul_eq_mul]
    ring
  · simp only [mul_ite, mul_one, mul_zero, ite_mul, zero_mul, ite_and,
      Finset.sum_ite_eq', Finset.mem_univ, if_true, if_neg hab]
    simp [hab]

/-- **The window is a scalar across blocks iff the trace weights are proportional to the block
dimensions.** For nonzero `d λ` and `t λ`, the ratios `d λ / t λ` all agree iff some `k` has
`t λ = k · d λ` for all `λ`. -/
theorem window_scalar_iff {ι : Type*} [Nonempty ι] (d t : ι → K) (hd : ∀ l, d l ≠ 0)
    (ht : ∀ l, t l ≠ 0) :
    (∀ l m, d l / t l = d m / t m) ↔ ∃ k : K, ∀ l, t l = k * d l := by
  constructor
  · intro h
    obtain ⟨l₀⟩ := ‹Nonempty ι›
    refine ⟨t l₀ / d l₀, fun l => ?_⟩
    have := h l l₀
    rw [div_eq_div_iff (ht l) (ht l₀)] at this
    rw [div_mul_eq_mul_div, eq_div_iff (hd l₀)]
    calc t l * d l₀ = d l₀ * t l := mul_comm _ _
      _ = t l₀ * d l := by rw [← this]; ring
  · rintro ⟨k, hk⟩ l m
    rw [hk l, hk m, div_eq_div_iff (by rw [← hk l]; exact ht l) (by rw [← hk m]; exact ht m)]
    ring


/-! ## Face-count changes of the complement moves

In `∂Δ^{m-1}` (vertices `Fin m`), the move `A ↦ Aᶜ` removes the interior faces of the star of
`A` (proper faces containing `A`) and inserts those of the star of `Aᶜ`. `pachnerDelta m A j` is
the resulting change in the number of `j`-faces. Read in dimension 3 (`m = 5`), the two cases
below are the vectors `move23 = (0,1,2,1)` and `move14 = (1,4,6,3)` that
`QOU.QTetrahedron.PachnerCounts` records by hand; here they are computed from the complement
rule alone. -/

/-- Number of proper `j`-faces of the simplex on `Fin m` that contain `A`. -/
def starCount (m : ℕ) (A : Finset (Fin m)) (j : ℕ) : ℤ :=
  (((Finset.univ : Finset (Fin m)).powersetCard (j + 1)).filter
    (fun s => A ⊆ s ∧ s ≠ Finset.univ)).card

/-- Change in the `j`-face count under `A ↦ Aᶜ`. -/
def pachnerDelta (m : ℕ) (A : Finset (Fin m)) (j : ℕ) : ℤ :=
  starCount m Aᶜ j - starCount m A j

/-- **2–3 move, from the complement rule:** `(ΔV, ΔE, ΔF, ΔT) = (0, 1, 2, 1)`. -/
theorem pachnerDelta_two_three :
    (pachnerDelta 5 {0, 1, 2} 0, pachnerDelta 5 {0, 1, 2} 1, pachnerDelta 5 {0, 1, 2} 2,
      pachnerDelta 5 {0, 1, 2} 3) = (0, 1, 2, 1) := by decide

/-- **1–4 move, from the complement rule:** `(ΔV, ΔE, ΔF, ΔT) = (1, 4, 6, 3)`. -/
theorem pachnerDelta_one_four :
    (pachnerDelta 5 {0, 1, 2, 3} 0, pachnerDelta 5 {0, 1, 2, 3} 1,
      pachnerDelta 5 {0, 1, 2, 3} 2, pachnerDelta 5 {0, 1, 2, 3} 3) = (1, 4, 6, 3) := by decide

/-- **2–2 flip on a surface:** no count changes. -/
theorem pachnerDelta_flip :
    (pachnerDelta 4 {0, 1} 0, pachnerDelta 4 {0, 1} 1, pachnerDelta 4 {0, 1} 2) = (0, 0, 0) := by
  decide

/-- **1–3 split on a surface** (the dual of Y→Δ): `(ΔV, ΔE, ΔF) = (1, 3, 2)`. -/
theorem pachnerDelta_one_three :
    (pachnerDelta 4 {0, 1, 2} 0, pachnerDelta 4 {0, 1, 2} 1, pachnerDelta 4 {0, 1, 2} 2) =
      (1, 3, 2) := by decide

/-- **Each move's inverse is the complement move, and its count change is the negative.** -/
theorem pachnerDelta_compl (m : ℕ) (A : Finset (Fin m)) (j : ℕ) :
    pachnerDelta m Aᶜ j = - pachnerDelta m A j := by
  simp [pachnerDelta, compl_compl]

end MathlibExt.Electrical.TetFlipWindow
