import Mathlib.Algebra.Field.Basic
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

Results (generic `[Field K]`, §7c):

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

variable {K : Type*} [Field K]

/-- Multiplication in `H₂(q)` on pairs `(a, b) = a + b σ`, with `σ² = 1 + h σ`. -/
def mul (h : K) (x y : K × K) : K × K :=
  (x.1 * y.1 + x.2 * y.2, x.1 * y.2 + x.2 * y.1 + x.2 * y.2 * h)

/-- The Markov trace with `tr 1 = 1`, `tr σ = z`. -/
def tr (z : K) (x : K × K) : K := x.1 + x.2 * z

/-- `h = q − q⁻¹`. -/
def hq (q : K) : K := QOU.Core.QStep.stepTwo q q⁻¹

/-- Convention-D Ocneanu parameter `z_D = q³/(q²+1)`. -/
def zD (q : K) : K := q ^ 3 / (q ^ 2 + 1)

/-- `σ⁻¹ = σ − h`. -/
def sigInv (q : K) : K × K := (-hq q, 1)

/-- Mixed crossing `½(σ + σ⁻¹) = σ − h/2`. -/
def mixed (q : K) : K × K := (-hq q / 2, 1)

theorem sig_mul_sigInv (q : K) : mul (hq q) (0, 1) (sigInv q) = (1, 0) := by
  simp only [mul, sigInv, Prod.mk.injEq]
  constructor <;> ring

theorem tr_piPlus (q : K) (hq0 : q ≠ 0) (hq2 : q ^ 2 + 1 ≠ 0) :
    tr (zD q) (mul (hq q) (0, 1) (0, 1)) = (q ^ 4 + 1) / (q ^ 2 + 1) := by
  simp only [tr, mul, zD, hq]
  field_simp
  ring

theorem tr_piMinus (q : K) (hq0 : q ≠ 0) (hq2 : q ^ 2 + 1 ≠ 0) :
    tr (zD q) (mul (hq q) (sigInv q) (sigInv q)) = (q ^ 4 + 1) / (q ^ 2 * (q ^ 2 + 1)) := by
  simp only [tr, mul, zD, hq, sigInv]
  field_simp
  ring

/-- `π⁰ = (σ − h/2)² = 1 + h²/4` is a scalar, so its trace does not depend on `z`. -/
theorem piZero_scalar (q : K) (h2 : (2 : K) ≠ 0) :
    mul (hq q) (mixed q) (mixed q) = (1 + hq q ^ 2 / 4, 0) := by
  have h4 : (4 : K) ≠ 0 := by
    rw [show (4 : K) = 2 * 2 by norm_num]; exact mul_ne_zero h2 h2
  simp only [mul, mixed, Prod.mk.injEq]
  constructor
  · field_simp
    ring
  · field_simp
    ring

theorem tr_piZero (q : K) (z : K) (hq0 : q ≠ 0) (h2 : (2 : K) ≠ 0) :
    tr z (mul (hq q) (mixed q) (mixed q)) = (q ^ 2 + 1) ^ 2 / (4 * q ^ 2) := by
  have h4 : (4 : K) ≠ 0 := by
    rw [show (4 : K) = 2 * 2 by norm_num]; exact mul_ne_zero h2 h2
  rw [piZero_scalar q h2]
  simp only [tr, hq]
  field_simp
  ring

/-- Bar acts on `z_D` as `z_D(q⁻¹) = z_D(q) − h`. -/
theorem zD_inv (q : K) (hq0 : q ≠ 0) (hq2 : q ^ 2 + 1 ≠ 0) :
    zD q⁻¹ = zD q - hq q := by
  have h' : (q⁻¹) ^ 2 + 1 ≠ 0 := by
    rw [inv_pow]
    intro h
    apply hq2
    have : q ^ 2 * ((q ^ 2)⁻¹ + 1) = 0 := by rw [h, mul_zero]
    rw [mul_add, mul_inv_cancel₀ (pow_ne_zero 2 hq0), mul_one] at this
    rw [add_comm]; exact this
  have hq2c : 1 + q ^ 2 ≠ 0 := by rwa [add_comm]
  simp only [zD, hq]
  field_simp
  ring

