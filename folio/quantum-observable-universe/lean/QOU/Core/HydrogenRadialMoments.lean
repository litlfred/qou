/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Hydrogen radial moments and the relativistic bracket, from Kramers and Hellmann–Feynman (`qou-zf1b`)

Atomic units (`a₀ = 1`, `E` in Hartree). For a bound Coulomb state with principal number `n` and orbital number `l`
write `r₁ = ⟨r⁻¹⟩`, `r₂ = ⟨r⁻²⟩`, `r₃ = ⟨r⁻³⟩` and `h = 2l + 1`. Two analytic facts are the inputs, stated cleared of
denominators as hypotheses:

* **Kramers' relation** `(s+1)/n² ⟨rˢ⟩ - (2s+1) ⟨rˢ⁻¹⟩ + (s/4)(h² - s²) ⟨rˢ⁻²⟩ = 0` (from the radial equation by
  integration by parts), used at `s = 0` (`n² r₁ = 1`) and `s = -1` (`4 r₂ = (h² - 1) r₃`);
* **Hellmann–Feynman in `l`**: `⟨∂H/∂l⟩ = ∂E/∂l` with `∂H/∂l = h/(2r²)`, used as `h n³ r₂ = 2`.
  `hf_from_energy` checks the right side: the formal `l`-derivative of `2 n² E = -1` with `∂n/∂l = 1`.

Derived, over any commutative ring:

1. `r3_eq`: `4 (h n³ l (l+1) r₃) = 8`, i.e. `⟨r⁻³⟩ = 1/(n³ l (l+1/2)(l+1))` where `4` cancels;
2. `rel_bracket`: with `X = E² + 2E r₁ + r₂ = ⟨(E - V)²⟩` and `V = -1/r`, `4 n⁴ h X = 8n - 3h`. The relativistic
   kinetic shift is `-(α²/2) X` and `Eₙ²/(2mc²) = α²/(8n⁴)`, so in those units the shift is `3 - 8n/h = 3 - 4n/(l+1/2)`:
   the bracket that `QOU.Core.HydrogenFineStructureJOnly` takes as an input is derived here.

3. `so_plus`, `so_minus`: the spin–orbit brackets `±` from `r₃`.

4. `darwin_bracket`: the Darwin bracket `4n` from the s-wave identity `2π|ψ(0)|² = ⟨r⁻²⟩` (an input).

So all three Pauli brackets follow from Kramers, Hellmann–Feynman and the s-wave identity. No measured value enters.
-/

namespace QOU.Core.HydrogenRadialMoments

variable {R : Type*} [CommRing R]

/-- Hellmann–Feynman's right side: differentiating `2 n² E = -1` with `∂n/∂l = 1` (`hD`) gives `2 n³ E' = 2`. -/
theorem hf_from_energy {n E E' : R} (hE : 2 * n ^ 2 * E = -1)
    (hD : 2 * n ^ 2 * E' + 4 * n * E = 0) : 2 * (n ^ 3 * E') = 2 := by
  linear_combination n * hD - 2 * hE

/-- Kramers at `s = -1` with Hellmann–Feynman: `⟨r⁻³⟩ = 1/(n³ l (l+1/2)(l+1))`, cleared. -/
theorem r3_eq {n l h r₂ r₃ : R} (hh : h = 2 * l + 1)
    (hKm1 : 4 * r₂ = (h ^ 2 - 1) * r₃) (hHF : h * n ^ 3 * r₂ = 2) :
    4 * (h * n ^ 3 * l * (l + 1) * r₃) = 8 := by
  subst hh
  linear_combination 4 * hHF - (2 * l + 1) * n ^ 3 * hKm1

/-- The relativistic kinetic bracket: `4 n⁴ h ⟨(E - V)²⟩ = 8n - 3h`, i.e. `3 - 4n/(l + 1/2)` in units `Eₙ²/(2mc²)`. -/
theorem rel_bracket {n h E r₁ r₂ : R} (hE : 2 * n ^ 2 * E = -1) (hK0 : n ^ 2 * r₁ = 1)
    (hHF : h * n ^ 3 * r₂ = 2) :
    4 * n ^ 4 * h * (E ^ 2 + 2 * E * r₁ + r₂) = 8 * n - 3 * h := by
  linear_combination h * (2 * n ^ 2 * E - 1) * hE + 8 * n ^ 2 * h * E * hK0 + 4 * h * hE + 4 * n * hHF

/-- Spin–orbit, `j = l + 1/2`: the shift `(α²/4) l r₃` in units `α²/(8n⁴)` is `B = 2 n⁴ l r₃`, and
`h (l+1) B = 4n`, i.e. `B = 2n/((l+1/2)(l+1))`, the input of `HydrogenFineStructureJOnly.fs_j_plus`. -/
theorem so_plus {n l h r₃ : R} (hr3 : h * n ^ 3 * l * (l + 1) * r₃ = 2) :
    h * (l + 1) * (2 * n ^ 4 * l * r₃) = 4 * n := by
  linear_combination 2 * n * hr3

/-- Spin–orbit, `j = l - 1/2`: `B = 2 n⁴ (-(l+1)) r₃` and `h l B = -4n`, i.e. `B = -2n/(l (l+1/2))`. -/
theorem so_minus {n l h r₃ : R} (hr3 : h * n ^ 3 * l * (l + 1) * r₃ = 2) :
    h * l * (2 * n ^ 4 * (-(l + 1)) * r₃) = -(4 * n) := by
  linear_combination -(2 * n) * hr3

/-- Darwin, `l = 0` (`h = 1`): the shift `(π α²/2) |ψ(0)|²` in units `α²/(8n⁴)` is `B = 2 n⁴ (2π |ψ(0)|²)`. With the
s-wave identity `2π |ψ(0)|² = ⟨r⁻²⟩` (`hS`, `p` standing for `π`; an input, from the radial equation) and Hellmann–Feynman
at `l = 0`, `B = 4n`, the Darwin input of `HydrogenFineStructureJOnly.fs_s_wave`. -/
theorem darwin_bracket {n p ψ₀ r₂ : R} (hS : 2 * p * ψ₀ = r₂) (hHF : 1 * n ^ 3 * r₂ = 2) :
    2 * n ^ 4 * (2 * p * ψ₀) = 4 * n := by
  rw [hS]; linear_combination 2 * n * hHF

end QOU.Core.HydrogenRadialMoments
