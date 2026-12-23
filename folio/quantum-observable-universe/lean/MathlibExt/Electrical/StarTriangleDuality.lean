import MathlibExt.Electrical.CitedStarTriangle
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Star–triangle and duality: Kennelly's two maps, the self-dual tetrahedron, and the rotated crossing

Three exact statements relating Kennelly's star–triangle (Y–Δ) move to duality.

1. **Kennelly's two maps are each other's reciprocal.** Planar duality of electrical networks
   sends a conductance `c` to `1/c` on the dual edge, and sends a star to a triangle with each
   star leg dual to the triangle side opposite its corner. Under that dictionary the Δ→Y formula
   is the Y→Δ formula: `kennellyDeltaY a⁻¹ b⁻¹ c⁻¹ = (kennellyYDelta a b c)⁻¹`, componentwise
   (`kennelly_deltaY_inv`). So Y–Δ is not itself a duality (a star and a triangle are not planar
   duals of each other); it *commutes* with duality: Y→Δ on a network is Δ→Y on its dual.

2. **The tetrahedron is self-dual, edge to opposite edge.** The 1-skeleton `K₄` of a tetrahedron
   is a planar graph whose planar dual is again `K₄`, the dual of edge `ij` being the opposite edge
   `kl`. With reciprocal conductances on opposite edges, the weighted spanning-tree count (the
   reduced Laplacian determinant, Kirchhoff) satisfies `τ(dual) · ∏ c = τ(c)`
   (`k4_dual_tree_count`). This is the matrix-tree form of "tree ↦ dual of its complement".

3. **The rotated crossing is the inverse crossing.** In an algebra with an element `e`,
   `e² = d·e`, put `σ = A + A⁻¹ e` (a crossing, Kauffman bracket form) and let `ρ = A e + A⁻¹`
   be the crossing turned by a quarter turn, which is what the cup and cap of a rigid (pivotal)
   category do to the picture: they swap the two smoothings `1` and `e`. Then `σ ρ = 1`
   exactly when `d = −A² − A⁻²` (`rotated_mul`, `rotated_is_inverse`). On the checkerboard
   (Tait) graph a quarter turn exchanges the graph with its planar dual, and the ratio of the two
   smoothing weights goes from `A/A⁻¹` to its reciprocal: this is the same `c ↦ 1/c` as in item 1,
   and for weights that are powers of `A` it is the bar involution `A ↦ A⁻¹`.

All statements are rational identities over a generic field (§7c). No physical input.

## References

* A. E. Kennelly, Electrical World and Engineer 34 (1899) 413–414.
* T. Lam, P. Pylyavskyy, *Electrical networks and Lie theory*, Algebra Number Theory 9 (2015).
* J. R. Goldman, L. H. Kauffman, *Knots, tangles, and electrical networks*,
  Adv. Appl. Math. 14 (1993) 267–306.
* V. Bonzom, E. R. Livine, *Self-duality of the 6j-symbol and Fisher zeros for the tetrahedron*,
  arXiv:1905.00348.
-/

namespace MathlibExt.Electrical.StarTriangleDuality

open MathlibExt.Electrical.Cited

variable {K : Type*} [Field K]

/-! ## 1. Kennelly's maps under `c ↦ 1/c` -/

/-- **Δ→Y is Y→Δ conjugated by inversion.** For nonzero star conductances `(a,b,c)` with
`a + b + c ≠ 0`, applying Kennelly's Δ→Y formula to the reciprocals `(1/a, 1/b, 1/c)` returns the
reciprocals of the Y→Δ triangle `(bc/S, ac/S, ab/S)`, in the same order (leg at a corner ↔ the
side opposite it). -/
theorem kennelly_deltaY_inv (a b c : K) (ha : a ≠ 0) (hb : b ≠ 0) (hc : c ≠ 0)
    (hs : a + b + c ≠ 0) :
    kennellyDeltaY a⁻¹ b⁻¹ c⁻¹ =
      ((kennellyYDelta a b c).1⁻¹, (kennellyYDelta a b c).2.1⁻¹, (kennellyYDelta a b c).2.2⁻¹) := by
  simp only [kennellyDeltaY, kennellyYDelta, Prod.mk.injEq]
  refine ⟨?_, ?_, ?_⟩ <;> field_simp <;> ring

