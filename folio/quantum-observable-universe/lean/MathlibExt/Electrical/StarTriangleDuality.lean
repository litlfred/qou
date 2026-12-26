import MathlibExt.Electrical.CitedStarTriangle
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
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

All statements are over a commutative ring (§7c): `x⁻¹` is `Ring.inverse x`, and each element that
is inverted is assumed to be a unit. No physical input.

## References

* A. E. Kennelly, Electrical World and Engineer 34 (1899) 413–414.
* T. Lam, P. Pylyavskyy, *Electrical networks and Lie theory*, Algebra Number Theory 9 (2015).
* J. R. Goldman, L. H. Kauffman, *Knots, tangles, and electrical networks*,
  Adv. Appl. Math. 14 (1993) 267–306.
* V. Bonzom, E. R. Livine, *Self-duality of the 6j-symbol and Fisher zeros for the tetrahedron*,
  arXiv:1905.00348.
-/

namespace MathlibExt.Electrical.StarTriangleDuality

open MathlibExt.Electrical.Cited QOU.Core.RingInverse

variable {K : Type*} [CommRing K]

/-! ## 1. Kennelly's maps under `c ↦ 1/c` -/

/-- **Δ→Y is Y→Δ conjugated by inversion.** For unit star conductances `(a,b,c)` with
`a + b + c` a unit, applying Kennelly's Δ→Y formula to the reciprocals `(1/a, 1/b, 1/c)` returns
the reciprocals of the Y→Δ triangle `(bc/S, ac/S, ab/S)`, in the same order (leg at a corner ↔ the
side opposite it). -/
theorem kennelly_deltaY_inv (a b c : K) (ha : IsUnit a) (hb : IsUnit b) (hc : IsUnit c)
    (hs : IsUnit (a + b + c)) :
    kennellyDeltaY (Ring.inverse a) (Ring.inverse b) (Ring.inverse c) =
      (Ring.inverse (kennellyYDelta a b c).1, Ring.inverse (kennellyYDelta a b c).2.1,
        Ring.inverse (kennellyYDelta a b c).2.2) := by
  have ea := Ring.mul_inverse_cancel a ha
  have eb := Ring.mul_inverse_cancel b hb
  have ec := Ring.mul_inverse_cancel c hc
  have es := Ring.mul_inverse_cancel _ hs
  simp only [kennellyDeltaY, kennellyYDelta]
  generalize Ring.inverse a = ia at ea ⊢
  generalize Ring.inverse b = ib at eb ⊢
  generalize Ring.inverse c = ic at ec ⊢
  generalize Ring.inverse (a + b + c) = i at es ⊢
  rw [inverse_eq_of_mul_eq_one (b := (a + b + c) * (ib * ic)) (a := b * c * i) (by grind),
    inverse_eq_of_mul_eq_one (b := (a + b + c) * (ia * ic)) (a := a * c * i) (by grind),
    inverse_eq_of_mul_eq_one (b := (a + b + c) * (ia * ib)) (a := a * b * i) (by grind),
    inverse_eq_of_mul_eq_one (b := a) (a := ia) (by grind),
    inverse_eq_of_mul_eq_one (b := b) (a := ib) (by grind),
    inverse_eq_of_mul_eq_one (b := c) (a := ic) (by grind)]
  simp only [Prod.mk.injEq]
  refine ⟨?_, ?_, ?_⟩ <;> grind

