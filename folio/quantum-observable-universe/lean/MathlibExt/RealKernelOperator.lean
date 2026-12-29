import Mathlib.Analysis.InnerProductSpace.Adjoint
import Mathlib.Analysis.InnerProductSpace.PiL2

/-!
# Operators on a finite real Euclidean space, given by their entries

`RealKernel.op` sends an array of entries to the continuous linear operator on `EuclideanSpace ℝ ι`.
Products, adjoints and the identity are computed on entries.
-/

set_option autoImplicit false

open scoped BigOperators

namespace MathlibExt.RealKernel

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- The operator with given entries. -/
noncomputable def op : (ι → ι → ℝ) ≃ₗ[ℝ] (EuclideanSpace ℝ ι →L[ℝ] EuclideanSpace ℝ ι) where
  toFun κ := LinearMap.toContinuousLinearMap
    { toFun := fun v => (WithLp.toLp 2 fun x => ∑ y, κ x y * v y : EuclideanSpace ℝ ι)
      map_add' := fun v w => by
        ext x; simp [mul_add, Finset.sum_add_distrib]
      map_smul' := fun c v => by
        ext x
        change ∑ y, κ x y * (c * v y) = c * ∑ y, κ x y * v y
        rw [Finset.mul_sum]
        exact Finset.sum_congr rfl fun y _ => mul_left_comm _ _ _ }
  map_add' κ κ' := by
    ext1 v; ext x
    change ∑ y, (κ x y + κ' x y) * v y = ∑ y, κ x y * v y + ∑ y, κ' x y * v y
    simp [add_mul, Finset.sum_add_distrib]
  map_smul' c κ := by
    ext1 v; ext x
    change ∑ y, (c * κ x y) * v y = c * ∑ y, κ x y * v y
    simp [mul_assoc, Finset.mul_sum]
  invFun A := fun x y => A (EuclideanSpace.single y 1) x
  left_inv κ := by
    ext x y
    change ∑ z, κ x z * (EuclideanSpace.single y (1 : ℝ) : EuclideanSpace ℝ ι) z = κ x y
    simp
  right_inv A := by
    ext1 v
    have h : v = ∑ y, v y • EuclideanSpace.single y (1 : ℝ) := by
      simpa using ((EuclideanSpace.basisFun ι ℝ).sum_repr v).symm
    conv_rhs => rw [h, map_sum]
    ext x
    simp only [WithLp.ofLp_sum, Finset.sum_apply]
    refine Finset.sum_congr rfl fun y _ => ?_
    rw [map_smul]; exact mul_comm _ _

lemma op_apply (κ : ι → ι → ℝ) (v : EuclideanSpace ℝ ι) (x : ι) :
    op κ v x = ∑ y, κ x y * v y := rfl

/-- The product of operators, on entries. -/
lemma op_mul (κ κ' : ι → ι → ℝ) : op (fun x z => ∑ y, κ x y * κ' y z) = op κ * op κ' := by
  ext1 v; ext x
  change ∑ z, (∑ y, κ x y * κ' y z) * v z = ∑ y, κ x y * ∑ z, κ' y z * v z
  simp only [Finset.sum_mul, Finset.mul_sum]
  rw [Finset.sum_comm]
  exact Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => mul_assoc _ _ _

lemma op_one : op (fun x y : ι => if x = y then (1 : ℝ) else 0) = 1 := by
  ext1 v; ext x
  rw [op_apply]; simp

/-- The adjoint of an operator, on entries. -/
lemma star_op (κ : ι → ι → ℝ) : star (op κ) = op fun x y => κ y x := by
  symm
  refine (ContinuousLinearMap.eq_adjoint_iff _ _).2 fun v w => ?_
  simp only [PiLp.inner_apply, op_apply, RCLike.inner_apply, conj_trivial]
  simp only [Finset.mul_sum, Finset.sum_mul]
  rw [Finset.sum_comm]
  exact Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => by ring

end MathlibExt.RealKernel