/-- The same, read the other way: Y→Δ on reciprocals is the reciprocal of Δ→Y. -/
theorem kennelly_yDelta_inv (A B C : K) (hA : A ≠ 0) (hB : B ≠ 0) (hC : C ≠ 0)
    (hP : A * B + A * C + B * C ≠ 0) :
    kennellyYDelta A⁻¹ B⁻¹ C⁻¹ =
      ((kennellyDeltaY A B C).1⁻¹, (kennellyDeltaY A B C).2.1⁻¹, (kennellyDeltaY A B C).2.2⁻¹) := by
  have hS : A⁻¹ + B⁻¹ + C⁻¹ = (A * B + A * C + B * C) / (A * B * C) := by
    field_simp; ring
  simp only [kennellyDeltaY, kennellyYDelta, Prod.mk.injEq, hS]
  refine ⟨?_, ?_, ?_⟩ <;> field_simp

/-! ## 2. The tetrahedron `K₄` is self-dual, edge ↔ opposite edge -/

/-- Reduced Laplacian of `K₄` on vertices `0,1,2,3`, grounded at `3`, with conductance `wij` on
edge `ij`. Its determinant is the weighted spanning-tree count (Kirchhoff). -/
def k4Reduced (w01 w02 w03 w12 w13 w23 : K) : Matrix (Fin 3) (Fin 3) K :=
  !![w01 + w02 + w03, -w01, -w02;
     -w01, w01 + w12 + w13, -w12;
     -w02, -w12, w02 + w12 + w23]

/-- **Weighted self-duality of the tetrahedron.** Give each edge of `K₄` the reciprocal of the
conductance of its opposite edge (`01 ↔ 23`, `02 ↔ 13`, `03 ↔ 12`). The spanning-tree count of
the dual network, times the product of all six conductances, is the spanning-tree count of the
original network. -/
theorem k4_dual_tree_count (e01 e02 e03 e12 e13 e23 : K) (h01 : e01 ≠ 0) (h02 : e02 ≠ 0)
    (h03 : e03 ≠ 0) (h12 : e12 ≠ 0) (h13 : e13 ≠ 0) (h23 : e23 ≠ 0) :
    (k4Reduced e23⁻¹ e13⁻¹ e12⁻¹ e03⁻¹ e02⁻¹ e01⁻¹).det * (e01 * e02 * e03 * e12 * e13 * e23) =
      (k4Reduced e01 e02 e03 e12 e13 e23).det := by
  rw [Matrix.det_fin_three, Matrix.det_fin_three]
  simp [k4Reduced]
  field_simp
  ring

/-! ## 3. The quarter-turned crossing is the inverse crossing -/

section Rotation

variable {R : Type*} [Ring R] [Algebra K R]

/-- **Product of a crossing and its quarter turn.** With `e * e = d • e`,
`(A + A⁻¹ e)(A⁻¹ + A e) = 1 + (A² + A⁻² + d) e`. -/
theorem rotated_mul (A d : K) (hA : A ≠ 0) (e : R) (he : e * e = d • e) :
    (algebraMap K R A + A⁻¹ • e) * (algebraMap K R A⁻¹ + A • e) =
      1 + (A ^ 2 + A⁻¹ ^ 2 + d) • e := by
  have h1 : algebraMap K R A * algebraMap K R A⁻¹ = 1 := by
    rw [← map_mul, mul_inv_cancel₀ hA, map_one]
  have hl : ∀ (c : K) (x : R), algebraMap K R c * x = c • x := fun c x =>
    (Algebra.smul_def c x).symm
  have hr : ∀ (c : K) (x : R), x * algebraMap K R c = c • x := fun c x => by
    rw [← Algebra.commutes, Algebra.smul_def]
  rw [add_mul, mul_add, mul_add, h1, hl, smul_mul_assoc, hr, smul_mul_assoc, mul_smul_comm, he,
    smul_smul, smul_smul, smul_smul, smul_smul, inv_mul_cancel₀ hA, one_mul, add_smul, add_smul,
    sq, sq]
  abel

