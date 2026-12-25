import BraidKnotOctonion.BMWVectorGenerators
import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.Analysis.Analytic.Constructions

/-!
# The `R`-matrix representation depends analytically on the parameters

`(ℂ^N)^{⊗n}` is read on the Euclidean space with the standard basis of tensors as orthonormal basis
(`opE`). The matrix coefficients of the generators are polynomials in `q`, `q'` and `d_i d_a⁻¹`
(`rVal_form`, `capCup_apply`), so the representation `vecRep` is analytic in every variable on which
these depend analytically.

Archimedean step: T1 `analyticAt_vecRep`
-/

namespace QOU.KohnoBCD.BMWTensor

open TensorProduct HeckeTemperleyLieb.YangBaxterBraidAction PairExtension RMatrixBraid

/-- `(ℂ^N)^{⊗n}` as a Euclidean space. -/
noncomputable def euclid (N n : ℕ) :
    TPow ℂ (Fin N → ℂ) n ≃ₗ[ℂ] EuclideanSpace ℂ (Idx N n) :=
  (powBasis ℂ N n).equivFun.trans (WithLp.linearEquiv 2 ℂ (Idx N n → ℂ)).symm

/-- Operators on `(ℂ^N)^{⊗n}` as operators on the Euclidean space. -/
noncomputable def opE (N n : ℕ) : Module.End ℂ (TPow ℂ (Fin N → ℂ) n) ≃ₐ[ℂ]
    (EuclideanSpace ℂ (Idx N n) →L[ℂ] EuclideanSpace ℂ (Idx N n)) :=
  ((euclid N n).conjAlgEquiv ℂ).trans (Module.End.toContinuousLinearMap _)

/-- **`ρ` is analytic.** -/
theorem analyticAt_vecRep {N : ℕ} {q q' : ℂ → ℂ} {d : ℂ → Fin N → ℂˣ} {κ₀ : ℂ}
    (hq : AnalyticAt ℂ q κ₀) (hq' : AnalyticAt ℂ q' κ₀)
    (hd : ∀ i a, AnalyticAt ℂ (fun κ => ((d κ i * (d κ a)⁻¹ : ℂˣ) : ℂ)) κ₀) (n : ℕ)
    (x : FreeAlgebra ℂ (Fin (n + 1) ⊕ Fin (n + 1))) :
    AnalyticAt ℂ (fun κ => opE N (n + 2) (vecRep (q κ) (q' κ) (d κ) n x)) κ₀ := by
  -- a strand operator is a combination of fixed operators
  have key {c : ℂ → Module.End ℂ ((Fin N → ℂ) ⊗[ℂ] (Fin N → ℂ))}
      (hc : ∀ p, AnalyticAt ℂ (fun κ => coeff₂ (c κ) p) κ₀) (i : ℕ) :
      AnalyticAt ℂ (fun κ => opE N (n + 2) (strand (c κ) n i)) κ₀ := by
    simp only [strand_eq_sum (c _), map_sum, map_smul]
    exact Finset.analyticAt_fun_sum _ fun p _ => (hc p).smul analyticAt_const
  have ite {P : Prop} [Decidable P] {f g : ℂ → ℂ} (hf : AnalyticAt ℂ f κ₀)
      (hg : AnalyticAt ℂ g κ₀) : AnalyticAt ℂ (fun κ => if P then f κ else g κ) κ₀ := by
    split_ifs
    exacts [hf, hg]
  have c0 (a : ℂ) : AnalyticAt ℂ (fun _ : ℂ => a) κ₀ := analyticAt_const
  induction x using FreeAlgebra.induction with
  | grade0 r => simpa only [AlgHom.commutes, AlgEquiv.commutes] using analyticAt_const
  | add x y hx hy => simpa only [map_add] using hx.add hy
  | mul x y hx hy => simpa only [map_mul] using hx.mul hy
  | grade1 i =>
    rcases i with i | i
    · simp only [vecRep_t]
      refine key (fun p => ?_) i
      simp only [coeff₂, rMat_apply, rVal_form]
      exact ite ((((ite (c0 _) hq').mul (c0 _)).add ((ite (hq.sub hq') (c0 _)).mul (c0 _))).sub
        ((hq.sub hq').mul (ite (ite (hd _ _) (c0 _)) (c0 _))))
        (((ite hq (c0 _)).mul (c0 _)).add ((ite (hq.sub hq') (c0 _)).mul (c0 _)))
    · simp only [vecRep_e]
      refine key (fun p => ?_) i
      simp only [coeff₂, capCup_apply]
      exact ite (hd _ _) (c0 _)

end QOU.KohnoBCD.BMWTensor
