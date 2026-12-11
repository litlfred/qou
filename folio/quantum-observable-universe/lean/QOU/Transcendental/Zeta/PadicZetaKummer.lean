import QOU.Core.PadicNatDensity
import MathlibExt.PadicZetaKummer
import Mathlib.NumberTheory.Padics.RingHoms
import Mathlib.NumberTheory.LSeries.HurwitzZetaValues
import QOU.Transcendental.Zeta.PadicZetaKummer.OnNatEq
import QOU.Transcendental.Zeta.PadicZetaKummer.UniformContinuousOnNat
import QOU.Transcendental.Zeta.PadicZetaKummer.UniformContinuousPadicZeta
import QOU.Transcendental.Zeta.PadicZetaKummer.ContinuousPadicZeta
import QOU.Transcendental.Zeta.PadicZetaKummer.PadicZetaNatCast
import QOU.Transcendental.Zeta.PadicZetaKummer.PadicZetaUnique

/-!
# The `p`-adic zeta function from Kummer's congruences alone: the completion step

Fix a prime `p` and an even residue class `i` with `(p − 1) ∤ i`. Along the class
`k = i + (p − 1) n` the Euler-regularised values

`ζ*(1 − k) = −(1 − p^{k−1}) B_k / k = (1 − p^{k−1}) ζ(1 − k)`

satisfy Kummer's congruences (`KummerAdams.kummerCongruence`, proved for every prime
and every level): if `n ≡ n'` mod `p^{e−1}` then the values agree mod `p^e`. That is exactly
uniform continuity of `n ↦ ζ*(1 − k)` for the `p`-adic metric on `n`. The natural numbers are
dense in `ℤ_p` and `ℚ_p` is complete, so the map extends uniquely to a uniformly continuous
function on `ℤ_p`: the Kubota–Leopoldt branch `ζ_{p,i}`.

No complex analysis, no integral, no measure: the `p`-adic continuation of `ζ` is built from
congruences between Bernoulli numbers alone.

The congruence half (`Admissible`, `weight`, `padicNorm_zetaReg_weight_sub_le`) is algebraic and
lives in `MathlibExt.PadicZetaKummer`. This file holds only the non-archimedean completion
(density of `ℕ` in `ℤ_p`, completeness of `ℚ_p`) and the bridge to Mathlib's `riemannZeta`.

Archimedean step: none (p-adic completion only)

* `padicZeta p i : ℤ_[p] → ℚ_[p]`, the extension by density.
* `uniformContinuous_padicZeta`: it is uniformly continuous.
* `padicZeta_natCast`: at `s = n ∈ ℕ` it is `ζ*(1 − k)`, `k = i + (p − 1) n`.
* `padicZeta_unique`: it is the only continuous function with these values.
* `zetaReg_eq_riemannZeta`: `ζ*(1 − k) = (1 − p^{k−1}) · riemannZeta (1 − k)` in `ℂ`, so the
  interpolated values are Mathlib's `ζ` with the Euler factor at `p` removed.

The parameter is `s = n`, the position along the class; Washington's `L_p(1 − k, ω^i)` is the same
function read through `k = i + (p − 1) s`.

Reference: L. C. Washington, *Introduction to Cyclotomic Fields*, 2nd ed., GTM 83, §5.2 and
Cor. 5.14; T. Kubota, H.-W. Leopoldt, *Eine p-adische Theorie der Zetawerte I*, J. reine angew.
Math. 214/215 (1964).

Sorry-free, axiom-free.

The other archimedean statements of this file are a chain of modules under
`PadicZetaKummer/`, one each (`qou-lean-rules` §7e).
-/

open Kummer PadicZetaKummer QOU.Core.PadicNatDensity

namespace QOU.Transcendental.Zeta.PadicZetaKummer

variable {p : ℕ} [hp : Fact p.Prime] {i : ℕ}

variable (p i)

variable {p i}

variable (p i)

variable {p i}

/-- The regularised values are Mathlib's `ζ` at negative odd integers with the Euler factor at `p`
removed: for even `k ≥ 2`, `ζ*(1 − k) = (1 − p^{k−1}) · ζ(1 − k)`. -/
theorem zetaReg_eq_riemannZeta (p : ℕ) {k : ℕ} (hk : 2 ≤ k) (he : Even k) :
    (zetaReg p k : ℂ) = (1 - (p : ℂ) ^ (k - 1)) * riemannZeta (1 - k) := by
  obtain ⟨j, rfl⟩ : ∃ j, k = j + 1 := ⟨k - 1, by omega⟩
  have hz := riemannZeta_neg_nat_eq_bernoulli j
  have hj : Odd j := by
    rcases he with ⟨r, hr⟩; exact ⟨r - 1, by omega⟩
  have h1 : (1 : ℂ) - ((j + 1 : ℕ) : ℂ) = -(j : ℂ) := by push_cast; ring
  rw [h1, hz, hj.neg_one_pow]
  simp only [zetaReg, Nat.add_sub_cancel]
  push_cast
  ring

end QOU.Transcendental.Zeta.PadicZetaKummer
