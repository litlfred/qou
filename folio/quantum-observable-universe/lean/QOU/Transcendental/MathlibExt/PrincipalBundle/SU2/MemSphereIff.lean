import Mathlib.Analysis.InnerProductSpace.PiL2

/-!
# The equation of the unit sphere of `ℂ²`

Archimedean step: T3 SU2Sphere.mem_sphere_iff
-/

set_option autoImplicit false

open Metric

namespace SU2Sphere

local notation "ℂ²" => EuclideanSpace ℂ (Fin 2)

theorem mem_sphere_iff (z : ℂ²) :
    z ∈ sphere (0 : ℂ²) 1 ↔ z 0 * star (z 0) + z 1 * star (z 1) = 1 := by
  rw [mem_sphere_zero_iff_norm, ← sq_eq_sq₀ (norm_nonneg _) zero_le_one, one_pow,
    EuclideanSpace.norm_sq_eq, Fin.sum_univ_two, Complex.star_def, Complex.mul_conj,
    Complex.mul_conj, Complex.normSq_eq_norm_sq, Complex.normSq_eq_norm_sq,
    ← Complex.ofReal_add, ← Complex.ofReal_one, Complex.ofReal_inj]

end SU2Sphere