/-- Mirror equals bar on the pion traces: `tr π⁻ (q) = tr π⁺ (q⁻¹)`. -/
theorem tr_piMinus_eq_bar_piPlus (q : K) (hq0 : q ≠ 0) (hq2 : q ^ 2 + 1 ≠ 0)
    (hq2' : (q⁻¹) ^ 2 + 1 ≠ 0) :
    tr (zD q) (mul (hq q) (sigInv q) (sigInv q)) =
      tr (zD q⁻¹) (mul (hq q⁻¹) (0, 1) (0, 1)) := by
  have hq2c : 1 + q ^ 2 ≠ 0 := by rwa [add_comm]
  rw [tr_piMinus q hq0 hq2, tr_piPlus q⁻¹ (inv_ne_zero hq0) hq2']
  field_simp
  ring

/-- Gate G1: the convention-D trace separates `π⁺` from `π⁻`;
`tr π⁺ − tr π⁻ = (q² − 1)(q⁴ + 1)/(q²(q² + 1))`. -/
theorem tr_piPlus_sub_piMinus (q : K) (hq0 : q ≠ 0) (hq2 : q ^ 2 + 1 ≠ 0) :
    tr (zD q) (mul (hq q) (0, 1) (0, 1)) - tr (zD q) (mul (hq q) (sigInv q) (sigInv q)) =
      (q ^ 2 - 1) * (q ^ 4 + 1) / (q ^ 2 * (q ^ 2 + 1)) := by
  rw [tr_piPlus q hq0 hq2, tr_piMinus q hq0 hq2]
  field_simp

/-- The C-average of the charged traces: `½(tr π⁺ + tr π⁻) = (q⁴ + 1)/(2q²)`, bar-invariant. -/
theorem tr_C_average (q : K) (hq0 : q ≠ 0) (hq2 : q ^ 2 + 1 ≠ 0) (h2 : (2 : K) ≠ 0) :
    (tr (zD q) (mul (hq q) (0, 1) (0, 1)) + tr (zD q) (mul (hq q) (sigInv q) (sigInv q))) / 2 =
      (q ^ 4 + 1) / (2 * q ^ 2) := by
  rw [tr_piPlus q hq0 hq2, tr_piMinus q hq0 hq2]
  field_simp

theorem C_average_bar_invariant (q : K) (hq0 : q ≠ 0) :
    ((q⁻¹) ^ 4 + 1) / (2 * (q⁻¹) ^ 2) = (q ^ 4 + 1) / (2 * q ^ 2) := by
  by_cases h2 : (2 : K) = 0
  · simp [h2]
  field_simp
  ring

/-- **The C-average is forced.** On a `K`-module with an involution `C`, any linear reduction
`P` that is C-blind (`P (C f) = P f`) and fixes C-symmetric inputs (`C f = f → P f = f`) equals
`½(f + C f)`. -/
theorem reynolds_unique {M : Type*} [AddCommGroup M] [Module K M] (h2 : (2 : K) ≠ 0)
    (C P : M →ₗ[K] M) (hCC : ∀ f, C (C f) = f) (hPC : ∀ f, P (C f) = P f)
    (hfix : ∀ f, C f = f → P f = f) (f : M) :
    P f = (2 : K)⁻¹ • (f + C f) := by
  have hsym : C (f + C f) = f + C f := by rw [map_add, hCC, add_comm]
  have key := hfix _ hsym
  rw [map_add, hPC] at key
  rw [← key, ← two_smul K (P f), smul_smul, inv_mul_cancel₀ h2, one_smul]

end QOU.EightfoldWay.PionTypedCrossing
