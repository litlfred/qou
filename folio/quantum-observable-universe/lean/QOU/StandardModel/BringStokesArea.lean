import QOU.BraidsAndKnots.ShapedTetrahedraScAndNonAbelianStokes
import QOU.FluidDynamics.BringTessellationNonAbelianStokes
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Non-abelian Stokes on Bring's surface gives the area pairing

Take two edge fields `a`, `b` on Bring's map, and let an edge carry the unipotent matrix
`(a, b, 0)` of `Unipotent3 R`. If `a` and `b` are closed, the abelian flux through every face is
zero, and only the centre of the group sees the surface.

* `triangle_centre`: on a triangle the centre of the holonomy is `a₀₁ b₁₂`, the cup product.
* `tetrahedron_centre`: the law of the tetrahedron for the four faces is the cocycle law of the
  cup product, so the sum does not depend on the triangulation.
* `bring_area`: over the 24 pentagons of Bring's map the centres add up to
  `∑ⱼ (a(Aⱼ) b(Bⱼ) - a(Bⱼ) b(Aⱼ))`, the pairing of the periods of `a` and `b` over the four
  handles. This is Riemann's bilinear relation, obtained from
  `bring_yekutieli_nonabelian_stokes`.

When `b` is the Hodge dual of the complex conjugate of `a`, the pairing of periods is the area
`∫ |a|²`. That the
gauge couplings are read from it is a premise and is not used here. No measured value enters.
-/

set_option autoImplicit false

namespace QOU.StandardModel.BringStokesArea

open QOU.BraidsAndKnots.ShapedTetrahedraScAndNonAbelianStokes
open QOU.FluidDynamics.BringTessellationNonAbelianStokes
open QOU.FluidDynamics.DECYekutieli

variable {R : Type*} [CommRing R]

/-- Two edge values as one unipotent matrix. -/
def edge (x y : R) : Unipotent3 R := ⟨x, y, 0⟩

/-- On a triangle with closed fields the holonomy is central, and its centre is the cup product. -/
theorem triangle_centre (a01 a12 b01 b12 : R) :
    edge a01 b01 * edge a12 b12 * (edge (a01 + a12) (b01 + b12))⁻¹ = stokesE13 (a01 * b12) := by
  ext <;> simp [edge, stokesE13] <;> ring

/-- The faces of a tetrahedron with closed fields: the law of the tetrahedron is the cocycle law
of the cup product. -/
theorem tetrahedron_centre (a01 a12 b12 b23 : R) :
    stokesE13 (a01 * b12) * stokesE13 ((a01 + a12) * b23)
        = stokesE13 (a12 * b23) * stokesE13 (a01 * (b12 + b23)) := by
  ext <;> simp [stokesE13]; ring

theorem conj_central {u v : Unipotent3 R} (hx : v.x = 0) (hy : v.y = 0) : u * v * u⁻¹ = v := by
  ext <;> simp [hx, hy]
  ring

theorem prod_central (l : List (Unipotent3 R)) (hx : ∀ u ∈ l, u.x = 0) :
    l.prod.w = (l.map (fun u => u.w)).sum ∧ l.prod.x = 0 := by
  induction l with
  | nil => simp
  | cons u l ih =>
    obtain ⟨h1, h2⟩ := ih fun v hv => hx v (List.mem_cons_of_mem _ hv)
    have h0 := hx u List.mem_cons_self
    constructor
    · simp [h1, h0]
    · simp [h2, h0]

theorem comm_centre (u v : Unipotent3 R) :
    (groupComm u v).x = 0 ∧ (groupComm u v).y = 0 ∧
      (groupComm u v).w = u.x * v.y - v.x * u.y := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [groupComm]
  ring

