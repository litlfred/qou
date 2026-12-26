import QOU.Core.AngledGluingCorner
import QOU.Core.SurfacePeriods

/-!
# The symplectic relation of Neumann and Zagier

Let `x`, `y` be tangent directions of a gluing `G` of ideal tetrahedra: their values add up to `0` in
every tetrahedron and around every edge. The vertex links are a triangulated surface, `x` gives a
closed cochain on it, and the period of this cochain is the holonomy of `x`.

`IsTangent.symplectic`: if the closed normal curves `l j`, `m j` form a symplectic basis of the
homology of the links, then
`2 Σᵢ (x(i,1) y(i,0) − x(i,0) y(i,1)) = Σⱼ (x(m j) y(l j) − x(l j) y(m j))`.

The proof is Riemann's bilinear relation on the links. An edge of the gluing gives a vertex of the
links at each of its two ends. Seen from the two ends the tetrahedra around the edge follow each other
in opposite directions, so the polygons around the vertices cancel in pairs.

-- Ref: [neumann-cspaper] Neumann, *Combinatorics of triangulations and the Chern–Simons invariant for
--   hyperbolic 3-manifolds*, Lemma 3.2 and Theorem 4.1.
-- Ref: [neumann-zagier-1985] Neumann, Zagier, *Volumes of hyperbolic three-manifolds*, Corollary 2.4.
-/

set_option autoImplicit false

namespace QOU.Core.AngledGluing

open QOU.Core.IdealGluingCombinatorics Finset

variable {n : ℕ} {G : Gluing n} {R : Type*} [CommRing R]

/-- The cochain on the vertex links that takes the value of `x` at the edge of each corner. -/
def linkCochain {M : Type*} (x : Fin n × Fin 3 → M) (e : ProperSide n) : M := x (sideKey e.1)

theorem IsTangent.isClosed {M : Type*} [AddCommGroup M] {x : Fin n × Fin 3 → M}
    (hx : IsTangent G x) (h : G.WellFormed) : (linkSides h).IsClosed (linkCochain x) where
  tri e := by
    have := hx.tet e.1.1
    have hs : ∀ c : Fin 3, ∑ j, x (e.1.1, j) = x (e.1.1, c) + x (e.1.1, c + 2) + x (e.1.1, c + 1) := by
      intro c
      rw [Fin.sum_univ_three]
      fin_cases c
      · show _ = x (e.1.1, 0) + x (e.1.1, 2) + x (e.1.1, 1)
        abel
      · show _ = x (e.1.1, 1) + x (e.1.1, 0) + x (e.1.1, 2)
        abel
      · show _ = x (e.1.1, 2) + x (e.1.1, 1) + x (e.1.1, 0)
        abel
    rw [hs (sideKey e.1).2] at this
    show x (sideKey e.1) + x (sideKey (rot e.1)) + x (sideKey (rot (rot e.1))) = 0
    rwa [sideKey_rot_rot e.2, sideKey_rot e.2]
  vertex e := by
    have hr : ∀ v k, v ≠ k → rotFace v k ≠ rotFace v (rotFace v k) := by decide
    exact (edgeSum_cornerFlag h x e).symm.trans (hx.edge _ (hr _ _ e.2))

/-! ## The two ends of an edge -/

/-- The corner at the other end of the same edge of the tetrahedron. -/
def otherEnd (e : ProperSide n) : ProperSide n := ⟨(e.1.1, e.1.2.2, e.1.2.1), e.2.symm⟩

theorem otherEnd_otherEnd (e : ProperSide n) : otherEnd (otherEnd e) = e := rfl

theorem linkCochain_otherEnd {M : Type*} (x : Fin n × Fin 3 → M) (e : ProperSide n) :
    linkCochain x (otherEnd e) = linkCochain x e := by
  have : ∀ v k, edgeLabel k v = edgeLabel v k := by decide
  exact congrArg x (Prod.ext rfl (this _ _))

theorem around_eq (h : G.WellFormed) (e : ProperSide n) :
    ((linkSides h).around e).1 = ((G.partner e.1.1 (rotFace e.1.2.1 e.1.2.2)).1,
      G.perm e.1.1 (rotFace e.1.2.1 e.1.2.2) e.1.2.1,
      G.perm e.1.1 (rotFace e.1.2.1 e.1.2.2) e.1.2.2) := by
  show rot (cross G (rot e.1)) = _
  simp only [rot, cross]
  rw [rotFace_perm h _ _ _ _ (rotFace_ne _ _ e.2).1, rotFace_rotFace_rotFace]

/-- **From the other end one goes around the edge in the opposite direction.** -/
theorem around_otherEnd_around (h : G.WellFormed) (e : ProperSide n) :
    (linkSides h).around (otherEnd ((linkSides h).around e)) = otherEnd e := by
  have hr : ∀ v k, v ≠ k → rotFace k (rotFace k v) = rotFace v k := by decide
  refine Subtype.ext ?_
  rw [around_eq]
  simp only [otherEnd, around_eq]
  rw [rotFace_perm h _ _ _ _ e.2.symm, hr _ _ e.2]
  have o := h.2.2.1 e.1.1 (rotFace e.1.2.1 e.1.2.2)
  have q := h.2.2.2.1 e.1.1 (rotFace e.1.2.1 e.1.2.2)
  have r := h.2.1 e.1.1 (rotFace e.1.2.1 e.1.2.2)
  rw [← o] at q r
  rw [q, q, r]

