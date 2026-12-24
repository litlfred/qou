import MathlibExt.QuantumCasimir.WeightFamily
import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.PolynomialFormal
import BraidKnotOctonion.RowsComparison

/-!
# The formal statement on polynomials, in the form for the comparison of modules

`rows_match_formal`: over the field of fractions of `ℂ⟦h⟧` one linear map carries the formal monodromy on the polynomials with row degrees `ν` to Lusztig's operators
(`polynomial_formal`).

Archimedean step: T3 `rows_match_formal`
-/

set_option autoImplicit false

namespace KZHolonomy

open QOU.MathlibExt.Braid QOU.SchurWeyl.MatrixFock QuantumWeight QuantumWeight.QWt KZHolonomy.Cabling QOU.Mass.KohnoAssembly QOU.SchurWeyl
open ConvergentSeries GenericSolution PowerSeries QOU.Mass.QuantumSl2 QOU.BraidsAndKnots.CasimirFlatness

variable {m : ℕ} {n : ℕ}

theorem rows_match_formal (ν : Fin (n + 1) → ℕ) :
    ∃ (σ' : QWt qK (cartanA m) (fun _ => 1) (Module.End KS (rows KS m ν))) (s : Fin m ⊕ (Fin m → ℤ) → Module.End KS (rows KS m ν)),
      (lusztigSystem qK (cartanA m) fun _ => 1).withP.T σ' s ∧ (∀ μ, σ'.P μ = (rowsClassical KS m ν).P μ) ∧ Conj (Sum.elim (rowsMonoK ν) (rowsClassical KS m ν).P) s := by
  obtain ⟨ht, hht⟩ := (finType_cartanA m).exists_ht
  obtain ⟨N, hN⟩ := exists_pow_E_weights hht (rowWts m ν)
  obtain ⟨U, hUP, hU⟩ := polynomial_formal (m := m) ν (N := N) fun hκ => hN (rowsC m hκ ν) rfl
  exact ⟨rowsF sK_mul sK_unit ν, Sum.elim ((rowsF sK_mul sK_unit ν).lusztigT N) (rowsClassical KS m ν).P,
    ⟨⟨N, fun N' h j => (lusztigT_stable _ (hN _ rfl j) h).symm⟩, fun μ => rfl⟩, fun μ => rfl,
    LinearEquiv.ofBijective U.1 ((Module.End.isUnit_iff _).1 U.isUnit), fun j v => by
      rcases j with j | μ
      · exact LinearMap.congr_fun (hU j) v
      · exact (LinearMap.congr_fun (hUP μ).eq v).symm⟩

end KZHolonomy
