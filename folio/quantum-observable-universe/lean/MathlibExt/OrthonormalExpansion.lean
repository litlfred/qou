import Mathlib.LinearAlgebra.BilinearForm.Basic
import Mathlib.LinearAlgebra.Basis.Basic

/-!
# The expansion of a vector in an orthonormal basis

A module over a commutative ring with a bilinear form `B` and a finite basis `b` that is orthonormal
for `B` satisfies `∑ B(x, bᵢ) bᵢ = x`.

* `OrthonormalExpansion.sum_smul_eq`: the expansion.
-/

namespace MathlibExt.OrthonormalExpansion

variable {R V : Type*} [CommRing R] [AddCommGroup V] [Module R V] {B : LinearMap.BilinForm R V}

/-- The expansion of a vector in an orthonormal basis. -/
theorem sum_smul_eq {ι : Type*} [Fintype ι] [DecidableEq ι] {b : Module.Basis ι R V}
    (hb : ∀ i j, B (b i) (b j) = if i = j then 1 else 0) (x : V) : ∑ i, B x (b i) • b i = x := by
  have h (i : ι) : B x (b i) = b.repr x i := by
    conv_lhs => rw [← b.sum_repr x]
    rw [map_sum, LinearMap.sum_apply]
    simp only [map_smul, LinearMap.smul_apply, hb, smul_eq_mul, mul_ite, mul_one, mul_zero,
      Finset.sum_ite_eq', Finset.mem_univ, if_true]
  simp only [h, b.sum_repr]

end MathlibExt.OrthonormalExpansion
