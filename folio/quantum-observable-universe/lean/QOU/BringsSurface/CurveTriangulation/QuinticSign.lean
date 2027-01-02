import QOU.BringsSurface.CurveTriangulation.QuinticRoots
import Mathlib.GroupTheory.Perm.Fin
import Mathlib.GroupTheory.Perm.Closure

/-!
# The product of the differences changes by the sign of a permutation
-/

set_option autoImplicit false

namespace QOU.Brings.QuinticRoots

open Finset Equiv

variable {K : Type*} [CommRing K]

/-- An exchange of two neighbours changes the sign of the product of the differences. -/
theorem delta_swap (v : Fin 5 → K) (i : Fin 4) : delta (v ∘ swap i.castSucc i.succ) = -delta v := by
  have h : ∀ a b c d e f g h k l : K, (-a) * b * c * d * e * f * g * h * k * l =
      -(a * b * c * d * e * f * g * h * k * l) := fun _ _ _ _ _ _ _ _ _ _ => by ring
  fin_cases i
  · change (v 1 - v 0) * (v 1 - v 2) * (v 1 - v 3) * (v 1 - v 4) * (v 0 - v 2) * (v 0 - v 3) *
      (v 0 - v 4) * (v 2 - v 3) * (v 2 - v 4) * (v 3 - v 4) = _
    rw [← neg_sub (v 0) (v 1), h, delta]
    generalize v 0 - v 1 = x1, v 0 - v 2 = x2, v 0 - v 3 = x3, v 0 - v 4 = x4, v 1 - v 2 = x5,
      v 1 - v 3 = x6, v 1 - v 4 = x7
    ring
  · change (v 0 - v 2) * (v 0 - v 1) * (v 0 - v 3) * (v 0 - v 4) * (v 2 - v 1) * (v 2 - v 3) *
      (v 2 - v 4) * (v 1 - v 3) * (v 1 - v 4) * (v 3 - v 4) = _
    rw [← neg_sub (v 1) (v 2), delta]
    generalize v 0 - v 1 = x1, v 0 - v 2 = x2, v 1 - v 2 = x5, v 1 - v 3 = x6, v 1 - v 4 = x7,
      v 2 - v 3 = x8, v 2 - v 4 = x9, v 0 - v 3 = x3, v 0 - v 4 = x4, v 3 - v 4 = x0
    ring
  · change (v 0 - v 1) * (v 0 - v 3) * (v 0 - v 2) * (v 0 - v 4) * (v 1 - v 3) * (v 1 - v 2) *
      (v 1 - v 4) * (v 3 - v 2) * (v 3 - v 4) * (v 2 - v 4) = _
    rw [← neg_sub (v 2) (v 3), delta]
    generalize v 0 - v 1 = x1, v 0 - v 2 = x2, v 1 - v 2 = x5, v 1 - v 3 = x6, v 1 - v 4 = x7,
      v 2 - v 3 = x8, v 2 - v 4 = x9, v 0 - v 3 = x3, v 0 - v 4 = x4, v 3 - v 4 = x0
    ring
  · change (v 0 - v 1) * (v 0 - v 2) * (v 0 - v 4) * (v 0 - v 3) * (v 1 - v 2) * (v 1 - v 4) *
      (v 1 - v 3) * (v 2 - v 4) * (v 2 - v 3) * (v 4 - v 3) = _
    rw [← neg_sub (v 3) (v 4), delta]
    generalize v 0 - v 1 = x1, v 0 - v 2 = x2, v 1 - v 2 = x5, v 1 - v 3 = x6, v 1 - v 4 = x7,
      v 2 - v 3 = x8, v 2 - v 4 = x9, v 0 - v 3 = x3, v 0 - v 4 = x4, v 3 - v 4 = x0
    ring

/-- A permutation multiplies the product of the differences by its sign. -/
theorem delta_comp (v : Fin 5 → K) (g : Perm (Fin 5)) :
    delta (v ∘ g) = ((Perm.sign g : ℤ) : K) * delta v := by
  have hg : g ∈ Submonoid.closure (Set.range fun i : Fin 4 => swap i.castSucc i.succ) := by
    rw [Perm.mclosure_swap_castSucc_succ]; trivial
  induction hg using Submonoid.closure_induction_left generalizing v with
  | one => simp
  | mul_left x hx f _ ih =>
    obtain ⟨i, rfl⟩ := hx
    have h1 : v ∘ (swap i.castSucc i.succ * f : Perm (Fin 5)) = (v ∘ swap i.castSucc i.succ) ∘ f := rfl
    have h2 : Perm.sign (swap i.castSucc i.succ) = -1 := Perm.sign_swap (Fin.castSucc_lt_succ (i := _)).ne
    rw [h1, ih, delta_swap, Perm.sign_mul, h2]; push_cast; ring

end QOU.Brings.QuinticRoots
