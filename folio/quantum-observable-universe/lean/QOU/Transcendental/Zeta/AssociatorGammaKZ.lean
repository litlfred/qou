import MathlibExt.AssociatorGammaRelations
import Mathlib.NumberTheory.LSeries.HurwitzZetaValues

/-!
# The KZ associator's depth-one data satisfy the hexagon condition

For the Knizhnik–Zamolodchikov associator, normalised so that its hexagon parameter is
`μ = 2πi`, the depth-one data are the zeta values: `z n = ζ(n)`. Euler's evaluation of the even
values (Mathlib's `riemannZeta_two_mul_nat`) is exactly Drinfeld's depth-one hexagon condition
`z (2k) = −B_{2k} (2πi)^{2k} / (2 (2k)!)` (in the multiplied form
`2 (2k)! z (2k) = −B_{2k} (2πi)^{2k}`), so the formal reflection identity of
`MathlibExt.AssociatorGammaRelations` holds for these data. Both facts are the one archimedean statement
`kz_isDepthOneHexagon` (its second component is `reflection_of_hexagon` applied to the first).

Not formalised here: the identification of the formal series
`Γ_KZ(u) = exp (Σ_{n ≥ 2} ζ(n) (u/2πi)ⁿ / n)` with `Γ(1 − u/2πi) · e^{−γ u/2πi}` as a function.

Archimedean step: T2 QOU.Transcendental.Zeta.AssociatorGammaKZ.kz_isDepthOneHexagon
(Euler's summation of `Σ n^{−2k}`, via Mathlib's `riemannZeta_two_mul_nat`).
-/

namespace QOU.Transcendental.Zeta.AssociatorGammaKZ

open AssociatorGamma Complex
open scoped Nat Real

/-- The KZ depth-one data: `z n = ζ(n)`. -/
noncomputable def kzDepthOne (n : ℕ) : ℂ := riemannZeta n

/-- **The KZ data satisfy the depth-one hexagon condition with `μ = 2πi`**, and hence the formal
reflection identity `Γ_KZ(u) Γ_KZ(−u) = (πi u)/sinh(πi u)` (logarithmic-derivative form). -/
theorem kz_isDepthOneHexagon :
    IsDepthOneHexagon (2 * π * I) kzDepthOne ∧ ReflectionIdentity (2 * π * I) kzDepthOne := by
  have hH : IsDepthOneHexagon (2 * π * I) kzDepthOne := by
    intro k hk
    have hk0 : k ≠ 0 := by omega
    simp only [kzDepthOne, eq_ratCast]
    rw [show ((2 * k : ℕ) : ℂ) = 2 * (k : ℂ) by push_cast; ring, riemannZeta_two_mul_nat hk0]
    have hf : ((2 * k)! : ℂ) ≠ 0 := by exact_mod_cast Nat.factorial_ne_zero _
    have h2 : (2 : ℂ) ^ (2 * k) = 2 * 2 ^ (2 * k - 1) := by
      rw [← pow_succ']; congr 1; omega
    rw [mul_pow, mul_pow, pow_mul I 2 k, I_sq, h2]
    rw [show (-1 : ℂ) ^ (k + 1) = -(-1) ^ k by ring]
    field_simp
  exact ⟨hH, reflection_of_hexagon hH⟩

end QOU.Transcendental.Zeta.AssociatorGammaKZ
