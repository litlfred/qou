import Mathlib.Tactic
import Mathlib.LinearAlgebra.Matrix.NonsingularInverse

/-!
# The level weight `t = q²` is the KMS modular factor of the standard duality form

Bean `qou-h1e0`. Audit `docs/audits/2026-12-18-modular-level-weight.md`. Carl 17:09Z: "can we derive the link?"
(the link between the Convention D level weight and a Boltzmann factor `e^{−βΔ}`).

The corpus KMS clock (`maximal-torus-kms-csco-and-sl3-modular`, after Woronowicz 1987) takes the rigid duality form
`E = [[0, 1], [−q⁻¹, 0]]` on the two-state fibre (hole, particle) and the modular operator `M_E = E⁻¹·Eᵀ`.

* `modular_operator_std` (proved): `M_E = diag(−q, −q⁻¹)`. The ratio of its two eigenvalues is `q²`.
* `kms_density` (proved): a state whose hole and particle weights stand in the modular ratio, `w₁ = q²·w₀`, has
  particle density `ρ` with `ρ·(1 + q²) = q²` — the Convention D stationary density (`rem:exclusion-forces-convention-d`),
  which is the Fermi–Dirac occupation at fugacity `q²`.
* `equidistant_levels` (proved): weights `wₖ = t^k` step by the constant factor `t` between neighbouring levels.

So, in modular units (`β = 1` for the modular flow), one level step costs `Δ = −ln t = −2 ln q` (the logarithm is only
a label here). The energy unit that turns the modular flow into MeV is not derived. Ring-first; no measured value.
-/

namespace QOU.Nuclear.ModularLevelWeight

open Matrix

variable {R : Type*} [Field R]

/-- The standard rigid duality form on the hole/particle fibre. -/
def Estd (q : R) : Matrix (Fin 2) (Fin 2) R := !![0, 1; -q⁻¹, 0]

/-- Its inverse, written out. -/
def EstdInv (q : R) : Matrix (Fin 2) (Fin 2) R := !![0, -q; 1, 0]

theorem estd_mul_inv {q : R} (hq : q ≠ 0) : Estd q * EstdInv q = 1 := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [Estd, EstdInv, Matrix.mul_apply, Fin.sum_univ_two, hq]

/-- **Modular operator.** `E⁻¹·Eᵀ = diag(−q, −q⁻¹)`. -/
theorem modular_operator_std (q : R) : EstdInv q * (Estd q)ᵀ = !![-q, 0; 0, -q⁻¹] := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [Estd, EstdInv, Matrix.mul_apply, Fin.sum_univ_two]

/-- The two modular eigenvalues stand in the ratio `q²`: `(−q⁻¹)·q² = −q` for `q ≠ 0`. -/
theorem modular_ratio {q : R} (hq : q ≠ 0) : (-q⁻¹) * q ^ 2 = -q := by
  field_simp

/-- **KMS density.** Hole weight `w₀`, particle weight `w₁ = t·w₀`, density `ρ = w₁/(w₀ + w₁)` written
`ρ·(w₀ + w₁) = w₁`: then `ρ·(1 + t) = t` when `w₀ ≠ 0`. At `t = q²` this is Convention D's `ρ = q²/(1 + q²)`. -/
theorem kms_density {w₀ w₁ t ρ : R} (hw : w₀ ≠ 0) (h1 : w₁ = t * w₀) (hρ : ρ * (w₀ + w₁) = w₁) :
    ρ * (1 + t) = t := by
  rw [h1] at hρ
  have : (ρ * (1 + t) - t) * w₀ = 0 := by linear_combination hρ
  exact sub_eq_zero.mp ((mul_eq_zero.mp this).resolve_right hw)

/-- **Equidistant levels.** Weights `t^k` step by the constant factor `t`. -/
theorem equidistant_levels (t : R) (k : ℕ) : t ^ (k + 1) = t * t ^ k := by ring

end QOU.Nuclear.ModularLevelWeight
