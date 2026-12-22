import QOU.Transcendental.BraidKnotOctonion.CyclotomicCl3OrbitSumReal.SummableInvCube
import BraidKnotOctonion.CyclotomicCl3OrbitSum
import Mathlib.NumberTheory.ZetaValues
import MathlibExt.Polylogarithm

/-!
# `CyclotomicCl3OrbitSumReal`, step 3 of 4: `tsum_multiples`

Split from `QOU.Transcendental.BraidKnotOctonion.CyclotomicCl3OrbitSumReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 tsum_multiples
-/


namespace QOU.Transcendental.BraidKnotOctonion.CyclotomicCl3OrbitSumReal

open QOU.BraidKnot.CyclotomicCl3OrbitSum


theorem tsum_multiples (N : ℕ) (hN : 1 ≤ N) :
    ∑' m : ℕ, (if N ∣ m then 1 / (m : ℝ) ^ 3 else 0)
      = (∑' m : ℕ, 1 / (m : ℝ) ^ 3) / (N : ℝ) ^ 3 := by
  have hinj : Function.Injective (fun j : ℕ => N * j) :=
    fun a b h => Nat.eq_of_mul_eq_mul_left (by omega) h
  have hsupp : Function.support (fun m : ℕ => if N ∣ m then 1 / (m : ℝ) ^ 3 else 0)
      ⊆ Set.range (fun j : ℕ => N * j) := by
    intro m hm
    by_contra h
    apply hm
    have : ¬ N ∣ m := fun ⟨j, hj⟩ => h ⟨j, hj.symm⟩
    simp [this]
  rw [← hinj.tsum_eq hsupp]
  simp only [dvd_mul_right, if_true]
  rw [← tsum_div_const]
  congr 1
  funext j
  push_cast
  have hN0 : (N : ℝ) ≠ 0 := by exact_mod_cast (show N ≠ 0 by omega)
  rcases eq_or_ne (j : ℝ) 0 with h | h
  · simp [h]
  · field_simp


end QOU.Transcendental.BraidKnotOctonion.CyclotomicCl3OrbitSumReal
