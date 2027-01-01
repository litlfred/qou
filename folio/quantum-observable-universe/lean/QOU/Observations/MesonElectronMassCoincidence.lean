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

variable {R : Type*} [CommRing R]

/-- 2-strand Ocneanu weights on the blocks `(2)` and `(1,1)` (`/` as `Ring.inverse`). -/
noncomputable def y2 (q : R) : R := (q ^ 4 + q ^ 2 + 1) * Ring.inverse ((q ^ 2 + 1) ^ 2)
noncomputable def y11 (q : R) : R := q ^ 2 * Ring.inverse ((q ^ 2 + 1) ^ 2)

/-- Normalised 2-strand trace of `σ₁^w` (`ρ(σ₁) = q` on `(2)`, `−q⁻¹` on `(1,1)`), for a unit `q : Rˣ`. -/
noncomputable def trace2 (q : Rˣ) (w : ℤ) : R :=
  y2 (q : R) * ((q ^ w : Rˣ) : R) + y11 (q : R) * (((-q⁻¹) ^ w : Rˣ) : R)

/-- 3-strand trace of an element of `H₂ ⊂ H₃` given by `σ₁^w` (`σ₁ ↦ q` on `(3)`, `r21aR` on
`(2,1)`), for `w = 0, 1, 2`. -/
theorem trace2_restricts (q : Rˣ) :
    trace2 q 0 = MassReadingForced.y3 (q : R) * 1 +
      MassReadingForced.y21 (q : R) * (1 : Matrix (Fin 2) (Fin 2) R).trace ∧
    trace2 q 1 = MassReadingForced.y3 (q : R) * (q : R) +
      MassReadingForced.y21 (q : R) * (r21aR (q : R)).trace ∧
    trace2 q 2 = MassReadingForced.y3 (q : R) * (q : R) ^ 2 +
      MassReadingForced.y21 (q : R) * (r21aR (q : R) * r21aR (q : R)).trace := by
  refine ⟨?_, ?_, ?_⟩ <;>
  · simp [trace2, y2, y11, MassReadingForced.y3, MassReadingForced.y21, r21aR, r21aQ,
      Matrix.trace_fin_two]
    ring

/-- Framing-corrected 2-strand mass of `σ₁^w`: `[2]² q^{−2w} tr₂(σ₁^w)`. -/
noncomputable def mass2 (q : Rˣ) (w : ℤ) : R :=
  ((q : R) + ((q⁻¹ : Rˣ) : R)) ^ 2 * (((q ^ (2 * w))⁻¹ : Rˣ) : R) * trace2 q w

private theorem mass2_factored (q : Rˣ) (h2 : IsUnit ((q : R) ^ 2 + 1)) (w : ℤ) :
    mass2 q w = ((q⁻¹ : Rˣ) : R) ^ 2 * (((q ^ (2 * w))⁻¹ : Rˣ) : R) *
      (((q : R) ^ 4 + (q : R) ^ 2 + 1) * ((q ^ w : Rˣ) : R) +
        (q : R) ^ 2 * (((-q⁻¹) ^ w : Rˣ) : R)) := by
  have eq1 : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  have e2 := Ring.mul_inverse_cancel _ h2
  unfold mass2 trace2 y2 y11
  rw [← Ring.inverse_pow ((q : R) ^ 2 + 1) 2]
  have hqplus : (q : R) + ((q⁻¹ : Rˣ) : R) = ((q : R) ^ 2 + 1) * ((q⁻¹ : Rˣ) : R) := by
    linear_combination -(q : R) * eq1
  rw [hqplus, mul_pow]
  set i2 := Ring.inverse ((q : R) ^ 2 + 1)
  have hc : ((q : R) ^ 2 + 1) ^ 2 * i2 ^ 2 = 1 := by
    linear_combination (((q : R) ^ 2 + 1) * i2 + 1) * e2
  calc ((q : R) ^ 2 + 1) ^ 2 * ((q⁻¹ : Rˣ) : R) ^ 2 * (((q ^ (2 * w))⁻¹ : Rˣ) : R) *
        (((q : R) ^ 4 + (q : R) ^ 2 + 1) * i2 ^ 2 * ((q ^ w : Rˣ) : R) +
          (q : R) ^ 2 * i2 ^ 2 * (((-q⁻¹) ^ w : Rˣ) : R))
      = (((q : R) ^ 2 + 1) ^ 2 * i2 ^ 2) * (((q⁻¹ : Rˣ) : R) ^ 2 * (((q ^ (2 * w))⁻¹ : Rˣ) : R) *
          (((q : R) ^ 4 + (q : R) ^ 2 + 1) * ((q ^ w : Rˣ) : R) +
            (q : R) ^ 2 * (((-q⁻¹) ^ w : Rˣ) : R))) := by ring
    _ = _ := by rw [hc, one_mul]

