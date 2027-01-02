/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import Mathlib.LinearAlgebra.Trace
import Mathlib.LinearAlgebra.Contraction
import Mathlib.LinearAlgebra.TensorProduct.Basis

set_option autoImplicit false

/-!
# The pairing along a braid, on free modules

After transcription the two strands are modules `X` and `Y` over a commutative ring, `Y` with a finite
basis `b`. The cup is `1 ↦ ∑ b j ⊗ b.coord j` and the cap is `y ⊗ f ↦ f (K y)` for an operator `K` on
`Y`, the weight of the closing. The steps cup, braid, processes, cap then compose to one partial trace,
with `K` inserted on the closed strand.

* `closed`: the composite of cup, operator and cap.
* `closed_weight`: the weight of the cap moves onto the closed strand.
* `entry`: the entries of the pairing in bases of the two strands.
* `reading`: closing the other strand as well gives the trace over `X ⊗ Y`.
-/

namespace MathlibExt.PairingInBases

open TensorProduct Module

variable {R X Y I J : Type*} [CommRing R] [AddCommGroup X] [Module R X] [AddCommGroup Y] [Module R Y]
variable [Fintype I] [Fintype J]

/-- The cup: `1 ↦ ∑ b j ⊗ b.coord j`. -/
noncomputable def cup (b : Basis J R Y) : R →ₗ[R] Y ⊗[R] Dual R Y :=
  LinearMap.toSpanSingleton R _ (∑ j, b j ⊗ₜ b.coord j)

/-- The cap with weight `K`: `y ⊗ f ↦ f (K y)`. -/
noncomputable def cap (K : End R Y) : Y ⊗[R] Dual R Y →ₗ[R] R :=
  contractRight R Y ∘ₗ K.rTensor (Dual R Y)

/-- Closing the second strand of `M`: the cup, then `M` beside the partner strand, then the cap. -/
noncomputable def closed (b : Basis J R Y) (K : End R Y) (M : End R (X ⊗[R] Y)) : End R X :=
  (TensorProduct.rid R X).toLinearMap ∘ₗ (cap K).lTensor X ∘ₗ
    (TensorProduct.assoc R X Y (Dual R Y)).toLinearMap ∘ₗ M.rTensor (Dual R Y) ∘ₗ
    (TensorProduct.assoc R X Y (Dual R Y)).symm.toLinearMap ∘ₗ (cup b).lTensor X ∘ₗ
    (TensorProduct.rid R X).symm.toLinearMap

theorem cap_strand (K : End R Y) (z : X ⊗[R] Y) (f : Dual R Y) :
    TensorProduct.rid R X ((cap K).lTensor X (TensorProduct.assoc R X Y (Dual R Y) (z ⊗ₜ f)))
      = TensorProduct.rid R X (f.lTensor X (K.lTensor X z)) := by
  induction z using TensorProduct.induction_on with
  | zero => simp
  | tmul x y => simp [cap]
  | add z w hz hw => simp only [add_tmul, map_add, hz, hw]

theorem closed_apply (b : Basis J R Y) (K : End R Y) (M : End R (X ⊗[R] Y)) (x : X) :
    closed b K M x
      = ∑ j, TensorProduct.rid R X ((b.coord j).lTensor X (K.lTensor X (M (x ⊗ₜ b j)))) := by
  simp only [closed, LinearMap.comp_apply, LinearEquiv.coe_coe, TensorProduct.rid_symm_apply,
    LinearMap.lTensor_tmul, cup, LinearMap.toSpanSingleton_apply, one_smul, tmul_sum, map_sum,
    TensorProduct.assoc_symm_tmul, LinearMap.rTensor_tmul]
  exact Finset.sum_congr rfl fun j _ => cap_strand K _ _

/-- **The weight of the cap moves onto the closed strand.** -/
theorem closed_weight (b : Basis J R Y) (K Q : End R Y) (P : End R X) (T : End R (X ⊗[R] Y)) :
    closed b K (TensorProduct.map P Q ∘ₗ T) = closed b 1 (TensorProduct.map P (K ∘ₗ Q) ∘ₗ T) := by
  ext x
  rw [closed_apply, closed_apply]
  refine Finset.sum_congr rfl fun j _ => ?_
  have h : ∀ z : X ⊗[R] Y, K.lTensor X (TensorProduct.map P Q z)
      = (1 : End R Y).lTensor X (TensorProduct.map P (K ∘ₗ Q) z) := fun z => by
    induction z using TensorProduct.induction_on with
    | zero => simp
    | tmul x y => simp
    | add z w hz hw => simp only [map_add, hz, hw]
  simp only [LinearMap.comp_apply, h]

