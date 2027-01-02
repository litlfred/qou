import QOU.Transcendental.BraidKnotOctonion.KohnoBCDVectorTangle
import QOU.Transcendental.BraidKnotOctonion.LocalMonodromyOf.DifferentiableKzBraidRepOfSigma
import Mathlib.Analysis.Complex.RemovableSingularity

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The KZ monodromy with its tangle generators is analytic at zero coupling

`kzFam h n κ` sends the free generators `t_j` to the KZ monodromy of a vector family and `e_j` to
its tangle generators, with the limit `K_{j,j+1}` at `κ = 0`, where the formula is `0/0`. The
singularity at `κ = 0` is removable, so the family is analytic there.

Archimedean step: T2 `analyticAt_kzFam`
-/

set_option autoImplicit false

namespace QOU.KohnoBCD.BMWTensor

open Filter Topology KZHolonomy KZHolonomy.General QOU.MathlibExt.Braid
open TensorProduct PairExtension RMatrixBraid HeckeTemperleyLieb.YangBaxterBraidAction

variable {N : ℕ} {ε : ℤˣ} {d : ℂˣ → Fin N → ℂˣ}

/-- The tangle generator, with its limit at `κ = 0`. -/
noncomputable def kzTangle (h : IsVectorFamily ε d) (n : ℕ) (κ : ℂ) (j : Fin (n + 1)) : Op N n :=
  if κ = 0 then opA N n (strand (capCup (cupT (d 1)) (capT (d 1))) n j)
  else tangle (zPar κ) (rPar (sgn ℂ ε : ℂ) N κ) (kzVec h n κ (σ j) : Op N n)

/-- **The KZ monodromy with its tangle generators**, on the free algebra. -/
noncomputable def kzFam (h : IsVectorFamily ε d) (n : ℕ) (κ : ℂ) :
    FreeAlgebra ℂ (Fin (n + 1) ⊕ Fin (n + 1)) →ₐ[ℂ] Op N n :=
  FreeAlgebra.lift ℂ (Sum.elim (fun j => (kzVec h n κ (σ j) : Op N n)) (kzTangle h n κ))

/-- **The family is analytic at `κ = 0`.** -/
theorem analyticAt_kzFam (h : IsVectorFamily ε d) (n : ℕ)
    (x : FreeAlgebra ℂ (Fin (n + 1) ⊕ Fin (n + 1))) : AnalyticAt ℂ (fun κ => kzFam h n κ x) 0 := by
  have hB := h.isBrauer (opA N n)
  have ht (j : Fin (n + 1)) : Differentiable ℂ fun κ => (kzVec h n κ (σ j) : Op N n) :=
    differentiable_kzBraidRepOf_σ (hB.brauerRes_fourT (2 : ℂ)⁻¹) (hB.brauerRes_equivariant _) j
  induction x using FreeAlgebra.induction with
  | grade0 r => simpa only [AlgHom.commutes] using analyticAt_const
  | add x y hx hy => simp only [map_add]; exact hx.add hy
  | mul x y hx hy => simp only [map_mul]; exact hx.mul hy
  | grade1 i =>
    rcases i with j | j
    · simp only [kzFam, FreeAlgebra.lift_ι_apply, Sum.elim_inl]
      exact (ht j).analyticAt 0
    · simp only [kzFam, FreeAlgebra.lift_ι_apply, Sum.elim_inr]
      refine Complex.analyticAt_of_differentiable_on_punctured_nhds_of_continuousAt ?_ ?_
      · have hz := (tendsto_loopPar (nN := (N : ℂ)) hB.εε).2
        have hzd : Differentiable ℂ zPar := by
          have hq : Differentiable ℂ qPar := by unfold qPar; fun_prop
          exact hq.sub (hq.inv fun κ => Complex.exp_ne_zero _)
        have hrd : Differentiable ℂ (rPar (sgn ℂ ε : ℂ) N) := by unfold rPar; fun_prop
        filter_upwards [hz, self_mem_nhdsWithin] with κ hz hκ
        have hκ : κ ≠ 0 := hκ
        have a : DifferentiableAt ℂ (fun κ => tangle (zPar κ) (rPar (sgn ℂ ε : ℂ) N κ)
            (kzVec h n κ (σ j) : Op N n)) κ := by
          unfold tangle
          exact ((hzd.mul hrd κ).inv (mul_ne_zero hz (mul_ne_zero (Units.ne_zero _)
            (Complex.exp_ne_zero _)))).smul
              (((hzd κ).smul (ht j κ)).const_add 1 |>.sub ((ht j κ).mul (ht j κ)))
        refine a.congr_of_eventuallyEq ?_
        filter_upwards [isOpen_ne.mem_nhds hκ] with κ' h'
        exact if_neg h'
      · rw [continuousAt_iff_punctured_nhds, kzTangle, if_pos rfl]
        refine (tendsto_tangle_kzVec h n j).congr' ?_
        filter_upwards [self_mem_nhdsWithin] with κ' h'
        exact (if_neg h').symm

end QOU.KohnoBCD.BMWTensor
