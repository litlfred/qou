import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.SeriesField
import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.HasSumCoeff
import BraidKnotOctonion.RowsBaseChange
import MathlibExt.FormalIntertwine

/-!
# The formal monodromy on polynomials in a matrix, in coordinates

`rowsCoeff ν j k` is the coefficient of `h^k` in the formal monodromy of `σ_j` on the polynomials with row degrees `ν`, in the basis of monomials.
`hasSum_ent`: its entries sum to the entries of the monodromy.

Archimedean step: T3 `hasSum_ent`
-/

set_option autoImplicit false

namespace KZHolonomy

open QOU.MathlibExt.Braid QOU.SchurWeyl.MatrixFock QuantumWeight QuantumWeight.QWt KZHolonomy.Cabling QOU.Mass.KohnoAssembly QOU.SchurWeyl
open ConvergentSeries GenericSolution PowerSeries QOU.Mass.QuantumSl2 QOU.BraidsAndKnots.CasimirFlatness

variable {m n : ℕ}

/-- The coefficients of the formal monodromy on `rows ν`, in the basis of monomials. -/
noncomputable def rowsCoeff (ν : Fin (n + 1) → ℕ) (j : Fin m) (k : ℕ) : Module.End ℂ (rowSet m ν → ℂ) :=
  coordE ℂ m ν (casimirCoeff (rE_relations (R := ℂ) (m := m) ν) j k)

/-- The formal monodromy of `σ_j` on `rows ν`, over `K`. -/
noncomputable def rowsMonoK (ν : Fin (n + 1) → ℕ) (j : Fin m) : Module.End KS (rows KS m ν) :=
  (coordE KS m ν).symm (mapEnd (algebraMap ℂ⟦X⟧ KS) (expand (rowsCoeff ν j)))

theorem hasSum_ent (ν : Fin (n + 1) → ℕ) (j : Fin m) (κ : ℂ) (a b : rowSet m ν) : HasSum (fun k => ent (rowsCoeff ν j k) a b * κ ^ k)
    (ent (coordE ℂ m ν (casimirRep (rE_relations (R := ℂ) (m := m) ν) κ (σ j) : Module.End ℂ (rows ℂ m ν))) a b) := by
  let φ : Module.End ℂ (rows ℂ m ν) →ₗ[ℂ] ℂ :=
    { toFun := fun T => ent (coordE ℂ m ν T) a b
      map_add' := fun S T => by rw [map_add]; rfl
      map_smul' := fun c T => by rw [map_smul]; rfl }
  exact (hasSum_casimirCoeff (rE_relations (R := ℂ) (m := m) ν) j κ φ).congr_fun fun k => mul_comm _ _

end KZHolonomy