/-- The same, read the other way: Y→Δ on reciprocals is the reciprocal of Δ→Y. -/
theorem kennelly_yDelta_inv (A B C : K) (hA : IsUnit A) (hB : IsUnit B) (hC : IsUnit C)
    (hP : IsUnit (A * B + A * C + B * C)) :
    kennellyYDelta (Ring.inverse A) (Ring.inverse B) (Ring.inverse C) =
      (Ring.inverse (kennellyDeltaY A B C).1, Ring.inverse (kennellyDeltaY A B C).2.1,
        Ring.inverse (kennellyDeltaY A B C).2.2) := by
  have ea := Ring.mul_inverse_cancel A hA
  have eb := Ring.mul_inverse_cancel B hB
  have ec := Ring.mul_inverse_cancel C hC
  obtain ⟨i, eP⟩ := hP.exists_right_inv
  simp only [kennellyDeltaY, kennellyYDelta]
  generalize Ring.inverse A = ia at ea ⊢
  generalize Ring.inverse B = ib at eb ⊢
  generalize Ring.inverse C = ic at ec ⊢
  generalize hPP : A * B + A * C + B * C = P at eP ⊢
  rw [inverse_eq_of_mul_eq_one (b := A * B * C * i) (a := ia + ib + ic) (by grind),
    inverse_eq_of_mul_eq_one (b := A * i) (a := P * ia) (by grind),
    inverse_eq_of_mul_eq_one (b := B * i) (a := P * ib) (by grind),
    inverse_eq_of_mul_eq_one (b := C * i) (a := P * ic) (by grind)]
  simp only [Prod.mk.injEq]
  refine ⟨?_, ?_, ?_⟩ <;> grind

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
theorem k4_dual_tree_count (e01 e02 e03 e12 e13 e23 : K) (h01 : IsUnit e01)
    (h02 : IsUnit e02) (h03 : IsUnit e03) (h12 : IsUnit e12) (h13 : IsUnit e13)
    (h23 : IsUnit e23) :
    (k4Reduced (Ring.inverse e23) (Ring.inverse e13) (Ring.inverse e12) (Ring.inverse e03)
        (Ring.inverse e02) (Ring.inverse e01)).det * (e01 * e02 * e03 * e12 * e13 * e23) =
      (k4Reduced e01 e02 e03 e12 e13 e23).det := by
  rw [Matrix.det_fin_three, Matrix.det_fin_three]
  have h1 := Ring.mul_inverse_cancel _ h01
  have h2 := Ring.mul_inverse_cancel _ h02
  have h3 := Ring.mul_inverse_cancel _ h03
  have h4 := Ring.mul_inverse_cancel _ h12
  have h5 := Ring.mul_inverse_cancel _ h13
  have h6 := Ring.mul_inverse_cancel _ h23
  simp [k4Reduced]
  grind

/-! ## 3. The quarter-turned crossing is the inverse crossing -/

section Rotation

variable {R : Type*} [Ring R] [Algebra K R]

/-- **Product of a crossing and its quarter turn.** With `e * e = d • e`,
`(A + A⁻¹ e)(A⁻¹ + A e) = 1 + (A² + A⁻² + d) e`. -/
theorem rotated_mul (A d : K) (hA : IsUnit A) (e : R) (he : e * e = d • e) :
    (algebraMap K R A + Ring.inverse A • e) * (algebraMap K R (Ring.inverse A) + A • e) =
      1 + (A ^ 2 + Ring.inverse A ^ 2 + d) • e := by
  have h1 : algebraMap K R A * algebraMap K R (Ring.inverse A) = 1 := by
    rw [← map_mul, Ring.mul_inverse_cancel A hA, map_one]
  have hl : ∀ (c : K) (x : R), algebraMap K R c * x = c • x := fun c x =>
    (Algebra.smul_def c x).symm
  have hr : ∀ (c : K) (x : R), x * algebraMap K R c = c • x := fun c x => by
    rw [← Algebra.commutes, Algebra.smul_def]
  rw [add_mul, mul_add, mul_add, h1, hl, smul_mul_assoc, hr, smul_mul_assoc, mul_smul_comm, he,
    smul_smul, smul_smul, smul_smul, smul_smul, Ring.inverse_mul_cancel A hA, one_mul, add_smul, add_smul,
    sq, sq]
  abel

/-- **The quarter turn of `σ` is `σ⁻¹` at the Kauffman loop value.** If `d = −A² − A⁻²`, then
`(A + A⁻¹ e)(A⁻¹ + A e) = 1`. -/
theorem rotated_is_inverse (A : K) (hA : IsUnit A) (e : R)
    (he : e * e = (-A ^ 2 - Ring.inverse A ^ 2) • e) :
    (algebraMap K R A + Ring.inverse A • e) * (algebraMap K R (Ring.inverse A) + A • e) = 1 := by
  rw [rotated_mul A _ hA e he]
  have : A ^ 2 + Ring.inverse A ^ 2 + (-A ^ 2 - Ring.inverse A ^ 2) = 0 := by ring
  rw [this, zero_smul, add_zero]

/-- The quarter turn swaps the two smoothing weights, so their ratio goes to its reciprocal:
`(A / A⁻¹)⁻¹ = A⁻¹ / A`, that is `(A · A)⁻¹ = A⁻¹ · A⁻¹`, for a unit `A`. This is the `c ↦ 1/c` of
item 1. -/
theorem rotated_weight_ratio (A : K) (hA : IsUnit A) :
    Ring.inverse (A * Ring.inverse (Ring.inverse A)) = Ring.inverse A * Ring.inverse A := by
  have h := Ring.mul_inverse_cancel A hA
  generalize Ring.inverse A = i at h ⊢
  rw [inverse_eq_of_mul_eq_one (b := A) (a := i) (by grind)]
  exact inverse_eq_of_mul_eq_one (by grind)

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
  simp only [kksR, ne_eq, Prod.mk.injEq, Ring.inverse_eq_inv']
  norm_num

end MathlibExt.Electrical.StarTriangleDuality