/-- The polygons around the two ends of an edge cancel. -/
theorem IsTangent.two_mul_vertexArea (h : G.WellFormed) {x y : Fin n × Fin 3 → R}
    (hy : IsTangent G y) {u : ProperSide n → R}
    (hu : (linkSides h).IsPotential u (linkCochain x)) :
    2 * (linkSides h).vertexArea u (linkCochain y) = 0 := by
  have hw : (linkSides h).IsPotential (fun e => -u ((linkSides h).around (otherEnd e)))
      (linkCochain x) := fun e => by
    simp only [around_otherEnd_around, hu (otherEnd e), linkCochain_otherEnd]
    ring
  have h1 := (linkSides h).vertexArea_congr hu hw (hy.isClosed h)
  have h2 : (linkSides h).vertexArea (fun e => -u ((linkSides h).around (otherEnd e)))
      (linkCochain y) = -(linkSides h).vertexArea u (linkCochain y) := by
    have := Function.Bijective.sum_comp (Function.Involutive.bijective otherEnd_otherEnd)
      fun e => (u e + u ((linkSides h).around e)) * linkCochain y e
    rw [Sides.vertexArea, Sides.vertexArea, ← this, ← sum_neg_distrib]
    refine sum_congr rfl fun e _ => ?_
    simp only [around_otherEnd_around, linkCochain_otherEnd]
    ring
  rw [h2] at h1
  linear_combination h1

/-! ## The symplectic form -/

/-- The symplectic form of the tetrahedra. -/
def omega (x y : Fin n × Fin 3 → R) : R := ∑ i, (x (i, 1) * y (i, 0) - x (i, 0) * y (i, 1))

theorem sum_properSide {M : Type*} [AddCommMonoid M] (F : Fin n × Fin 3 → M) :
    ∑ e : ProperSide n, F (sideKey e.1) = ∑ i, 4 • ∑ c, F (i, c) := by
  rw [← sum_subtype (p := fun d : Side n => d.2.1 ≠ d.2.2)
    (univ.filter fun d : Side n => d.2.1 ≠ d.2.2) (by simp) fun d => F (sideKey d), sum_filter,
    Fintype.sum_prod_type]
  refine sum_congr rfl fun i _ => ?_
  simp only [Fintype.sum_prod_type, Fin.sum_univ_four, Fin.sum_univ_three, sideKey]
  simp [edgeLabel, succ_nsmul]
  abel

theorem IsTangent.area_eq (h : G.WellFormed) {x y : Fin n × Fin 3 → R} (hx : IsTangent G x)
    (hy : IsTangent G y) :
    (linkSides h).area (linkCochain x) (linkCochain y) = 12 * omega x y := by
  have h1 : (linkSides h).area (linkCochain x) (linkCochain y) = ∑ e : ProperSide n,
      (fun k : Fin n × Fin 3 => x k * y (k.1, k.2 + 2) - x (k.1, k.2 + 2) * y k) (sideKey e.1) := by
    refine sum_congr rfl fun e _ => ?_
    show x (sideKey e.1) * y (sideKey (rot e.1)) - x (sideKey (rot e.1)) * y (sideKey e.1) = _
    rw [sideKey_rot e.2]
  refine (h1.trans ((by congr!) : _ = _)).trans ((sum_properSide fun k : Fin n × Fin 3 =>
    x k * y (k.1, k.2 + 2) - x (k.1, k.2 + 2) * y k).trans ?_)
  rw [omega, mul_sum]
  refine sum_congr rfl fun i _ => ?_
  have h2 := hx.tet i
  have h3 := hy.tet i
  rw [Fin.sum_univ_three] at h2 h3 ⊢
  have e1 : (0 : Fin 3) + 2 = 2 := rfl
  have e2 : (1 : Fin 3) + 2 = 0 := rfl
  have e3 : (2 : Fin 3) + 2 = 1 := rfl
  simp only [e1, e2, e3, nsmul_eq_mul, Nat.cast_ofNat]
  linear_combination 4 * (y (i, 1) - y (i, 0)) * h2 + 4 * (x (i, 0) - x (i, 1)) * h3

/-- **Lemma 3.2 of Neumann**, over a commutative ring, with the numerical factor cleared. -/
theorem IsTangent.symplectic_mul (h : G.WellFormed) {ι : Type*} [Fintype ι]
    {l m : ι → (linkSides h).Curve} (hB : Sides.IsSymplecticBasis R l m)
    {x y : Fin n × Fin 3 → R} (hx : IsTangent G x) (hy : IsTangent G y) :
    48 * (2 * omega x y) =
      48 * ∑ j, ((m j).eval (linkCochain x) * (l j).eval (linkCochain y) -
        (l j).eval (linkCochain x) * (m j).eval (linkCochain y)) := by
  obtain ⟨u, hu⟩ := (linkSides h).exists_isPotential (hx.isClosed h).vertex
  have h1 := hB.bilinear hu (hx.isClosed h) (hy.isClosed h)
  have h2 := hy.two_mul_vertexArea h hu
  rw [Sides.pairing, hx.area_eq h hy] at h1
  linear_combination 2 * h1 - 12 * h2

/-- **Lemma 3.2 of Neumann.** -/
theorem IsTangent.symplectic (h48 : IsLeftRegular (48 : R)) (h : G.WellFormed) {ι : Type*}
    [Fintype ι] {l m : ι → (linkSides h).Curve} (hB : Sides.IsSymplecticBasis R l m)
    {x y : Fin n × Fin 3 → R} (hx : IsTangent G x) (hy : IsTangent G y) :
    2 * omega x y = ∑ j, ((m j).eval (linkCochain x) * (l j).eval (linkCochain y) -
      (l j).eval (linkCochain x) * (m j).eval (linkCochain y)) :=
  h48 (hx.symplectic_mul h hB hy)

end QOU.Core.AngledGluing
