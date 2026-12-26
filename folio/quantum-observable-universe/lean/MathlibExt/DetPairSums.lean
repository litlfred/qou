import Mathlib.LinearAlgebra.Determinant
import Mathlib.Tactic.LinearCombination

/-!
# The determinant of `(a, b, c) ↦ (a + b, a − c, b − c)`

Over any commutative ring, a linear map that sends a basis `a, b, c` to `a + b, a − c, b − c` has
determinant `2`.  It is read off the volume form of the basis, without coordinates.

This is the map of the body-centred cubic steps in `QOU.Transcendental.Observations.StaticStarGreen`;
bean qou-okca.
-/

set_option autoImplicit false

namespace LinearMap

variable {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M]

theorem det_eq_two_of_pair_sums (e : Module.Basis (Fin 3) R M) (T : M →ₗ[R] M)
    (hT : ∀ i, T (e i) = ![e 0 + e 1, e 0 - e 2, e 1 - e 2] i) : LinearMap.det T = 2 := by
  have hd := e.det_comp T e
  rw [e.det_self, mul_one] at hd
  rw [← hd, show (T ∘ e) = ![e 0 + e 1, e 0 - e 2, e 1 - e 2] from funext hT]
  have u0 : ∀ x y z w : M, Function.update ![x, y, z] 0 w = ![w, y, z] := fun x y z w => by
    funext i; fin_cases i <;> rfl
  have u1 : ∀ x y z w : M, Function.update ![x, y, z] 1 w = ![x, w, z] := fun x y z w => by
    funext i; fin_cases i <;> rfl
  have u2 : ∀ x y z w : M, Function.update ![x, y, z] 2 w = ![x, y, w] := fun x y z w => by
    funext i; fin_cases i <;> rfl
  have h0 : ∀ x x' y z : M, e.det ![x + x', y, z] = e.det ![x, y, z] + e.det ![x', y, z] :=
    fun x x' y z => by simpa only [u0] using e.det.map_update_add ![x, y, z] 0 x x'
  have h1 : ∀ x y y' z : M, e.det ![x, y - y', z] = e.det ![x, y, z] - e.det ![x, y', z] :=
    fun x y y' z => by simpa only [u1] using e.det.map_update_sub ![x, y, z] 1 y y'
  have h1' : ∀ x y y' z : M, e.det ![x, y + y', z] = e.det ![x, y, z] + e.det ![x, y', z] :=
    fun x y y' z => by simpa only [u1] using e.det.map_update_add ![x, y, z] 1 y y'
  have h2 : ∀ x y z z' : M, e.det ![x, y, z - z'] = e.det ![x, y, z] - e.det ![x, y, z'] :=
    fun x y z z' => by simpa only [u2] using e.det.map_update_sub ![x, y, z] 2 z z'
  have z01 : ∀ x z : M, e.det ![x, x, z] = 0 := fun x z =>
    e.det.map_eq_zero_of_eq _ (i := 0) (j := 1) rfl (by decide)
  have z12 : ∀ x z : M, e.det ![x, z, z] = 0 := fun x z =>
    e.det.map_eq_zero_of_eq _ (i := 1) (j := 2) rfl (by decide)
  have z02 : ∀ x z : M, e.det ![x, z, x] = 0 := fun x z =>
    e.det.map_eq_zero_of_eq _ (i := 0) (j := 2) rfl (by decide)
  have s12 : e.det ![e 0, e 2, e 1] = -e.det ![e 0, e 1, e 2] := by
    have := z12 (e 0) (e 1 - e 2)
    simp only [h1, h2, z12] at this
    linear_combination -this
  have s01 : e.det ![e 1, e 0, e 2] = -e.det ![e 0, e 1, e 2] := by
    have := z01 (e 0 + e 1) (e 2)
    simp only [h0, h1', z01] at this
    linear_combination this
  have hb : e.det ![e 0, e 1, e 2] = 1 := by
    rw [show (![e 0, e 1, e 2] : Fin 3 → M) = e by funext i; fin_cases i <;> rfl, e.det_self]
  simp only [h0, h1, h2, z01, z12, z02, s12, s01, hb]
  ring

end LinearMap
