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
(owner card 2026-12-15, "Settle it at z_D in Lean", then "Publish result, Lean and prose"),
for every `q > 1`, ring-first:

* `borromean_lpStable_zD_iff`: over any ordered commutative ring, with `q > 1`, `q · qi = 1`
  and `z (q² + 1) = q³`, the element is LP-stable **exactly when**
  `sigmaPoly q = q¹⁴ − 3q¹² + 3q¹⁰ − 5q⁸ + 4q⁶ − 4q⁴ + 3q² − 1 ≤ 0`;
* `sigmaPoly_nonpos_of_le`: those `q > 1` form an initial segment;
* `borromean_lpStable_zD_range`: over `ℚ`, stable for `1 < q ≤ 31/20`, unstable for
  `q ≥ 311/200`.

So the stable `q > 1` are `(1, q*]`, where `q* ≈ 1.5548` is the root of `sigmaPoly` in
`(31/20, 311/200)`, and stability fails for every `q > q*`. The point checks at `q = 2`
(fails) and `q = 11/10` (holds) are kept.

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

/-- **Refuted at `q = 2`.** With `z_D = 8/5` and `h = 3/2`, channel 1 of `G x` (the `σ₁`
    coordinate here, `σ₀` in the paper) is `−6091/800 < 0`. -/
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

/-! ## The full answer for every `q > 1`

Over any ordered commutative ring, with `q > 1`, `q · qi = 1` and `z (q² + 1) = q³` (so
`qi = q⁻¹` and `z = z_D`, stated ring-first), each channel of `G x` times a positive
denominator is an explicit polynomial in `q`. Four of them are positive for every `q > 1`; the
identity channel is non-negative whenever the `σ₀` channel is. So LP stability at `z_D` is
exactly `sigmaPoly q ≤ 0` (`borromean_lpStable_zD_iff`). That set of `q > 1` is an initial
segment (`sigmaPoly_nonpos_of_le`), and its end lies in `[31/20, 311/200)`
(`borromean_lpStable_zD_range`). -/

section ZD

variable {R : Type*} [CommRing R]

/-- Channel `i` of `G x`: `(G x)ᵢ = ∑ⱼ Gᵢⱼ xⱼ`. -/
def channel (z h : R) (i : Fin 6) : R :=
  ∑ j, gramMatrix z h i j * (borromeanPow h 3).toVec j

theorem lpStableAt_iff_channel [LinearOrder R] (z h : R) :
    BorromeanLPStableAt z h ↔ ∀ i, 0 ≤ channel z h i := Iff.rfl

/-- The numerator of the `σ₀` channel, up to sign:
    `q¹⁴ − 3q¹² + 3q¹⁰ − 5q⁸ + 4q⁶ − 4q⁴ + 3q² − 1`. -/
def sigmaPoly (q : R) : R :=
  q ^ 14 - 3 * q ^ 12 + 3 * q ^ 10 - 5 * q ^ 8 + 4 * q ^ 6 - 4 * q ^ 4 + 3 * q ^ 2 - 1

theorem borromeanPow_one (h : R) : borromeanPow h 1 = ⟨0, -h, 0, 1, 0, 0⟩ := by
  simp only [borromeanPow, rs1, rs2inv, rs2, one, Coord.mk.injEq]
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> ring

theorem borromeanPow_two (h : R) : borromeanPow h 2 = ⟨h ^ 2, h ^ 3, -h, -h ^ 2, 1, 0⟩ := by
  rw [borromeanPow, borromeanPow_one]
  simp only [rs1, rs2inv, rs2, Coord.mk.injEq]
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> ring

/-- The coordinates of `(σ₁σ₂⁻¹)³`: `(1 − h⁴, −h⁵ − h³, h³, h⁴ + h², −h², 0)`. -/
theorem borromeanPow_three (h : R) :
    borromeanPow h 3 = ⟨1 - h ^ 4, -h ^ 5 - h ^ 3, h ^ 3, h ^ 4 + h ^ 2, -h ^ 2, 0⟩ := by
  rw [borromeanPow, borromeanPow_two]
  simp only [rs1, rs2inv, rs2, Coord.mk.injEq]
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> ring

theorem borromeanPow_three_toVec (h : R) :
    (borromeanPow h 3).toVec = ![1 - h ^ 4, -h ^ 5 - h ^ 3, h ^ 3, h ^ 4 + h ^ 2, -h ^ 2, 0] := by
  rw [borromeanPow_three]; rfl

