import QOU.Transcendental.QCalculus.GaroufalidisWheelerPochhammerModuleReal.MonodromyHolds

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

/-- `z` is off the pole lattice of `Ω_S(·, τ)`: `z ≠ −m − nτ` for all `m ≥ 0`, `n ≥ 1`. -/
def OffPoles (z τ : ℂ) : Prop := ∀ m n : ℕ, z ≠ -(m + (n + 1) * τ)

/-- **Modularity of `Ω_S`** (named hypothesis): `Ω_S`, given by (163) for `Im τ > 0`, extends to
`F(z, τ)` on `ℂ × (ℂ ∖ (−∞, 0])`, analytic in both variables away from the poles
`z = −m − nτ` (`m ≥ 0`, `n ≥ 1`) and meromorphic in `z` for each `τ`.

*Poles.* The source prints `z ∈ ℤ_{≥0} + ℤ_{≥0}τ` (§4.1, after (164)), which does not fit (163):
the denominator `(qe(z); q)_∞` vanishes at `z = m − nτ`, `m ∈ ℤ`, `n ≥ 1`, and the numerator
cancels exactly those with `m ≥ 1`. For example `z = −τ` is a simple pole.
*Agreement* with (163) is asked only where the denominator is non-zero, because at a cancelled
zero such as `z = 1 − τ` the quotient `0/0` is `0` in Lean and not the value of the extension.
Cited result: modularqholonomicmodules#theorem:1.5 (cocycle part) -/
def OmegaSModular : Prop :=
  ∃ F : ℂ → ℂ → ℂ,
    (∀ z τ, 0 < τ.im → qPochInf (e τ * e z) (e τ) ≠ 0 → F z τ = omegaS z τ) ∧
    (∀ z, ∀ τ ∈ Complex.slitPlane, OffPoles z τ →
      AnalyticAt ℂ (fun p : ℂ × ℂ => F p.1 p.2) (z, τ)) ∧
    ∀ τ ∈ Complex.slitPlane, MeromorphicOn (fun z => F z τ) Set.univ

/-- **Theorem 1.5** of Garoufalidis–Wheeler, as the monodromy clause and the cocycle clause.
Cited result: modularqholonomicmodules#theorem:1.5 -/
def GWTheorem15 : Prop := GWTheorem15Monodromy ∧ OmegaSModular

/-- The monodromy clause holds, by the Jacobi triple product; the cocycle clause `OmegaSModular`
is the one input left. -/
theorem GWTheorem15_of (hΩ : OmegaSModular) : GWTheorem15 :=
  ⟨gwTheorem15Monodromy, hΩ⟩

end QOU.QCalculus.GaroufalidisWheelerPochhammerModule
