/-
Copyright (c) 2026 Quantum Observable Universe Authors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Tactic

/-!
# Ring masses of knot words: the neutrino unknot and the Jones factor

Thread "Derive neutrino masses" (Dec 18 2026, gap 8a). Carl's card: "Lean PR of the identities
only" (no definition change, no new named choice). Audit:
`docs/audits/2026-12-18-neutrino-knot-word-ring-mass.md`.

**Mass.** `def:mass-identity` in the convention-D Hecke model on three strands
(`QOU.Observations.MassReadingForced.massWord`) is
`[2]³ q^{−2w} (y₃ q^w + y₂₁ tr ρ(β))` with `y₃ = (q⁴+1)/(q²+1)²`, `y₂₁ = q²/(q²+1)²`.
The `(q²+1)²` cancels against `[2]³ = (q²+1)³ q⁻³`, so the mass is the Laurent polynomial
`(q²+1) q^{−3−2w} ((q⁴+1) q^w + q² tr ρ(β))`. Here it is stated over a commutative ring with
`qi` a two-sided inverse of `q` (`q * qi = 1`, base-ring rule §7c, no fractions), for
non-negative writhe `w`. The matrices `sA`, `sB` are `WeightSpaceMarkov.r21a`, `r21b` with
`q⁻¹ ↦ qi`, and `sAi`, `sBi` their inverses `σ − (q − q⁻¹)`.

**Results (human statements).**
* `mass_unknot`, `mass_unknotMirror`: the unknot, as `σ₁σ₂` (writhe 2) or `σ₁σ₂⁻¹` (writhe 0),
  has ring mass exactly `[2] = (q²+1) q⁻¹`. So the neutrino and the antineutrino framings have
  the same mass, and that mass is the loop value of one component.
* `mass_trefoil`, `mass_torusFive`, `mass_torusSeven`, `mass_figureEight`: each knot word has
  mass `[2] · (1 + (1 − q²)(1 − q⁶) W_K)` with an explicit Laurent polynomial `W_K` (Jones's
  factorisation `V_K − 1 = (1 − t)(1 − t³) W_K`, Jones, Ann. of Math. 126 (1987), with
  `t = q²`). The normalised mass `m/[2]` therefore equals `1` to second order at `q = 1`.
* `jonesForm_at_one`: every such mass equals `2` at `q = 1`.
* `conway_readout`: `W_K(1) = −a₂(K)`, the second Conway coefficient: `−1, −3, −6, +1` for
  the trefoil, `T(2,5)`, `T(2,7)`, `4₁`. (By the jet computation in the audit, the reduced
  energy is `−q d/dq log(m/[2]) = 24 a₂(K) log q + O((log q)²)`; the derivative is not
  formalised here.)

No measured value enters.
-/

set_option autoImplicit false
-- One shared simp set unfolds every word; some words use only part of it.
set_option linter.unusedSimpArgs false

namespace QOU.StandardModel.NeutrinoKnotWordRingMass

variable {R : Type*} [CommRing R]

/-- A `2 × 2` array over `R`, as a function `Fin 2 → Fin 2 → R`, built from its entries
(row by row). Products and trace are written out by hand, at ring level. -/
def mk2 (a b c d : R) : Fin 2 → Fin 2 → R :=
  fun i j => if i = 0 then (if j = 0 then a else b) else (if j = 0 then c else d)

/-- Product of two `2 × 2` arrays. -/
def mul2 (x y : Fin 2 → Fin 2 → R) : Fin 2 → Fin 2 → R :=
  fun i j => x i 0 * y 0 j + x i 1 * y 1 j

/-- Trace of a `2 × 2` array. -/
def tr2 (x : Fin 2 → Fin 2 → R) : R := x 0 0 + x 1 1

@[simp] theorem mul2_mk2 (a b c d e f g h : R) :
    mul2 (mk2 a b c d) (mk2 e f g h) =
      mk2 (a * e + b * g) (a * f + b * h) (c * e + d * g) (c * f + d * h) := by
  funext i j; fin_cases i <;> fin_cases j <;> rfl

@[simp] theorem tr2_mk2 (a b c d : R) : tr2 (mk2 a b c d) = a + d := rfl