/-! The six channels of `G x` as polynomials in `z` and `h`. -/

theorem channel_eq_0 (z h : R) : channel z h 0 = -h^5*z + h^4*z^2 - h^4 + 1 := by
  unfold channel
  rw [Fin.sum_univ_six, borromeanPow_three_toVec]
  show (1) * (1 - h ^ 4) + (z) * (-h ^ 5 - h ^ 3) + (z) * h ^ 3 + (z ^ 2) * (h ^ 4 + h ^ 2) + (z ^ 2) * (-h ^ 2) + (h * z ^ 2 + z) * 0 = _
  ring

theorem channel_eq_1 (z h : R) : channel z h 1 = -h^6*z + h^5*z^2 - h^5 - h^4*z + h^3*z^2 - h^3 + z := by
  unfold channel
  rw [Fin.sum_univ_six, borromeanPow_three_toVec]
  show (z) * (1 - h ^ 4) + (h * z + 1) * (-h ^ 5 - h ^ 3) + (z ^ 2) * h ^ 3 + (h * z ^ 2 + z) * (h ^ 4 + h ^ 2) + (h * z ^ 2 + z) * (-h ^ 2) + (h ^ 2 * z ^ 2 + h * z + z ^ 2) * 0 = _
  ring

theorem channel_eq_2 (z h : R) : channel z h 2 = h^4*z - h^3*z^2 + h^3 + z := by
  unfold channel
  rw [Fin.sum_univ_six, borromeanPow_three_toVec]
  show (z) * (1 - h ^ 4) + (z ^ 2) * (-h ^ 5 - h ^ 3) + (h * z + 1) * h ^ 3 + (h * z ^ 2 + z) * (h ^ 4 + h ^ 2) + (h * z ^ 2 + z) * (-h ^ 2) + (h ^ 2 * z ^ 2 + h * z + z ^ 2) * 0 = _
  ring

theorem channel_eq_3 (z h : R) : channel z h 3 = (-h + z)*(h^2*z + h + z) := by
  unfold channel
  rw [Fin.sum_univ_six, borromeanPow_three_toVec]
  show (z ^ 2) * (1 - h ^ 4) + (h * z ^ 2 + z) * (-h ^ 5 - h ^ 3) + (h * z ^ 2 + z) * h ^ 3 + (h ^ 2 * z ^ 2 + h * z + z ^ 2) * (h ^ 4 + h ^ 2) + (h ^ 2 * z ^ 2 + 2 * h * z + 1) * (-h ^ 2) + (h ^ 3 * z ^ 2 + h ^ 2 * z + 2 * h * z ^ 2 + z) * 0 = _
  ring

theorem channel_eq_4 (z h : R) : channel z h 4 = h^5*z - h^4*z^2 + h^4 + h^3*z - h^2*z^2 + h^2 + z^2 := by
  unfold channel
  rw [Fin.sum_univ_six, borromeanPow_three_toVec]
  show (z ^ 2) * (1 - h ^ 4) + (h * z ^ 2 + z) * (-h ^ 5 - h ^ 3) + (h * z ^ 2 + z) * h ^ 3 + (h ^ 2 * z ^ 2 + 2 * h * z + 1) * (h ^ 4 + h ^ 2) + (h ^ 2 * z ^ 2 + h * z + z ^ 2) * (-h ^ 2) + (h ^ 3 * z ^ 2 + h ^ 2 * z + 2 * h * z ^ 2 + z) * 0 = _
  ring

theorem channel_eq_5 (z h : R) : channel z h 5 = z*(h*z + 1) := by
  unfold channel
  rw [Fin.sum_univ_six, borromeanPow_three_toVec]
  show (h * z ^ 2 + z) * (1 - h ^ 4) + (h ^ 2 * z ^ 2 + h * z + z ^ 2) * (-h ^ 5 - h ^ 3) + (h ^ 2 * z ^ 2 + h * z + z ^ 2) * h ^ 3 + (h ^ 3 * z ^ 2 + h ^ 2 * z + 2 * h * z ^ 2 + z) * (h ^ 4 + h ^ 2) + (h ^ 3 * z ^ 2 + h ^ 2 * z + 2 * h * z ^ 2 + z) * (-h ^ 2) + (h ^ 4 * z ^ 2 + h ^ 3 * z + 3 * h ^ 2 * z ^ 2 + 3 * h * z + 1) * 0 = _
  ring

