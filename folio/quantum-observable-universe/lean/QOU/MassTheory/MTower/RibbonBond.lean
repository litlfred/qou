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

variable {K A : Type*} [CommRing K] [Ring A] [Algebra K A]

/-- Convention-D Markov parameters, for a unit `q` (`(q² + 1)⁻¹` is `Ring.inverse`). -/
noncomputable def zD (q : Kˣ) : K := (q : K) ^ 3 * Ring.inverse ((q : K) ^ 2 + 1)
noncomputable def zbarD (q : Kˣ) : K := ↑q⁻¹ * Ring.inverse ((q : K) ^ 2 + 1)

/-- **Twist weight of a bond letter at colour 1** (`q`, `q² + 1` units). -/
theorem bond_twist_weight (q : Kˣ) (a b : K) (h2 : IsUnit ((q : K) ^ 2 + 1)) :
    ((q : K) + ↑q⁻¹) * (a * zD q + b * zbarD q) = a * (q : K) ^ 2 + b * (↑q⁻¹ : K) ^ 2 := by
  unfold zD zbarD
  have e := Ring.mul_inverse_cancel _ h2
  have hq : (q : K) * ↑q⁻¹ = 1 := q.mul_inv
  · linear_combination ((q : K)^6*a*Ring.inverse ((q : K) ^ 2 + 1)*(↑q⁻¹ : K)^2
      + (q : K)^4*a*Ring.inverse ((q : K) ^ 2
      + 1)*(↑q⁻¹ : K)^2 - (q : K)^4*a*Ring.inverse ((q : K) ^ 2
      + 1) - (q : K)^3*a*Ring.inverse ((q : K) ^ 2 + 1)*(↑q⁻¹ : K) + (q : K)^2*a
      + (q : K)^2*b*Ring.inverse ((q : K) ^ 2
      + 1)*(↑q⁻¹ : K)^2 - (q : K)*b*Ring.inverse ((q : K) ^ 2 + 1)*(↑q⁻¹ : K)
      + b*(↑q⁻¹ : K)^2) * e + (-(q : K)*Ring.inverse ((q : K) ^ 2 + 1)*((q : K)^2
      + 1)*((q : K)^4*a*Ring.inverse ((q : K) ^ 2 + 1)*(↑q⁻¹ : K)
      + (q : K)^3*a*Ring.inverse ((q : K) ^ 2 + 1) + (q : K)^2*a*Ring.inverse ((q : K) ^ 2
      + 1)*(↑q⁻¹ : K) - (q : K)^2*a*(↑q⁻¹ : K) - (q : K)*a + b*Ring.inverse ((q : K) ^ 2
      + 1)*(↑q⁻¹ : K))) * hq

/-- **Ribbon bond lemma at colour 1.** `X` lives in the lower generator range `B`, the bond
letter times the upper piece `l * Y` in `C`; `E` is the Markov conditional expectation with
the hypotheses of `cut_trace`. The upper piece factorises from its bond letter (`hlY`, the same
cut one strand higher). Then the framed values multiply with the twist weight `β₁ / [2]`
(`q`, `q² + 1`, `[2] = q + q⁻¹` units). -/
theorem ribbon_bond_colour_one (τ : A →ₗ[K] K) (E : A →ₗ[K] A) (B C : Subalgebra K A)
    (hτE : ∀ y, τ (E y) = τ y) (hmod : ∀ b ∈ B, ∀ y, E (b * y) = b * E y)
    (hC : ∀ c ∈ C, E c = τ c • (1 : A))
    (q : Kˣ) (a b : K) (h2 : IsUnit ((q : K) ^ 2 + 1)) (h2' : IsUnit ((q : K) + ↑q⁻¹))
    {X Y s s' : A} (hX : X ∈ B) (hlY : (a • s + b • s') * Y ∈ C)
    (hs : τ s = zD q) (hs' : τ s' = zbarD q)
    (hfac : τ ((a • s + b • s') * Y) = τ (a • s + b • s') * τ Y) (m n : ℕ) :
    ((q : K) + ↑q⁻¹) ^ (m + n) * τ (X * ((a • s + b • s') * Y)) =
      (((q : K) + ↑q⁻¹) ^ m * τ X) * (((q : K) + ↑q⁻¹) ^ n * τ Y) *
        (a * (q : K) ^ 2 + b * (↑q⁻¹ : K) ^ 2) * Ring.inverse ((q : K) + ↑q⁻¹) := by
  rw [cut_trace τ E B C hτE hmod hC hX hlY, hfac, map_add, map_smul, map_smul, hs, hs',
    smul_eq_mul, smul_eq_mul, ← bond_twist_weight q a b h2, pow_add]
  have e := Ring.mul_inverse_cancel _ h2'
  generalize Ring.inverse ((q : K) + ↑q⁻¹) = i at e ⊢
  generalize ((q : K) + ↑q⁻¹) = d at e ⊢
  linear_combination (-(d ^ m * d ^ n * τ X * (a * zD q + b * zbarD q) * τ Y)) * e

/-- pp (`σ`) and nn (`σ⁻¹`) bonds give different weights when `q⁴ ≠ 1`. -/
theorem bond_weights_distinct (q : Kˣ) (h : (q : K) ^ 4 ≠ 1) :
    1 * (q : K) ^ 2 + 0 * (↑q⁻¹ : K) ^ 2 ≠ 0 * (q : K) ^ 2 + 1 * (↑q⁻¹ : K) ^ 2 := by
  intro e
  apply h
  have hqq : (q : K) * ↑q⁻¹ = 1 := q.mul_inv
  have e' : (q : K) ^ 2 = (↑q⁻¹ : K) ^ 2 := by linear_combination e
  calc (q : K) ^ 4 = (q : K) ^ 2 * (q : K) ^ 2 := by ring
    _ = (q : K) ^ 2 * (↑q⁻¹ : K) ^ 2 := by rw [← e']
    _ = ((q : K) * ↑q⁻¹) ^ 2 := by ring
    _ = 1 := by rw [hqq, one_pow]

end QOU.SchurWeyl.MTowerF6b
