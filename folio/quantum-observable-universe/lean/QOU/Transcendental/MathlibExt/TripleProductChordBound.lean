/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.MathlibExt.GaussMapAreaFormula

/-!
# The triple product of two nearby slopes and a chord is cubic in the chord

Given points `Y, Z` within `2 L h²` of `γ(σ), γ(τ)`, slopes `A, B` within `3 L h` of
`γ'(σ), γ'(τ)`, a displacement `l` with `h ≤ |l| ≤ 1`, the Taylor and Lipschitz bounds at
scale `l`, and the chord-arc bound `κ |l| ≤ ‖γ(τ) - γ(σ)‖` with `8 L h ≤ κ`, the chord satisfies
`‖Z - Y‖ ≥ κ |l| / 2` and `|det(A, B, Z - Y)| ≤ C |l|³` (`chord_tripleProduct_bound`). The
determinant is unchanged by the row operations `B ↦ B - A`, `Z - Y ↦ Z - Y - l A`, after which
the second row is `O(|l|)` and the third `O(|l|²)`.

Archimedean step: T3 MathlibExt.chord_tripleProduct_bound

No `sorry`, no axiom, no empirical input.
-/

open Finset

namespace MathlibExt

/-- **The triple product of two nearby slopes and a chord is cubic in the chord.** -/
theorem chord_tripleProduct_bound (Bd : ℝ) (hBd0 : 0 ≤ Bd)
    (hBd : ∀ a b c : EuclideanSpace ℝ (Fin 3),
      |(EuclideanSpace.basisFun (Fin 3) ℝ).toBasis.det ![a, b, c]| ≤ Bd * (‖a‖ * ‖b‖ * ‖c‖))
    {L M κ h l : ℝ} (hL : 0 ≤ L) (hM : 0 ≤ M) (hκ : 0 < κ) (hh : 0 < h) (hhl : h ≤ |l|)
    (hl : |l| ≤ 1) (h8 : 8 * L * h ≤ κ)
    {gs gt ds dt A B Y Z : EuclideanSpace ℝ (Fin 3)}
    (hY : ‖Y - gs‖ ≤ 2 * L * h ^ 2) (hZ : ‖Z - gt‖ ≤ 2 * L * h ^ 2)
    (hA : ‖A - ds‖ ≤ 3 * L * h) (hB : ‖B - dt‖ ≤ 3 * L * h) (hds : ‖ds‖ ≤ M)
    (hT : ‖gt - gs - l • ds‖ ≤ 2 * L * l ^ 2) (hD : ‖dt - ds‖ ≤ L * |l|)
    (hC : κ * |l| ≤ ‖gt - gs‖) :
    κ / 2 * |l| ≤ ‖Z - Y‖ ∧
      |(EuclideanSpace.basisFun (Fin 3) ℝ).toBasis.det ![A, B, Z - Y]| ≤
        Bd * ((M + 3 * L) * (7 * L) * (9 * L)) * |l| ^ 3 := by
  set bd := (EuclideanSpace.basisFun (Fin 3) ℝ).toBasis.det
  have hl0 : 0 < |l| := hh.trans_le hhl
  have hh2 : h ^ 2 ≤ h * |l| := by nlinarith
  have hl2 : h * |l| ≤ l ^ 2 := by rw [← sq_abs]; nlinarith
  -- the chord
  have e1 : Z - Y = (gt - gs) + (Z - gt) - (Y - gs) := by abel
  have hc : κ / 2 * |l| ≤ ‖Z - Y‖ := by
    have : ‖gt - gs‖ ≤ ‖Z - Y‖ + ‖Z - gt‖ + ‖Y - gs‖ := by
      have e : gt - gs = (Z - Y) - (Z - gt) + (Y - gs) := by abel
      rw [e]; exact (norm_add_le _ _).trans (by linarith [norm_sub_le (Z - Y) (Z - gt)])
    nlinarith
  refine ⟨hc, ?_⟩
  -- row operations
  have hrow : bd ![A, B, Z - Y] = bd ![A, B - A, (Z - Y) - l • A] := by
    have h1 := QOU.MathlibExt.alternatingThree_add_smul_one bd (-1) A B (Z - Y)
    have h2 := QOU.MathlibExt.alternatingThree_add_smul_two bd (-l) A (B + (-1 : ℝ) • A) (Z - Y)
    rw [← h1, ← h2]; congr 2; simp [sub_eq_add_neg, neg_smul]
  have hA' : ‖A‖ ≤ M + 3 * L := by
    have : ‖A‖ ≤ ‖A - ds‖ + ‖ds‖ := by
      calc ‖A‖ = ‖(A - ds) + ds‖ := by abel_nf
        _ ≤ _ := norm_add_le _ _
    nlinarith
  have hBA : ‖B - A‖ ≤ 7 * L * |l| := by
    have e : B - A = (B - dt) + (dt - ds) - (A - ds) := by abel
    rw [e]
    calc _ ≤ ‖(B - dt) + (dt - ds)‖ + ‖A - ds‖ := norm_sub_le _ _
      _ ≤ ‖B - dt‖ + ‖dt - ds‖ + ‖A - ds‖ := by gcongr; exact norm_add_le _ _
      _ ≤ 7 * L * |l| := by nlinarith [mul_le_mul_of_nonneg_left hhl hL]
  have hcl : ‖(Z - Y) - l • A‖ ≤ 9 * L * |l| ^ 2 := by
    have e : (Z - Y) - l • A = (Z - gt) + (gt - gs - l • ds) - l • (A - ds) - (Y - gs) := by
      simp only [smul_sub]; abel
    rw [e]
    have hn : ‖l • (A - ds)‖ ≤ |l| * (3 * L * h) := by
      rw [norm_smul, Real.norm_eq_abs]; exact mul_le_mul_of_nonneg_left hA (abs_nonneg l)
    calc _ ≤ ‖(Z - gt) + (gt - gs - l • ds) - l • (A - ds)‖ + ‖Y - gs‖ := norm_sub_le _ _
      _ ≤ ‖Z - gt‖ + ‖gt - gs - l • ds‖ + ‖l • (A - ds)‖ + ‖Y - gs‖ := by
          gcongr; exact (norm_sub_le _ _).trans (by gcongr; exact norm_add_le _ _)
      _ ≤ 9 * L * |l| ^ 2 := by
          rw [← sq_abs] at hT hl2
          have a1 := mul_le_mul_of_nonneg_left (hh2.trans hl2) hL
          have a2 := mul_le_mul_of_nonneg_left hl2 hL
          nlinarith
  rw [hrow]
  calc _ ≤ Bd * (‖A‖ * ‖B - A‖ * ‖(Z - Y) - l • A‖) := hBd _ _ _
    _ ≤ Bd * ((M + 3 * L) * (7 * L * |l|) * (9 * L * |l| ^ 2)) := by
        gcongr
    _ = _ := by ring

end MathlibExt
