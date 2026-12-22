import QOU.Transcendental.Realisation.ModularSlotRealisation.QOscTermFibreN
import Mathlib.LinearAlgebra.Prod
import QOU.Core.ModularSlotWeight
import QOU.Transcendental.MassTheory.FormCMasslessBoseLine.DeltaEqDeltaB3

/-!
# `ModularSlotRealisation`, step 4 of 6: `qOscillator_logTrace`

Split from `QOU.Transcendental.Realisation.ModularSlotRealisation` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 qOscillator_logTrace
-/

set_option autoImplicit false


namespace QOU.Transcendental.Realisation.ModularSlotRealisation

open Real MeasureTheory
open QOU.Archimedean.FormCMasslessBoseLine
open QOU.Archimedean.AlphaEmFormCConditionalContent (deltaB3)
open QOU.Core.ModularSlotWeight


/-- **The q-oscillator Fock trace is the q-dilogarithm.** For `0 ≤ x < 1` and `0 ≤ p < 1`,
`Σₙ xⁿ / (n (1 - pⁿ)) = Σₖ −log(1 − x pᵏ) = log (1/(x; p)_∞)`. With `p = λ = q⁻²` the modular
eigenvalue, the coefficients are the corpus Li₂^q coefficients (`modular_pow_eq_qInt`). -/
theorem qOscillator_logTrace {x p : ℝ} (hx0 : 0 ≤ x) (hx1 : x < 1) (hp0 : 0 ≤ p) (hp1 : p < 1) :
    HasSum (fun n : ℕ => x ^ (n + 1) / (((n + 1 : ℕ) : ℝ) * (1 - p ^ (n + 1))))
      (∑' k : ℕ, -Real.log (1 - x * p ^ k)) := by
  have hfs := qOscTerm_summable hx0 hx1 hp0 hp1
  have hsum_k := hfs.hasSum.prod_fiberwise (qOscTerm_fibre_k hx0 hx1 hp0 hp1)
  have hfs' : Summable (qOscTerm x p ∘ Prod.swap) := hfs.comp_injective Prod.swap_injective
  have hsum_n := hfs'.hasSum.prod_fiberwise (fun n => qOscTerm_fibre_n (x := x) hp0 hp1 n)
  have heq : ∑' kn : ℕ × ℕ, (qOscTerm x p ∘ Prod.swap) kn = ∑' kn, qOscTerm x p kn :=
    (Equiv.prodComm ℕ ℕ).tsum_eq (qOscTerm x p)
  rw [heq] at hsum_n
  rw [hsum_k.tsum_eq]
  exact hsum_n

/-- The `n`-th term of the q-trilogarithm of the q-oscillator line,
`Λ_λ(t) = Σₙ tⁿ / (n³ (1 − λⁿ))` (the sum is taken in the statements, as a convergent series). With `λ = q⁻²`
its coefficients are `qⁿ / ((q − q⁻¹) n² [n]_q)`, the Li₂^q coefficients divided by `n²`
(`modular_pow_eq_qInt`); the `1/n²` is the plane integral `∫ e^{−n w|p|} w² d²p/(2π)`. -/
noncomputable def qTrilogTerm (l t : ℝ) (n : ℕ) : ℝ :=
  t ^ (n + 1) / (((n + 1 : ℕ) : ℝ) ^ 3 * (1 - l ^ (n + 1)))


end QOU.Transcendental.Realisation.ModularSlotRealisation
