import QOU.Transcendental.QCalculus.FaddeevQuantumDilogarithm
import QOU.Core.DilogArgumentMaps
import Mathlib.Tactic

/-!
# `CyclicDilogPentagon`, step 1 of 4: `ratio_ib_periodic`

Split from `QOU.Transcendental.QCalculus.CyclicDilogPentagon` so that each module carries one archimedean step
(issue #12834). The file's overview is in `CyclicDilogPentagon.lean`.

Archimedean step: T1 ratio_ib_periodic
-/

namespace QOU.QBeta.CyclicDilogPentagon

open scoped BigOperators

/-! ## 1–2. Finite cyclic recursion rigidity and pentagon closure (in Core)

A solution of the finite cyclic quantum dilogarithm on the shift lattice is
`f : ℕ → R` with `f (k+1) = w k · f k`. The finite algebra — explicit product form
(`solution_eq_prod`), shifted form (`solution_shift`), seed uniqueness
(`solution_unique_of_seed`), the pentagon-closure datum (`PentagonClosure`) and
`N`-periodicity of every solution under it (`solution_periodic`) — is proved over any
commutative ring in `QOU.Core.DilogArgumentMaps` and re-exported here under the same
names. -/

export QOU.Core.DilogArgumentMaps (solution_eq_prod solution_shift solution_unique_of_seed
  PentagonClosure solution_periodic)

/-! ## 3. Analytic ambiguity is `ib`-periodic (fully proved)

The concrete analytic step underlying Faddeev–Volkov rigidity: two `FaddeevPhi`
solutions at the same modular parameter `b` solve the *same* first-order
quasi-period recursion `Ψ z = P z · Ψ (z + ib)` (`phi_b_quasiperiod`), so the
shared prefactor `P` cancels in the ratio and `Φ₁/Φ₂` is `ib`-periodic. The only
freedom is thus a doubly-periodic function; the pentagon's Liouville rigidity
(§4) is exactly what forces it constant. -/

open Complex
open QOU.MathlibExt.FaddeevQuantumDilogarithm

/-- **Ratio `ib`-periodicity.** For two `FaddeevPhi` solutions at the same `b`,
the ratio `Φ₁/Φ₂` is invariant under the full `ib`-shift wherever the shared
quasi-period prefactor is nonzero. -/
theorem ratio_ib_periodic {b : ℂ} {Φ₁ Φ₂ : ℂ → ℂ}
    [FaddeevPhi b Φ₁] [FaddeevPhi b Φ₂] (z : ℂ)
    (hP : (1 : ℂ) + Complex.exp (I * (Real.pi : ℂ) * (b : ℂ) ^ 2)
            * Complex.exp (2 * (Real.pi : ℂ) * b * z) ≠ 0) :
    Φ₁ z / Φ₂ z = Φ₁ (z + I * b) / Φ₂ (z + I * b) := by
  rw [phi_b_quasiperiod (b := b) (Φ := Φ₁) z, phi_b_quasiperiod (b := b) (Φ := Φ₂) z,
    mul_div_mul_left _ _ hP]

end QOU.QBeta.CyclicDilogPentagon
