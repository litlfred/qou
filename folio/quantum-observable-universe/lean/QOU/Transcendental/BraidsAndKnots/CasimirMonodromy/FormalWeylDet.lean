import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.ModuleFormal
import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.ParameterSeries
import BraidKnotOctonion.LusztigPowerSeries
import MathlibExt.PowerSeriesOperators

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
    ∃ T : Module.End ℂ⟦X⟧ (ι → ℂ⟦X⟧), LinearMap.det T ≠ 0 ∧ ∀ j, T * expand (casimirCoeff hx j) = σ'.lusztigT N j * T := by
  let φ := algebraMap ℂ⟦X⟧ KS
  have hφ : Function.Injective φ := IsFractionRing.injective ℂ⟦X⟧ KS
  let σK := σ'.map φ (mapEnd φ) (mapEnd_smul φ)
  have qO_map : Units.map φ.toMonoidHom qO = qK := Units.ext (map_pow φ (sS 1 zero_le_one).1 2)
  obtain ⟨e1, e2, e3⟩ := cast_fields qO_map σK
  haveI : Module.Finite KS (ι → KS) := Module.Finite.of_basis (Pi.basisFun KS ι)
  obtain ⟨U, hU⟩ := module_formal hx ρ hE hF (W := ι → KS) (qO_map ▸ σK) (fun μ => by
    rw [hwt, e3]
    exact (finrank_range_eq hφ (constantCoeff (R := ℂ)) (by rw [σ'.P_mul, if_pos rfl])).symm) (N := N) fun j => by
      rw [e1]
      change mapEnd φ (σ'.E j) ^ N = 0
      rw [← map_pow, hN, map_zero]
  haveI : Infinite ℂ⟦X⟧ := Infinite.of_injective _ (algebraMap ℂ ℂ⟦X⟧).injective
  refine exists_intertwiner (Z := Unit) (fun _ => φ) (fun f hf => ⟨(), fun h => hf (hφ (h.trans (map_zero φ).symm))⟩) (fun j => expand (casimirCoeff hx j))
    (fun j => σ'.lusztigT N j) fun _ => ⟨U.toLinearMap, U.isUnit_det'.ne_zero, fun j => LinearMap.ext fun v => (hU j v).trans ?_⟩
  rw [cast_lusztigT, ← map_lusztigT φ (mapEnd φ) (mapEnd_smul φ) σ' N j (isUnit_qfactOf_series qO_const)]
  rfl

end KZHolonomy
