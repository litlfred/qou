import QOU.MassTheory.Backing.EigenvalueProductExpansion
import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-!
# Backing for `prop:eigenvalue-product-expansion` (real place)

For real `q > 0` the crossing product of the symmetric channel,
`Λ_sym = q^{C(Z,2)} · (q − h)^{C(N,2)} · (q − h/2)^{ZN}` (`h = q − q⁻¹`), equals
`q^{T(A−1)} · ([2]_q/2)^{ZN}`, and with `ℓ = ln q`, `ℓ₂ = ln([2]_q/2)`, `T = (Z − N)/2`:

  `ln|Λ_sym| = ℓ₂·A²/4 + ℓ·T·A − ℓ·T − ℓ₂·T²`.

The algebra is the ring statement `QOU.MassTheory.Backing.EigenvalueProductExpansion`
(`crossingProductTwo_eq`, `log_lambdaSym_expansion_alg`) at the unit `q`; the one
archimedean input is `Real.log` turning the product into the sum of the symbols `ℓ`, `ℓ₂`.

Archimedean step: T2 `eigenvalue_product_expansion` (`Real.log` of the positive crossing
product, the logarithm tower summed at a point).

-- Ref: [leitner2026] quantum-observable-universe/mass-habiro-plancherel/eigenvalue-product-expansion.md
-/

namespace QOU.Transcendental.MassTheory.Backing.EigenvalueProductExpansion

open QOU.MassTheory.Backing.EigenvalueProductExpansion

/-- The symmetric-channel crossing product over `ℝ`: `C(Z,2)` pp crossings (eigenvalue
`q`), `C(N,2)` nn crossings (`q − h`), `Z·N` pn crossings (`q − h/2`), `h = q − q⁻¹`. -/
noncomputable def crossingProduct (q : ℝ) (Z N : ℕ) : ℝ :=
  q ^ Z.choose 2 * (q - (q - q⁻¹)) ^ N.choose 2 * (q - (q - q⁻¹) / 2) ^ (Z * N)

/-- **`prop:eigenvalue-product-expansion`.** For real `q > 0` the crossing product
equals `q^{T(A−1)}·([2]_q/2)^{ZN}` and its log has the four-term expansion. -/
theorem eigenvalue_product_expansion (q : ℝ) (hq : 0 < q) (Z N : ℕ) :
    crossingProduct q Z N = q ^ halfCrossingExp Z N * ((q + q⁻¹) / 2) ^ (Z * N) ∧
    (2 * (halfCrossingExp Z N : ℝ) = ((Z : ℝ) - N) * (((Z : ℝ) + N) - 1)) ∧
    Real.log |crossingProduct q Z N|
      = Real.log ((q + q⁻¹) / 2) * ((Z : ℝ) + N) ^ 2 / 4
        + Real.log q * (((Z : ℝ) - N) / 2) * ((Z : ℝ) + N)
        - Real.log q * (((Z : ℝ) - N) / 2)
        - Real.log ((q + q⁻¹) / 2) * (((Z : ℝ) - N) / 2) ^ 2 := by
  -- the ring identity at the unit `q`, divided by `2^{ZN}`
  have hc : crossingProduct q Z N = q ^ halfCrossingExp Z N * ((q + q⁻¹) / 2) ^ (Z * N) := by
    have key := crossingProductTwo_eq (Units.mk0 q hq.ne') Z N
    simp only [crossingProductTwo, lambdaSymTwo, symEig, qInt2, Units.val_zpow_eq_zpow_val,
      Units.val_mk0, Units.val_inv_eq_inv_val] at key
    unfold crossingProduct
    rw [show q - (q - q⁻¹) / 2 = (2 * q + -(q - q⁻¹)) / 2 by ring, div_pow, div_pow,
      ← mul_div_assoc, ← mul_div_assoc, show q - (q - q⁻¹) = 1 * q + -(q - q⁻¹) by ring,
      show q ^ Z.choose 2 = (1 * q + 0) ^ Z.choose 2 by ring, key]
  have h2 : 0 < (q + q⁻¹) / 2 := by positivity
  refine ⟨hc, ?_, ?_⟩
  · have := congrArg (Int.cast : ℤ → ℝ) (two_mul_halfCrossingExp Z N)
    push_cast at this; linarith
  rw [hc, abs_of_pos (mul_pos (zpow_pos hq _) (pow_pos h2 _)),
    Real.log_mul (zpow_pos hq _).ne' (pow_pos h2 _).ne', Real.log_zpow, Real.log_pow]
  have h := log_lambdaSym_expansion_alg (Real.log q) (Real.log ((q + q⁻¹) / 2)) Z N
  linear_combination h / 4

end QOU.Transcendental.MassTheory.Backing.EigenvalueProductExpansion