/-- Channel `0` of `G x` at `z_D`, denominators cleared. -/
theorem channel0_zD (q qi z : R) (hqi : q * qi = 1) (hz : z * (q ^ 2 + 1) = q ^ 3) :
    q ^ 4 * (q ^ 2 + 1) ^ 2 * channel z (q - qi) 0 = -(q ^ 12 - 3 * q ^ 10 + 2 * q ^ 8 - 4 * q ^ 6 + 2 * q ^ 4 - 3 * q ^ 2 + 1) := by
  have h3 : z * (q + qi) = q ^ 2 := by linear_combination qi * hz - (z * q - q ^ 2) * hqi
  have hc : channel z (q - qi) 0 = -(q - qi)^5*z + (q - qi)^4*z^2 - (q - qi)^4 + 1 := channel_eq_0 z (q - qi)
  rw [hc]
  linear_combination (-32*q^12 + 17*q^11*qi - 6*q^10*qi^2 - 43*q^10 + q^9*qi^3 + 22*q^9*qi - 7*q^8*qi^2 - 2*q^8 + q^7*qi^3 - 2*q^7*qi + 3*q^6*qi^2 + 2*q^6 - q^5*qi^3 - 3*q^5*qi + 3*q^4*qi^2 - 3*q^4 - q^3*qi^3 + 3*q^3*qi - q^2*qi^2 + 3*q^2 - q*qi - 1) * hqi + (-48*q^11 + 16*q^10*z - 64*q^9 + 16*q^8*z) * hz + (48*q^12 - 32*q^11*qi - 15*q^11*z + 17*q^10*qi^2 + 11*q^10*qi*z + 96*q^10 - 6*q^9*qi^3 - 5*q^9*qi^2*z - 64*q^9*qi - 30*q^9*z + q^8*qi^4 + q^8*qi^3*z + 34*q^8*qi^2 + 22*q^8*qi*z + 48*q^8 - 12*q^7*qi^3 - 10*q^7*qi^2*z - 32*q^7*qi - 15*q^7*z + 2*q^6*qi^4 + 2*q^6*qi^3*z + 17*q^6*qi^2 + 11*q^6*qi*z - 6*q^5*qi^3 - 5*q^5*qi^2*z + q^4*qi^4 + q^4*qi^3*z) * h3

/-- Channel `1` of `G x` at `z_D`, denominators cleared. -/
theorem channel1_zD (q qi z : R) (hqi : q * qi = 1) (hz : z * (q ^ 2 + 1) = q ^ 3) :
    q ^ 5 * (q ^ 2 + 1) ^ 2 * channel z (q - qi) 1 = -sigmaPoly q := by
  have h3 : z * (q + qi) = q ^ 2 := by linear_combination qi * hz - (z * q - q ^ 2) * hqi
  have hc : channel z (q - qi) 1 = -(q - qi)^6*z + (q - qi)^5*z^2 - (q - qi)^5 - (q - qi)^4*z + (q - qi)^3*z^2 - (q - qi)^3 + z := channel_eq_1 z (q - qi)
  rw [hc]
  unfold sigmaPoly
  linear_combination (-80*q^14 + 49*q^13*qi - 23*q^12*qi^2 - 118*q^12 + 7*q^11*qi^3 + 70*q^11*qi - q^10*qi^4 - 30*q^10*qi^2 - 21*q^10 + 8*q^9*qi^3 + 6*q^9*qi - q^8*qi^4 + 4*q^8*qi^2 + 5*q^8 - 4*q^7*qi^3 - 7*q^7*qi + q^6*qi^4 + 7*q^6*qi^2 - 4*q^6 - 4*q^5*qi^3 + 4*q^5*qi + q^4*qi^4 - 3*q^4*qi^2 + 4*q^4 + q^3*qi^3 - 3*q^3*qi + q^2*qi^2 - 3*q^2 + q*qi + 1) * hqi + (-112*q^13 + 32*q^12*z - 164*q^11 + 40*q^10*z - 28*q^9 + 8*q^8*z + q^7 + q^5) * hz + (112*q^14 - 80*q^13*qi - 31*q^13*z + 49*q^12*qi^2 + 26*q^12*qi*z + 244*q^12 - 23*q^11*qi^3 - 16*q^11*qi^2*z - 172*q^11*qi - 69*q^11*z + 7*q^10*qi^4 + 6*q^10*qi^3*z + 103*q^10*qi^2 + 56*q^10*qi*z + 152*q^10 - q^9*qi^5 - q^9*qi^4*z - 47*q^9*qi^3 - 33*q^9*qi^2*z - 104*q^9*qi - 45*q^9*z + 14*q^8*qi^4 + 12*q^8*qi^3*z + 59*q^8*qi^2 + 34*q^8*qi*z + 20*q^8 - 2*q^7*qi^5 - 2*q^7*qi^4*z - 25*q^7*qi^3 - 18*q^7*qi^2*z - 12*q^7*qi - 7*q^7*z + 7*q^6*qi^4 + 6*q^6*qi^3*z + 5*q^6*qi^2 + 4*q^6*qi*z - q^5*qi^5 - q^5*qi^4*z - q^5*qi^3 - q^5*qi^2*z) * h3

