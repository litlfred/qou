import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.RowsFormal

/-!
# The values of the formal monodromy on polynomials in a matrix

`rowsA r ν j` is the formal monodromy of `σ_j` over the ring of the power series that converge on the disc of radius `r`, and `ev_rowsA`: its value at `κ` is the monodromy.

Archimedean step: T3 `ev_rowsA`
-/

set_option autoImplicit false

namespace KZHolonomy

open QOU.MathlibExt.Braid QOU.SchurWeyl.MatrixFock QuantumWeight QuantumWeight.QWt KZHolonomy.Cabling QOU.Mass.KohnoAssembly QOU.SchurWeyl
open ConvergentSeries GenericSolution PowerSeries QOU.Mass.QuantumSl2 QOU.BraidsAndKnots.CasimirFlatness

variable {m n : ℕ}

/-- The formal monodromy converges on every disc. -/
noncomputable def rowsA (r : ℝ) (hr : 0 ≤ r) (ν : Fin (n + 1) → ℕ) (j : Fin m) : Module.End (Conv r hr) (rowSet m ν → Conv r hr) :=
  ofEnt fun a b => ⟨mk fun k => ent (rowsCoeff ν j k) a b, by
    refine (hasSum_ent ν j r a b).summable.norm.congr fun k => ?_
    rw [coeff_mk, norm_mul, norm_pow, Complex.norm_real, Real.norm_of_nonneg hr]⟩

theorem ev_rowsA {r : ℝ} (hr : 0 ≤ r) {κ : ℂ} (hκ : ‖κ‖ ≤ r) (ν : Fin (n + 1) → ℕ) (j : Fin m) : mapEnd (ev hr hκ : Conv r hr →+* ℂ) (rowsA r hr ν j) =
    coordE ℂ m ν (casimirRep (rE_relations (R := ℂ) (m := m) ν) κ (σ j) : Module.End ℂ (rows ℂ m ν)) := ext_ent fun a b => by
  rw [ent_mapEnd, rowsA, ent_ofEnt]
  refine ev_eq hκ _ ((hasSum_ent ν j κ a b).congr_fun fun k => ?_)
  rw [coeff_mk]

end KZHolonomy