/-- **The quarter turn of `σ` is `σ⁻¹` at the Kauffman loop value.** If `d = −A² − A⁻²`, then
`(A + A⁻¹ e)(A⁻¹ + A e) = 1`. -/
theorem rotated_is_inverse (A : K) (hA : A ≠ 0) (e : R)
    (he : e * e = (-A ^ 2 - A⁻¹ ^ 2) • e) :
    (algebraMap K R A + A⁻¹ • e) * (algebraMap K R A⁻¹ + A • e) = 1 := by
  rw [rotated_mul A _ hA e he]
  have : A ^ 2 + A⁻¹ ^ 2 + (-A ^ 2 - A⁻¹ ^ 2) = 0 := by ring
  rw [this, zero_smul, add_zero]

/-- The quarter turn swaps the two smoothing weights, so their ratio goes to its reciprocal:
`(A / A⁻¹)⁻¹ = A⁻¹ / A`. This is the `c ↦ 1/c` of item 1. -/
theorem rotated_weight_ratio (A : K) : (A / A⁻¹)⁻¹ = A⁻¹ / A := by
  rw [inv_div]

end Rotation

/-! ## 4. The 1 → 3 and 1 → 4 splits change the dual cell graph by Y → Δ and star → `K₄` -/

/-- The three children of the triangle `{0,1,2}` split at a new point `3`. -/
def triChildren : Fin 3 → Finset (Fin 4) := fun i => insert 3 ((({0, 1, 2} : Finset (Fin 4))).erase i.castSucc)

/-- **1 → 3 split, dual side.** Every two children share an edge (two vertices), so in the dual
cell graph (one vertex per triangle, one edge per shared side) the one old vertex is replaced by a
triangle: Y → Δ on the dual. -/
theorem triChildren_pairwise_share_edge :
    ∀ i j : Fin 3, i ≠ j → (triChildren i ∩ triChildren j).card = 2 := by decide

/-- The four children of the tetrahedron `{0,1,2,3}` split at a new point `4`. -/
def tetChildren : Fin 4 → Finset (Fin 5) :=
  fun i => insert 4 ((({0, 1, 2, 3} : Finset (Fin 5))).erase i.castSucc)

/-- **1 → 4 split, dual side.** Every two children share a face (three vertices), so in the dual
cell graph the one old vertex is replaced by `K₄`: star → mesh on the dual. -/
theorem tetChildren_pairwise_share_face :
    ∀ i j : Fin 4, i ≠ j → (tetChildren i ∩ tetChildren j).card = 3 := by decide

/-! ## 5. The electrical braid relation across the dual -/

/-- **The KKS / Lam–Pylyavskyy parameter map commutes with reversal.** Under planar duality a
boundary spike `u_odd(t)` (weight `1/t`) becomes a boundary edge `u_even(t)` (weight `t`): the
generator index moves by one and `t` is unchanged, so the relation at `(i, i+1)` is carried to
the relation at `(i+1, i+2)`, and the star side and triangle side change places. On the
parameter map this is reading the triple backwards, which `kksR` respects. -/
theorem kksR_reverse (x₁ x₂ x₃ : K) :
    kksR (x₃, x₂, x₁) = ((kksR (x₁, x₂, x₃)).2.2, (kksR (x₁, x₂, x₃)).2.1, (kksR (x₁, x₂, x₃)).1) := by
  simp only [kksR, Prod.mk.injEq]
  have hD : x₃ + x₁ + x₃ * x₂ * x₁ = x₁ + x₃ + x₁ * x₂ * x₃ := by ring
  rw [hD]
  refine ⟨?_, rfl, ?_⟩ <;> ring

/-- **Inverting the parameters alone is NOT a symmetry of the relation** (scope (a): this map,
alone). At `(2,3,5)` over `ℚ`, `kksR` of the reciprocals differs from the reciprocal of `kksR`.
So the duality of the braid relation is carried by the index shift, not by `t ↦ 1/t`. -/
theorem kksR_not_inv_equivariant :
    kksR ((2 : ℚ)⁻¹, (3 : ℚ)⁻¹, (5 : ℚ)⁻¹) ≠
      ((kksR ((2 : ℚ), 3, 5)).1⁻¹, (kksR ((2 : ℚ), 3, 5)).2.1⁻¹, (kksR ((2 : ℚ), 3, 5)).2.2⁻¹) := by
  simp only [kksR, ne_eq, Prod.mk.injEq]
  norm_num

end MathlibExt.Electrical.StarTriangleDuality
