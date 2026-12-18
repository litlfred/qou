import QOU.Transcendental.Zeta.CarlsonTheorem.SinSqHalf
import QOU.Transcendental.Zeta.CarlsonTheorem
import QOU.Transcendental.Zeta.CarlsonTheorem.NormSGe

/-!
# `CarlsonTheorem`, step 7 of 15: `norm_quot_near`

Split from `QOU.Transcendental.Zeta.CarlsonTheorem` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `CarlsonTheorem.lean`, which holds step 1.

Archimedean step: T3 norm_quot_near
-/

open Complex Filter Topology Set Asymptotics Bornology
namespace QOU.Transcendental.Zeta.CarlsonTheorem
section Bounds
variable {f : ℂ → ℂ} {C τ : ℝ}

theorem norm_quot_near (hb : ∀ w : ℂ, -1 ≤ w.re → ‖f w‖ ≤ C * Real.exp (τ * ‖w‖))
    (hC : 0 ≤ C) (hτ : 0 ≤ τ) (hf : DifferentiableOn ℂ (quot f) {w : ℂ | -1 < w.re})
    {z : ℂ} (hre : 0 ≤ z.re) (him : |z.im| ≤ 1) :
    ‖quot f z‖ ≤ C * Real.exp (τ * (‖z‖ + 2)) := by
  set n : ℤ := round z.re with hn
  have hround : |z.re - n| ≤ 1 / 2 := abs_sub_round z.re
  have hr1 := abs_le.1 hround
  have hn0 : (0 : ℝ) ≤ n := by
    have h1 : (-1 : ℝ) < n := by linarith
    have h2 : (-1 : ℤ) < n := by exact_mod_cast h1
    exact_mod_cast (show (0 : ℤ) ≤ n by omega)
  have hab : (n : ℝ) - 1 / 2 < n + 1 / 2 := by linarith
  have h11 : (-1 : ℝ) < 1 := by norm_num
  have hcl : closure (Ioo ((n : ℝ) - 1 / 2) (n + 1 / 2) ×ℂ Ioo (-1 : ℝ) 1) ⊆
      {w : ℂ | -1 < w.re} := by
    rw [closure_reProdIm, closure_Ioo hab.ne, closure_Ioo h11.ne]
    intro w hw
    simp only [mem_reProdIm, mem_Icc] at hw
    show -1 < w.re
    linarith [hw.1.1]
  have hd : DiffContOnCl ℂ (quot f) (Ioo ((n : ℝ) - 1 / 2) (n + 1 / 2) ×ℂ Ioo (-1 : ℝ) 1) :=
    (hf.mono hcl).diffContOnCl
  refine norm_le_of_forall_mem_frontier_norm_le ((Metric.isBounded_Ioo _ _).reProdIm (Metric.isBounded_Ioo _ _))
    hd (fun w hw => ?_) ?_
  · rw [frontier_reProdIm, closure_Ioo hab.ne, frontier_Ioo h11, closure_Ioo h11.ne,
      frontier_Ioo hab] at hw
    have key : (n : ℝ) - 1 / 2 ≤ w.re ∧ w.re ≤ n + 1 / 2 ∧ |w.im| ≤ 1 ∧ 1 ≤ ‖S w‖ := by
      rcases hw with ⟨h1, h2⟩ | ⟨h1, h2⟩
      · simp only [mem_preimage, mem_Icc, mem_insert_iff, mem_singleton_iff] at h1 h2
        have him1 : |w.im| = 1 := by rcases h2 with h | h <;> simp [h]
        refine ⟨h1.1, h1.2, him1.le, ?_⟩
        apply one_le_norm_sin_of_im
        rw [S_im, abs_mul, abs_of_pos Real.pi_pos, him1]
        linarith [Real.two_le_pi]
      · simp only [mem_preimage, mem_Icc, mem_insert_iff, mem_singleton_iff] at h1 h2
        refine ⟨by rcases h1 with h | h <;> linarith, by rcases h1 with h | h <;> linarith,
          abs_le.2 ⟨h2.1, h2.2⟩, ?_⟩
        apply one_le_norm_sin_of_re
        rw [S_re]
        rcases h1 with h | h
        · rw [h, show (n : ℝ) - 1 / 2 = n + (-1 / 2) by ring]
          exact sin_sq_half n _ (Or.inr rfl)
        · rw [h]; exact sin_sq_half n _ (Or.inl rfl)
    obtain ⟨k1, k2, k3, k4⟩ := key
    have hS0 : S w ≠ 0 := norm_pos_iff.1 (lt_of_lt_of_le one_pos k4)
    have hwre : -1 ≤ w.re := by linarith
    have hwn : ‖w‖ ≤ ‖z‖ + 2 := by
      have := norm_le_abs_re_add_abs_im w
      have h1 : |w.re| ≤ n + 1 / 2 := abs_le.2 ⟨by linarith, k2⟩
      have h2 : (n : ℝ) ≤ ‖z‖ + 1 / 2 := by linarith [re_le_norm z]
      linarith
    rw [quot_eq_of_ne hS0, norm_div]
    calc ‖f w‖ / ‖S w‖ ≤ ‖f w‖ := div_le_self (norm_nonneg _) k4
      _ ≤ C * Real.exp (τ * ‖w‖) := hb w hwre
      _ ≤ C * Real.exp (τ * (‖z‖ + 2)) := by gcongr
  · rw [closure_reProdIm, closure_Ioo hab.ne, closure_Ioo h11.ne]
    exact ⟨⟨by linarith, by linarith⟩, abs_le.1 him⟩

end Bounds
end QOU.Transcendental.Zeta.CarlsonTheorem