/-- Channel `2` of `G x` at `z_D`, denominators cleared. -/
theorem channel2_zD (q qi z : R) (hqi : q * qi = 1) (hz : z * (q ^ 2 + 1) = q ^ 3) :
    q ^ 3 * (q ^ 2 + 1) ^ 2 * channel z (q - qi) 2 = q ^ 10 - q ^ 8 + 2 * q ^ 6 - q ^ 4 + 2 * q ^ 2 - 1 := by
  have h3 : z * (q + qi) = q ^ 2 := by linear_combination qi * hz - (z * q - q ^ 2) * hqi
  have hc : channel z (q - qi) 2 = (q - qi)^4*z - (q - qi)^3*z^2 + (q - qi)^3 + z := channel_eq_2 z (q - qi)
  rw [hc]
  linear_combination (12*q^10 - 5*q^9*qi + q^8*qi^2 + 16*q^8 - 6*q^7*qi + q^6*qi^2 + 2*q^5*qi - q^4*qi^2 - q^4 + 2*q^3*qi - q^2*qi^2 + 2*q^2 - q*qi - 1) * hqi + (20*q^9 - 8*q^8*z + 28*q^7 - 8*q^6*z + q^5 + q^3) * hz + (-20*q^10 + 12*q^9*qi + 7*q^9*z - 5*q^8*qi^2 - 4*q^8*qi*z - 40*q^8 + q^7*qi^3 + q^7*qi^2*z + 24*q^7*qi + 14*q^7*z - 10*q^6*qi^2 - 8*q^6*qi*z - 20*q^6 + 2*q^5*qi^3 + 2*q^5*qi^2*z + 12*q^5*qi + 7*q^5*z - 5*q^4*qi^2 - 4*q^4*qi*z + q^3*qi^3 + q^3*qi^2*z) * h3

/-- Channel `3` of `G x` at `z_D`, denominators cleared. -/
theorem channel3_zD (q qi z : R) (hqi : q * qi = 1) (hz : z * (q ^ 2 + 1) = q ^ 3) :
    q ^ 2 * (q ^ 2 + 1) ^ 2 * channel z (q - qi) 3 = q ^ 6 + q ^ 2 - 1 := by
  have h3 : z * (q + qi) = q ^ 2 := by linear_combination qi * hz - (z * q - q ^ 2) * hqi
  have hc : channel z (q - qi) 3 = (-(q - qi) + z)*((q - qi)^2*z + (q - qi) + z) := channel_eq_3 z (q - qi)
  rw [hc]
  linear_combination (-4*q^8 + q^7*qi - 5*q^6 + q^5*qi + q^4 - q^3*qi + q^2 - q*qi - 1) * hqi + (-8*q^7 + 4*q^6*z - 11*q^5 + 5*q^4*z + q^2*z) * hz + (8*q^8 - 4*q^7*qi - 3*q^7*z + q^6*qi^2 + q^6*qi*z + 16*q^6 - 8*q^5*qi - 6*q^5*z + 2*q^4*qi^2 + 2*q^4*qi*z + 8*q^4 - 4*q^3*qi - 3*q^3*z + q^2*qi^2 + q^2*qi*z) * h3

