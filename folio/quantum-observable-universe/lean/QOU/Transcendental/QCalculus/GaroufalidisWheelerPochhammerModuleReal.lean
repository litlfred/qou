import QOU.Transcendental.MathlibExt.JacobiTripleProductAnalytic
import QOU.Transcendental.QCalculus.GaroufalidisWheelerPochhammerModuleReal.F0EqG1OfJTP

/-!
# Complex-Analytic Evaluation Layer of `GaroufalidisWheelerPochhammerModule` (§7c / `qou-dk7p`)

-- Source: Garoufalidis–Wheeler, *Modular q-holonomic modules*, Theorem 1.5 (§1.5, p. 8); proof §4.1,
-- eqs. (153)–(164), pp. 31–32.

Specialises the `[Field K]` Pochhammer–Jacobi monodromy algebra of
`QCalculus.GaroufalidisWheelerPochhammerModule` to `qPochInf` and `jacobiTheta` on `ℂ` (`|q| < 1`),
and states `OmegaSModular` and `GWTheorem15`. No `sorry`, no axiom.

The earlier steps of this file are a chain of modules under `GaroufalidisWheelerPochhammerModuleReal/`, one
archimedean step each (issue #12834).

Archimedean step: T1 GWTheorem15_of
-/
set_option autoImplicit false

namespace QOU.QCalculus.GaroufalidisWheelerPochhammerModule

open MathlibExt.QPochhammerTheta Complex

/-- `e(x) = exp(2πix)`. -/
noncomputable def e (x : ℂ) : ℂ := Complex.exp (2 * Real.pi * Complex.I * x)

/-- The explicit cocycle value at `S` (eq. (163)). -/
noncomputable def omegaS (z τ : ℂ) : ℂ :=
  qPochInf (e (-1 / τ) * e (z / τ)) (e (-1 / τ)) / qPochInf (e τ * e z) (e τ)

/-- **Modularity of `Ω_S`** (named hypothesis).
Cited result: modularqholonomicmodules#theorem:1.5 (cocycle part) -/
def OmegaSModular : Prop :=
  ∃ F : ℂ → ℂ → ℂ,
    (∀ z τ, 0 < τ.im → F z τ = omegaS z τ) ∧
    ∀ τ ∈ Complex.slitPlane,
      MeromorphicOn (fun z => F z τ) Set.univ ∧
      ∀ z, (∀ m n : ℕ, z ≠ m + n * τ) → AnalyticAt ℂ (fun w => F w τ) z

/-- **Theorem 1.5** of Garoufalidis–Wheeler, as the monodromy clause and the cocycle clause.
Cited result: modularqholonomicmodules#theorem:1.5 -/
def GWTheorem15 : Prop := GWTheorem15Monodromy ∧ OmegaSModular

/-- The monodromy clause holds, by the Jacobi triple product; the cocycle clause `OmegaSModular`
is the one input left. -/
theorem GWTheorem15_of (hΩ : OmegaSModular) : GWTheorem15 :=
  ⟨monodromy_of_JTP MathlibExt.JacobiTripleProductAnalytic.jacobiTripleProduct, hΩ⟩

end QOU.QCalculus.GaroufalidisWheelerPochhammerModule
