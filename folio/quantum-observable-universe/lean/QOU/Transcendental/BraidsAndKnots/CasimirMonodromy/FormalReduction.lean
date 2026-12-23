import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.ParameterSeries
import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.FourthPower
import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.CommuteCoeff
import MathlibExt.LiftedIntertwiner
import BraidKnotOctonion.LusztigPowerSeries
import BraidKnotOctonion.GlBaseChange
import BraidKnotOctonion.LusztigBaseChange

/-!
# The reduction of an intertwiner modulo `h`

Let `Y` over `ℂ⟦h⟧` carry the formal monodromy of the Casimir connection to Lusztig's operators `T_j` for `q = e^{4πih}`.

* **`formal_reduction`**: the constant term `y` of `Y` satisfies `y S_j = b_j y` and `y Ω_j = b'_j y`, with the Tits lifts `S_j`, the residues `Ω_j = E_j F_j + F_j E_j`, and
  operators `b_j`, `b'_j` that do not depend on `Y`.

*Proof.* The constant term of the monodromy of `σ_j` is `S_j`, so `b_j` is the constant term of `T_j`. Moreover `S_j⁴ = 1`, `T_j(0)⁴ = 1`, and the coefficient of `h` in the
monodromy of `σ_j⁴` is `8πi Ω_j`. So `8πi b'_j` is the coefficient of `h` in `T_j⁴`. ∎

Archimedean step: T3 `formal_reduction`
-/

set_option autoImplicit false

namespace KZHolonomy

open QOU.MathlibExt.Braid QOU.SchurWeyl.MatrixFock QuantumWeight QuantumWeight.QWt QOU.BraidsAndKnots.CasimirFlatness
open ConvergentSeries GenericSolution PowerSeries QOU.Mass.QuantumSl2 SaturatedReduction
open QOU.KZ.AssociatorLaws

variable {m : ℕ} {ι : Type} [Fintype ι] [DecidableEq ι] {x : Fin (m + 1) → Fin (m + 1) → Module.End ℂ (ι → ℂ)}

theorem formal_reduction (hx : GLRelations x)
    (ρ : QWt (1 : ℂˣ) (cartanA m) (fun _ => 1) (Module.End ℂ (ι → ℂ))) (hE : ∀ j, ρ.E j = x j.castSucc j.succ) (hF : ∀ j, ρ.F j = x j.succ j.castSucc)
    (σ' : QWt qO (cartanA m) (fun _ => 1) (Module.End ℂ⟦X⟧ (ι → ℂ⟦X⟧))) {N : ℕ} (hN : ∀ j, σ'.E j ^ N = 0) :
    ∃ b : Fin m ⊕ Fin m → Module.End ℂ (ι → ℂ), ∀ Y : Module.End ℂ⟦X⟧ (ι → ℂ⟦X⟧), (∀ j, Y * expand (casimirCoeff hx j) = σ'.lusztigT N j * Y) →
      ∀ i, mapEnd (constantCoeff (R := ℂ)) Y * liftsAndResidues x i = b i * mapEnd (constantCoeff (R := ℂ)) Y := by
  let π := constantCoeff (R := ℂ)
  let B := fun j => σ'.lusztigT N j
  let σ0 := σ'.map π (mapEnd π) (mapEnd_smul π)
  obtain ⟨e1, -, -⟩ := cast_fields qO_const σ0
  have hB : ∀ j, cf 0 ((B j * B j) * (B j * B j)) = 1 := fun j => by
    have h1 : mapEnd π (B j) = (qO_const ▸ σ0 : QWt (1 : ℂˣ) (cartanA m) (fun _ => 1) (Module.End ℂ (ι → ℂ))).lusztigT N j := by
      rw [cast_lusztigT]; exact map_lusztigT π (mapEnd π) (mapEnd_smul π) σ' N j (isUnit_qfactOf_series qO_const)
    rw [cf_zero, map_mul, map_mul, h1]
    refine LinearMap.ext fun v => lusztigT_four _ (fun _ hx => exists_map _ hx) ?_ v
    rw [e1]
    change mapEnd π (σ'.E j) ^ N = 0
    rw [← map_pow, hN, map_zero]
  refine ⟨Sum.elim (fun j => mapEnd π (B j)) fun j => (8 * (Real.pi * Complex.I))⁻¹ • cf 1 ((B j * B j) * (B j * B j)), fun Y hY i => ?_⟩
  rcases i with j | j
  · have h1 := congrArg (mapEnd π) (hY j)
    rw [map_mul, map_mul, ← cf_zero (expand _), cf_expand, casimirCoeff_zero] at h1
    exact h1
  · obtain ⟨h1, h2⟩ := fourth_power hx ρ hE hF j
    have h3 : Y * ((expand (casimirCoeff hx j) * expand (casimirCoeff hx j)) * (expand (casimirCoeff hx j) * expand (casimirCoeff hx j))) =
        ((B j * B j) * (B j * B j)) * Y := by
      have h4 : SemiconjBy Y (expand (casimirCoeff hx j)) (B j) := hY j
      exact (h4.mul_right h4).mul_right (h4.mul_right h4)
    have h5 := cf_one_intertwine h3 h1 (hB j)
    have h6 : (8 * (Real.pi * Complex.I) : ℂ) ≠ 0 := by simp [Real.pi_ne_zero]
    change mapEnd π Y * casimirK x j.castSucc j.succ = ((8 * (Real.pi * Complex.I))⁻¹ • cf 1 ((B j * B j) * (B j * B j))) * mapEnd π Y
    rw [smul_mul_assoc, ← h5, h2, mul_smul_comm, smul_smul, inv_mul_cancel₀ h6, one_smul]

end KZHolonomy
