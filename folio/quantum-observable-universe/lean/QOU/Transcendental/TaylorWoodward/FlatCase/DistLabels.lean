/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.FlatCase.FacesEdge

set_option autoImplicit false

/-!
# Taylor and Woodward, Theorem 9.0.6 (b): `dist_labels`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron MathlibExt.QuantumSixJ

open Topology Filter Set MathlibExt EdgeSpace

noncomputable section

variable {p q r : ℝ} {y : EdgeSpace}

theorem dist_labels {r : ℝ} (hr : 2 < r) (n : Fin 4 → Fin 4 → ℕ) : ∃ D > 0, ∀ k, dist (Lab.pos (Real.pi / level r k) (labelsAt n k)) (toSpace (edge r n)) ≤ D * (Real.pi / level r k) := by
  have r0 : 0 < r - 2 := by linarith
  set B : ℝ := ∑ a, ∑ b, (n a b : ℝ) with hB
  have B1 : ∀ a b, (n a b : ℝ) ≤ B := fun a b =>
    (Finset.single_le_sum (f := fun b => (n a b : ℝ)) (fun _ _ => Nat.cast_nonneg _) (Finset.mem_univ b)).trans
      (Finset.single_le_sum (f := fun a => ∑ b, (n a b : ℝ)) (fun _ _ => Finset.sum_nonneg fun _ _ => Nat.cast_nonneg _) (Finset.mem_univ a))
  have B0 : 0 ≤ B := (Nat.cast_nonneg _).trans (B1 0 0)
  refine ⟨1 + 2 * B / (r - 2), by positivity, fun k => ?_⟩
  have L := MathlibExt.level_pos hr k
  have h0 : 0 < Real.pi / level r k := div_pos Real.pi_pos L
  have e : ∀ a b, a ≠ b → dist (edgeAt r n k a b) (edge r n a b) ≤ (1 + 2 * B / (r - 2)) * (Real.pi / level r k) := fun a b hab => by
    have : edgeAt r n k a b - edge r n a b = (1 - 2 * n a b / (r - 2)) * (Real.pi / level r k) := by
      have L' : (k : ℝ) * (r - 2) + 2 ≠ 0 := L.ne'
      rw [edgeAt, if_neg hab, edge, show level r k = k * (r - 2) + 2 from rfl]
      have := r0.ne'
      field_simp
      ring
    rw [Real.dist_eq, this, abs_mul, abs_of_pos h0]
    refine mul_le_mul_of_nonneg_right ?_ h0.le
    have n0 : (0 : ℝ) ≤ 2 * n a b / (r - 2) := by positivity
    have n1 : 2 * n a b / (r - 2) ≤ 2 * B / (r - 2) := div_le_div_of_nonneg_right (by linarith [B1 a b]) r0.le
    rw [abs_le]; constructor <;> linarith
  rw [pos_labelsAt]
  exact max_le (e 0 1 (by decide)) (max_le (e 2 3 (by decide)) (max_le (e 0 2 (by decide)) (max_le (e 1 2 (by decide)) (max_le (e 0 3 (by decide)) (e 1 3 (by decide))))))

end

end QOU.TaylorWoodward