/-- Channel `4` of `G x` at `z_D`, denominators cleared. -/
theorem channel4_zD (q qi z : R) (hqi : q * qi = 1) (hz : z * (q ^ 2 + 1) = q ^ 3) :
    q ^ 4 * (q ^ 2 + 1) ^ 2 * channel z (q - qi) 4 = q ^ 12 - q ^ 10 + 2 * q ^ 8 - 2 * q ^ 6 + 2 * q ^ 4 - 2 * q ^ 2 + 1 := by
  have h3 : z * (q + qi) = q ^ 2 := by linear_combination qi * hz - (z * q - q ^ 2) * hqi
  have hc : channel z (q - qi) 4 = (q - qi)^5*z - (q - qi)^4*z^2 + (q - qi)^4 + (q - qi)^3*z - (q - qi)^2*z^2 + (q - qi)^2 + z^2 := channel_eq_4 z (q - qi)
  rw [hc]
  linear_combination (32*q^12 - 17*q^11*qi + 6*q^10*qi^2 + 47*q^10 - q^9*qi^3 - 23*q^9*qi + 7*q^8*qi^2 + 7*q^8 - q^7*qi^3 + q^7*qi - 3*q^6*qi^2 - 3*q^6 + q^5*qi^3 + 4*q^5*qi - 3*q^4*qi^2 + 2*q^4 + q^3*qi^3 - 2*q^3*qi + q^2*qi^2 - 2*q^2 + q*qi + 1) * hqi + (48*q^11 - 16*q^10*z + 72*q^9 - 20*q^8*z + 13*q^7 - 3*q^6*z + q^4*z) * hz + (-48*q^12 + 32*q^11*qi + 15*q^11*z - 17*q^10*qi^2 - 11*q^10*qi*z - 104*q^10 + 6*q^9*qi^3 + 5*q^9*qi^2*z + 68*q^9*qi + 33*q^9*z - q^8*qi^4 - q^8*qi^3*z - 35*q^8*qi^2 - 23*q^8*qi*z - 64*q^8 + 12*q^7*qi^3 + 10*q^7*qi^2*z + 40*q^7*qi + 21*q^7*z - 2*q^6*qi^4 - 2*q^6*qi^3*z - 19*q^6*qi^2 - 13*q^6*qi*z - 8*q^6 + 6*q^5*qi^3 + 5*q^5*qi^2*z + 4*q^5*qi + 3*q^5*z - q^4*qi^4 - q^4*qi^3*z - q^4*qi^2 - q^4*qi*z) * h3

/-- Channel `5` of `G x` at `z_D`, denominators cleared. -/
theorem channel5_zD (q qi z : R) (hqi : q * qi = 1) (hz : z * (q ^ 2 + 1) = q ^ 3) :
    1 * (q ^ 2 + 1) ^ 2 * channel z (q - qi) 5 = q ^ 3 * (q ^ 4 + 1) := by
  have h3 : z * (q + qi) = q ^ 2 := by linear_combination qi * hz - (z * q - q ^ 2) * hqi
  have hc : channel z (q - qi) 5 = z*((q - qi)*z + 1) := channel_eq_5 z (q - qi)
  rw [hc]
  linear_combination (0) * hqi + (q^4 + 2*q^3*z + 2*q*z + 1) * hz + (-q^4*z - 2*q^2*z - z) * h3

variable [LinearOrder R] [IsStrictOrderedRing R]

/-- **LP stability at `z_D`, for every `q > 1`.** The Borromean element is LP-stable exactly
    when `sigmaPoly q ≤ 0`. -/