/-- **The area pairing from non-abelian Stokes on Bring's surface.** Let every face see no abelian
flux. Then the centres of the 24 face holonomies add up to the pairing of the periods. -/
theorem bring_area (U : Fin 60 → Unipotent3 R)
    (hx : ∀ f, (faceHolonomy U (pentagonCycle f)).x = 0)
    (hy : ∀ f, (faceHolonomy U (pentagonCycle f)).y = 0) :
    ∑ f : Fin 24, (faceHolonomy U (pentagonCycle f)).w
      = ∑ j : Fin 4, ((handleHolA U j).x * (handleHolB U j).y
          - (handleHolB U j).x * (handleHolA U j).y) := by
  have hk : yekutieliKiteHol U = fun k => faceHolonomy U (pentagonCycle (kiteFace k)) := by
    funext k
    exact conj_central (hx _) (hy _)
  have main := congrArg Unipotent3.w (bring_yekutieli_nonabelian_stokes U)
  rw [hk, (prod_central _ (by
    intro u hu
    obtain ⟨k, _, rfl⟩ := List.mem_map.mp hu
    exact hx _)).1, List.map_map] at main
  have hsum : ∑ f : Fin 24, (faceHolonomy U (pentagonCycle f)).w
      = ((List.finRange 24).map (fun k => (faceHolonomy U (pentagonCycle (kiteFace k))).w)).sum := by
    rw [← Fin.sum_univ_def]
    exact (Equiv.sum_comp (Equiv.ofBijective kiteFace kiteFace_bijective)
      (fun f => (faceHolonomy U (pentagonCycle f)).w)).symm
  rw [hsum]
  refine Eq.trans main ?_
  have c := fun j => comm_centre (handleHolA U j) (handleHolB U j)
  simp only [Fin.sum_univ_four, Unipotent3.mul_w, Unipotent3.mul_x, (c _).1, (c _).2.2, zero_mul, add_zero]

/-- For closed fields the abelian flux through a face is zero, face by face; the condition of
`bring_area` is that `a` and `b` are closed. -/
theorem holonomy_x (a b : Fin 60 → R) (w : List (Fin 60 × Bool)) :
    (faceHolonomy (fun e => edge (a e) (b e)) w).x = (w.map (signedVal a)).sum ∧
      (faceHolonomy (fun e => edge (a e) (b e)) w).y = (w.map (signedVal b)).sum := by
  unfold faceHolonomy YekutieliIntegration.holonomy
  induction w with
  | nil => simp
  | cons es w ih =>
    obtain ⟨e, s⟩ := es
    cases s <;> simp [edgeTransport, signedVal, edge] at ih ⊢ <;> simp [ih.1, ih.2]

/-- `prop:stokes-area-on-bring`: the items of the proposition together. -/
theorem stokes_area_on_bring :
    (∀ a01 a12 b01 b12 : R,
      edge a01 b01 * edge a12 b12 * (edge (a01 + a12) (b01 + b12))⁻¹ = stokesE13 (a01 * b12)) ∧
    (∀ a01 a12 b12 b23 : R,
      stokesE13 (a01 * b12) * stokesE13 ((a01 + a12) * b23)
        = stokesE13 (a12 * b23) * stokesE13 (a01 * (b12 + b23))) ∧
    (∀ a b : Fin 60 → R,
      (∀ f, ((pentagonCycle f).map (signedVal a)).sum = 0) →
      (∀ f, ((pentagonCycle f).map (signedVal b)).sum = 0) →
      (∀ f, faceHolonomy (fun e => edge (a e) (b e)) (pentagonCycle f)
        = stokesE13 (faceHolonomy (fun e => edge (a e) (b e)) (pentagonCycle f)).w) ∧
      ∑ f : Fin 24, (faceHolonomy (fun e => edge (a e) (b e)) (pentagonCycle f)).w
        = ∑ j : Fin 4,
          (((handleLoopA j).map (signedVal a)).sum * ((handleLoopB j).map (signedVal b)).sum
            - ((handleLoopB j).map (signedVal a)).sum
              * ((handleLoopA j).map (signedVal b)).sum)) := by
  refine ⟨triangle_centre, tetrahedron_centre, fun a b ha hb => ⟨fun f => ?_, ?_⟩⟩
  · exact Unipotent3.ext ((holonomy_x a b _).1.trans (ha f)) ((holonomy_x a b _).2.trans (hb f)) rfl
  rw [bring_area _ (fun f => (holonomy_x a b _).1.trans (ha f))
    (fun f => (holonomy_x a b _).2.trans (hb f))]
  simp only [handleHolA, handleHolB, (holonomy_x a b _).1, (holonomy_x a b _).2]

universe u

