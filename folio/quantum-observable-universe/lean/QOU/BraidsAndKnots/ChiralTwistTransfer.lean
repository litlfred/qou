import Mathlib.Tactic

/-!
# Twist-weighted chiral transfer, and chirality of a scalene face labelling

Item (b) of bean `qou-g2ph` (options doc §6), in QOU's Hecke convention (skill `qou-notation`
§7a): `d = q + q⁻¹`, twist `θ_c = q^{c(c+2)/2}` on colour `c`, so `θ₀ = 1`, `θ₂ = q⁴`,
`θ₄ = q¹²`. The physical reading is speculative and stays out of this file.

1. **Chiral-odd vacuum amplitude.** With the recoupling matrix `F` of
   `QOU.QTetrahedron.PhotonSixJ` (row 0 = `(1/Δ₂, 1/Δ₂, 1/Δ₂)`, column 0 = `(1/Δ₂, 1, Δ₄/Δ₂)`),
   the twist-weighted transfer `T(q) = F · diag(θ₀, θ₂, θ₄) · F` has vacuum entry
   `T₀₀(q) = (1/Δ₂)(1/Δ₂ + q⁴ + q¹² Δ₄/Δ₂)`. Its mirror is `q ↦ q⁻¹` (`d` is unchanged).
   `vacuum_odd_pos`: for real `q > 1`, `T₀₀(q) − T₀₀(q⁻¹) > 0`. So the transfer is not
   mirror-symmetric: handedness passes through the shared face, through the twist alone.
2. **A scalene labelling is chiral.** `scalene_not_self_mirror`: for three distinct labels, the
   cyclic word `(a, b, c)` is not a rotation of its reverse `(c, b, a)`. A face whose three
   edges carry distinct conductances therefore has no reflection symmetry in its plane; with
   `QOU.QTetrahedron.Chirality.glue_cancels_iff` (glued faces carry opposite orientations), two
   balls whose faces all carry the same cyclic labelling seen from outside can share a face only
   if one is the mirror of the other.
-/

namespace QOU.QTetrahedron.ChiralTransfer

/-- The vacuum entry of the twist-weighted transfer, as a function of `q`. -/
noncomputable def T00 (q : ℝ) : ℝ :=
  let d := q + q⁻¹; let D2 := d ^ 2 - 1; let D4 := d ^ 4 - 3 * d ^ 2 + 1
  1 / D2 * (1 / D2 + q ^ 4 + q ^ 12 * D4 / D2)

theorem d_mirror (q : ℝ) : q⁻¹ + q⁻¹⁻¹ = q + q⁻¹ := by rw [inv_inv]; ring

/-- **The twist-weighted vacuum transfer is chiral-odd and positive for `q > 1`.** -/
theorem vacuum_odd_pos (q : ℝ) (hq : 1 < q) : 0 < T00 q - T00 q⁻¹ := by
  have hq0 : 0 < q := by linarith
  have hd : 2 < q + q⁻¹ := by
    have : q + q⁻¹ - 2 = (q - 1) ^ 2 / q := by
      have e : q * q⁻¹ = 1 := mul_inv_cancel₀ hq0.ne'
      rw [div_eq_mul_inv]; linear_combination (2 - q) * e
    have : 0 < (q - 1) ^ 2 / q := div_pos (pow_pos (by linarith) 2) hq0
    linarith
  set d := q + q⁻¹ with hdd
  have hD2 : 0 < d ^ 2 - 1 := by nlinarith
  have hd2 : 4 < d ^ 2 := by nlinarith
  have hD4 : 0 < d ^ 4 - 3 * d ^ 2 + 1 := by
    nlinarith [mul_pos (by linarith : (0:ℝ) < d ^ 2) (by linarith : (0:ℝ) < d ^ 2 - 3)]
  have h4 : q⁻¹ ^ 4 < q ^ 4 := by
    have : q⁻¹ < q := by
      rw [inv_lt_comm₀ hq0 hq0]; exact lt_of_lt_of_le (inv_lt_one_of_one_lt₀ hq) hq.le
    exact pow_lt_pow_left₀ this (by positivity) (by norm_num)
  have h12 : q⁻¹ ^ 12 < q ^ 12 := by
    have : q⁻¹ < q := by
      rw [inv_lt_comm₀ hq0 hq0]; exact lt_of_lt_of_le (inv_lt_one_of_one_lt₀ hq) hq.le
    exact pow_lt_pow_left₀ this (by positivity) (by norm_num)
  unfold T00
  rw [d_mirror q, ← hdd]
  have key : 1 / (d ^ 2 - 1) * (1 / (d ^ 2 - 1) + q ^ 4 + q ^ 12 * (d ^ 4 - 3 * d ^ 2 + 1) / (d ^ 2 - 1)) -
      1 / (d ^ 2 - 1) * (1 / (d ^ 2 - 1) + q⁻¹ ^ 4 + q⁻¹ ^ 12 * (d ^ 4 - 3 * d ^ 2 + 1) / (d ^ 2 - 1)) =
      ((q ^ 4 - q⁻¹ ^ 4) + (q ^ 12 - q⁻¹ ^ 12) * (d ^ 4 - 3 * d ^ 2 + 1) / (d ^ 2 - 1)) / (d ^ 2 - 1) := by
    simp only [div_eq_mul_inv]; ring
  simp only at key ⊢
  rw [key]
  apply div_pos _ hD2
  have : 0 < (q ^ 12 - q⁻¹ ^ 12) * (d ^ 4 - 3 * d ^ 2 + 1) / (d ^ 2 - 1) := by
    apply div_pos (mul_pos (by linarith) hD4) hD2
  linarith

/-- **Three distinct labels in cyclic order are not a rotation of their reverse.** -/
theorem scalene_not_self_mirror {α : Type*} [DecidableEq α] (a b c : α) (hab : a ≠ b)
    (hbc : b ≠ c) (hac : a ≠ c) :
    [a, b, c] ≠ [c, b, a] ∧ [a, b, c] ≠ [b, a, c] ∧ [a, b, c] ≠ [a, c, b] := by
  refine ⟨?_, ?_, ?_⟩ <;> intro h <;> simp_all

end QOU.QTetrahedron.ChiralTransfer