/-- **The Hopf meson weighs what the electron weighs.** -/
theorem mass_meson_eq_electron (q : Rˣ) (h2 : IsUnit ((q : R) ^ 2 + 1)) :
    mass2 q 2 = massWord (q : R) 3 (r21aR (q : R) * r21bR (q : R) * r21aR (q : R)) := by
  rw [massWord_e (q : R) q.isUnit h2, mass2_factored q h2 2,
    ← Ring.inverse_pow (q : R) 6, Ring.inverse_unit q]
  have eq1 : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  have h1 : (((q ^ (2 * (2 : ℤ)))⁻¹ : Rˣ) : R) = ((q⁻¹ : Rˣ) : R) ^ 4 := by
    rw [show (2 * (2 : ℤ) : ℤ) = (4 : ℕ) by rfl, zpow_natCast, ← inv_pow]; simp
  have h2' : ((q ^ (2 : ℤ) : Rˣ) : R) = (q : R) ^ 2 := by simp
  have h3 : (((-q⁻¹) ^ (2 : ℤ) : Rˣ) : R) = ((q⁻¹ : Rˣ) : R) ^ 2 := by
    rw [show (2 : ℤ) = (2 : ℕ) by rfl, zpow_natCast]; simp
  rw [h1, h2', h3]
  grind

/-- The mirror meson `σ₁⁻²` differs from the electron by the unit `q⁶`. -/
theorem mass_antimeson (q : Rˣ) (h2 : IsUnit ((q : R) ^ 2 + 1)) :
    mass2 q (-2) = (q : R) ^ 6 * massWord (q : R) 3 (r21aR (q : R) * r21bR (q : R) * r21aR (q : R)) := by
  rw [massWord_e (q : R) q.isUnit h2, mass2_factored q h2 (-2),
    ← Ring.inverse_pow (q : R) 6, Ring.inverse_unit q]
  have eq1 : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  have h1 : (((q ^ (2 * (-2 : ℤ)))⁻¹ : Rˣ) : R) = (q : R) ^ 4 := by
    rw [show (2 * (-2 : ℤ) : ℤ) = -(4 : ℕ) by rfl, zpow_neg, inv_inv, zpow_natCast]; simp
  have h2' : ((q ^ (-2 : ℤ) : Rˣ) : R) = ((q⁻¹ : Rˣ) : R) ^ 2 := by
    rw [show (-2 : ℤ) = -(2 : ℕ) by rfl, zpow_neg, zpow_natCast, ← inv_pow]; simp
  have h3 : (((-q⁻¹) ^ (-2 : ℤ) : Rˣ) : R) = (q : R) ^ 2 := by
    have hinv : ((-q⁻¹ : Rˣ)⁻¹) = -q := by
      apply inv_eq_of_mul_eq_one_right
      ext
      rw [Units.val_mul, Units.val_neg, Units.val_neg, neg_mul_neg, Units.inv_mul, Units.val_one]
    rw [show (-2 : ℤ) = -(2 : ℕ) by rfl, zpow_neg, zpow_natCast, ← inv_pow, hinv]
    simp
  rw [h1, h2', h3]
  grind

/-- Framing consistency: the 2-strand unknot word `σ₁` has the 1-strand unknot mass `[2]`
(`(q²+1)/q`), so the 2-strand normalisation is the one `def:mass-identity` fixes. -/
theorem mass2_unknot (q : Rˣ) (h2 : IsUnit ((q : R) ^ 2 + 1)) :
    mass2 q 1 = ((q : R) ^ 2 + 1) * ((q⁻¹ : Rˣ) : R) := by
  rw [mass2_factored q h2 1]
  have eq1 : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  have h1 : (((q ^ (2 * (1 : ℤ)))⁻¹ : Rˣ) : R) = ((q⁻¹ : Rˣ) : R) ^ 2 := by
    rw [show (2 * (1 : ℤ) : ℤ) = (2 : ℕ) by rfl, zpow_natCast, ← inv_pow]; simp
  have h2' : ((q ^ (1 : ℤ) : Rˣ) : R) = (q : R) := by simp
  have h3 : (((-q⁻¹) ^ (1 : ℤ) : Rˣ) : R) = -((q⁻¹ : Rˣ) : R) := by simp
  rw [h1, h2', h3]
  grind

/-- **`W` and `μ` share one link class.** The `W` slot word `σ₁⁴` (two strands) and the muon
word `σ₁⁴σ₂⁻¹` both close to `T(2,4)`, so the braid-class mass is equal. -/
theorem mass_W_eq_mu (q : Rˣ) (h2 : IsUnit ((q : R) ^ 2 + 1)) :
    mass2 q 4 = massWord (q : R) 3
      (r21aR (q : R) * r21aR (q : R) * r21aR (q : R) * r21aR (q : R) * r21bInv (q : R)) := by
  rw [massWord_tau (q : R) q.isUnit h2, mass2_factored q h2 4,
    ← Ring.inverse_pow (q : R) 12, Ring.inverse_unit q]
  have eq1 : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  have h1 : (((q ^ (2 * (4 : ℤ)))⁻¹ : Rˣ) : R) = ((q⁻¹ : Rˣ) : R) ^ 8 := by
    rw [show (2 * (4 : ℤ) : ℤ) = (8 : ℕ) by rfl, zpow_natCast, ← inv_pow]; simp
  have h2' : ((q ^ (4 : ℤ) : Rˣ) : R) = (q : R) ^ 4 := by
    rw [show (4 : ℤ) = (4 : ℕ) by rfl, zpow_natCast]; simp
  have h3 : (((-q⁻¹) ^ (4 : ℤ) : Rˣ) : R) = ((q⁻¹ : Rˣ) : R) ^ 4 := by
    rw [show (4 : ℤ) = (4 : ℕ) by rfl, zpow_natCast]; simp; ring
  rw [h1, h2', h3]
  grind

/-- **`Z` and `τ` share one link class.** The `Z` slot word `σ^6` (two strands) and the tau
word `σ₁⁶σ₂⁻¹` both close to `T(2,6)`: mass `(q²+1)(q⁴+1)(q⁸−q²+1)/q¹⁸`. -/
theorem mass_Z_eq_tau (q : Rˣ) (h2 : IsUnit ((q : R) ^ 2 + 1)) :
    mass2 q 6 = ((q : R) ^ 2 + 1) * ((q : R) ^ 4 + 1) * ((q : R) ^ 8 - (q : R) ^ 2 + 1) *
      Ring.inverse ((q : R) ^ 18) ∧
    massWord (q : R) 5
      (r21aR (q : R) * r21aR (q : R) * r21aR (q : R) * r21aR (q : R) *
        r21aR (q : R) * r21aR (q : R) * r21bInv (q : R)) =
      ((q : R) ^ 2 + 1) * ((q : R) ^ 4 + 1) * ((q : R) ^ 8 - (q : R) ^ 2 + 1) *
        Ring.inverse ((q : R) ^ 18) := by
  have eq1 : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  constructor
  · rw [mass2_factored q h2 6, ← Ring.inverse_pow (q : R) 18, Ring.inverse_unit q]
    have h1 : (((q ^ (2 * (6 : ℤ)))⁻¹ : Rˣ) : R) = ((q⁻¹ : Rˣ) : R) ^ 12 := by
      rw [show (2 * (6 : ℤ) : ℤ) = (12 : ℕ) by rfl, zpow_natCast, ← inv_pow]; simp
    have h2' : ((q ^ (6 : ℤ) : Rˣ) : R) = (q : R) ^ 6 := by
      rw [show (6 : ℤ) = (6 : ℕ) by rfl, zpow_natCast]; simp
    have h3 : (((-q⁻¹) ^ (6 : ℤ) : Rˣ) : R) = ((q⁻¹ : Rˣ) : R) ^ 6 := by
      rw [show (6 : ℤ) = (6 : ℕ) by rfl, zpow_natCast]; simp; ring
    rw [h1, h2', h3]
    grind
  · rw [massWord_eq_factored (q : R) q.isUnit h2, ← Ring.inverse_pow (q : R) 18,
      Ring.inverse_unit q]
    have htr : (r21aR (q : R) * r21aR (q : R) * r21aR (q : R) * r21aR (q : R) *
        r21aR (q : R) * r21aR (q : R) * r21bInv (q : R)).trace =
        ((q⁻¹ : Rˣ) : R) ^ 7 - (q : R) ^ 7 + (q : R) ^ 5 - (q : R) ^ 3 + (q : R) -
          ((q⁻¹ : Rˣ) : R) + ((q⁻¹ : Rˣ) : R) ^ 3 - ((q⁻¹ : Rˣ) : R) ^ 5 := by
      simp [r21aR, r21aQ, r21bInv_eq, Matrix.trace_fin_two]
      grind
    rw [htr]
    grind

end QOU.Observations.MesonElectronMassCoincidence
