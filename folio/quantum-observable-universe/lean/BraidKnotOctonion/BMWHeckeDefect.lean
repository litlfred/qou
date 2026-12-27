import BraidKnotOctonion.BMWAlgebra

/-!
# The Hecke defect in the BMW algebra is a multiple of the cup-cap

In the Birman–Murakami–Wenzl algebra the skein relation reads `t_i² = 1 + z t_i − z r e_i`. So the
Hecke curvature `t_i² − z t_i − 1`, which is zero in the Hecke algebra, is `−z r e_i` here
(`heckeDefect_eq`): the curvature is carried by the cup-cap. An algebra map that kills every
cup-cap therefore sends the generators to elements satisfying the Hecke quadratic
(`map_heckeQuad_of_map_E`).

Over any commutative ring, for arbitrary parameters `z, r, r', δ`. No `sorry`, no axiom.
-/

set_option autoImplicit false

namespace QOU.KohnoBCD.BMW

variable {K : Type*} [CommRing K] {m : ℕ} {z r r' δ : K}

/-- **The Hecke defect is a multiple of the cup-cap**: `t_i² − z t_i − 1 = −(z r) e_i`. -/
theorem heckeDefect_eq (i : Fin m) :
    (T i : BMW m z r r' δ) * T i - z • T i - 1 = -((z * r) • E i) := by
  rw [(isBMWRep (m := m) (z := z) (r := r) (r' := r') (δ := δ)).skein i]
  abel

/-- An algebra map that kills every cup-cap sends each generator to a solution of the Hecke
quadratic `x² = 1 + z x`. -/
theorem map_heckeQuad_of_map_E {A : Type*} [Ring A] [Algebra K A]
    (f : BMW m z r r' δ →ₐ[K] A) (hE : ∀ i, f (E i) = 0) (i : Fin m) :
    f (T i) * f (T i) = 1 + z • f (T i) := by
  rw [← map_mul, (isBMWRep (m := m) (z := z) (r := r) (r' := r') (δ := δ)).skein i, map_sub,
    map_add, map_one, map_smul, map_smul, hE, smul_zero, sub_zero]

end QOU.KohnoBCD.BMW