/-- `ρ₍₂,₁₎(σ₁)` (convention D, entries of `WeightSpaceMarkov.r21a` with `q⁻¹ ↦ qi`). -/
def sA (q qi : R) : Fin 2 → Fin 2 → R := mk2 q 1 0 (-qi)
/-- `ρ₍₂,₁₎(σ₂)` (entries of `WeightSpaceMarkov.r21b`). -/
def sB (q qi : R) : Fin 2 → Fin 2 → R := mk2 (-qi) 0 1 q
/-- `ρ₍₂,₁₎(σ₁⁻¹)`: the entries of `σ₁` with `q − q⁻¹` taken off the diagonal. -/
def sAi (q qi : R) : Fin 2 → Fin 2 → R := mk2 qi 1 0 (-q)
/-- `ρ₍₂,₁₎(σ₂⁻¹)`: the entries of `σ₂` with `q − q⁻¹` taken off the diagonal. -/
def sBi (q qi : R) : Fin 2 → Fin 2 → R := mk2 (-q) 0 1 qi

theorem sAi_eq (q qi : R) : sAi q qi = mk2 (q - (q - qi)) 1 0 (-qi - (q - qi)) := by
  simp only [sAi]; congr 1 <;> ring

theorem sBi_eq (q qi : R) : sBi q qi = mk2 (-qi - (q - qi)) 0 1 (q - (q - qi)) := by
  simp only [sBi]; congr 1 <;> ring

theorem sA_mul_sAi (q qi : R) (hq : q * qi = 1) : mul2 (sA q qi) (sAi q qi) = mk2 1 0 0 1 := by
  simp only [sA, sAi, mul2_mk2]; congr 1 <;> first | linear_combination hq | ring

theorem sB_mul_sBi (q qi : R) (hq : q * qi = 1) : mul2 (sB q qi) (sBi q qi) = mk2 1 0 0 1 := by
  simp only [sB, sBi, mul2_mk2]; congr 1 <;> first | linear_combination hq | ring

/-- Framing-corrected three-strand ring mass (`def:mass-identity`, fractions cleared) for a word
of writhe `w ≥ 0` with image `M` on the `(2,1)` block. -/
def massWord (q qi : R) (w : ℕ) (M : Fin 2 → Fin 2 → R) : R :=
  (q ^ 2 + 1) * qi ^ (3 + 2 * w) * ((q ^ 4 + 1) * q ^ w + q ^ 2 * tr2 M)

/-- The Jones form `[2] · (1 + (1 − q²)(1 − q⁶) W)`, with `[2] = (q² + 1) q⁻¹`. -/
def jonesForm (q qi W : R) : R :=
  (q ^ 2 + 1) * qi * (1 + (1 - q ^ 2) * (1 - q ^ 6) * W)

/-- Ring mass of σ₁σ₂, the neutrino word (unknot, writhe 2). -/
theorem mass_unknot (q qi : R) (hq : q * qi = 1) :
    massWord q qi 2 (mul2 (sA q qi) (sB q qi)) = jonesForm q qi (0) := by
  simp only [massWord, jonesForm, sA, sB, sAi, sBi, mul2_mk2, tr2_mk2]
  linear_combination (qi*(q^2 + 1)*(q^5*qi^5 + q^4*qi^4 + q^3*qi^3 - 2*q^2*qi^6 + q^2*qi^2 + q*qi + 1)) * hq

/-- Ring mass of σ₁σ₂⁻¹ (unknot, writhe 0). -/
theorem mass_unknotMirror (q qi : R) (hq : q * qi = 1) :
    massWord q qi 0 (mul2 (sA q qi) (sBi q qi)) = jonesForm q qi (0) := by
  simp only [massWord, jonesForm, sA, sB, sAi, sBi, mul2_mk2, tr2_mk2]
  linear_combination (-qi*(q^2 + 1)*(qi - 1)*(qi + 1)*(q*qi + 1)) * hq

