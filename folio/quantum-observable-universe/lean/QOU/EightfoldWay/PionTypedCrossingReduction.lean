import Mathlib.Algebra.Field.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Algebra.Module.LinearMap.Defs
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring
import QOU.Core.QStep

/-!
# Pion words from the typed crossing operator: closed forms, mirror = bar, and the forced C-average

Formalise-first companion of `docs/audits/2026-12-01-pion-splitting-typed-crossing.md`
(owner rule 2026-12-01: "formalize first.... only reduce fittings from here on out.. do not add").

Nothing here adds a definition to the model. It proves what the existing
`def:typed-crossing-operator` (u–u ↦ σ, d–d ↦ σ⁻¹, mixed ↦ ½(σ + σ⁻¹)) and the convention-D
Markov trace on `H₂(q)` (`tr 1 = 1`, `tr σ = z_D = q³/(q²+1)`) already imply for the two-crossing
meson words.

* `H₂(q)` element `a + b·σ` is a pair `(a, b)`; `σ² = 1 + h·σ`, `h = q − q⁻¹`.
* `piPlus = σ²`, `piMinus = (σ⁻¹)²`, `piZero = (½(σ + σ⁻¹))²`.

Results (generic commutative ring `K`, `q` and the denominators units, §7c):

1. closed forms of the three traces;
2. `zD_inv`: `z_D(q⁻¹) = z_D(q) − h`, hence `tr π⁻ (q) = tr π⁺ (q⁻¹)`: on these words, mirror (C)
   acts on traces as the bar involution `q ↦ q⁻¹`;
3. `tr π⁺ ≠ tr π⁻` unless `q⁴ = 1` (the convention-D trace is not C-symmetric: gate G1 fails);
4. `reynolds_unique`: any linear reduction `P` that is C-blind (`P ∘ C = P`) and leaves
   C-symmetric inputs unchanged is the C-average `½(f + C f)`. So the C-average is not a new
   choice once those two properties are required. The two properties themselves are the
   (reported) premise.
-/

namespace QOU.EightfoldWay.PionTypedCrossing

variable {K : Type*} [CommRing K]

private theorem inverse_eq_of_mul_eq_one {a b : K} (h : a * b = 1) : Ring.inverse a = b :=
  Ring.inverse_unit (⟨a, b, h, by rw [mul_comm]; exact h⟩ : Kˣ)

/-- Multiplication in `H₂(q)` on pairs `(a, b) = a + b σ`, with `σ² = 1 + h σ`. -/
def mul (h : K) (x y : K × K) : K × K :=
  (x.1 * y.1 + x.2 * y.2, x.1 * y.2 + x.2 * y.1 + x.2 * y.2 * h)

/-- The Markov trace with `tr 1 = 1`, `tr σ = z`. -/
def tr (z : K) (x : K × K) : K := x.1 + x.2 * z

/-- `h = q − q⁻¹`. -/
noncomputable def hq (q : K) : K := QOU.Core.QStep.stepTwo q (Ring.inverse q)

/-- Convention-D Ocneanu parameter `z_D = q³/(q²+1)`. -/
noncomputable def zD (q : K) : K := q ^ 3 * Ring.inverse (q ^ 2 + 1)

/-- `σ⁻¹ = σ − h`. -/
noncomputable def sigInv (q : K) : K × K := (-hq q, 1)

/-- Mixed crossing `½(σ + σ⁻¹) = σ − h/2`. -/
noncomputable def mixed (q : K) : K × K := (-hq q * Ring.inverse 2, 1)

theorem sig_mul_sigInv (q : K) : mul (hq q) (0, 1) (sigInv q) = (1, 0) := by
  simp only [mul, sigInv, Prod.mk.injEq]
  constructor <;> ring