omit [Fintype I] [Fintype J] in
theorem repr_strand (a : Basis I R X) (b : Basis J R Y) (z : X ⊗[R] Y) (i : I) (j : J) :
    a.repr (TensorProduct.rid R X ((b.coord j).lTensor X z)) i = (a.tensorProduct b).repr z (i, j) := by
  induction z using TensorProduct.induction_on with
  | zero => simp
  | tmul x y => simp [mul_comm]
  | add z w hz hw => simp only [map_add, Finsupp.add_apply, hz, hw]

omit [Fintype I] in
/-- **Entries.** In bases `a` of `X` and `b` of `Y`, the entry of the pairing is the diagonal sum over
the closed strand, with `K` in front of `Q`. -/
theorem entry (a : Basis I R X) (b : Basis J R Y) (K Q : End R Y) (P : End R X)
    (T : End R (X ⊗[R] Y)) (i i' : I) :
    a.repr (closed b K (TensorProduct.map P Q ∘ₗ T) (a i')) i
      = ∑ j, (a.tensorProduct b).repr
          (TensorProduct.map P (K ∘ₗ Q) (T (a.tensorProduct b (i', j)))) (i, j) := by
  rw [closed_weight, closed_apply, map_sum, Finsupp.finset_sum_apply]
  refine Finset.sum_congr rfl fun j _ => ?_
  rw [repr_strand, Basis.tensorProduct_apply]
  simp only [Module.End.one_eq_id, LinearMap.lTensor_id, LinearMap.comp_apply, LinearMap.id_apply]

/-- The trace is the sum of the diagonal coordinates in a basis. -/
theorem trace_coord {M ι : Type*} [AddCommGroup M] [Module R M] [Fintype ι] (e : Basis ι R M)
    (f : End R M) : LinearMap.trace R M f = ∑ i, e.repr (f (e i)) i := by
  haveI := Module.Free.of_basis e
  haveI := Module.Finite.of_basis e
  have h : f = ∑ i, (e.coord i).smulRight (f (e i)) := by
    refine e.ext fun k => ?_
    rw [LinearMap.sum_apply, Finset.sum_eq_single k]
    · simp
    · intro i _ hi
      simp [Finsupp.single_eq_of_ne hi]
    · exact fun hk => (hk (Finset.mem_univ _)).elim
  conv_lhs => rw [h]
  simp [LinearMap.trace_smulRight]

/-- **The reading** when the strand `X` is closed as well, with weight `L`. -/
theorem reading (a : Basis I R X) (b : Basis J R Y) (K Q : End R Y) (P L : End R X)
    (T : End R (X ⊗[R] Y)) :
    LinearMap.trace R X (L ∘ₗ closed b K (TensorProduct.map P Q ∘ₗ T))
      = LinearMap.trace R (X ⊗[R] Y) (TensorProduct.map (L ∘ₗ P) (K ∘ₗ Q) ∘ₗ T) := by
  have h : L ∘ₗ closed b K (TensorProduct.map P Q ∘ₗ T)
      = closed b K (TensorProduct.map (L ∘ₗ P) Q ∘ₗ T) := by
    ext x
    rw [LinearMap.comp_apply, closed_apply, closed_apply, map_sum]
    refine Finset.sum_congr rfl fun j _ => ?_
    have h2 : ∀ z : X ⊗[R] Y, L (TensorProduct.rid R X ((b.coord j).lTensor X
        (K.lTensor X (TensorProduct.map P Q z)))) = TensorProduct.rid R X ((b.coord j).lTensor X
        (K.lTensor X (TensorProduct.map (L ∘ₗ P) Q z))) := fun z => by
      induction z using TensorProduct.induction_on with
      | zero => simp
      | tmul x y => simp
      | add z w hz hw => simp only [map_add, hz, hw]
    exact h2 _
  rw [h, trace_coord a, trace_coord (a.tensorProduct b), Fintype.sum_prod_type]
  exact Finset.sum_congr rfl fun i _ => entry a b K Q (L ∘ₗ P) T i i

/-- **The pairing in bases** (`prop:categorical-pairing-matrices`): the entries of the operator left on
the first strand, and the reading when both strands are closed. -/
theorem pairing_statement (a : Basis I R X) (b : Basis J R Y) (K Q : End R Y) (P : End R X)
    (T : End R (X ⊗[R] Y)) :
    (∀ i i' : I, a.repr (closed b K (TensorProduct.map P Q ∘ₗ T) (a i')) i
      = ∑ j, (a.tensorProduct b).repr
          (TensorProduct.map P (K ∘ₗ Q) (T (a.tensorProduct b (i', j)))) (i, j)) ∧
    ∀ L : End R X, LinearMap.trace R X (L ∘ₗ closed b K (TensorProduct.map P Q ∘ₗ T))
      = LinearMap.trace R (X ⊗[R] Y) (TensorProduct.map (L ∘ₗ P) (K ∘ₗ Q) ∘ₗ T) :=
  ⟨entry a b K Q P T, fun L => reading a b K Q P L T⟩

end MathlibExt.PairingInBases