/-- Ring mass of σ₁³σ₂ (trefoil T(2,3)). -/
theorem mass_trefoil (q qi : R) (hq : q * qi = 1) :
    massWord q qi 4 (mul2 (mul2 (mul2 (sA q qi) (sA q qi)) (sA q qi)) (sB q qi)) = jonesForm q qi (-qi^8) := by
  simp only [massWord, jonesForm, sA, sB, sAi, sBi, mul2_mk2, tr2_mk2]
  linear_combination (qi*(q^2 + 1)*(q^7*qi^9 + q^7*qi^7 + q^6*qi^8 + q^6*qi^6 + q^5*qi^5 - q^4*qi^10 + q^4*qi^4 + q^3*qi^9 + q^3*qi^3 - q^2*qi^12 - q^2*qi^10 + q^2*qi^8 + q^2*qi^2 - q*qi^9 + q*qi - qi^8 + 1)) * hq

/-- Ring mass of σ₁⁵σ₂ (T(2,5)). -/
theorem mass_torusFive (q qi : R) (hq : q * qi = 1) :
    massWord q qi 6 (mul2 (mul2 (mul2 (mul2 (mul2 (sA q qi) (sA q qi)) (sA q qi)) (sA q qi)) (sA q qi)) (sB q qi)) = jonesForm q qi (-qi^14*(q^6 + q^4 + 1)) := by
  simp only [massWord, jonesForm, sA, sB, sAi, sBi, mul2_mk2, tr2_mk2]
  linear_combination (qi*(q^2 + 1)*(q^13*qi^13 + q^12*qi^12 + q^11*qi^11 + q^10*qi^10 + q^9*qi^9 + q^8*qi^8 + q^7*qi^7 - q^6*qi^14 + q^6*qi^6 + q^5*qi^5 - q^4*qi^14 + q^4*qi^4 + q^3*qi^15 + q^3*qi^3 - q^2*qi^18 - q^2*qi^16 + q^2*qi^14 + q^2*qi^2 - q*qi^15 + q*qi - qi^14 + 1)) * hq

/-- Ring mass of σ₁⁷σ₂ (T(2,7)). -/
theorem mass_torusSeven (q qi : R) (hq : q * qi = 1) :
    massWord q qi 8 (mul2 (mul2 (mul2 (mul2 (mul2 (mul2 (mul2 (sA q qi) (sA q qi)) (sA q qi)) (sA q qi)) (sA q qi)) (sA q qi)) (sA q qi)) (sB q qi)) = jonesForm q qi (-qi^20*(q^4 + 1)*(q^8 + q^6 + 1)) := by
  simp only [massWord, jonesForm, sA, sB, sAi, sBi, mul2_mk2, tr2_mk2]
  linear_combination (qi*(q^2 + 1)*(q^19*qi^19 + q^18*qi^18 + q^17*qi^17 + q^16*qi^16 + q^15*qi^15 + q^14*qi^14 - q^13*qi^19 + q^13*qi^13 - q^12*qi^18 + q^12*qi^12 + q^11*qi^11 + q^10*qi^10 - q^9*qi^19 + q^9*qi^9 - 2*q^8*qi^18 + q^8*qi^8 + q^7*qi^19 + q^7*qi^7 + q^6*qi^6 + q^5*qi^5 - q^4*qi^20 + q^4*qi^4 + q^3*qi^21 + q^3*qi^3 - q^2*qi^24 - q^2*qi^22 + q^2*qi^20 + q^2*qi^2 - q*qi^21 + q*qi - qi^20 + 1)) * hq

/-- Ring mass of σ₁σ₂⁻¹σ₁σ₂⁻¹ (figure-eight 4₁). -/
theorem mass_figureEight (q qi : R) (hq : q * qi = 1) :
    massWord q qi 0 (mul2 (mul2 (mul2 (sA q qi) (sBi q qi)) (sA q qi)) (sBi q qi)) = jonesForm q qi (qi^4) := by
  simp only [massWord, jonesForm, sA, sB, sAi, sBi, mul2_mk2, tr2_mk2]
  linear_combination (-qi*(q^2 + 1)*(q*qi + 1)*(q^6*qi^2 - q^4*qi^2 - qi^4 + qi^2 - 1)) * hq

/-- With `W = 0` the Jones form is the loop value `[2]`: the unknot carries exactly one loop. -/
theorem jonesForm_zero (q qi : R) : jonesForm q qi 0 = (q ^ 2 + 1) * qi := by
  simp [jonesForm]

