import QOU.Transcendental.MathlibExt.CyclicPoch.BDiff
import QOU.Transcendental.MathlibExt.CyclicPoch.BEq
import QOU.Transcendental.MathlibExt.CyclicPoch.ShiftNeOne

/-!
# `B` and complex conjugation

Archimedean step: T3 B_conj
-/

set_option autoImplicit false

namespace QOU.MathlibExt.CyclicPoch

open Complex Finset ComplexConjugate Topology Filter

/-- `B z - conj (B (conj z)) = (2πi/N)(z - (N-1)/2)` on `|Re z| < 1`, because `ψ u + ψ (-u) = 2πi/N`. -/
theorem B_conj {N : ℕ} (hN : N ≠ 0) {z : ℂ} (h1 : -1 < z.re) (h2 : z.re < 1) :
    B N z = 2 * Real.pi * I / N * (z - (N - 1) / 2) + conj (B N (conj z)) := by
  have hN' : (N : ℂ) ≠ 0 := Nat.cast_ne_zero.2 hN
  have oS : IsOpen {s : ℂ | -1 < s.re ∧ s.re < 1} :=
    (isOpen_lt continuous_const continuous_re).inter (isOpen_lt continuous_re continuous_const)
  have hs : ∀ (w : ℂ) (M : ℕ), ∑ k ∈ range M, ((k : ℂ) + 1 + w) = M * (M + 1) / 2 + M * w := fun w M => by
    induction M with
    | zero => simp
    | succ M ih => rw [sum_range_succ, ih]; push_cast; ring
  have c2 : conj (2 : ℂ) = 2 := by rw [← ofReal_ofNat, conj_ofReal]
  have key : ∀ z : ℂ, -1 < z.re → z.re < 1 → z ≠ 0 → B N z = 2 * Real.pi * I / N * (z - (N - 1) / 2) + conj (B N (conj z)) := by
    intro z h1 h2 h0
    have hz : 2 * Real.pi * I / N * (z - (N - 1) / 2) = ∑ k ∈ range N, ((k : ℂ) + 1 + z - N) / N * (2 * Real.pi * I / N) := by
      rw [← sum_mul, ← sum_div]
      simp only [add_sub_assoc]
      rw [hs]; field_simp; ring
    rw [B_eq hN h0, B_eq hN (by simpa using h0), hz, map_sum, ← sum_add_distrib]
    refine sum_congr rfl fun k hk => ?_
    have hne := shift_ne_one (mem_range.1 hk) h1 h2 h0
    have e : conj (cexp (2 * Real.pi * I / N * (conj z + (k + 1)))) = (cexp (2 * Real.pi * I / N * (z + (k + 1))))⁻¹ := by
      rw [← exp_conj, ← exp_neg]; congr 1; simp [c2]; ring
    simp only [map_mul, map_div₀, map_sub, map_add, map_neg, map_one, map_natCast, conj_conj, e, conj_I, conj_ofReal, c2]
    set X := cexp (2 * Real.pi * I / N * (z + (k + 1)))
    have hX : X ≠ 0 := exp_ne_zero _
    have h3 : 1 - X ≠ 0 := sub_ne_zero.2 hne.symm
    have h4 : 1 - X⁻¹ ≠ 0 := sub_ne_zero.2 fun h => hne (by rw [← inv_inv X, ← h, inv_one])
    have h5 : X⁻¹ / (1 - X⁻¹) = -1 / (1 - X) := by
      rw [div_eq_div_iff h4 h3]; field_simp; ring
    have h6 : X / (1 - X) = 1 / (1 - X) - 1 := by field_simp; ring
    rw [mul_div_assoc _ X, mul_div_assoc _ X⁻¹, h5, h6]
    ring
  rcases eq_or_ne z 0 with rfl | h0
  · have cB : ContinuousAt (B N) 0 := (differentiableOn_B hN).continuousOn.continuousAt (oS.mem_nhds (by simp))
    have c3 : ContinuousAt (fun z => 2 * Real.pi * I / N * (z - (N - 1) / 2) + conj (B N (conj z))) 0 := by
      have h4 : ContinuousAt (fun z : ℂ => B N (conj z)) 0 :=
        ContinuousAt.comp (f := fun z : ℂ => conj z) (g := B N) (by simpa using cB) continuous_conj.continuousAt
      exact ContinuousAt.add (by fun_prop) (continuous_conj.continuousAt.comp h4)
    refine ((cB.eventuallyEq_nhds_iff_eventuallyEq_nhdsNE c3).1 ?_).self_of_nhds
    filter_upwards [self_mem_nhdsWithin, mem_nhdsWithin_of_mem_nhds (oS.mem_nhds (by simp : (0 : ℂ) ∈ _))] with w hw hw2
    exact key w hw2.1 hw2.2 hw
  · exact key z h1 h2 h0

end QOU.MathlibExt.CyclicPoch
