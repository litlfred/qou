/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.FlatCase.AngleSumApply

set_option autoImplicit false

/-!
# Taylor and Woodward, Theorem 9.0.6 (b): `faces_edge`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron MathlibExt.QuantumSixJ

open Topology Filter Set MathlibExt EdgeSpace

noncomputable section

variable {p q r : ℝ} {y : EdgeSpace}

theorem faces_edge {r : ℝ} (hr : 2 < r) {n : Fin 4 → Fin 4 → ℕ} (h : Labels n)
    (nf : ∀ a b c : Fin 4, a ≠ b → b ≠ c → a ≠ c → faceDet (edge r n) a b c ≠ 0) : Faces4 (toSpace (edge r n)) := by
  have r0 : 0 < Real.pi / (r - 2) := div_pos Real.pi_pos (by linarith)
  have e : ∀ a b, edge r n a b = Real.pi / (r - 2) * n a b := fun a b => by unfold edge; ring
  have s : ∀ a b, edge r n a b = edge r n b a := fun a b => by unfold edge; rw [h.symm a b]
  have tr : ∀ a b c, edge r n a c ≤ edge r n a b + edge r n b c := fun a b c => by
    rw [e, e, e, ← mul_add]
    exact mul_le_mul_of_nonneg_left (by exact_mod_cast h.tri a b c) r0.le
  have e0 : ∀ a b, 0 ≤ edge r n a b := fun a b => by rw [e]; positivity
  have T : ∀ a b c, a ≠ b → b ≠ c → a ≠ c → 0 < triDet (edge r n a b) (edge r n a c) (edge r n b c) := fun a b c h1 h2 h3 => by
    refine lt_of_le_of_ne (triDet_nonneg ?_ ?_ ?_) fun z => nf a b c h1 h2 h3 ?_
    · rw [s b c]; exact tr a c b
    · exact tr a b c
    · rw [s a b]; exact tr b a c
    · rw [z, faceDet, triDet]; ring
  have E : ∀ a b c, a ≠ b → b ≠ c → a ≠ c → 0 < edge r n a b := fun a b c h1 h2 h3 => pos_of_triDet (e0 a b) (T a b c h1 h2 h3)
  refine ⟨E 0 1 2 ?_ ?_ ?_, E 2 3 0 ?_ ?_ ?_, E 0 2 1 ?_ ?_ ?_, E 1 2 0 ?_ ?_ ?_, E 0 3 1 ?_ ?_ ?_, E 1 3 0 ?_ ?_ ?_, T 0 1 2 ?_ ?_ ?_, T 0 1 3 ?_ ?_ ?_, ?_, ?_⟩ <;> try decide
  · have := T 2 3 0 (by decide) (by decide) (by decide)
    simp only [toSpace]; rwa [s 2 0, s 3 0] at this
  · have := T 2 3 1 (by decide) (by decide) (by decide)
    simp only [toSpace]; rwa [s 2 1, s 3 1] at this

end

end QOU.TaylorWoodward