theorem borromean_lpStable_zD_iff (q qi z : R) (hq : 1 < q) (hqi : q * qi = 1)
    (hz : z * (q ^ 2 + 1) = q ^ 3) :
    BorromeanLPStableAt z (q - qi) ↔ sigmaPoly q ≤ 0 := by
  have hq0 : 0 < q := by linarith
  have hq2 : 1 < q ^ 2 := by nlinarith
  have hd : 0 < (q ^ 2 + 1) ^ 2 := by positivity
  -- the shared positive bracket `q⁸(q²−1) + q⁴(2q²−1) + (2q²−1)`
  have hb : 0 < q ^ 8 * (q ^ 2 - 1) + q ^ 4 * (2 * q ^ 2 - 1) + (2 * q ^ 2 - 1) := by
    have : 0 < q ^ 8 * (q ^ 2 - 1) := mul_pos (by positivity) (by linarith)
    have : 0 < q ^ 4 * (2 * q ^ 2 - 1) := mul_pos (by positivity) (by linarith)
    linarith
  have nonneg_of {D c N : R} (hD : 0 < D) (e : D * c = N) (hN : 0 ≤ N) : 0 ≤ c :=
    le_of_mul_le_mul_left (by rw [mul_zero, e]; exact hN) hD
  constructor
  · intro hs
    have e := channel1_zD q qi z hqi hz
    have : 0 ≤ q ^ 5 * (q ^ 2 + 1) ^ 2 * channel z (q - qi) 1 :=
      mul_nonneg (by positivity) (hs 1)
    linarith
  · intro hP i
    fin_cases i
    · refine nonneg_of (by positivity) (channel0_zD q qi z hqi hz) ?_
      have e : q ^ 2 * (q ^ 12 - 3 * q ^ 10 + 2 * q ^ 8 - 4 * q ^ 6 + 2 * q ^ 4 - 3 * q ^ 2 + 1)
          = sigmaPoly q - (q ^ 8 * (q ^ 2 - 1) + q ^ 4 * (2 * q ^ 2 - 1) + (2 * q ^ 2 - 1)) := by
        unfold sigmaPoly; ring
      have hneg : q ^ 2 * (q ^ 12 - 3 * q ^ 10 + 2 * q ^ 8 - 4 * q ^ 6 + 2 * q ^ 4 - 3 * q ^ 2 + 1)
          < 0 := by rw [e]; linarith
      have : q ^ 12 - 3 * q ^ 10 + 2 * q ^ 8 - 4 * q ^ 6 + 2 * q ^ 4 - 3 * q ^ 2 + 1 < 0 := by
        by_contra hc; push_neg at hc
        exact absurd (mul_nonneg (by positivity : (0 : R) ≤ q ^ 2) hc) (not_le.mpr hneg)
      linarith
    · exact nonneg_of (by positivity) (channel1_zD q qi z hqi hz) (by linarith)
    · refine nonneg_of (by positivity) (channel2_zD q qi z hqi hz) ?_
      have e : q ^ 10 - q ^ 8 + 2 * q ^ 6 - q ^ 4 + 2 * q ^ 2 - 1
          = q ^ 8 * (q ^ 2 - 1) + q ^ 4 * (2 * q ^ 2 - 1) + (2 * q ^ 2 - 1) := by ring
      rw [e]; exact hb.le
    · refine nonneg_of (by positivity) (channel3_zD q qi z hqi hz) ?_
      have : 0 ≤ q ^ 6 := by positivity
      linarith
    · refine nonneg_of (by positivity) (channel4_zD q qi z hqi hz) ?_
      have e : q ^ 12 - q ^ 10 + 2 * q ^ 8 - 2 * q ^ 6 + 2 * q ^ 4 - 2 * q ^ 2 + 1
          = (q ^ 10 + 2 * q ^ 6 + 2 * q ^ 2) * (q ^ 2 - 1) + 1 := by ring
      rw [e]
      have : 0 ≤ (q ^ 10 + 2 * q ^ 6 + 2 * q ^ 2) * (q ^ 2 - 1) :=
        mul_nonneg (by positivity) (by linarith)
      linarith
    · have e := channel5_zD q qi z hqi hz
      rw [one_mul] at e
      exact nonneg_of hd e (mul_nonneg (pow_nonneg hq0.le 3) (by positivity))

/-- **The stable set is an initial segment.** If `sigmaPoly q ≤ 0` and `1 < q' ≤ q`, then
    `sigmaPoly q' ≤ 0`. In `s = q² − 1`, `sigmaPoly = s⁵(6 + 4s + s²) − (2 + 9s + 16s² + 11s³)`:
    one sign change, so `sigmaPoly / s³` is increasing in `s > 0`. -/
