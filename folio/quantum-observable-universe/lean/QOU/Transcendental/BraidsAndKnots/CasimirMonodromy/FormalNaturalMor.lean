import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.FormalNaturalRows
import QOU.BraidsAndKnots.CasimirRest

/-!
# Maps between modules of polynomials commute with the formal monodromy

`formal_natural_mor`: a map of `𝔰𝔩_{m+1}`-modules between polynomials with row degrees `ν` and `ν'` commutes with the formal monodromy (`formal_natural_rows`).

Archimedean step: T3 `formal_natural_mor`
-/

set_option autoImplicit false

namespace KZHolonomy

open QOU.MathlibExt.Braid QOU.SchurWeyl.MatrixFock QuantumWeight QuantumWeight.QWt KZHolonomy.Cabling QOU.Mass.KohnoAssembly QOU.SchurWeyl
open ConvergentSeries GenericSolution PowerSeries QOU.Mass.QuantumSl2 QOU.BraidsAndKnots.CasimirFlatness

variable {m : ℕ} {n : ℕ}

/-- Maps between polynomials commute with the formal monodromy. -/
theorem formal_natural_mor (ν ν' : Fin (n + 1) → ℕ) (f : rows KS m ν →ₗ[KS] rows KS m ν') (hf : Intertwines (rowsClassical KS m ν) (rowsClassical KS m ν') f)
    (j : Fin m) (v : rows KS m ν) : f (rowsMonoK ν j v) = rowsMonoK ν' j (f v) := by
  let d := rowsCoord KS m ν
  have hx := relations_map (coordE ℂ m ν : Module.End ℂ (rows ℂ m ν) →+* Module.End ℂ (rowSet m ν → ℂ)) (rE_relations (R := ℂ) (m := m) ν)
  have hE : ∀ (a b : Fin (m + 1)) (w : rowSet m ν → KS), d.symm (mapEnd cK (coordE ℂ m ν (rE ℂ m ν a b)) w) = rE KS m ν a b (d.symm w) := fun a b w => by
    rw [← coordE_rE cK, d.symm_apply_eq, ← coordE_apply, d.apply_symm_apply]
  have hcoeff : casimirCoeff hx j = rowsCoeff ν j := funext fun k => by
    have h1 := casimirCoeff_natural (rE_relations ν) hx (L := (rowsCoord ℂ m ν).toLinearMap) (fun a b _ => LinearMap.ext fun v => (coordE_apply ν _ v).symm) j k
    refine LinearMap.ext fun w => ?_
    have h2 := LinearMap.congr_fun h1 ((rowsCoord ℂ m ν).symm w)
    rw [LinearMap.comp_apply, LinearMap.comp_apply, LinearEquiv.coe_coe, LinearEquiv.apply_symm_apply, ← coordE_apply, LinearEquiv.apply_symm_apply] at h2
    exact h2.symm
  have h := formal_natural_rows hx ν' (f ∘ₗ d.symm.toLinearMap) (fun i w => (congrArg f (hE _ _ w)).trans (hf.E i _))
    (fun i w => (congrArg f (hE _ _ w)).trans (hf.F i _)) j (d v)
  rw [hcoeff] at h
  have h3 : mapEnd (algebraMap ℂ⟦X⟧ KS) (expand (rowsCoeff ν j)) (d v) = d (rowsMonoK ν j v) := by
    rw [← coordE_apply, rowsMonoK, AlgEquiv.apply_symm_apply]
  rw [h3] at h
  simp only [LinearMap.comp_apply, LinearEquiv.coe_coe, LinearEquiv.symm_apply_apply] at h
  exact h

end KZHolonomy
