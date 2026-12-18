/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Core.CuspLinkShadow

/-!
# QOU.Core.CuspLinkAction — the stabiliser of `∞` acts on the link plane

The elements of `SL(2, ℂ)` with lower-left entry `0` fix the point `∞`. They form a subgroup
`upperSL`, and it acts on the link plane `ℂ` by `t • z = shadow (t (z, 1))`, which is the
affine map `z ↦ (t₀₀ z + t₀₁) t₁₁⁻¹`.

* `upperSL`: the subgroup; `upperSL_mem_iff` reads membership as `t 1 0 = 0`.
* `upperSL.snd_ne_zero`: `t (z, 1)` has nonzero second entry, `t₁₁ ≠ 0`.
* `MulAction upperSL ℂ`: the action is a group action.
* `upperSL.smul_eq_add`: an element `ε · [[1, b'], [0, 1]]`, written `[[ε, b], [0, ε]]` with
  `ε² = 1`, is the translation by `ε b`.

So the cusp group of a complete cusp, conjugated to `∞`
(`QOU.Core.CuspWalkHolonomy.conj_closed_entries`), acts on the developed link by
translations. Ring arithmetic in `ℂ` only.

-- Ref: [thurston1978] Ch. 4 (the similarity structure on the link of a cusp)
-/

namespace QOU.Core.CuspLinkAction

open QOU.Core.PlacedTetSides QOU.Core.QuaternionPoincare QOU.Core.EdgeCycleDevelop
open QOU.Core.CuspLinkShadow

/-- The second entry of `t (1, 0)` is the lower-left entry of `t`. -/
theorem linSL_one_zero (t : SL2C) : linSL t ((1 : ℂ), (0 : ℂ)) = (t 0 0, t 1 0) := by
  simp [linSL, QOU.Core.IdealFaceForm.lin]

/-- **The stabiliser of `∞`**: the elements of `SL(2, ℂ)` with lower-left entry `0`. -/
def upperSL : Subgroup SL2C where
  carrier := {t | t 1 0 = 0}
  one_mem' := by simp
  mul_mem' := by
    intro a b ha hb
    have h := linSL_mul a b ((1 : ℂ), (0 : ℂ))
    rw [linSL_one_zero, linSL_one_zero] at h
    have h2 := congrArg Prod.snd h
    simp only [Set.mem_setOf_eq] at ha hb ⊢
    simp only at h2
    rw [h2]
    simp [linSL, QOU.Core.IdealFaceForm.lin, ha, hb]
  inv_mem' := by
    intro a ha
    simp only [Set.mem_setOf_eq] at ha ⊢
    have h := linSL_inv_linSL a ((1 : ℂ), (0 : ℂ))
    rw [linSL_one_zero, ha] at h
    have hd := linSL_det a
    rw [ha, mul_zero, sub_zero] at hd
    have h2 := congrArg Prod.snd h
    simp only [linSL, QOU.Core.IdealFaceForm.lin, mul_zero, add_zero] at h2
    linear_combination (a : SL2C) 1 1 * h2 - (a⁻¹ : SL2C) 1 0 * hd

theorem upperSL_mem_iff (t : SL2C) : t ∈ upperSL ↔ t 1 0 = 0 := Iff.rfl

/-- The lower-right entry of an element of `upperSL` is a unit: `t₀₀ t₁₁ = 1`. -/
theorem upperSL.diag (t : upperSL) : (t : SL2C) 0 0 * (t : SL2C) 1 1 = 1 := by
  have hd := linSL_det (t : SL2C)
  rw [show (t : SL2C) 1 0 = 0 from t.2, mul_zero, sub_zero] at hd
  exact hd

/-- `t (z, 1)` has second entry `t₁₁ ≠ 0`. -/
theorem upperSL.snd_ne_zero (t : upperSL) (z : ℂ) : (linSL (t : SL2C) (z, 1)).2 ≠ 0 := by
  have h2 : (linSL (t : SL2C) (z, 1)).2 = (t : SL2C) 1 1 := by
    simp [linSL, QOU.Core.IdealFaceForm.lin, show (t : SL2C) 1 0 = 0 from t.2]
  rw [h2]
  intro h0
  have := upperSL.diag t
  rw [h0, mul_zero] at this
  exact zero_ne_one this

/-- A vector with nonzero second entry is a multiple of `(shadow u, 1)`. -/
theorem eq_smul_shadow {u : ℂ × ℂ} (hu : u.2 ≠ 0) : u = u.2 • (shadow u, (1 : ℂ)) := by
  obtain ⟨u1, u2⟩ := u
  simp only at hu
  simp only [shadow, Prod.smul_mk, smul_eq_mul, mul_one, Prod.mk.injEq, and_true]
  rw [mul_comm u1, ← mul_assoc, mul_inv_cancel₀ hu, one_mul]

/-- **`upperSL` acts on the link plane** by `t • z = shadow (t (z, 1))`. -/
noncomputable instance : MulAction upperSL ℂ where
  smul t z := shadow (linSL (t : SL2C) (z, 1))
  one_smul z := by
    change shadow (linSL 1 (z, 1)) = z
    rw [linSL_one]
    simp [shadow]
  mul_smul a b z := by
    change shadow (linSL ((a : SL2C) * b) (z, 1)) = shadow (linSL (a : SL2C)
      (shadow (linSL (b : SL2C) (z, 1)), 1))
    have hb := eq_smul_shadow (upperSL.snd_ne_zero b z)
    rw [linSL_mul]
    conv_lhs => rw [hb]
    rw [linSL_smul, shadow_smul (upperSL.snd_ne_zero b z)]

theorem upperSL.smul_def (t : upperSL) (z : ℂ) : t • z = shadow (linSL (t : SL2C) (z, 1)) := rfl

/-- **`[[ε, b], [0, ε]]` with `ε² = 1` translates the link plane by `ε b`.** -/
theorem upperSL.smul_eq_add (t : upperSL) {ε : ℂ} (hε : ε ^ 2 = 1) (h00 : (t : SL2C) 0 0 = ε)
    (h11 : (t : SL2C) 1 1 = ε) (z : ℂ) : t • z = z + ε * (t : SL2C) 0 1 := by
  rw [upperSL.smul_def, shadow_translate hε h00 t.2 h11 (by simp)]
  simp [shadow]

end QOU.Core.CuspLinkAction
