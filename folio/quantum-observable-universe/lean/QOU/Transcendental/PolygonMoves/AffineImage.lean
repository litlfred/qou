import QOU.Core.PolygonMoves.Same
import QOU.Core.PolygonMoves.Sound
import Mathlib.Topology.Algebra.Ring.Real
import Mathlib.Topology.Algebra.Module.Basic

/-!
# An affine map with integer coefficients on polygons

* `exists_homeomorph_affine`: an affine map with integer coefficients and a determinant that is not `0` is a homeomorphism of space, and it takes each polygon with
  integer vertices to the polygon with the images of the vertices.

Archimedean step: T3 `exists_homeomorph_affine`
-/

set_option autoImplicit false

namespace QOU.Core.PolygonMoves

/-- **An affine map takes polygons to polygons.** -/
theorem exists_homeomorph_affine (B : Affine) (hB : B.det ≠ 0) :
    ∃ e : (Fin 3 → ℝ) ≃ₜ (Fin 3 → ℝ), ∀ S, e '' carrier ℝ S = carrier ℝ (B.map S) := by
  obtain ⟨⟨a1, a2, a3⟩, ⟨b1, b2, b3⟩, ⟨c1, c2, c3⟩, t1, t2, t3⟩ := B
  have hB' : ((a1 : ℝ) * (b2 * c3 - b3 * c2) + a2 * (b3 * c1 - b1 * c3) + a3 * (b1 * c2 - b2 * c1)) ≠ 0 := by
    have : ((a1 * (b2 * c3 - b3 * c2) + a2 * (b3 * c1 - b1 * c3) + a3 * (b1 * c2 - b2 * c1) : ℤ) : ℝ) ≠ 0 := Int.cast_ne_zero.2 hB
    push_cast at this; exact this
  obtain ⟨D, hD⟩ : ∃ D : ℝ, D * ((a1 : ℝ) * (b2 * c3 - b3 * c2) + a2 * (b3 * c1 - b1 * c3) + a3 * (b1 * c2 - b2 * c1)) = 1 :=
    ⟨_, inv_mul_cancel₀ hB'⟩
  let f : (Fin 3 → ℝ) → Fin 3 → ℝ := fun x =>
    ![a1 * x 0 + a2 * x 1 + a3 * x 2 + t1, b1 * x 0 + b2 * x 1 + b3 * x 2 + t2, c1 * x 0 + c2 * x 1 + c3 * x 2 + t3]
  let g : (Fin 3 → ℝ) → Fin 3 → ℝ := fun y =>
    ![D * ((b2 * c3 - b3 * c2) * (y 0 - t1) + (c2 * a3 - c3 * a2) * (y 1 - t2) + (a2 * b3 - a3 * b2) * (y 2 - t3)),
      D * ((b3 * c1 - b1 * c3) * (y 0 - t1) + (c3 * a1 - c1 * a3) * (y 1 - t2) + (a3 * b1 - a1 * b3) * (y 2 - t3)),
      D * ((b1 * c2 - b2 * c1) * (y 0 - t1) + (c1 * a2 - c2 * a1) * (y 1 - t2) + (a1 * b2 - a2 * b1) * (y 2 - t3))]
  have cf : Continuous f := by
    refine continuous_pi fun i => ?_
    fin_cases i
    exacts [(by fun_prop : Continuous fun x : Fin 3 → ℝ => a1 * x 0 + a2 * x 1 + a3 * x 2 + (t1 : ℝ)),
      (by fun_prop : Continuous fun x : Fin 3 → ℝ => b1 * x 0 + b2 * x 1 + b3 * x 2 + (t2 : ℝ)),
      (by fun_prop : Continuous fun x : Fin 3 → ℝ => c1 * x 0 + c2 * x 1 + c3 * x 2 + (t3 : ℝ))]
  have cg : Continuous g := by
    refine continuous_pi fun i => ?_
    fin_cases i
    exacts [(by fun_prop : Continuous fun y : Fin 3 → ℝ =>
        D * ((b2 * c3 - b3 * c2) * (y 0 - t1) + (c2 * a3 - c3 * a2) * (y 1 - t2) + (a2 * b3 - a3 * b2) * (y 2 - (t3 : ℝ)))),
      (by fun_prop : Continuous fun y : Fin 3 → ℝ =>
        D * ((b3 * c1 - b1 * c3) * (y 0 - t1) + (c3 * a1 - c1 * a3) * (y 1 - t2) + (a3 * b1 - a1 * b3) * (y 2 - (t3 : ℝ)))),
      (by fun_prop : Continuous fun y : Fin 3 → ℝ =>
        D * ((b1 * c2 - b2 * c1) * (y 0 - t1) + (c1 * a2 - c2 * a1) * (y 1 - t2) + (a1 * b2 - a2 * b1) * (y 2 - (t3 : ℝ))))]
  let e : (Fin 3 → ℝ) ≃ₜ (Fin 3 → ℝ) :=
    { toFun := f
      invFun := g
      left_inv := fun x => by
        funext i
        fin_cases i
        · change D * ((b2 * c3 - b3 * c2) * (a1 * x 0 + a2 * x 1 + a3 * x 2 + t1 - t1) + (c2 * a3 - c3 * a2) *
            (b1 * x 0 + b2 * x 1 + b3 * x 2 + t2 - t2) + (a2 * b3 - a3 * b2) * (c1 * x 0 + c2 * x 1 + c3 * x 2 + t3 - (t3 : ℝ))) = x 0
          linear_combination x 0 * hD
        · change D * ((b3 * c1 - b1 * c3) * (a1 * x 0 + a2 * x 1 + a3 * x 2 + t1 - t1) + (c3 * a1 - c1 * a3) *
            (b1 * x 0 + b2 * x 1 + b3 * x 2 + t2 - t2) + (a3 * b1 - a1 * b3) * (c1 * x 0 + c2 * x 1 + c3 * x 2 + t3 - (t3 : ℝ))) = x 1
          linear_combination x 1 * hD
        · change D * ((b1 * c2 - b2 * c1) * (a1 * x 0 + a2 * x 1 + a3 * x 2 + t1 - t1) + (c1 * a2 - c2 * a1) *
            (b1 * x 0 + b2 * x 1 + b3 * x 2 + t2 - t2) + (a1 * b2 - a2 * b1) * (c1 * x 0 + c2 * x 1 + c3 * x 2 + t3 - (t3 : ℝ))) = x 2
          linear_combination x 2 * hD
      right_inv := fun y => by
        funext i
        fin_cases i
        · change a1 * (D * ((b2 * c3 - b3 * c2) * (y 0 - t1) + (c2 * a3 - c3 * a2) * (y 1 - t2) + (a2 * b3 - a3 * b2) * (y 2 - t3))) +
            a2 * (D * ((b3 * c1 - b1 * c3) * (y 0 - t1) + (c3 * a1 - c1 * a3) * (y 1 - t2) + (a3 * b1 - a1 * b3) * (y 2 - t3))) +
            a3 * (D * ((b1 * c2 - b2 * c1) * (y 0 - t1) + (c1 * a2 - c2 * a1) * (y 1 - t2) + (a1 * b2 - a2 * b1) * (y 2 - (t3 : ℝ)))) + t1 = y 0
          linear_combination (y 0 - t1) * hD
        · change b1 * (D * ((b2 * c3 - b3 * c2) * (y 0 - t1) + (c2 * a3 - c3 * a2) * (y 1 - t2) + (a2 * b3 - a3 * b2) * (y 2 - t3))) +
            b2 * (D * ((b3 * c1 - b1 * c3) * (y 0 - t1) + (c3 * a1 - c1 * a3) * (y 1 - t2) + (a3 * b1 - a1 * b3) * (y 2 - t3))) +
            b3 * (D * ((b1 * c2 - b2 * c1) * (y 0 - t1) + (c1 * a2 - c2 * a1) * (y 1 - t2) + (a1 * b2 - a2 * b1) * (y 2 - (t3 : ℝ)))) + t2 = y 1
          linear_combination (y 1 - t2) * hD
        · change c1 * (D * ((b2 * c3 - b3 * c2) * (y 0 - t1) + (c2 * a3 - c3 * a2) * (y 1 - t2) + (a2 * b3 - a3 * b2) * (y 2 - t3))) +
            c2 * (D * ((b3 * c1 - b1 * c3) * (y 0 - t1) + (c3 * a1 - c1 * a3) * (y 1 - t2) + (a3 * b1 - a1 * b3) * (y 2 - t3))) +
            c3 * (D * ((b1 * c2 - b2 * c1) * (y 0 - t1) + (c1 * a2 - c2 * a1) * (y 1 - t2) + (a1 * b2 - a2 * b1) * (y 2 - (t3 : ℝ)))) + t3 = y 2
          linear_combination (y 2 - t3) * hD
      continuous_toFun := cf
      continuous_invFun := cg }
  have ee : ∀ x, e x = f x := fun _ => rfl
  refine ⟨e, fun S => ?_⟩
  have ep : ∀ v : Pt, f (pt ℝ v) = pt ℝ (Affine.act ⟨(a1, a2, a3), (b1, b2, b3), (c1, c2, c3), t1, t2, t3⟩ v) := by
    rintro ⟨x, y, z⟩
    funext i
    fin_cases i <;> simp [f, pt, Affine.act, dot]
  have el : ∀ (u : ℝ) (x y : Fin 3 → ℝ), f (x + u • (y - x)) = f x + u • (f y - f x) := by
    intro u x y
    funext i
    fin_cases i <;> simp [f] <;> ring
  clear_value e
  clear_value f
  ext y
  constructor
  · rintro ⟨x, ⟨s, hs, hx⟩, rfl⟩
    obtain ⟨u, u0, u1, rfl⟩ := mem_segment_iff.1 hx
    exact ⟨_, List.mem_map.2 ⟨s, hs, rfl⟩, mem_segment_iff.2 ⟨u, u0, u1, by
      change _ = f _
      rw [el, ep, ep]⟩⟩
  · rintro ⟨s', hs', hy⟩
    obtain ⟨s, hs, rfl⟩ := List.mem_map.1 hs'
    obtain ⟨u, u0, u1, rfl⟩ := mem_segment_iff.1 hy
    refine ⟨pt ℝ s.1 + u • (pt ℝ s.2 - pt ℝ s.1), ⟨s, hs, mem_segment_iff.2 ⟨u, u0, u1, rfl⟩⟩, ?_⟩
    rw [ee, el, ep, ep]

end QOU.Core.PolygonMoves
