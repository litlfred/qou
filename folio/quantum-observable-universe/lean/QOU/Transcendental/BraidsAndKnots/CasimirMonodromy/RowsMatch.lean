import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.PolynomialWeyl
import MathlibExt.QuantumCasimir.WeightFamily
import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.CasimirNatural

/-!
# The quantum Weyl group on polynomials in a matrix is the Casimir monodromy

`rows_match`: for every `ν` the module of `U_q(𝔰𝔩_{m+1})` on the polynomials with row degrees `ν` has the weights of the module of `𝔰𝔩_{m+1}`, and one linear map carries the
Casimir monodromy to Lusztig's operators (`polynomial_weyl`).

Archimedean step: T3 `rows_match`
-/

set_option autoImplicit false

namespace KZHolonomy

open QOU.MathlibExt.Braid QOU.SchurWeyl.MatrixFock QuantumWeight QuantumWeight.QWt QOU.BraidsAndKnots.CasimirFlatness
open QOU.KZ.AssociatorLaws KZHolonomy.Cabling QOU.Mass.KohnoAssemblyGL QOU.Mass.KohnoAssembly QOU.SchurWeyl

/-- The family on polynomials, with the weight projections. -/
theorem rows_match {m : ℕ} {κ : ℂ} (hκ : GenericParameter.NotRootOfUnity (qC κ)) (ν : Fin (m + 1) → ℕ) :
    ∃ (σ' : QWt (qU κ) (cartanA m) (fun _ => 1) (Module.End ℂ (rows ℂ m ν))) (s : Fin m ⊕ (Fin m → ℤ) → Module.End ℂ (rows ℂ m ν)),
      (lusztigSystem (qU κ) (cartanA m) fun _ => 1).withP.T σ' s ∧ (∀ μ, σ'.P μ = (rowsClassical ℂ m ν).P μ) ∧
        Conj (Sum.elim (fun j => (casimirRep (rE_relations (R := ℂ) (m := m) ν) (κ / 2) (σ j) : Module.End ℂ (rows ℂ m ν))) (rowsClassical ℂ m ν).P) s := by
  obtain ⟨ht, hht⟩ := (finType_cartanA m).exists_ht
  obtain ⟨N', hN'⟩ := exists_pow_E hht (rowsC m hκ ν)
  obtain ⟨U, hUP, hU⟩ := polynomial_weyl hκ ν hN'
  exact ⟨rowsC m hκ ν, Sum.elim ((rowsC m hκ ν).lusztigT N') (rowsC m hκ ν).P, ⟨⟨N', fun N'' h j => (lusztigT_stable _ (hN' j) h).symm⟩, fun μ => rfl⟩, fun μ => rfl,
    LinearEquiv.ofBijective U.1 ((Module.End.isUnit_iff _).1 U.isUnit), fun j v => by
      rcases j with j | μ
      · exact LinearMap.congr_fun (hU j) v
      · exact (LinearMap.congr_fun (hUP μ).eq v).symm⟩

end KZHolonomy
