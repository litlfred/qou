/-
# Which reading is the mass? What `def:mass-identity` forces for the least-trace ladder

Thread "Derive the electron's categorical weight" (2026-11-28). Owner ruling "Derive the reading
first" (PR #9853), then the recommended card "Derive the reading from the axioms".
Audit: `docs/audits/2026-11-27-electron-categorical-weight.md` §18.

`def:mass-identity` (mass-endomorphism/mass-identity.md) already fixes the three choices left
open in §16–§17:

1. **Colour.** The Hecke/Temperley–Lieb model acts on `V^{⊗n}` with `V = R²` (Jimbo's R-matrix),
   so the colour is `N = 2`. No other colour appears in the definition.
2. **Reading.** The mass is a ring element `∫_A ρ(β) ∈ ℚ(q)`, framing-corrected to
   `[2]ⁿ q^{−2w} ∫_A ρ(β)`. A comparison applies one ring homomorphism `φ` and then `|·|`. The
   growth `(2π/N) log|c_N|` along the family `N → ∞` at `ζ_N` is not `|φ(m)|` for any single
   ring element `m`, so it is not the mass under the current definition.
3. **Cycle.** The mass is read on braid classes (conjugation and both stabilisations). The axis
   is not part of the class of `β`: `closure(β) ∪ A` is the class of the 4-braid
   `β σ₃σ₂σ₁σ₁σ₂σ₃`, which is a different cycle.

This file computes the forced reading in the convention-D Hecke model, over any field:
* `massWord_e`, `massWord_mu`: `m(σ₁σ₂σ₁) = m(σ₁²σ₂⁻¹) = (q² + 1)(q⁴ + 1)/q⁶ = [4]/q³`.
  Both braids close to the Hopf link, so the definition gives **equal masses** (`mass_mu_eq_e`).
* `massWord_tau`: `m(σ₁⁴σ₂⁻¹) = (q² + 1)(q⁸ + q⁴ − q² + 1)/q¹²`, the class of `σ₁⁴` (the
  `(2,4)` torus link).
So under the definition as it stands, the least-trace ladder cannot give `e` and `μ` different
masses. Separating them needs either other words (other braid classes) or a change of the
definition (axis in the cycle, or the `ζ_N` growth as the reading), and that change needs the
owner's own tap. No measured value enters.
-/
import QOU.Nuclear.WeightSpaceMarkov
import Mathlib.Tactic

namespace QOU.Observations.MassReadingForced

open QOU.QBeta.WeightSpaceMarkov

variable {R : Type*} [CommRing R]

/-- `σ₂⁻¹` on the 2-dimensional block: `ρ(σ₂)⁻¹ = ρ(σ₂) − (q − q⁻¹)` (`q⁻¹` as `Ring.inverse q`). -/
noncomputable def r21bInv (q : R) : Matrix (Fin 2) (Fin 2) R :=
  r21bR q - (q - Ring.inverse q) • 1

theorem r21bInv_eq (q : R) : r21bInv q = !![-q, 0; 1, Ring.inverse q] := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [r21bR, r21bQ, r21bInv]; ring

theorem r21bInv_mul (q : R) (hq : IsUnit q) : r21bR q * r21bInv q = 1 := by
  rw [r21bInv_eq]
  have eq1 := Ring.mul_inverse_cancel q hq
  ext i j
  fin_cases i <;> fin_cases j <;> simp [r21bR, r21bQ] <;> linear_combination eq1

/-- Convention-D Ocneanu weights on the blocks `(3)` and `(2,1)` (`/` as `Ring.inverse`). -/
noncomputable def y3 (q : R) : R := (q ^ 4 + 1) * Ring.inverse ((q ^ 2 + 1) ^ 2)
noncomputable def y21 (q : R) : R := q ^ 2 * Ring.inverse ((q ^ 2 + 1) ^ 2)

/-- Framing-corrected 3-strand mass (`def:mass-identity`): `[2]³ q^{−2w} (y₃ q^w + y₂₁ tr M)`,
with `w` the writhe and `M` the image of the braid on the `(2,1)` block. -/
noncomputable def massWord (q : R) (w : ℕ) (M : Matrix (Fin 2) (Fin 2) R) : R :=
  (q + Ring.inverse q) ^ 3 * Ring.inverse (q ^ (2 * w)) * (y3 q * q ^ w + y21 q * M.trace)

/-- Factored form of `massWord` once `q` and `q² + 1` are units: cancels `(q² + 1)²`. -/
theorem massWord_eq_factored (q : R) (hq : IsUnit q) (h2 : IsUnit (q ^ 2 + 1))
    (w : ℕ) (M) :
    massWord q w M =
      (q ^ 2 + 1) * Ring.inverse q ^ (2 * w + 3) * ((q ^ 4 + 1) * q ^ w + q ^ 2 * M.trace) := by
  have eq1 := Ring.mul_inverse_cancel q hq
  have e2 := Ring.mul_inverse_cancel _ h2
  unfold massWord y3 y21
  rw [← Ring.inverse_pow q (2 * w), ← Ring.inverse_pow (q ^ 2 + 1) 2, pow_add]
  have hqplus : q + Ring.inverse q = (q ^ 2 + 1) * Ring.inverse q := by linear_combination -q * eq1
  rw [hqplus, mul_pow]
  set qi := Ring.inverse q
  set i2 := Ring.inverse (q ^ 2 + 1)
  have hc : (q ^ 2 + 1) ^ 3 * i2 ^ 2 = q ^ 2 + 1 := by
    linear_combination ((q ^ 2 + 1) ^ 2 * i2 + (q ^ 2 + 1)) * e2
  calc (q ^ 2 + 1) ^ 3 * qi ^ 3 * qi ^ (2 * w) *
        ((q ^ 4 + 1) * i2 ^ 2 * q ^ w + q ^ 2 * i2 ^ 2 * M.trace)
      = ((q ^ 2 + 1) ^ 3 * i2 ^ 2) * (qi ^ (2 * w) * qi ^ 3) *
        ((q ^ 4 + 1) * q ^ w + q ^ 2 * M.trace) := by ring
    _ = (q ^ 2 + 1) * (qi ^ (2 * w) * qi ^ 3) * ((q ^ 4 + 1) * q ^ w + q ^ 2 * M.trace) := by
        rw [hc]

/-- `e = σ₁σ₂σ₁`. -/
theorem massWord_e (q : R) (hq : IsUnit q) (h2 : IsUnit (q ^ 2 + 1)) :
    massWord q 3 (r21aR q * r21bR q * r21aR q) =
      (q ^ 2 + 1) * (q ^ 4 + 1) * Ring.inverse (q ^ 6) := by
  rw [massWord_eq_factored q hq h2, ← Ring.inverse_pow q 6]
  have eq1 := Ring.mul_inverse_cancel q hq
  have htr : (r21aR q * r21bR q * r21aR q).trace = 0 := by
    simp [r21aR, r21aQ, r21bR, r21bQ, Matrix.trace_fin_two]
    linear_combination (-q + Ring.inverse q) * eq1
  rw [htr, mul_zero, add_zero]
  set qi := Ring.inverse q
  linear_combination ((q ^ 2 + 1) * (q ^ 4 + 1) * qi ^ 6 * ((q * qi) ^ 2 + q * qi + 1)) * eq1

/-- `μ = σ₁²σ₂⁻¹`. -/
theorem massWord_mu (q : R) (hq : IsUnit q) (h2 : IsUnit (q ^ 2 + 1)) :
    massWord q 1 (r21aR q * r21aR q * r21bInv q) =
      (q ^ 2 + 1) * (q ^ 4 + 1) * Ring.inverse (q ^ 6) := by
  rw [massWord_eq_factored q hq h2, ← Ring.inverse_pow q 6]
  have eq1 := Ring.mul_inverse_cancel q hq
  have htr : (r21aR q * r21aR q * r21bInv q).trace =
      Ring.inverse q ^ 3 - Ring.inverse q + q - q ^ 3 := by
    simp [r21aR, r21aQ, r21bInv_eq, Matrix.trace_fin_two]
    grind
  rw [htr]
  grind

/-- **The forced reading cannot separate `e` and `μ`**: equal braid-class masses. -/
theorem mass_mu_eq_e (q : R) (hq : IsUnit q) (h2 : IsUnit (q ^ 2 + 1)) :
    massWord q 1 (r21aR q * r21aR q * r21bInv q) =
      massWord q 3 (r21aR q * r21bR q * r21aR q) := by
  rw [massWord_e q hq h2, massWord_mu q hq h2]

/-- `τ = σ₁⁴σ₂⁻¹`, the class of the `(2,4)` torus link. -/
theorem massWord_tau (q : R) (hq : IsUnit q) (h2 : IsUnit (q ^ 2 + 1)) :
    massWord q 3 (r21aR q * r21aR q * r21aR q * r21aR q * r21bInv q) =
      (q ^ 2 + 1) * (q ^ 8 + q ^ 4 - q ^ 2 + 1) * Ring.inverse (q ^ 12) := by
  rw [massWord_eq_factored q hq h2, ← Ring.inverse_pow q 12]
  have eq1 := Ring.mul_inverse_cancel q hq
  have htr : (r21aR q * r21aR q * r21aR q * r21aR q * r21bInv q).trace =
      Ring.inverse q ^ 5 - Ring.inverse q ^ 3 + Ring.inverse q - q + q ^ 3 - q ^ 5 := by
    simp [r21aR, r21aQ, r21bInv_eq, Matrix.trace_fin_two]
    grind
  rw [htr]
  grind

end QOU.Observations.MassReadingForced
