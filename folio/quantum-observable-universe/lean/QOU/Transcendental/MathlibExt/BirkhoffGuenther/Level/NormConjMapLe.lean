import QOU.Transcendental.MathlibExt.BirkhoffGuenther.Level.CoeffShiftMul

/-!
# One difference of slopes can be reduced over the convergent Laurent series: `norm_conjMap_le`

A step of `Level`.

Archimedean step: T2 norm_conjMap_le
-/

set_option autoImplicit false

namespace MathlibExt.BirkhoffGuenther

open HahnSeries

variable {ι R : Type*} [Fintype ι] [NormedCommRing R]

variable {μ : ι → ℤ} {a : ι → ι → R}

/-- Conjugation by the leading coefficients. -/
def conjMap (a a' : ι → ι → R) : (ι → ι → R) →ₗ[R] ι → ι → R where
  toFun X := blockMul a (blockMul X a')
  map_add' X Y := by
    funext i j
    simp only [blockMul, Pi.add_apply, add_mul, Finset.sum_add_distrib, mul_add]
  map_smul' c X := by
    funext i j
    simp only [blockMul, Pi.smul_apply, smul_eq_mul, RingHom.id_apply, Finset.mul_sum]
    exact Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => by ring

theorem norm_conjMap_le (a a' X : ι → ι → R) : ‖conjMap a a' X‖ ≤
    (Fintype.card ι * ‖a‖ * (Fintype.card ι * ‖a'‖)) * ‖X‖ := by
  refine (norm_blockMul_le _ _).trans ?_
  calc _ ≤ Fintype.card ι * ‖a‖ * (Fintype.card ι * ‖X‖ * ‖a'‖) :=
      by gcongr; exact norm_blockMul_le _ _
    _ = _ := by ring

end MathlibExt.BirkhoffGuenther
