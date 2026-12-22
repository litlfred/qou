import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.Defs

/-!
# `GaroufalidisWheelerConnection`, step 1 of 109: `seq_eq_zero`

One archimedean step per module; the overview is in `GaroufalidisWheelerConnection.lean`.

Archimedean step: T2 seq_eq_zero
-/

set_option autoImplicit false

namespace QOU.QCalculus.GaroufalidisWheelerConnection

open Filter Topology Finset
open QOU.QCalculus.GaroufalidisWheelerFigureEight MathlibExt.QEulerSeries
open QOU.QCalculus.GaroufalidisWheelerSlash (e e_add e_half e_int e_ne_zero e_one)
open MathlibExt.QPochhammerTheta (jacobiTheta jacobiThetaTerm jacobiTheta_div_q jacobiTheta_mul_q
  jacobiTheta_one)
open QOU.Core.QGammaTower (qPoch)
open QOU.Core.QPochhammerConvolution

/-- contraction uniqueness -/
theorem seq_eq_zero {w α β : ℕ → ℂ} {ε : ℕ → ℝ} (he : Summable ε)
    (hr : ∀ n, w n = α n * w (n + 1) + β n * w (n + 2))
    (hb : ∀ n, ‖α n‖ + ‖β n‖ ≤ 1 + ε n) (h0 : Tendsto w atTop (𝓝 0)) (hp : ∀ n, 0 ≤ ε n) :
    ∀ n, w n = 0 := by
  set M : ℕ → ℝ := fun n => max ‖w n‖ ‖w (n + 1)‖ with hM
  have hMt : Tendsto M atTop (𝓝 0) := by
    simpa using h0.norm.max ((tendsto_add_atTop_iff_nat 1).2 h0).norm
  have hM0 : ∀ n, 0 ≤ M n := fun n => (norm_nonneg _).trans (le_max_left _ _)
  have step : ∀ n, M n ≤ Real.exp (ε n) * M (n + 1) := by
    intro n
    have h1 : 1 ≤ Real.exp (ε n) := Real.one_le_exp (hp n)
    refine max_le ?_ ?_
    · calc ‖w n‖ ≤ ‖α n‖ * ‖w (n + 1)‖ + ‖β n‖ * ‖w (n + 2)‖ := by
            rw [hr n]; exact (norm_add_le _ _).trans (by simp)
        _ ≤ ‖α n‖ * M (n + 1) + ‖β n‖ * M (n + 1) := by
            gcongr
            · exact le_max_left _ _
            · exact le_max_right _ _
        _ ≤ (1 + ε n) * M (n + 1) := by
            rw [← add_mul]; exact mul_le_mul_of_nonneg_right (hb n) (hM0 _)
        _ ≤ _ := mul_le_mul_of_nonneg_right (by linarith [Real.add_one_le_exp (ε n)]) (hM0 _)
    · exact (le_max_left _ _).trans (le_mul_of_one_le_left (hM0 _) h1)
  have key : ∀ N n, M n ≤ Real.exp (∑ j ∈ Finset.range N, ε (n + j)) * M (n + N) := by
    intro N
    induction N with
    | zero => intro n; simp
    | succ N ih =>
      intro n
      refine (ih n).trans ?_
      rw [Finset.sum_range_succ, Real.exp_add, mul_assoc]
      exact mul_le_mul_of_nonneg_left (step (n + N)) (Real.exp_pos _).le
  intro n
  have h2 : ∀ N, M n ≤ Real.exp (∑' j, ε (n + j)) * M (n + N) := by
    intro N
    refine (key N n).trans (mul_le_mul_of_nonneg_right ?_ (hM0 _))
    refine Real.exp_le_exp.2 (Summable.sum_le_tsum _ (fun i _ => hp _) ?_)
    simpa [add_comm] using (summable_nat_add_iff n).2 he
  have h3 : M n ≤ 0 := by
    have ht : Tendsto (fun N => Real.exp (∑' j, ε (n + j)) * M (n + N)) atTop (𝓝 0) := by
      have := ((tendsto_add_atTop_iff_nat n).2 hMt).const_mul (Real.exp (∑' j, ε (n + j)))
      simpa [add_comm] using this
    exact ge_of_tendsto' ht h2
  exact norm_le_zero_iff.1 ((le_max_left _ _).trans h3)

end QOU.QCalculus.GaroufalidisWheelerConnection
