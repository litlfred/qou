/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneTwo.CocycleExtWord

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.2 (c), the extension: `cocycleExt_word_S`

-- Ref: [garoufalidis-wheeler-modular] Theorem 1.2 (c).

Archimedean step: T3 `cocycleExt_word_S`
-/

open Filter Topology MatrixGroups Module.End

open QOU.QCalculus.GaroufalidisWheelerSlash (jfac nfac actT jfac_mul actT_mul entries_det)

namespace MeroRing

local notation "S" => (ModularGroup.S : SL(2, ℤ))

local notation "T" => (ModularGroup.T : SL(2, ℤ))

variable {r : ℕ}

section

variable {Ω : SL(2, ℤ) → (MatMero r offReal)ˣ}

/-- `γ = m`, `m S`, `S m` or `S m S` for a word `m` in `T` and `T S T`: then `c ≥ 0`, and `Ω_γ` extends. -/
theorem cocycleExt_word_S (hΩ : IsMeroCocycle Ω) (hT : Ω T = 1) (hS : CocycleExt Ω S) {m : SL(2, ℤ)}
    (hm : m ∈ Submonoid.closure ({T, T * S * T} : Set SL(2, ℤ))) (i j : Fin 2) :
    0 ≤ (S ^ i.1 * m * S ^ j.1) 1 0 ∧ CocycleExt Ω (S ^ i.1 * m * S ^ j.1) := by
  obtain ⟨p1, p2, p3, p4, -⟩ := SL2ZPresentation.word_entries (s := S) (t := T) (MonoidHom.id _) rfl rfl hm
  have hd := entries_det m
  have q1 : (0 : ℝ) < m 0 0 := by exact_mod_cast p1
  have q2 : (0 : ℝ) ≤ m 0 1 := by exact_mod_cast p2
  have q3 : (0 : ℝ) ≤ m 1 0 := by exact_mod_cast p3
  have q4 : (0 : ℝ) < m 1 1 := by exact_mod_cast p4
  have qd : (m 0 0 : ℝ) * m 1 1 - m 0 1 * m 1 0 = 1 := by exact_mod_cast hd
  have em := cocycleExt_word hΩ hT hS hm
  have a0 : ∀ h : SL(2, ℤ), (h * S) 1 0 = h 1 1 := fun h => by simp [SL2ZPresentation.mul_entries, ModularGroup.S]
  have a1 : ∀ h : SL(2, ℤ), (h * S) 1 1 = -h 1 0 := fun h => by simp [SL2ZPresentation.mul_entries, ModularGroup.S]
  have b0 : ∀ h : SL(2, ℤ), ∀ j, (S * h) 1 j = h 0 j := fun h j => by simp [SL2ZPresentation.mul_entries, ModularGroup.S]
  have s0 : S 1 0 = 1 := rfl
  have s1 : S 1 1 = 0 := rfl
  have emS : CocycleExt Ω (m * S) := em.mul hΩ hS (halfDom_subset fun x hx => by
    rw [a0, a1] at hx; rw [s0, s1]; push_cast at hx ⊢
    by_contra hn
    have : x ≤ 0 := by linarith
    nlinarith [mul_nonneg q4.le (neg_nonneg.2 this)])
  match i, j with
  | 0, 0 => simpa using ⟨p3, em⟩
  | 0, 1 => simpa [a0] using ⟨p4.le, emS⟩
  | 1, 0 =>
    have : CocycleExt Ω (S * m) := hS.mul hΩ em (halfDom_subset fun x hx => by
      rw [b0, b0] at hx
      have h1 : (m 0 0 : ℝ) * (m 1 0 * x + m 1 1) = m 1 0 * (m 0 0 * x + m 0 1) + 1 := by linear_combination qd
      exact pos_right (by rw [h1]; positivity) q1.le)
    simpa [b0] using ⟨p1.le, this⟩
  | 1, 1 =>
    have : CocycleExt Ω (S * (m * S)) := hS.mul hΩ emS (halfDom_subset fun x hx => by
      have c0 : (m * S) 0 0 = m 0 1 := by simp [SL2ZPresentation.mul_entries, ModularGroup.S]
      have c1 : (m * S) 0 1 = -m 0 0 := by simp [SL2ZPresentation.mul_entries, ModularGroup.S]
      rw [b0, b0, c0, c1] at hx; rw [a0, a1]; push_cast at hx ⊢
      have h1 : (m 0 1 : ℝ) * (m 1 1 * x + -m 1 0) = m 1 1 * (m 0 1 * x + -m 0 0) + 1 := by linear_combination qd
      exact pos_right (by rw [h1]; positivity) q2)
    have c0 : (m * S) 0 0 = m 0 1 := by simp [SL2ZPresentation.mul_entries, ModularGroup.S]
    simpa [b0, c0, mul_assoc] using ⟨p2, this⟩

end

end MeroRing
