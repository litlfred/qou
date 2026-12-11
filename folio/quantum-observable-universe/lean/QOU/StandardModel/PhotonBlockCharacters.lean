/-
Copyright (c) 2026 QOU contributors. All rights reserved.
-/
import Mathlib.Tactic

/-!
# The photon's characters on the three blocks of `H₃(q)`

Bean `qou-15sj`.  The `[10]_q` tree coefficient needs the block weights
`(1, 0, −1)` on `(3), (2,1), (1,1,1)` (`T35TenLinchpinFromH3.lean`).  This file
asks whether the photon (owner ruling 2026-11-18/20)

    γ(φ) = 1 + φ₀·σ₀ + φ₁·σ₁ + φ₀₁·σ₀σ₁⁻¹

supplies them through its block characters over any commutative ring `K` with unit `q : Kˣ`.

-- Ref: [leitner2026] prop:em-coupling-bring-zero-mode
-/

namespace QOU.AlphaEM.PhotonBlocks

variable {K : Type*} [CommRing K]

/-- Character of `γ` on `(3)`. -/
def chiSym (q : Kˣ) (φ0 φ1 φ01 : K) : K :=
  1 + φ0 * (q : K) + φ1 * (q : K) + φ01 * ((q : K) * ((q⁻¹ : Kˣ) : K))

/-- Character of `γ` on `(1,1,1)`. -/
def chiExt (q : Kˣ) (φ0 φ1 φ01 : K) : K :=
  1 + φ0 * (-((q⁻¹ : Kˣ) : K)) + φ1 * (-((q⁻¹ : Kˣ) : K)) +
    φ01 * ((-((q⁻¹ : Kˣ) : K)) * (-(q : K)))

/-- Character of `γ` on `(2,1)`. -/
def chiHook (q : Kˣ) (φ0 φ1 φ01 : K) : K :=
  2 + (φ0 + φ1) * ((q : K) - ((q⁻¹ : Kˣ) : K)) +
    φ01 * (1 - (q : K) ^ 2 - ((q⁻¹ : Kˣ) : K) ^ 2)

theorem chiral_vertex_one_dim (q : Kˣ) :
    (q : K) * ((q⁻¹ : Kˣ) : K) = 1 ∧ (-((q⁻¹ : Kˣ) : K)) * (-(q : K)) = 1 := by
  refine ⟨q.mul_inv, ?_⟩
  linear_combination q.inv_mul

/-- **The `(1,0,−1)` combination of the photon is `(φ₀ + φ₁)·[2]_q`.** -/
theorem photon_supertrace (q : Kˣ) (φ0 φ1 φ01 : K) :
    chiSym q φ0 φ1 φ01 - chiExt q φ0 φ1 φ01 = (φ0 + φ1) * ((q : K) + ((q⁻¹ : Kˣ) : K)) := by
  obtain ⟨h1, h2⟩ := chiral_vertex_one_dim q
  unfold chiSym chiExt
  rw [h1, h2]
  ring

/-- **The photon's characters are proportional to `(1, 0, −1)` iff the chiral
    vertex is absent and `(φ₀ + φ₁)·h = −2`.** -/
theorem photon_chars_supertrace_iff [IsDomain K] (q : Kˣ) (φ0 φ1 φ01 : K)
    (h3 : (q : K) ^ 2 + 1 + ((q⁻¹ : Kˣ) : K) ^ 2 ≠ 0) :
    (chiSym q φ0 φ1 φ01 + chiExt q φ0 φ1 φ01 = 0 ∧ chiHook q φ0 φ1 φ01 = 0) ↔
      (φ01 = 0 ∧ (φ0 + φ1) * ((q : K) - ((q⁻¹ : Kˣ) : K)) = -2) := by
  obtain ⟨h1, h2⟩ := chiral_vertex_one_dim q
  have hsum : chiSym q φ0 φ1 φ01 + chiExt q φ0 φ1 φ01
      = 2 + (φ0 + φ1) * ((q : K) - ((q⁻¹ : Kˣ) : K)) + 2 * φ01 := by
    unfold chiSym chiExt; rw [h1, h2]; ring
  have hdiff : chiSym q φ0 φ1 φ01 + chiExt q φ0 φ1 φ01 - chiHook q φ0 φ1 φ01
      = φ01 * ((q : K) ^ 2 + 1 + ((q⁻¹ : Kˣ) : K) ^ 2) := by
    rw [hsum]; unfold chiHook; ring
  constructor
  · rintro ⟨hs, hh⟩
    have h0 : φ01 * ((q : K) ^ 2 + 1 + ((q⁻¹ : Kˣ) : K) ^ 2) = 0 := by
      rw [← hdiff, hs, hh]; ring
    have hφ : φ01 = 0 := (mul_eq_zero.mp h0).resolve_right h3
    refine ⟨hφ, ?_⟩
    rw [hsum, hφ] at hs
    linear_combination hs
  · rintro ⟨hφ, hs⟩
    have e1 : chiSym q φ0 φ1 φ01 + chiExt q φ0 φ1 φ01 = 0 := by
      rw [hsum, hφ, hs]; ring
    refine ⟨e1, ?_⟩
    have hd := hdiff
    rw [e1] at hd
    subst hφ
    linear_combination -hd

end QOU.AlphaEM.PhotonBlocks