theorem sigmaPoly_nonpos_of_le {q q' : R} (hq' : 1 < q') (hle : q' ≤ q)
    (hP : sigmaPoly q ≤ 0) : sigmaPoly q' ≤ 0 := by
  have form : ∀ x : R, sigmaPoly x = (x ^ 2 - 1) ^ 5 * (6 + 4 * (x ^ 2 - 1) + (x ^ 2 - 1) ^ 2)
      - (2 + 9 * (x ^ 2 - 1) + 16 * (x ^ 2 - 1) ^ 2 + 11 * (x ^ 2 - 1) ^ 3) := by
    intro x; unfold sigmaPoly; ring
  rw [form] at hP ⊢
  set s := q ^ 2 - 1 with hs_def
  set t := q' ^ 2 - 1 with ht_def
  have ht : 0 < t := by nlinarith
  have hts : t ≤ s := by nlinarith
  have hs : 0 < s := lt_of_lt_of_le ht hts
  -- `t² B(t) ≤ s² B(s)` and `A(s) t³ ≤ A(t) s³`
  have h1 : t ^ 2 * (6 + 4 * t + t ^ 2) ≤ s ^ 2 * (6 + 4 * s + s ^ 2) := by gcongr
  have h2 : (2 + 9 * s + 16 * s ^ 2 + 11 * s ^ 3) * t ^ 3
      ≤ (2 + 9 * t + 16 * t ^ 2 + 11 * t ^ 3) * s ^ 3 := by
    have a1 : 2 * t ^ 3 ≤ 2 * s ^ 3 := by gcongr
    have a2 : 9 * s * t ^ 3 ≤ 9 * t * s ^ 3 := by
      have : s * t * t ^ 2 ≤ s * t * s ^ 2 := by gcongr
      nlinarith
    have a3 : 16 * s ^ 2 * t ^ 3 ≤ 16 * t ^ 2 * s ^ 3 := by
      have : s ^ 2 * t ^ 2 * t ≤ s ^ 2 * t ^ 2 * s := by gcongr
      nlinarith
    nlinarith
  have hs3 : 0 < s ^ 3 := by positivity
  have ht3 : 0 < t ^ 3 := by positivity
  have hA : s ^ 5 * (6 + 4 * s + s ^ 2) ≤ 2 + 9 * s + 16 * s ^ 2 + 11 * s ^ 3 := by linarith
  have key : t ^ 5 * (6 + 4 * t + t ^ 2) * s ^ 3
      ≤ (2 + 9 * t + 16 * t ^ 2 + 11 * t ^ 3) * s ^ 3 := by
    calc t ^ 5 * (6 + 4 * t + t ^ 2) * s ^ 3
        = t ^ 3 * (t ^ 2 * (6 + 4 * t + t ^ 2)) * s ^ 3 := by ring
      _ ≤ t ^ 3 * (s ^ 2 * (6 + 4 * s + s ^ 2)) * s ^ 3 := by gcongr
      _ = t ^ 3 * (s ^ 5 * (6 + 4 * s + s ^ 2)) := by ring
      _ ≤ t ^ 3 * (2 + 9 * s + 16 * s ^ 2 + 11 * s ^ 3) := by gcongr
      _ = (2 + 9 * s + 16 * s ^ 2 + 11 * s ^ 3) * t ^ 3 := by ring
      _ ≤ (2 + 9 * t + 16 * t ^ 2 + 11 * t ^ 3) * s ^ 3 := h2
  have := le_of_mul_le_mul_right key hs3
  linarith

/-- **Strictly below a non-positive value.** If `sigmaPoly q ≤ 0` and `1 < q' < q`, then
    `sigmaPoly q' < 0`. So `sigmaPoly` has at most one root with `q > 1`. -/
