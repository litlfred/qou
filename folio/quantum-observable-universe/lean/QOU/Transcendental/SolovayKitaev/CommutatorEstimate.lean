import Mathlib.Analysis.CStarAlgebra.Basic
import Mathlib.Algebra.Star.Unitary
import Mathlib.Algebra.Group.Commutator
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.Module

/-!
# The commutator of two unitaries near the identity

With `V = v - 1` and `W = w - 1` one has `v w v⁻¹ w⁻¹ - 1 = (V W - W V) v⁻¹ w⁻¹`. The bracket is of
second order, and the factor `v⁻¹ w⁻¹` differs from `1` by a first-order term, so the difference
from `V W - W V` is of third order.

Archimedean step: T3 `norm_commutator_sub_le`
-/

namespace QOU.InformationTheory

open scoped commutatorElement

/-- If `v` and `w` are unitaries with first-order parts `p` and `q`, then the group commutator of `v`
and `w` is `1 + (p q - q p)` up to an explicit error of third order. -/
theorem norm_commutator_sub_le {𝓡 : Type*} [NormedRing 𝓡] [StarRing 𝓡] [CStarRing 𝓡] [Nontrivial 𝓡]
    {v w : unitary 𝓡} {p q : 𝓡} {a d α β k : ℝ} (hv : ‖(v : 𝓡) - 1‖ ≤ a) (hw : ‖(w : 𝓡) - 1‖ ≤ d)
    (hα : ‖(v : 𝓡) - 1 - p‖ ≤ α) (hβ : ‖(w : 𝓡) - 1 - q‖ ≤ β) (hq : ‖q‖ ≤ k) :
    ‖((⁅v, w⁆ : unitary 𝓡) : 𝓡) - 1‖ ≤ 2 * a * d ∧
      ‖((⁅v, w⁆ : unitary 𝓡) : 𝓡) - 1 - (p * q - q * p)‖ ≤
        2 * (a * β + α * k) + 2 * a * d * (a + d) := by
  have ha0 := (norm_nonneg _).trans hv
  have hd0 := (norm_nonneg _).trans hw
  have hα0 := (norm_nonneg _).trans hα
  have hβ0 := (norm_nonneg _).trans hβ
  have hk0 := (norm_nonneg _).trans hq
  have hinv : ∀ y : unitary 𝓡, ‖((y⁻¹ : unitary 𝓡) : 𝓡) - 1‖ = ‖(y : 𝓡) - 1‖ := fun y => by
    rw [← norm_star ((y : 𝓡) - 1), star_sub, star_one]; rfl
  set V : 𝓡 := (v : 𝓡) - 1 with hV
  set W : 𝓡 := (w : 𝓡) - 1 with hW
  set Z : 𝓡 := V * W - W * V with hZ
  set Y : 𝓡 := ((v⁻¹ * w⁻¹ : unitary 𝓡) : 𝓡) with hY
  have hZe : Z = (v : 𝓡) * (w : 𝓡) - (w : 𝓡) * (v : 𝓡) := by rw [hZ, hV, hW]; noncomm_ring
  have hC : ((⁅v, w⁆ : unitary 𝓡) : 𝓡) - 1 = Z * Y := by
    have h5 : (⁅v, w⁆ : unitary 𝓡) = v * w * (v⁻¹ * w⁻¹) := by simp [commutatorElement_def, mul_assoc]
    have h6 : w * v * (v⁻¹ * w⁻¹) = 1 := by simp [mul_assoc]
    have h7 : (w : 𝓡) * (v : 𝓡) * Y = 1 := congrArg (fun y : unitary 𝓡 => (y : 𝓡)) h6
    rw [hZe, sub_mul, h7, h5]; rfl
  have hZn : ‖Z‖ ≤ 2 * a * d := by
    calc _ ≤ a * d + d * a := by
          refine (norm_sub_le _ _).trans (add_le_add ((norm_mul_le _ _).trans ?_)
            ((norm_mul_le _ _).trans ?_)) <;> gcongr
      _ = _ := by ring
  have hYn : ‖Y‖ ≤ 1 := (CStarRing.norm_coe_unitary _).le
  have hY1 : ‖Y - 1‖ ≤ a + d := by
    have h5 : Y - 1 = ((v⁻¹ : unitary 𝓡) : 𝓡) * (((w⁻¹ : unitary 𝓡) : 𝓡) - 1) +
        (((v⁻¹ : unitary 𝓡) : 𝓡) - 1) := by rw [mul_sub, mul_one, sub_add_sub_cancel]; rfl
    rw [h5]
    calc _ ≤ 1 * d + a := by
          refine (norm_add_le _ _).trans (add_le_add ((norm_mul_le _ _).trans ?_) ?_)
          · rw [CStarRing.norm_coe_unitary, hinv]; gcongr
          · rw [hinv]; exact hv
      _ = _ := by ring
  have hZx : ‖Z - (p * q - q * p)‖ ≤ 2 * (a * β + α * k) := by
    have h5 : Z - (p * q - q * p) = (V * (W - q) + (V - p) * q) - ((W - q) * V + q * (V - p)) := by
      rw [hZ]; noncomm_ring
    rw [h5]
    calc _ ≤ (a * β + α * k) + (β * a + k * α) := by
          refine (norm_sub_le _ _).trans (add_le_add
            ((norm_add_le _ _).trans (add_le_add ((norm_mul_le _ _).trans ?_)
              ((norm_mul_le _ _).trans ?_)))
            ((norm_add_le _ _).trans (add_le_add ((norm_mul_le _ _).trans ?_)
              ((norm_mul_le _ _).trans ?_)))) <;> gcongr
      _ = _ := by ring
  constructor
  · rw [hC]
    calc _ ≤ (2 * a * d) * 1 := (norm_mul_le _ _).trans (by gcongr)
      _ = _ := mul_one _
  · have h5 : ((⁅v, w⁆ : unitary 𝓡) : 𝓡) - 1 - (p * q - q * p) =
        (Z - (p * q - q * p)) + Z * (Y - 1) := by rw [hC, mul_sub, mul_one]; abel
    rw [h5]
    refine (norm_add_le _ _).trans (add_le_add hZx ((norm_mul_le _ _).trans ?_))
    gcongr

end QOU.InformationTheory
