import QOU.Transcendental.QCalculus.FigureEightResurgence.Defs

/-!
# The size of `1/(ρ; ρ)_k`

One step of the chain in `FigureEightResurgence.lean`.

`−log (1 − ρʲ) = ∑ ρ^{jn}/n`, and `∑_j ρ^{jn} ≤ 1/(ny)` for `ρ = e^{−y}`.

Archimedean step: T3 inv_pochFin_le
-/

set_option autoImplicit false

namespace QOU.QCalculus.FigureEightResurgence

open Complex Set Filter Topology MeasureTheory
open QOU.QCalculus.GaroufalidisWheelerSlash QOU.QCalculus.GaroufalidisWheelerFigureEight

/-- `1/(ρ;ρ)_k ≤ e^{Z/y}` for `ρ = e^{−y}`, `Z = ∑ 1/(n+1)²`. -/
theorem inv_pochFin_le {y : ℝ} (hy : 0 < y) (k : ℕ) :
    (∏ i ∈ Finset.range k, (1 - Real.exp (-y) ^ (i + 1)))⁻¹ ≤
      Real.exp ((∑' n : ℕ, 1 / ((n : ℝ) + 1) ^ 2) / y) := by
  set ρ := Real.exp (-y) with hρ
  have r0 : 0 < ρ := Real.exp_pos _
  have r1 : ρ < 1 := Real.exp_lt_one_iff.2 (by linarith)
  have rp : ∀ i : ℕ, 0 < ρ ^ (i + 1) ∧ ρ ^ (i + 1) < 1 := fun i =>
    ⟨by positivity, pow_lt_one₀ r0.le r1 (Nat.succ_ne_zero i)⟩
  have pos : 0 < ∏ i ∈ Finset.range k, (1 - ρ ^ (i + 1)) :=
    Finset.prod_pos fun i _ => sub_pos.2 (rp i).2
  have hL : ∀ i : ℕ, HasSum (fun n : ℕ => (ρ ^ (i + 1)) ^ (n + 1) / ((n : ℝ) + 1))
      (-Real.log (1 - ρ ^ (i + 1))) := fun i =>
    Real.hasSum_pow_div_log_of_abs_lt_one (by rw [abs_of_pos (rp i).1]; exact (rp i).2)
  have sZ : Summable fun n : ℕ => 1 / ((n : ℝ) + 1) ^ 2 := by
    have := (summable_nat_add_iff 1).2 (Real.summable_one_div_nat_pow.2 (by norm_num : 1 < 2))
    simpa using this
  have hS := hasSum_sum (s := Finset.range k) fun i _ => hL i
  have b : ∀ n : ℕ, ∑ i ∈ Finset.range k, (ρ ^ (i + 1)) ^ (n + 1) / ((n : ℝ) + 1) ≤
      1 / ((n : ℝ) + 1) ^ 2 / y := fun n => by
    have x0 : 0 < ((n : ℝ) + 1) * y := by positivity
    set z := ρ ^ (n + 1) with hz
    have z0 : 0 < z := by positivity
    have z1 : z < 1 := (rp n).2
    have g := (summable_geometric_of_lt_one z0.le z1).sum_le_tsum (Finset.range k) fun i _ => by positivity
    rw [tsum_geometric_of_lt_one z0.le z1] at g
    have e : z / (1 - z) ≤ 1 / (((n : ℝ) + 1) * y) := by
      have h1 : z = Real.exp (-(((n : ℝ) + 1) * y)) := by
        rw [hz, hρ, ← Real.exp_nat_mul]; congr 1; push_cast; ring
      have h2 := Real.add_one_le_exp (((n : ℝ) + 1) * y)
      have h3 : z * Real.exp (((n : ℝ) + 1) * y) = 1 := by rw [h1, ← Real.exp_add]; simp
      rw [div_le_div_iff₀ (by linarith) x0]
      nlinarith
    calc _ = z * (∑ i ∈ Finset.range k, z ^ i) / ((n : ℝ) + 1) := by
          rw [Finset.mul_sum, Finset.sum_div]
          exact Finset.sum_congr rfl fun i _ => by
            rw [← pow_succ', hz, ← pow_mul, ← pow_mul, mul_comm (i + 1)]
      _ ≤ z * (1 - z)⁻¹ / ((n : ℝ) + 1) := by gcongr
      _ = z / (1 - z) / ((n : ℝ) + 1) := by rw [div_eq_mul_inv z]
      _ ≤ 1 / (((n : ℝ) + 1) * y) / ((n : ℝ) + 1) := by gcongr
      _ = _ := by field_simp
  have key := hasSum_le b hS (sZ.hasSum.div_const y)
  rw [Finset.sum_neg_distrib, ← Real.log_prod (hf := fun i _ => (sub_pos.2 (rp i).2).ne')] at key
  rw [← Real.exp_log (inv_pos.2 pos), Real.log_inv]
  exact Real.exp_le_exp.2 key

end QOU.QCalculus.FigureEightResurgence