theorem sigmaPoly_neg_of_lt {q q' : R} (hq' : 1 < q') (hlt : q' < q)
    (hP : sigmaPoly q ≤ 0) : sigmaPoly q' < 0 := by
  have form : ∀ x : R, sigmaPoly x = (x ^ 2 - 1) ^ 5 * (6 + 4 * (x ^ 2 - 1) + (x ^ 2 - 1) ^ 2)
      - (2 + 9 * (x ^ 2 - 1) + 16 * (x ^ 2 - 1) ^ 2 + 11 * (x ^ 2 - 1) ^ 3) := by
    intro x; unfold sigmaPoly; ring
  rw [form] at hP ⊢
  set s := q ^ 2 - 1 with hs_def
  set t := q' ^ 2 - 1 with ht_def
  have ht : 0 < t := by nlinarith
  have hts : t < s := by nlinarith
  have hs : 0 < s := lt_trans ht hts
  have h1 : t ^ 2 * (6 + 4 * t + t ^ 2) ≤ s ^ 2 * (6 + 4 * s + s ^ 2) := by gcongr
  have h2 : (2 + 9 * s + 16 * s ^ 2 + 11 * s ^ 3) * t ^ 3
      < (2 + 9 * t + 16 * t ^ 2 + 11 * t ^ 3) * s ^ 3 := by
    have a1 : 2 * t ^ 3 < 2 * s ^ 3 := by gcongr
    have a2 : 9 * s * t ^ 3 ≤ 9 * t * s ^ 3 := by
      have : s * t * t ^ 2 ≤ s * t * s ^ 2 := by gcongr
      nlinarith
    have a3 : 16 * s ^ 2 * t ^ 3 ≤ 16 * t ^ 2 * s ^ 3 := by
      have : s ^ 2 * t ^ 2 * t ≤ s ^ 2 * t ^ 2 * s := by gcongr
      nlinarith
    nlinarith
  have hs3 : 0 < s ^ 3 := by positivity
  have key : t ^ 5 * (6 + 4 * t + t ^ 2) * s ^ 3
      < (2 + 9 * t + 16 * t ^ 2 + 11 * t ^ 3) * s ^ 3 := by
    calc t ^ 5 * (6 + 4 * t + t ^ 2) * s ^ 3
        = t ^ 3 * (t ^ 2 * (6 + 4 * t + t ^ 2)) * s ^ 3 := by ring
      _ ≤ t ^ 3 * (s ^ 2 * (6 + 4 * s + s ^ 2)) * s ^ 3 := by gcongr
      _ = t ^ 3 * (s ^ 5 * (6 + 4 * s + s ^ 2)) := by ring
      _ ≤ t ^ 3 * (2 + 9 * s + 16 * s ^ 2 + 11 * s ^ 3) := by gcongr; linarith
      _ = (2 + 9 * s + 16 * s ^ 2 + 11 * s ^ 3) * t ^ 3 := by ring
      _ < (2 + 9 * t + 16 * t ^ 2 + 11 * t ^ 3) * s ^ 3 := h2
  have := lt_of_mul_lt_mul_right key hs3.le
  linarith

/-- **Where it ends.** Over `ℚ`, with `z = q³/(q² + 1)` and `h = q − q⁻¹`: the Borromean
    element is LP-stable for every `1 < q ≤ 31/20` and for no `q ≥ 311/200`. Together with
    `borromean_lpStable_zD_iff` and `sigmaPoly_nonpos_of_le`, the stable `q > 1` are an initial
    segment ending at the root `q* ∈ (31/20, 311/200)` of `sigmaPoly`. -/
theorem borromean_lpStable_zD_range :
    (∀ q : ℚ, 1 < q → q ≤ 31 / 20 →
        BorromeanLPStableAt (q ^ 3 / (q ^ 2 + 1)) (q - q⁻¹)) ∧
      (∀ q : ℚ, 311 / 200 ≤ q → ¬ BorromeanLPStableAt (q ^ 3 / (q ^ 2 + 1)) (q - q⁻¹)) := by
  have hzD : ∀ q : ℚ, q ^ 3 / (q ^ 2 + 1) * (q ^ 2 + 1) = q ^ 3 := fun q =>
    div_mul_cancel₀ _ (by positivity)
  have hqi : ∀ q : ℚ, 0 < q → q * q⁻¹ = 1 := fun q hq => mul_inv_cancel₀ hq.ne'
  have lo : sigmaPoly (31 / 20 : ℚ) ≤ 0 := by norm_num [sigmaPoly]
  have hi : 0 < sigmaPoly (311 / 200 : ℚ) := by norm_num [sigmaPoly]
  refine ⟨fun q hq hle => ?_, fun q hle hs => ?_⟩
  · rw [borromean_lpStable_zD_iff q q⁻¹ _ hq (hqi q (by linarith)) (hzD q)]
    exact sigmaPoly_nonpos_of_le hq hle lo
  · have hq : (1 : ℚ) < q := by linarith
    rw [borromean_lpStable_zD_iff q q⁻¹ _ hq (hqi q (by linarith)) (hzD q)] at hs
    have := sigmaPoly_nonpos_of_le (by norm_num : (1 : ℚ) < 311 / 200) hle hs
    linarith

end ZD

end QOU.BorromeanNF
