import QOU.BringsSurface.RewritingDictionary

/-!
# M_tower front F6b — the ribbon bond lemma at colour 1

Probe-side Lean for `computations/probes/mtower/f6b_framed_mass_probe.py` (epic `qou-mtwr`).
Not a content block.

Owner ruling 2026-11-30: the M_tower slot sum is carried on the **ribbon, raw** chart, i.e. the
blackboard-framed coloured trace `J^fr_k = [2]^{kn} W_k`. A single-crossing bond
`l = a σ + b σ⁻¹` between two pieces enters only through its twist weight
`β_k = a θ_k + b θ_k⁻¹`, `θ_k = q^{k(k+1)}`:

  `J^fr(X · l · Y) = J^fr(X) · J^fr(Y) · β_k / [k+1]`.

The probe checks this to `1e-69` for `k ≤ 2`. This file proves the `k = 1` case in the
abstract trace style of `QOU.Brings.Dictionary.cut_trace`. The trace factorises across the cut
(`cut_trace`), the bond letter has trace `a z_D + b z̄_D`, and `[2] z_D = q²`, `[2] z̄_D = q⁻²`
(the framing identities `framing_pos_stab` / `framing_neg_stab` of
`QOU.Observations.ElectronRingMassReading`). So `[2]·τ(l) = a q² + b q⁻² = β₁` with `θ₁ = q²`.

* `bond_twist_weight`: `[2]·(a z_D + b z̄_D) = a q² + b q⁻²`.
* `ribbon_bond_colour_one`: the bond lemma at `k = 1`.
* `bond_weights_distinct`: pp (`a = 1`) and nn (`b = 1`) weights differ when `q⁴ ≠ 1`.
-/

namespace QOU.SchurWeyl.MTowerF6b

open QOU.Brings.Dictionary

variable {K A : Type*} [Field K] [Ring A] [Algebra K A]

/-- Convention-D Markov parameters. -/
def zD (q : K) : K := q ^ 3 / (q ^ 2 + 1)
def zbarD (q : K) : K := 1 / (q * (q ^ 2 + 1))

/-- **Twist weight of a bond letter at colour 1.** -/
theorem bond_twist_weight (q a b : K) (hq : q ≠ 0) (h2 : q ^ 2 + 1 ≠ 0) :
    (q + q⁻¹) * (a * zD q + b * zbarD q) = a * q ^ 2 + b * q⁻¹ ^ 2 := by
  unfold zD zbarD
  field_simp

/-- **Ribbon bond lemma at colour 1.** `X` lives in the lower generator range `B`, the bond
letter times the upper piece `l * Y` in `C`; `E` is the Markov conditional expectation with
the hypotheses of `cut_trace`. The upper piece factorises from its bond letter (`hlY`, the same
cut one strand higher). Then the framed values multiply with the twist weight `β₁ / [2]`. -/
theorem ribbon_bond_colour_one (τ : A →ₗ[K] K) (E : A →ₗ[K] A) (B C : Subalgebra K A)
    (hτE : ∀ y, τ (E y) = τ y) (hmod : ∀ b ∈ B, ∀ y, E (b * y) = b * E y)
    (hC : ∀ c ∈ C, E c = τ c • (1 : A))
    (q a b : K) (hq : q ≠ 0) (h2 : q ^ 2 + 1 ≠ 0) (h2' : q + q⁻¹ ≠ 0)
    {X Y s s' : A} (hX : X ∈ B) (hlY : (a • s + b • s') * Y ∈ C)
    (hs : τ s = zD q) (hs' : τ s' = zbarD q)
    (hfac : τ ((a • s + b • s') * Y) = τ (a • s + b • s') * τ Y) (m n : ℕ) :
    (q + q⁻¹) ^ (m + n) * τ (X * ((a • s + b • s') * Y)) =
      ((q + q⁻¹) ^ m * τ X) * ((q + q⁻¹) ^ n * τ Y) * (a * q ^ 2 + b * q⁻¹ ^ 2) / (q + q⁻¹) := by
  rw [cut_trace τ E B C hτE hmod hC hX hlY, hfac, map_add, map_smul, map_smul, hs, hs',
    smul_eq_mul, smul_eq_mul, ← bond_twist_weight q a b hq h2, pow_add, mul_div_assoc,
    mul_div_cancel_left₀ _ h2']
  ring

/-- pp (`σ`) and nn (`σ⁻¹`) bonds give different weights when `q⁴ ≠ 1`. -/
theorem bond_weights_distinct (q : K) (hq : q ≠ 0) (h : q ^ 4 ≠ 1) :
    1 * q ^ 2 + 0 * q⁻¹ ^ 2 ≠ 0 * q ^ 2 + 1 * q⁻¹ ^ 2 := by
  intro e
  apply h
  have hqq : q * q⁻¹ = 1 := mul_inv_cancel₀ hq
  have e' : q ^ 2 = q⁻¹ ^ 2 := by linear_combination e
  calc q ^ 4 = q ^ 2 * q ^ 2 := by ring
    _ = q ^ 2 * q⁻¹ ^ 2 := by rw [← e']
    _ = (q * q⁻¹) ^ 2 := by ring
    _ = 1 := by rw [hqq, one_pow]

end QOU.SchurWeyl.MTowerF6b