theorem tr_piPlus (q : K) (hq0 : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    tr (zD q) (mul (hq q) (0, 1) (0, 1)) = (q ^ 4 + 1) * Ring.inverse (q ^ 2 + 1) := by
  have e1 := Ring.mul_inverse_cancel _ hq0
  have eA := Ring.mul_inverse_cancel _ hq2
  simp only [tr, mul, zD, hq, QOU.Core.QStep.stepTwo]
  linear_combination (-(Ring.inverse (q ^ 2 + 1))*q^2) * e1 + (-1) * eA

theorem tr_piMinus (q : K) (hq0 : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    tr (zD q) (mul (hq q) (sigInv q) (sigInv q)) =
      (q ^ 4 + 1) * Ring.inverse (q ^ 2 * (q ^ 2 + 1)) := by
  have e1 := Ring.mul_inverse_cancel _ hq0
  have eA := Ring.mul_inverse_cancel _ hq2
  simp only [tr, mul, zD, hq, sigInv, QOU.Core.QStep.stepTwo, Ring.mul_inverse_rev,
    ← Ring.inverse_pow]
  linear_combination (-(Ring.inverse q)*(Ring.inverse (q ^ 2 + 1))*q^3 +
      (Ring.inverse q)*(Ring.inverse (q ^ 2 + 1))*q + (Ring.inverse (q ^ 2 + 1)) - 2) * e1 +
      (-(Ring.inverse q)^2 - q^2 + 1) * eA

/-- `π⁰ = (σ − h/2)² = 1 + h²/4` is a scalar, so its trace does not depend on `z`. -/
theorem piZero_scalar (q : K) (h2 : IsUnit (2 : K)) :
    mul (hq q) (mixed q) (mixed q) = (1 + hq q ^ 2 * Ring.inverse 4, 0) := by
  have e2 := Ring.mul_inverse_cancel _ h2
  have hi4 : Ring.inverse (4 : K) = Ring.inverse 2 ^ 2 :=
    inverse_eq_of_mul_eq_one (by linear_combination (2 * Ring.inverse (2 : K) + 1) * e2)
  simp only [mul, mixed, Prod.mk.injEq, hi4]
  constructor
  · ring
  · linear_combination (-hq q) * e2

theorem tr_piZero (q : K) (z : K) (hq0 : IsUnit q) (h2 : IsUnit (2 : K)) :
    tr z (mul (hq q) (mixed q) (mixed q)) = (q ^ 2 + 1) ^ 2 * Ring.inverse (4 * q ^ 2) := by
  have e1 := Ring.mul_inverse_cancel _ hq0
  have e2 := Ring.mul_inverse_cancel _ h2
  have hi4 : Ring.inverse (4 : K) = Ring.inverse 2 ^ 2 :=
    inverse_eq_of_mul_eq_one (by linear_combination (2 * Ring.inverse (2 : K) + 1) * e2)
  rw [piZero_scalar q h2]
  simp only [tr, hq, QOU.Core.QStep.stepTwo, Ring.mul_inverse_rev, ← Ring.inverse_pow, hi4]
  linear_combination (-(Ring.inverse 2)^2*(Ring.inverse q)*q^3 - 2*(Ring.inverse 2)^2*(Ring.inverse q)*q - (Ring.inverse 2)^2*q^2 - 4*(Ring.inverse 2)^2) * e1 +
      (-2*(Ring.inverse 2) - 1) * e2

/-- `(q⁻¹)⁻¹ = q` for a unit `q`. -/
theorem inverse_inverse (q : K) (hq0 : IsUnit q) : Ring.inverse (Ring.inverse q) = q :=
  inverse_eq_of_mul_eq_one (by rw [mul_comm]; exact Ring.mul_inverse_cancel _ hq0)

/-- Bar acts on `z_D` as `z_D(q⁻¹) = z_D(q) − h`. -/
theorem zD_inv (q : K) (hq0 : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    zD (Ring.inverse q) = zD q - hq q := by
  have e1 := Ring.mul_inverse_cancel _ hq0
  have eA := Ring.mul_inverse_cancel _ hq2
  have hi : Ring.inverse (Ring.inverse q ^ 2 + 1) = q ^ 2 * Ring.inverse (q ^ 2 + 1) :=
    inverse_eq_of_mul_eq_one <| by
      linear_combination ((Ring.inverse q)*(Ring.inverse (q ^ 2 + 1))*q + (Ring.inverse (q ^ 2 +
          1))) * e1 + (1) * eA
  simp only [zD, hq, QOU.Core.QStep.stepTwo, hi]
  linear_combination ((Ring.inverse q)^2*(Ring.inverse (q ^ 2 + 1))*q +
      (Ring.inverse q)*(Ring.inverse (q ^ 2 + 1)) - (Ring.inverse (q ^ 2 + 1))*q) * e1 +
      ((Ring.inverse q) - q) * eA

/-- Mirror equals bar on the pion traces: `tr π⁻ (q) = tr π⁺ (q⁻¹)`. -/
theorem tr_piMinus_eq_bar_piPlus (q : K) (hq0 : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1))
    (hq2' : IsUnit (Ring.inverse q ^ 2 + 1)) :
    tr (zD q) (mul (hq q) (sigInv q) (sigInv q)) =
      tr (zD (Ring.inverse q)) (mul (hq (Ring.inverse q)) (0, 1) (0, 1)) := by
  have e1 := Ring.mul_inverse_cancel _ hq0
  have eA := Ring.mul_inverse_cancel _ hq2
  have eA' := Ring.mul_inverse_cancel _ hq2'
  have hiu : IsUnit (Ring.inverse q) := by
    rw [← hq0.unit_spec, Ring.inverse_unit]; exact Units.isUnit _
  rw [tr_piMinus q hq0 hq2, tr_piPlus _ hiu hq2']
  simp only [Ring.mul_inverse_rev, ← Ring.inverse_pow]
  linear_combination (2*(Ring.inverse q)*(Ring.inverse (q ^ 2 +
      1))*(Ring.inverse (Ring.inverse q ^ 2 + 1))*q + (Ring.inverse q)*(Ring.inverse (q ^ 2 +
      1))*q^3 - (Ring.inverse q)*(Ring.inverse (q ^ 2 + 1))*q + 2*(Ring.inverse (q ^ 2 +
      1))*(Ring.inverse (Ring.inverse q ^ 2 + 1)) + (Ring.inverse (q ^ 2 +
      1))*q^2 - (Ring.inverse (q ^ 2 + 1))) * e1 +
      (-2*(Ring.inverse q)^2*(Ring.inverse (Ring.inverse q ^ 2 + 1)) + (Ring.inverse q)^2 + 1) * eA +
      (-(Ring.inverse q)^2 + 2*(Ring.inverse (q ^ 2 + 1)) - 1) * eA'

/-- Gate G1: the convention-D trace separates `π⁺` from `π⁻`;
`tr π⁺ − tr π⁻ = (q² − 1)(q⁴ + 1)/(q²(q² + 1))`. -/
theorem tr_piPlus_sub_piMinus (q : K) (hq0 : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    tr (zD q) (mul (hq q) (0, 1) (0, 1)) - tr (zD q) (mul (hq q) (sigInv q) (sigInv q)) =
      (q ^ 2 - 1) * (q ^ 4 + 1) * Ring.inverse (q ^ 2 * (q ^ 2 + 1)) := by
  have e1 := Ring.mul_inverse_cancel _ hq0
  have eA := Ring.mul_inverse_cancel _ hq2
  rw [tr_piPlus q hq0 hq2, tr_piMinus q hq0 hq2]
  simp only [Ring.mul_inverse_rev, ← Ring.inverse_pow]
  linear_combination (-(Ring.inverse q)*(Ring.inverse (q ^ 2 +
      1))*q^5 - (Ring.inverse q)*(Ring.inverse (q ^ 2 + 1))*q - (Ring.inverse (q ^ 2 +
      1))*q^4 - (Ring.inverse (q ^ 2 + 1))) * e1

/-- The C-average of the charged traces: `½(tr π⁺ + tr π⁻) = (q⁴ + 1)/(2q²)`, bar-invariant. -/
theorem tr_C_average (q : K) (hq0 : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) (h2 : IsUnit (2 : K)) :
    (tr (zD q) (mul (hq q) (0, 1) (0, 1)) + tr (zD q) (mul (hq q) (sigInv q) (sigInv q))) *
        Ring.inverse 2 = (q ^ 4 + 1) * Ring.inverse (2 * q ^ 2) := by
  have e1 := Ring.mul_inverse_cancel _ hq0
  have e2 := Ring.mul_inverse_cancel _ h2
  have eA := Ring.mul_inverse_cancel _ hq2
  rw [tr_piPlus q hq0 hq2, tr_piMinus q hq0 hq2]
  simp only [Ring.mul_inverse_rev, ← Ring.inverse_pow]
  linear_combination ((Ring.inverse 2)*(Ring.inverse q)*(Ring.inverse (q ^ 2 +
      1))*q^3 - (Ring.inverse 2)*(Ring.inverse q)*(Ring.inverse (q ^ 2 +
      1))*q - (Ring.inverse 2)*(Ring.inverse q)*q^3 + (Ring.inverse 2)*(Ring.inverse (q ^ 2 +
      1))*q^2 - (Ring.inverse 2)*(Ring.inverse (q ^ 2 + 1)) - (Ring.inverse 2)*q^2) * e1 +
      ((Ring.inverse 2)*(Ring.inverse q)^2 + (Ring.inverse 2)*q^2) * eA

theorem C_average_bar_invariant (q : K) (hq0 : IsUnit q) :
    (Ring.inverse q ^ 4 + 1) * Ring.inverse (2 * Ring.inverse q ^ 2) =
      (q ^ 4 + 1) * Ring.inverse (2 * q ^ 2) := by
  have e1 := Ring.mul_inverse_cancel _ hq0
  by_cases h2 : IsUnit (2 : K)
  · have e2 := Ring.mul_inverse_cancel _ h2
    have hi : Ring.inverse (Ring.inverse q ^ 2) = q ^ 2 :=
      inverse_eq_of_mul_eq_one (by linear_combination (q * Ring.inverse q + 1) * e1)
    simp only [Ring.mul_inverse_rev, ← Ring.inverse_pow, hi]
    linear_combination ((Ring.inverse 2)*(Ring.inverse q)^3*q +
        (Ring.inverse 2)*(Ring.inverse q)^2 - (Ring.inverse 2)*(Ring.inverse q)*q^3 - (Ring.inverse 2)*q^2) * e1
  · rw [Ring.inverse_non_unit _ (fun h => h2 (isUnit_of_mul_isUnit_left h)),
      Ring.inverse_non_unit _ (fun h => h2 (isUnit_of_mul_isUnit_left h)), mul_zero, mul_zero]

/-- **The C-average is forced.** On a `K`-module with an involution `C`, any linear reduction
`P` that is C-blind (`P (C f) = P f`) and fixes C-symmetric inputs (`C f = f → P f = f`) equals
`½(f + C f)`. -/
theorem reynolds_unique {M : Type*} [AddCommGroup M] [Module K M] (h2 : IsUnit (2 : K))
    (C P : M →ₗ[K] M) (hCC : ∀ f, C (C f) = f) (hPC : ∀ f, P (C f) = P f)
    (hfix : ∀ f, C f = f → P f = f) (f : M) :
    P f = Ring.inverse (2 : K) • (f + C f) := by
  have hsym : C (f + C f) = f + C f := by rw [map_add, hCC, add_comm]
  have key := hfix _ hsym
  rw [map_add, hPC] at key
  rw [← key, ← two_smul K (P f), smul_smul, mul_comm, Ring.mul_inverse_cancel _ h2, one_smul]

end QOU.EightfoldWay.PionTypedCrossing
