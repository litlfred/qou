/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.ContinuedSolutions.ContSolutionD

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `gSol_d`

The solutions at `t = 0`, continued to all `z`, and the solutions at `t = ∞`, are analytic in the variable and the parameters.

Archimedean step: T3 `gSol_d`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Module.End

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b Bconst Aconst fSol gSol InLattice Resonant phi Mexp)

open QOU.QCalculus.GaroufalidisWheelerHypergeometricConnection (NonResonant row_eq)

open QOU.QCalculus.GaroufalidisWheelerFigureEight (th)

open MathlibExt.QPochhammerTheta (jacobiTheta qPochInf)

variable {n : ℕ} {τ : ℂ}

variable (h : 0 < τ.im)

include h

variable {z : ℂ → ℂ} {p : ℂ → Param n} (hz : Differentiable ℂ z) (ha : ∀ i, Differentiable ℂ fun s => (p s).1 i)
  (hb : ∀ i, Differentiable ℂ fun s => (p s).2 i) {s : ℂ} (hr : τ ∉ Resonant (p s)) (hzl : ¬ InLattice (z s) τ)

include hz ha hb hr hzl

theorem gSol_d (l : Fin (n + 1)) (hT : ‖e τ * (∏ k : Fin n, e ((p s).2 k)) / ((∏ k, a (p s) k) * e (z s))‖ < 1) :
    DifferentiableAt ℂ (fun s => gSol l (z s) (p s) τ) s := by
  have de := QOU.QCalculus.GaroufalidisWheelerConnection.differentiable_e
  have da : ∀ i, Differentiable ℂ fun s => a (p s) i := fun i => de.comp (ha i)
  have db : ∀ i, Differentiable ℂ fun s => b τ (p s) i := fun i => Fin.cases (differentiable_const _) (fun i => de.comp (hb i)) i
  set T : ℂ → ℂ := fun s => e τ * (∏ k : Fin n, e ((p s).2 k)) / ((∏ k, a (p s) k) * e (z s))
  have dT : Differentiable ℂ T := (((Differentiable.fun_finset_prod fun i _ => de.comp (hb i)).const_mul _)).div ((Differentiable.fun_finset_prod fun i _ => da i).mul (de.comp hz))
    fun s => mul_ne_zero (Finset.prod_ne_zero_iff.2 fun i _ => a_ne _ _) (e_ne_zero _)
  have hp : ∀ s, phi (fun i => e τ * a (p s) l / b τ (p s) i) (fun i => e τ * a (p s) l / a (p s) (l.succAbove i)) (e τ) (T s) =
      qhSeries (nodeParam (fun i => (b τ (p s) i)⁻¹) (fun i => (a (p s) i)⁻¹) (e τ) l (T s)) := fun s => by
    rw [← phi_qhSeries _ _ _ _ _ (inv_ne_zero (a_ne _ _))]
    congr 1 <;> funext i <;> field_simp
  have hw := SeriesOK_inf h hr l (T s)
  have hu : Differentiable ℂ fun s => nodeParam (fun i => (b τ (p s) i)⁻¹) (fun i => (a (p s) i)⁻¹) (e τ) l (T s) := by
    unfold nodeParam
    exact dT.prodMk ((differentiable_pi.2 fun i => (((db i).inv fun s => b_ne τ (p s) i).const_mul _).div ((da l).inv fun s => a_ne _ _) fun s => inv_ne_zero (a_ne _ _)).prodMk
      ((differentiable_pi.2 fun i => (((da i).inv fun s => a_ne _ _).const_mul _).div ((da l).inv fun s => a_ne _ _) fun s => inv_ne_zero (a_ne _ _)).prodMk (differentiable_const _)))
  have f1 : ∀ s, (e τ)⁻¹ * a (p s) l * e (z s) = e (-τ + (p s).1 l + z s) := fun s => by rw [e_add, e_add, e_neg]; rfl
  have f2 : ∀ s, (e τ)⁻¹ * e (z s) = e (-τ + z s) := fun s => by rw [e_add, e_neg]
  simp only [gSol]
  change DifferentiableAt ℂ (fun s => _ * phi _ _ _ (T s)) s
  simp only [hp, f1, f2]
  exact (((Aconst_d h (fun i => ha i s) (fun i => hb i s) hr l).mul (theta_d h (((differentiable_const _).add (ha l)).add hz s))).div (theta_d h ((differentiable_const _).add hz s))
    (th_ne h (lat_translate hzl 0 (-1) (by show -τ + z s = _; push_cast; ring)))).mul ((qhSeries_ana hw hT).along (hu.analyticAt s) rfl).differentiableAt

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
