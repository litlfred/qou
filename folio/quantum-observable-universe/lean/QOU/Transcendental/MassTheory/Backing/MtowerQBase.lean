import QOU.Transcendental.QCalculus.QDilogCoeffHasSumReal
import QOU.Transcendental.QCalculus.MTowerPrefactorReal

/-!
# The `q`-base of the mass tower (`prop:mtower-q-base`)

The three numbered items, for real `q > 1`, `h = q − q⁻¹`, `[n]_q = (qⁿ − q⁻ⁿ)/(q − q⁻¹)`:
(1) `Σ_{m≥0} (h/n) q^{−(2m+1)n} = 1/(n [n]_q)` for `n ≥ 1`;
(2) `Σ_{m≥0} q^{−(2m+1)} = 1/h`;
(3) `q − 1/[2]_q = q³/(q² + 1)`.
These are genuinely archimedean (`HasSum` over `ℝ`); the cleared ring identities behind them
are `QCalculus.BraidKnot.QDilogCoeffHasSum` and `QCalculus.BraidKnot.MTowerPrefactor`.

Archimedean step: T2 mtower_q_base (the geometric towers `Σ_m q^{-(2m+1)n}` summed at a real
`q > 1`; item (3) is the cleared ring identity read over `ℝ`).

-- Ref: [leitner2026] quantum-observable-universe/mass-archimedean-realisation/mtower-q-base.md
-/

set_option autoImplicit false

namespace QOU.Transcendental.MassTheory.Backing.MtowerQBase

open QOU.BraidKnot

/-- **`prop:mtower-q-base`**, items (1)–(3). -/
theorem mtower_q_base (q : ℝ) (hq : 1 < q) :
    (∀ n : ℕ, 1 ≤ n →
      HasSum (fun m : ℕ => ((q - q⁻¹) / n) * q⁻¹ ^ ((1 + 2 * m) * n))
        (1 / (n * QDilogCoeffHasSum.qIntBal q n))) ∧
    HasSum (fun m : ℕ => q⁻¹ ^ (2 * m + 1)) (1 / (q - q⁻¹)) ∧
    q - 1 / (q + q⁻¹) = q ^ 3 / (q ^ 2 + 1) :=
  ⟨fun _ hn => QDilogCoeffHasSum.hasSum_coeff hq hn,
    MTowerPrefactor.radial_weights_hasSum q hq,
    MTowerPrefactor.markov_param_convD q (by linarith)⟩

end QOU.Transcendental.MassTheory.Backing.MtowerQBase
