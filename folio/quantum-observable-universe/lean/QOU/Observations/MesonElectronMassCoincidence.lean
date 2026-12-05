/-
# The Hopf meson `σ₁²` and the electron `σ₁σ₂σ₁` have equal braid-class mass

Thread "Derive generations, chirality and mixing" (stability epic, sibling S2, 2026-12-04),
answering the hub flag from S4 (PR #11308, `LeptonNumberBraidLevel.lean`): the electron
`σ₁σ₂σ₁ ∈ B₃` is conjugate to `σ₁²σ₂`, the positive stabilisation of the meson word
`σ₁² ∈ B₂`.

`def:mass-identity` reads the mass on braid classes (conjugation and both stabilisations) via
the framing-corrected trace `[2]ⁿ q^{−2w} ∫_A ρ(β)`. So the definition **forces**
`m(σ₁²) = m(σ₁σ₂σ₁) = [4]/q³`. This file checks it by direct computation, with no appeal to the
Markov theorem:

* `trace2_restricts`: the 2-strand Ocneanu weights `y₂ = (q⁴+q²+1)/(q²+1)²`,
  `y₁₁ = q²/(q²+1)²` are the restriction of the 3-strand convention-D trace of
  `MassReadingForced` to `H₂ ⊂ H₃` (checked on `1`, `σ₁` and `σ₁²`).
* `mass_meson_eq_electron`: `m(σ₁²) = (q²+1)(q⁴+1)/q⁶ = m(σ₁σ₂σ₁)`.
* `mass_antimeson`: the mirror word `σ₁⁻²` (negative Hopf link) has
  `m(σ₁⁻²) = (q²+1)(q⁴+1) = q⁶ · m(e)`.

So under the current definition the positive Hopf meson weighs exactly what the electron
weighs, and the mirror one differs only by `q⁶`. Separating meson and electron masses needs the
mass to read data beyond the link class (strand count, brane / jet level, or a normal form), or
different words. Either is a core-definition change and needs Carl's own tap. No measured value
enters.
-/
import QOU.Observations.MassReadingForced
import Mathlib.Tactic

namespace QOU.Observations.MesonElectronMassCoincidence

open QOU.QBeta.WeightSpaceMarkov QOU.Observations.MassReadingForced

variable {R : Type*} [Field R]

/-- 2-strand Ocneanu weights on the blocks `(2)` and `(1,1)`. -/
def y2 (q : R) : R := (q ^ 4 + q ^ 2 + 1) / (q ^ 2 + 1) ^ 2
def y11 (q : R) : R := q ^ 2 / (q ^ 2 + 1) ^ 2

/-- Normalised 2-strand trace of `σ₁^w` (`ρ(σ₁) = q` on `(2)`, `−q⁻¹` on `(1,1)`). -/
def trace2 (q : R) (w : ℤ) : R := y2 q * q ^ w + y11 q * (-q⁻¹) ^ w

/-- 3-strand trace of an element of `H₂ ⊂ H₃` given by `σ₁^w` (`σ₁ ↦ q` on `(3)`, `r21a` on
`(2,1)`), for `w = 0, 1, 2`. -/
theorem trace2_restricts (q : R) (hq : q ≠ 0) (h2 : q ^ 2 + 1 ≠ 0) :
    trace2 q 0 = MassReadingForced.y3 q * 1 +
      MassReadingForced.y21 q * (1 : Matrix (Fin 2) (Fin 2) R).trace ∧
    trace2 q 1 = MassReadingForced.y3 q * q + MassReadingForced.y21 q * (r21a q).trace ∧
    trace2 q 2 = MassReadingForced.y3 q * q ^ 2 +
      MassReadingForced.y21 q * (r21a q * r21a q).trace := by
  refine ⟨?_, ?_, ?_⟩ <;>
  · simp [trace2, y2, y11, MassReadingForced.y3, MassReadingForced.y21, r21a, Matrix.trace_fin_two]
    field_simp
    ring

/-- Framing-corrected 2-strand mass of `σ₁^w`: `[2]² q^{−2w} tr₂(σ₁^w)`. -/
def mass2 (q : R) (w : ℤ) : R := (q + q⁻¹) ^ 2 * (q ^ (2 * w))⁻¹ * trace2 q w

/-- **The Hopf meson weighs what the electron weighs.** -/
theorem mass_meson_eq_electron (q : R) (hq : q ≠ 0) (h2 : q ^ 2 + 1 ≠ 0) :
    mass2 q 2 = massWord q 3 (r21a q * r21b q * r21a q) := by
  rw [massWord_e q hq h2]
  simp [mass2, trace2, y2, y11]
  field_simp
  ring

/-- The mirror meson `σ₁⁻²` differs from the electron by the unit `q⁶`. -/
theorem mass_antimeson (q : R) (hq : q ≠ 0) (h2 : q ^ 2 + 1 ≠ 0) :
    mass2 q (-2) = q ^ 6 * massWord q 3 (r21a q * r21b q * r21a q) := by
  rw [massWord_e q hq h2]
  simp [mass2, trace2, y2, y11, zpow_neg]
  field_simp
  ring

/-- Framing consistency: the 2-strand unknot word `σ₁` has the 1-strand unknot mass `[2]`
(`(q²+1)/q`), so the 2-strand normalisation is the one `def:mass-identity` fixes. -/
theorem mass2_unknot (q : R) (hq : q ≠ 0) (h2 : q ^ 2 + 1 ≠ 0) :
    mass2 q 1 = (q ^ 2 + 1) / q := by
  simp [mass2, trace2, y2, y11]
  field_simp
  ring

/-- **`W` and `μ` share one link class.** The `W` slot word `σ₁⁴` (two strands) and the muon
word `σ₁⁴σ₂⁻¹` both close to `T(2,4)`, so the braid-class mass is equal. -/
theorem mass_W_eq_mu (q : R) (hq : q ≠ 0) (h2 : q ^ 2 + 1 ≠ 0) :
    mass2 q 4 = massWord q 3 (r21a q * r21a q * r21a q * r21a q * r21bInv q) := by
  rw [massWord_tau q hq h2]
  simp [mass2, trace2, y2, y11]
  field_simp
  ring

/-- **`Z` and `τ` share one link class.** The `Z` slot word `σ^6` (two strands) and the tau
word `σ₁⁶σ₂⁻¹` both close to `T(2,6)`: mass `(q²+1)(q⁴+1)(q⁸−q²+1)/q¹⁸`. -/
theorem mass_Z_eq_tau (q : R) (hq : q ≠ 0) (h2 : q ^ 2 + 1 ≠ 0) :
    mass2 q 6 = (q ^ 2 + 1) * (q ^ 4 + 1) * (q ^ 8 - q ^ 2 + 1) / q ^ 18 ∧
    massWord q 5 (r21a q * r21a q * r21a q * r21a q * r21a q * r21a q * r21bInv q) =
      (q ^ 2 + 1) * (q ^ 4 + 1) * (q ^ 8 - q ^ 2 + 1) / q ^ 18 := by
  constructor
  · simp [mass2, trace2, y2, y11]
    field_simp
    ring
  · simp [massWord, MassReadingForced.y3, MassReadingForced.y21, r21a, r21bInv_eq,
      Matrix.trace_fin_two]
    field_simp
    ring

end QOU.Observations.MesonElectronMassCoincidence