/-- At `q = 1` every Jones form is `2 = 2^c` with `c = 1` component, whatever `W`. -/
theorem jonesForm_at_one (W : R) : jonesForm (1 : R) 1 W = 2 := by
  simp [jonesForm]; norm_num

/-- `W_K(1) = −a₂(K)`: `−1, −3, −6, +1` for the trefoil, `T(2,5)`, `T(2,7)`, `4₁`
(second Conway coefficients `1, 3, 6, −1`). -/
theorem conway_readout :
    (-(1 : ℤ) ^ 8 = -1) ∧ (-((1 : ℤ) ^ 6 + 1 ^ 4 + 1) * 1 ^ 14 = -3) ∧
      (-((1 : ℤ) ^ 4 + 1) * (1 ^ 8 + 1 ^ 6 + 1) * 1 ^ 20 = -6) ∧ ((1 : ℤ) ^ 4 = 1) := by
  norm_num

/-! ## Reduced reading: mass relative to the vacuum loop

Carl's tap (Dec 18 2026, decision `cmsg_01CLiYvjTLE97k3bqmy2GDQMCHGJ3phDn9uq83bg9m6U4f`):
the braid-class mass is divided by `[2]^c`, `c` the number of components (PR #15648).
Here `ui` is an inverse of `1 + q²` (`(q ^ 2 + 1) * ui = 1`), so `[2]⁻¹ = q · ui`.
For links (`c = 2`) the reduced mass is not a Laurent polynomial; it needs `ui`.
Energy reading (computed in the audit, not formalised): `Ũ = U + c·tanh(log q)`,
e.g. Hopf `3 − 3h + O(h³)` instead of `3 − 5h + O(h³)`, unknot `Ũ ≡ 0`.
-/

/-- The reduced mass: `massWord` divided by `[2]^c`. -/
def reducedMass (q qi ui : R) (c w : ℕ) (M : Fin 2 → Fin 2 → R) : R :=
  massWord q qi w M * (q * ui) ^ c

theorem reduce_two (P q qi ui : R) (j : ℕ) (hq : q * qi = 1) (hu : (q ^ 2 + 1) * ui = 1) :
    (q ^ 2 + 1) * P * qi ^ (j + 2) * (q * ui) ^ 2 = P * qi ^ j * ui := by
  linear_combination (P * qi ^ (j + 2) * q ^ 2 * ui) * hu + (P * ui * qi ^ j * (q * qi + 1)) * hq

/-- **The neutrino has reduced mass `1`**: the unknot `σ₁σ₂` is the vacuum loop itself. -/
theorem reducedMass_unknot (q qi ui : R) (hq : q * qi = 1) (hu : (q ^ 2 + 1) * ui = 1) :
    reducedMass q qi ui 1 2 (mul2 (sA q qi) (sB q qi)) = 1 := by
  unfold reducedMass
  rw [mass_unknot q qi hq, jonesForm_zero]
  linear_combination (q * qi) * hu + hq

/-- The mirror framing `σ₁σ₂⁻¹` (antineutrino) also has reduced mass `1`. -/
theorem reducedMass_unknotMirror (q qi ui : R) (hq : q * qi = 1) (hu : (q ^ 2 + 1) * ui = 1) :
    reducedMass q qi ui 1 0 (mul2 (sA q qi) (sBi q qi)) = 1 := by
  unfold reducedMass
  rw [mass_unknotMirror q qi hq, jonesForm_zero]
  linear_combination (q * qi) * hu + hq

/-- Ring mass of σ₁²σ₂ (Hopf link, the electron), unreduced. -/
theorem mass_hopf (q qi : R) (hq : q * qi = 1) :
    massWord q qi 3 (mul2 (mul2 (sA q qi) (sA q qi)) (sB q qi)) = (q ^ 2 + 1) * (q^4 + 1) * qi ^ 6 := by
  simp only [massWord, sA, sB, mul2_mk2, tr2_mk2]
  linear_combination (qi^6*(q^2 + 1)*(q^6*qi^2 + q^5*qi + q^4 - q^3*qi^3 + q^2*qi^4 + q^2*qi^2 + q*qi + 1)) * hq

/-- Reduced mass of σ₁²σ₂ (Hopf link, the electron): `(q^4 + 1) q^(-4) (1 + q²)⁻¹`. -/
theorem reducedMass_hopf (q qi ui : R) (hq : q * qi = 1) (hu : (q ^ 2 + 1) * ui = 1) :
    reducedMass q qi ui 2 3 (mul2 (mul2 (sA q qi) (sA q qi)) (sB q qi)) = (q^4 + 1) * qi ^ 4 * ui := by
  unfold reducedMass
  rw [mass_hopf q qi hq]
  exact reduce_two _ q qi ui 4 hq hu

/-- Ring mass of σ₁⁴σ₂ (T(2,4), the muon), unreduced. -/
theorem mass_torusFour (q qi : R) (hq : q * qi = 1) :
    massWord q qi 5 (mul2 (mul2 (mul2 (mul2 (sA q qi) (sA q qi)) (sA q qi)) (sA q qi)) (sB q qi)) = (q ^ 2 + 1) * (q^8 + q^4 - q^2 + 1) * qi ^ 12 := by
  simp only [massWord, sA, sB, mul2_mk2, tr2_mk2]
  linear_combination (qi^12*(q^2 + 1)*(q^8 - q^5*qi + q^4 - q^3*qi + q^2*qi^4 + q^2*qi^2 - q^2 + q*qi + 1)) * hq

/-- Reduced mass of σ₁⁴σ₂ (T(2,4), the muon): `(q^8 + q^4 - q^2 + 1) q^(-10) (1 + q²)⁻¹`. -/
theorem reducedMass_torusFour (q qi ui : R) (hq : q * qi = 1) (hu : (q ^ 2 + 1) * ui = 1) :
    reducedMass q qi ui 2 5 (mul2 (mul2 (mul2 (mul2 (sA q qi) (sA q qi)) (sA q qi)) (sA q qi)) (sB q qi)) = (q^8 + q^4 - q^2 + 1) * qi ^ 10 * ui := by
  unfold reducedMass
  rw [mass_torusFour q qi hq]
  exact reduce_two _ q qi ui 10 hq hu

/-- Ring mass of σ₁⁶σ₂ (T(2,6), the tau), unreduced. -/
theorem mass_torusSix (q qi : R) (hq : q * qi = 1) :
    massWord q qi 7 (mul2 (mul2 (mul2 (mul2 (mul2 (mul2 (sA q qi) (sA q qi)) (sA q qi)) (sA q qi)) (sA q qi)) (sA q qi)) (sB q qi)) = (q ^ 2 + 1) * ((q^4 + 1)*(q^8 - q^2 + 1)) * qi ^ 18 := by
  simp only [massWord, sA, sB, mul2_mk2, tr2_mk2]
  linear_combination (-qi^17*(q^2 + 1)*(q^11 + 2*q^7 - q^4*qi + q^3*qi^2 - q^2*qi^5 - q^2*qi^3 + q^2*qi - q*qi^2 - qi)) * hq

/-- Reduced mass of σ₁⁶σ₂ (T(2,6), the tau): `((q^4 + 1)*(q^8 - q^2 + 1)) q^(-16) (1 + q²)⁻¹`. -/
theorem reducedMass_torusSix (q qi ui : R) (hq : q * qi = 1) (hu : (q ^ 2 + 1) * ui = 1) :
    reducedMass q qi ui 2 7 (mul2 (mul2 (mul2 (mul2 (mul2 (mul2 (sA q qi) (sA q qi)) (sA q qi)) (sA q qi)) (sA q qi)) (sA q qi)) (sB q qi)) = ((q^4 + 1)*(q^8 - q^2 + 1)) * qi ^ 16 * ui := by
  unfold reducedMass
  rw [mass_torusSix q qi hq]
  exact reduce_two _ q qi ui 16 hq hu

/-! ## Linking number zero: the energy starts at higher order

Sympy jets (audit): the reduced energy of the Whitehead link is `−36 h² + 96 h³ + …`
(its mirror `+36 h² + …`), and of the Borromean rings `48 h³ + …`, with `h = log q`.
So a connected word with every linking number zero has no `h⁰` term (3·lk = 0) and no
`h¹` term: its energy is second order or higher. These are the exact reduced masses.
-/

theorem reduce_three (P q qi ui : R) (j : ℕ) (hq : q * qi = 1) (hu : (q ^ 2 + 1) * ui = 1) :
    (q ^ 2 + 1) * P * qi ^ (j + 3) * (q * ui) ^ 3 = P * qi ^ j * ui ^ 2 := by
  linear_combination (P * qi ^ (j + 3) * q ^ 3 * ui ^ 2) * hu +
    (P * ui ^ 2 * qi ^ j * (q ^ 2 * qi ^ 2 + q * qi + 1)) * hq

/-- Ring mass of σ₁²σ₂⁻¹σ₁σ₂⁻¹ (Whitehead link, linking number 0), unreduced. -/
theorem mass_whitehead (q qi : R) (hq : q * qi = 1) :
    massWord q qi 1 (mul2 (mul2 (mul2 (mul2 (sA q qi) (sA q qi)) (sBi q qi)) (sA q qi)) (sBi q qi)) = (q ^ 2 + 1) * (q^10 - q^8 + 2*q^6 - q^4 + 2*q^2 - 1) * qi ^ 8 := by
  simp only [massWord, sA, sB, sBi, mul2_mk2, tr2_mk2]
  linear_combination (-qi^5*(q^2 + 1)*(q^9*qi^2 + q^8*qi - q^7*qi^2 + q^7 - q^6*qi + 2*q^5*qi^2 - q^5 + 2*q^4*qi - q^3*qi^2 + q^3 + q*qi^4 + q + qi^3)) * hq

/-- Reduced mass of σ₁²σ₂⁻¹σ₁σ₂⁻¹ (Whitehead link, linking number 0). -/
theorem reducedMass_whitehead (q qi ui : R) (hq : q * qi = 1) (hu : (q ^ 2 + 1) * ui = 1) :
    reducedMass q qi ui 2 1 (mul2 (mul2 (mul2 (mul2 (sA q qi) (sA q qi)) (sBi q qi)) (sA q qi)) (sBi q qi)) = (q^10 - q^8 + 2*q^6 - q^4 + 2*q^2 - 1) * qi ^ 6 * ui := by
  unfold reducedMass
  rw [mass_whitehead q qi hq]
  exact reduce_two _ q qi ui 6 hq hu

/-- Ring mass of (σ₁σ₂⁻¹)³ (Borromean rings, all linking numbers 0), unreduced. -/
theorem mass_borromean (q qi : R) (hq : q * qi = 1) :
    massWord q qi 0 (mul2 (mul2 (mul2 (mul2 (mul2 (sA q qi) (sBi q qi)) (sA q qi)) (sBi q qi)) (sA q qi)) (sBi q qi)) = (q ^ 2 + 1) * (-q^12 + 3*q^10 - 2*q^8 + 4*q^6 - 2*q^4 + 3*q^2 - 1) * qi ^ 7 := by
  simp only [massWord, sA, sB, sBi, mul2_mk2, tr2_mk2]
  linear_combination (qi^3*(q^2 + 1)*(q*qi + 1)*(q^10*qi^2 - 3*q^8*qi^2 + q^8 + 2*q^6*qi^2 - 3*q^6 - 4*q^4*qi^2 + 2*q^4 + 2*q^2*qi^2 - q^2 - qi^4 - 1)) * hq

/-- Reduced mass of (σ₁σ₂⁻¹)³ (Borromean rings, all linking numbers 0). -/
theorem reducedMass_borromean (q qi ui : R) (hq : q * qi = 1) (hu : (q ^ 2 + 1) * ui = 1) :
    reducedMass q qi ui 3 0 (mul2 (mul2 (mul2 (mul2 (mul2 (sA q qi) (sBi q qi)) (sA q qi)) (sBi q qi)) (sA q qi)) (sBi q qi)) = (-q^12 + 3*q^10 - 2*q^8 + 4*q^6 - 2*q^4 + 3*q^2 - 1) * qi ^ 4 * ui ^ 2 := by
  unfold reducedMass
  rw [mass_borromean q qi hq]
  exact reduce_three _ q qi ui 4 hq hu

end QOU.StandardModel.NeutrinoKnotWordRingMass
