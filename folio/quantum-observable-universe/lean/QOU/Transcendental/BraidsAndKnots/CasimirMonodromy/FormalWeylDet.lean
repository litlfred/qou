import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.ModuleFormal
import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.ParameterSeries
import BraidKnotOctonion.LusztigPowerSeries
import MathlibExt.PowerSeriesOperators
import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.FormalWeylField

/-!
# An intertwiner over `ℂ⟦h⟧` with nonzero determinant

`formal_weyl_det`: let `𝔰𝔩_{m+1}` act on `ℂ^ι` and `U_q(𝔰𝔩_{m+1})`, `q = e^{4πih}`, on `ℂ⟦h⟧^ι`, with the same weight multiplicities. There is an operator over `ℂ⟦h⟧` with nonzero
determinant that intertwines the formal monodromy of the Casimir connection and Lusztig's operators.

*Proof.* Over the field of fractions an isomorphism exists (`module_formal`). Clear the denominators (`exists_intertwiner`). ∎

Archimedean step: T3 `formal_weyl_det`
-/

set_option autoImplicit false

namespace KZHolonomy

open QOU.MathlibExt.Braid QOU.SchurWeyl.MatrixFock QuantumWeight QuantumWeight.QWt QOU.BraidsAndKnots.CasimirFlatness
open ConvergentSeries GenericSolution PowerSeries QOU.Mass.QuantumSl2

variable {m : ℕ} {ι : Type} [Fintype ι] [DecidableEq ι] {x : Fin (m + 1) → Fin (m + 1) → Module.End ℂ (ι → ℂ)}

/-- Over the field of fractions, and then over `ℂ⟦h⟧` with nonzero determinant. -/
theorem formal_weyl_det (hx : GLRelations x)
    (ρ : QWt (1 : ℂˣ) (cartanA m) (fun _ => 1) (Module.End ℂ (ι → ℂ))) (hE : ∀ j, ρ.E j = x j.castSucc j.succ) (hF : ∀ j, ρ.F j = x j.succ j.castSucc)
    (σ' : QWt qO (cartanA m) (fun _ => 1) (Module.End ℂ⟦X⟧ (ι → ℂ⟦X⟧)))
    (hwt : ∀ μ, Module.finrank ℂ (LinearMap.range (ρ.P μ)) = Module.finrank ℂ (LinearMap.range (mapEnd (constantCoeff (R := ℂ)) (σ'.P μ))))
    {N : ℕ} (hN : ∀ j, σ'.E j ^ N = 0) :
    ∃ T : Module.End ℂ⟦X⟧ (ι → ℂ⟦X⟧), LinearMap.det T ≠ 0 ∧ (∀ μ, T * mapEnd (C (R := ℂ)) (ρ.P μ) = σ'.P μ * T) ∧
      ∀ j, T * expand (casimirCoeff hx j) = σ'.lusztigT N j * T := by
  let φ := algebraMap ℂ⟦X⟧ KS
  have hφ : Function.Injective φ := IsFractionRing.injective ℂ⟦X⟧ KS
  haveI : Module.Finite KS (ι → KS) := Module.Finite.of_basis (Pi.basisFun KS ι)
  obtain ⟨U, hUP, hU⟩ := formal_weyl_field hx ρ hE hF σ' hwt hN
  haveI : Infinite ℂ⟦X⟧ := Infinite.of_injective _ (algebraMap ℂ ℂ⟦X⟧).injective
  obtain ⟨T, h0, hT⟩ := exists_intertwiner (Z := Unit) (fun _ => φ) (fun f hf => ⟨(), fun h => hf (hφ (h.trans (map_zero φ).symm))⟩)
    (Sum.elim (fun j => expand (casimirCoeff hx j)) fun μ : {μ // μ ∈ ρ.S ∪ σ'.S} => mapEnd (C (R := ℂ)) (ρ.P μ))
    (Sum.elim (fun j => σ'.lusztigT N j) fun μ : {μ // μ ∈ ρ.S ∪ σ'.S} => σ'.P μ)
    fun _ => ⟨U.toLinearMap, U.isUnit_det'.ne_zero, Sum.rec (fun j => LinearMap.ext (hU j)) fun μ => LinearMap.ext (hUP μ)⟩
  refine ⟨T, h0, fun μ => ?_, fun j => hT (Sum.inl j)⟩
  by_cases hμ : μ ∈ ρ.S ∪ σ'.S
  · exact hT (Sum.inr ⟨μ, hμ⟩)
  · rw [Finset.mem_union, not_or] at hμ
    rw [ρ.P_eq_zero hμ.1, σ'.P_eq_zero hμ.2, map_zero, mul_zero, zero_mul]

end KZHolonomy
