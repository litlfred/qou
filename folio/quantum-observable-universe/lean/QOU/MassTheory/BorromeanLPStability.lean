/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.MassTheory.BorromeanNormalForm
import HeckeTemperleyLieb.HeckeH3GramNondegeneracy

/-!
# LP stability of the Borromean element of `H₃(q)` at `z_D`

The proton `𝓑₃(𝔲,𝔲,𝔡)` and the neutron `𝓑₃(𝔲,𝔡,𝔡)` are both the Borromean word
`(σ₁σ₂⁻¹)³` in `H₃(q)` (`QOU.BorromeanNF.borromean_word_well_defined`). An element `x` is
**LP-stable** (`def:lp-stable`) when every channel of `G x` is nonnegative, where
`G = QOU.Machinery.H3.gramMatrix z h` is the Gram matrix of the Markov trace.

This file settles the question at the Markov parameter `z_D = q³/(q² + 1)`, `h = q − q⁻¹`
(owner card 2026-12-15 13:01Z, option A, "Settle it at z_D in Lean"):

* **refuted for all `q > 1`**: at `q = 2` (`z = 8/5`, `h = 3/2`) two channels are negative
  (`borromean_not_lpStable_at_two`);
* **holds near `q = 1`**: at `q = 11/10` every channel is positive
  (`borromean_lpStable_at_eleven_tenths`).

Exact computation (`computations/` not needed: the six channels are explicit rational
functions of `q`) puts the change of sign at the largest real root `q* ≈ 1.55475` of
`q¹⁴ − 3q¹² + 3q¹⁰ − 5q⁸ + 4q⁶ − 4q⁴ + 3q² − 1` (channel `σ₁`), with the identity channel
following at `q ≈ 1.65875`. That the element is LP-stable on all of `1 < q ≤ q*` is not
proved here.

Basis. `BorromeanNF.Coord` uses `{1, σ₁, σ₂, σ₁σ₂, σ₂σ₁, σ₁σ₂σ₁}` and `gramMatrix` uses
`[γ, σ₀, σ₁, L₊, L₋, e⁻]`, the same basis up to renaming the generators and, depending on the
product convention, swapping the two length-2 words. `gramMatrix` is unchanged by that swap
(rows and columns 3 and 4 agree under it), so LP stability does not depend on it.
-/

namespace QOU.BorromeanNF

open QOU.Machinery.H3

variable {R : Type*} [CommRing R]

/-- The coordinate vector of `v` on the six-element normal-form basis. -/
def Coord.toVec (v : Coord R) : Fin 6 → R := ![v.e, v.a, v.b, v.ab, v.ba, v.aba]

/-- **LP stability of the Borromean element** `(σ₁σ₂⁻¹)³` for Markov parameter `z` and
    Hecke parameter `h`: every channel `(G x)ᵢ` is nonnegative. -/
def BorromeanLPStableAt [LinearOrder R] (z h : R) : Prop :=
  ∀ i : Fin 6, 0 ≤ ∑ j, gramMatrix z h i j * (borromeanPow h 3).toVec j

/-- **Refuted at `q = 2`.** With `z_D = 8/5` and `h = 3/2`, the identity and `σ₁` channels of
    `G x` are negative (`−1301/400` and `−6091/800`). -/
theorem borromean_not_lpStable_at_two : ¬ BorromeanLPStableAt (8 / 5 : ℚ) (3 / 2) := by
  intro h
  have h1 := h 1
  simp [gramMatrix, Coord.toVec, borromeanPow, rs1, rs2, rs2inv, one,
    Fin.sum_univ_six] at h1
  norm_num at h1

/-- So LP stability at `z_D` fails for some `q > 1`: the statement "for every `q > 1`" is
    false. -/
theorem borromean_not_lpStable_at_zD_forall :
    ¬ ∀ q : ℚ, 1 < q → BorromeanLPStableAt (q ^ 3 / (q ^ 2 + 1)) (q - q⁻¹) := by
  intro h
  have := h 2 (by norm_num)
  norm_num at this
  exact borromean_not_lpStable_at_two this

/-- **Holds at `q = 11/10`.** With `z_D = 1331/2210` and `h = 21/110`, every channel of
    `G x` is positive. -/
theorem borromean_lpStable_at_eleven_tenths :
    BorromeanLPStableAt (1331 / 2210 : ℚ) (21 / 110) := by
  intro i
  fin_cases i <;>
    simp [gramMatrix, Coord.toVec, borromeanPow, rs1, rs2, rs2inv, one,
      Fin.sum_univ_six] <;> norm_num

end QOU.BorromeanNF
