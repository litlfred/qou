import QOU.Transcendental.BraidKnotOctonion.PLScaling
import QOU.Transcendental.BraidKnotOctonion.PLAlexander
import QOU.Transcendental.BraidKnotOctonion.PLLipschitzPiecewise
import Mathlib.Data.Fintype.Pigeonhole

/-!
# `PLScaling`, step 3 of 9: `coneMap_eq_self_of_bounded`

Split from `QOU.Transcendental.BraidKnotOctonion.PLScaling` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 coneMap_eq_self_of_bounded
-/

set_option autoImplicit false
namespace QOU.MathlibExt.PL
open Set Filter Topology
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
section main

/-- **At bounded distance from the identity, the cone map is the identity.** -/
theorem coneMap_eq_self_of_bounded {ι : Type} [Fintype ι] {κ : ι → Type}
    {φ : (j : ι) → κ j → E →ₗ[ℝ] ℝ} {r : (j : ι) → κ j → ℝ} (A : ι → E →ᵃ[ℝ] E) {f : E → E}
    (hcov : ∀ x, ∃ j, x ∈ piece φ r j) (hfA : ∀ j, EqOn f (A j) (piece φ r j)) {B : ℝ}
    (hb : ∀ x, ‖f x - x‖ ≤ B) (x : E) : coneMap A hcov x = x := by
  obtain ⟨⟨y, hy⟩, hx⟩ := (rcone_cover hcov x).choose_spec
  set j := (rcone_cover hcov x).choose
  show (A j).linear x = x
  set d := (A j).linear x - x
  have hbound : ∀ n : ℕ, (n : ℝ) * ‖d‖ ≤ B + ‖A j y - y‖ := by
    intro n
    have hy' := add_smul_mem_piece hy hx (Nat.cast_nonneg n)
    have h := hb (y + (n : ℝ) • x)
    rw [hfA j hy', affine_apply_eq ℝ (A j), map_add, map_smul] at h
    have e : (A j).linear y + (n : ℝ) • (A j).linear x + A j 0 - (y + (n : ℝ) • x) =
        (A j y - y) + (n : ℝ) • d := by
      simp only [d, affine_apply_eq ℝ (A j) y, smul_sub]
      abel
    rw [e] at h
    have h3 : ‖(n : ℝ) • d‖ ≤ ‖(A j y - y) + (n : ℝ) • d‖ + ‖A j y - y‖ := by
      have := norm_sub_le ((A j y - y) + (n : ℝ) • d) (A j y - y)
      rwa [add_sub_cancel_left] at this
    rw [norm_smul, Real.norm_natCast] at h3
    linarith
  have hd : ‖d‖ = 0 := by
    by_contra hne
    have hpos : 0 < ‖d‖ := lt_of_le_of_ne (norm_nonneg _) (Ne.symm hne)
    obtain ⟨n, hn⟩ := exists_nat_gt ((B + ‖A j y - y‖) / ‖d‖)
    rw [div_lt_iff₀ hpos] at hn
    linarith [hbound n]
  exact sub_eq_zero.mp (norm_eq_zero.mp hd)
end main
end QOU.MathlibExt.PL