/-- **`prop:stokes-area-on-bring`, every item.** The edge matrix run backwards is `(-a, -b, ab)`. For fields
closed on a triangle its holonomy is `E₁₃(a₀₁ b₁₂)`. For fields closed on the faces of a tetrahedron, the
two sides of the law of the four faces, with the face `123` carried to the vertex `0`, are
`E₁₃(a₀₁ b₁₂) E₁₃(a₀₂ b₂₃)` and `E₁₃(a₁₂ b₂₃) E₁₃(a₀₁ b₁₃)`, and they are equal. On Bring's surface the
holonomy of each pentagon is central, the eight loops are closed edge loops at one vertex, and the centres
add up to the pairing of the periods over the four handles. -/
theorem stokes_area_every_item (R : Type u) [CommRing R] :
    (∀ x y : R, (edge x y)⁻¹ = ⟨-x, -y, x * y⟩) ∧
    (∀ a01 a02 a12 b01 b02 b12 : R, a01 + a12 - a02 = 0 → b01 + b12 - b02 = 0 →
      edge a01 b01 * edge a12 b12 * (edge a02 b02)⁻¹ = stokesE13 (a01 * b12)) ∧
    (∀ (a01 a02 a03 a12 a13 a23 b01 b02 b03 b12 b13 b23 : R),
      a01 + a12 - a02 = 0 → a02 + a23 - a03 = 0 → a12 + a23 - a13 = 0 → a01 + a13 - a03 = 0 →
      b01 + b12 - b02 = 0 → b02 + b23 - b03 = 0 → b12 + b23 - b13 = 0 → b01 + b13 - b03 = 0 →
      (edge a01 b01 * edge a12 b12 * (edge a02 b02)⁻¹) * (edge a02 b02 * edge a23 b23 * (edge a03 b03)⁻¹)
          = stokesE13 (a01 * b12) * stokesE13 (a02 * b23) ∧
      (edge a01 b01 * (edge a12 b12 * edge a23 b23 * (edge a13 b13)⁻¹) * (edge a01 b01)⁻¹)
            * (edge a01 b01 * edge a13 b13 * (edge a03 b03)⁻¹)
          = stokesE13 (a12 * b23) * stokesE13 (a01 * b13) ∧
      stokesE13 (a01 * b12) * stokesE13 (a02 * b23) = stokesE13 (a12 * b23) * stokesE13 (a01 * b13)) ∧
    (∀ j, isEdgeWalk 0 0 (handleLoopA j) = true ∧ isEdgeWalk 0 0 (handleLoopB j) = true) ∧
    ∀ a b : Fin 60 → R,
      (∀ f, ((pentagonCycle f).map (signedVal a)).sum = 0) →
      (∀ f, ((pentagonCycle f).map (signedVal b)).sum = 0) →
      ∃ w : Fin 24 → R,
        (∀ f, faceHolonomy (fun e => edge (a e) (b e)) (pentagonCycle f) = stokesE13 (w f)) ∧
        ∑ f, w f = ∑ j : Fin 4,
          (((handleLoopA j).map (signedVal a)).sum * ((handleLoopB j).map (signedVal b)).sum
            - ((handleLoopB j).map (signedVal a)).sum * ((handleLoopA j).map (signedVal b)).sum) := by
  have tri : ∀ a01 a02 a12 b01 b02 b12 : R, a01 + a12 - a02 = 0 → b01 + b12 - b02 = 0 →
      edge a01 b01 * edge a12 b12 * (edge a02 b02)⁻¹ = stokesE13 (a01 * b12) :=
    fun a01 a02 a12 b01 b02 b12 ha hb => by
      rw [← sub_eq_zero.1 ha, ← sub_eq_zero.1 hb]; exact triangle_centre _ _ _ _
  refine ⟨fun x y => ?_, tri, ?_, isClosedWalk_handleLoops, fun a b ha hb => ⟨_, stokes_area_on_bring.2.2 a b ha hb⟩⟩
  · ext <;> simp [edge]
  · intro a01 a02 a03 a12 a13 a23 b01 b02 b03 b12 b13 b23 h1 h2 h3 h4 k1 k2 k3 k4
    refine ⟨by rw [tri _ _ _ _ _ _ h1 k1, tri _ _ _ _ _ _ h2 k2], ?_, ?_⟩
    · rw [tri _ _ _ _ _ _ h3 k3, tri _ _ _ _ _ _ h4 k4, conj_central rfl rfl]
    · rw [← sub_eq_zero.1 h1, ← sub_eq_zero.1 k3]; exact tetrahedron_centre _ _ _ _

end QOU.StandardModel.BringStokesArea
