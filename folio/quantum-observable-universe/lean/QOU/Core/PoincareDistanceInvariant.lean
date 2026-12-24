/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Core.QuaternionPoincareExtension

/-!
# QOU.Core.PoincareDistanceInvariant — `|x − y|² / (x₂ y₂)` is invariant

The hyperbolic distance in upper half-space is a function of `|x − y|² / (x₂ y₂)`. This file
proves, ring-first and with no division, that every determinant-one matrix preserves that
quantity:

  `|g x − g y|² · x₂ y₂ = |x − y|² · (g x)₂ (g y)₂`   for `x, y` in `H³`.

The proof runs over the generators (`det_one_induction`):
* a translation keeps differences and heights;
* a diagonal `Δ(c, c')` scales the horizontal part by `|c|²` with a rotation, and the
  height by `|c|²`;
* `S` is the inversion `x ↦ x/|x|²` up to a reflection, and
  `|x/|x|² − y/|y|²|² = |x − y|² / (|x|² |y|²)`.

So the neighbourhoods `{y | |x − y|² < c x₂ y₂}` of the covering theorem are carried to each
other by `SL(2, ℂ)`.

The field steps are the named hypotheses `hR`, `hC` of `QOU.Core.QuaternionPoincare` (§7c).

-- Ref: [beardon1983] §4.1, Theorem 4.1.1 (Möbius maps are hyperbolic isometries);
-- [ratcliffe] §4.6
-/

namespace QOU.Core.QuaternionPoincare

open QOU.Core.MobiusDivisionRing QOU.Core.UnitSphereInversion

namespace HorizontalEmbedding

variable {R C : Type*} [CommRing R] [CommRing C] (E : HorizontalEmbedding R C)
variable [LinearOrder R] [IsStrictOrderedRing R]

/-- **`|x − y|² / (x₂ y₂)` is invariant under determinant-one matrices**, in the
division-free form `|g x − g y|² · x₂ y₂ = |x − y|² · (g x)₂ (g y)₂`. -/
theorem nsq_sub_poincareExt (hR : ∀ x : R, 0 < x → IsUnit x) (hC : ∀ c : C, c = 0 ∨ IsUnit c)
    {g : _} (hg : g.det = 1) {x y : Fin 3 → R} (hx : x ∈ upperHalf) (hy : y ∈ upperHalf) :
    nsq (E.poincareExt g x - E.poincareExt g y) * (x 2 * y 2) =
      nsq (x - y) * (E.poincareExt g x 2 * E.poincareExt g y 2) := by
  revert x y
  refine det_one_induction hC (fun g => ∀ {x y : Fin 3 → R}, x ∈ upperHalf → y ∈ upperHalf →
    nsq (E.poincareExt g x - E.poincareExt g y) * (x 2 * y 2) =
      nsq (x - y) * (E.poincareExt g x 2 * E.poincareExt g y 2)) ?_ ?_ ?_ ?_ hg
  · intro g h hg hh Pg Ph x y hx hy
    have hx' := E.poincareExt_mapsTo hR hC hh hx
    have hy' := E.poincareExt_mapsTo hR hC hh hy
    rw [E.poincareExt_mul hR hC hg hh hx, E.poincareExt_mul hR hC hg hh hy]
    have h1 := Pg hx' hy'
    have h2 := Ph hx hy
    have hpos : 0 < E.poincareExt h x 2 * E.poincareExt h y 2 := mul_pos hx' hy'
    refine mul_right_cancel₀ hpos.ne' ?_
    calc nsq (E.poincareExt g (E.poincareExt h x) - E.poincareExt g (E.poincareExt h y)) *
          (x 2 * y 2) * (E.poincareExt h x 2 * E.poincareExt h y 2)
        = nsq (E.poincareExt h x - E.poincareExt h y) *
          (E.poincareExt g (E.poincareExt h x) 2 * E.poincareExt g (E.poincareExt h y) 2) *
            (x 2 * y 2) := by rw [← h1]; ring
      _ = nsq (x - y) * (E.poincareExt h x 2 * E.poincareExt h y 2) *
          (E.poincareExt g (E.poincareExt h x) 2 * E.poincareExt g (E.poincareExt h y) 2) := by
            rw [← h2]; ring
      _ = _ := by ring
  · intro s x y _ _
    rw [E.poincareExt_translation]
    simp only [nsq, Pi.add_apply, Pi.sub_apply, E.horiz_two]
    ring
  · intro x y hx hy
    have hux : IsUnit (nsq x) := hR _ (by
      have : 0 < x 2 := hx
      unfold nsq; nlinarith [sq_nonneg (x 0), sq_nonneg (x 1)])
    have huy : IsUnit (nsq y) := hR _ (by
      have : 0 < y 2 := hy
      unfold nsq; nlinarith [sq_nonneg (y 0), sq_nonneg (y 1)])
    rw [E.poincareExt_matS hux, E.poincareExt_matS huy]
    have ix : nsq x * Ring.inverse (nsq x) = 1 := Ring.mul_inverse_cancel _ hux
    have iy : nsq y * Ring.inverse (nsq y) = 1 := Ring.mul_inverse_cancel _ huy
    simp only [nsq] at ix iy
    simp [nsq, reflX, inversion_apply]
    linear_combination (x 2 * y 2 * (Ring.inverse (x 0 ^ 2 + x 1 ^ 2 + x 2 ^ 2) -
      Ring.inverse (y 0 ^ 2 + y 1 ^ 2 + y 2 ^ 2))) * ix +
      (x 2 * y 2 * (Ring.inverse (y 0 ^ 2 + y 1 ^ 2 + y 2 ^ 2) -
      Ring.inverse (x 0 ^ 2 + x 1 ^ 2 + x 2 ^ 2))) * iy
  · intro c c' hc x y _ _
    rw [E.poincareExt_diagonal hc]
    simp [nsq, diagMap]
    ring

end HorizontalEmbedding

end QOU.Core.QuaternionPoincare
