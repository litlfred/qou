import QOU.Transcendental.MathlibExt.LobachevskyMultiplication.SumSinAdd

/-!
# `LobachevskyMultiplication`: the Clausen function

The overview is in `LobachevskyMultiplication.lean`.

Archimedean step: T2 Cl_2_mul
-/

namespace LobachevskyMultiplication

open Finset ClausenFunctionMathlibFiller BlochWignerLobachevsky IdealTetrahedronConcavity

/-- **Multiplication formula for the Clausen function**, `Cl₂(nθ) = n ∑ⱼ Cl₂(θ + 2πj/n)`. -/
theorem Cl_2_mul (n : ℕ) (hn : n ≠ 0) (θ : ℝ) :
    Cl_2 (n * θ) = n * ∑ j ∈ range n, Cl_2 (θ + 2 * Real.pi * j / n) := by
  have hn' : (n : ℝ) ≠ 0 := by exact_mod_cast hn
  let F : ℕ → ℝ := fun k =>
    n * ((if n ∣ k + 1 then n * Real.sin (((k + 1 : ℕ) : ℝ) * θ) else 0) / ((k : ℝ) + 1) ^ 2)
  have hR : n * ∑ j ∈ range n, Cl_2 (θ + 2 * Real.pi * j / n) = ∑' k, F k := by
    unfold Cl_2
    rw [← Summable.tsum_finsetSum fun j _ => summable_clausen _, ← tsum_mul_left]
    refine tsum_congr fun k => ?_
    have h := sum_sin_add n hn (k + 1) θ
    simp only [F]
    rw [← sum_div, ← h]
    push_cast
    rfl
  let g : ℕ → ℕ := fun m => n * (m + 1) - 1
  have hg1 : ∀ m, g m + 1 = n * (m + 1) := fun m =>
    Nat.sub_add_cancel (Nat.mul_pos (Nat.pos_of_ne_zero hn) m.succ_pos)
  have hg : Function.Injective g := fun a b h => by
    have h' : n * (a + 1) = n * (b + 1) := by rw [← hg1, ← hg1, h]
    exact Nat.succ_injective (Nat.eq_of_mul_eq_mul_left (Nat.pos_of_ne_zero hn) h')
  have hsupp : Function.support F ⊆ Set.range g := fun k hk => by
    have hd : n ∣ k + 1 := by
      by_contra h
      exact hk (by simp [F, h])
    obtain ⟨c, hc⟩ := hd
    obtain ⟨m, rfl⟩ : ∃ m, c = m + 1 :=
      Nat.exists_eq_succ_of_ne_zero (by rintro rfl; simp at hc)
    exact ⟨m, Nat.succ_injective ((hg1 m).trans hc.symm)⟩
  rw [hR, ← hg.tsum_eq hsupp]
  unfold Cl_2
  refine tsum_congr fun m => ?_
  have h1 : ((g m : ℕ) : ℝ) + 1 = n * (m + 1) := by exact_mod_cast hg1 m
  have h2 : (m : ℝ) + 1 ≠ 0 := by positivity
  simp only [F, hg1, dvd_mul_right, if_true, h1]
  rw [show ((n * (m + 1) : ℕ) : ℝ) * θ = ((m : ℝ) + 1) * (n * θ) by push_cast; ring]
  field_simp

end LobachevskyMultiplication
