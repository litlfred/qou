import QOU.Transcendental.QCalculus.FiveTwoConnection.EvalsSeries
import QOU.Transcendental.MathlibExt.PowerStateIntegral.ResSerJet
import QOU.Transcendental.MathlibExt.PowerStateIntegral.BilinearDefs

/-!
# The values of the series of the state integral

One step of the chain in `FiveTwoConnection.lean`.

Archimedean step: T3 evals_plus
-/

set_option autoImplicit false

namespace QOU.QCalculus.FiveTwoConnection

open Complex Set Filter Topology

open ConvergentSeries Complex.Faddeev
open QOU.QCalculus.GaroufalidisWheelerFigureEight (qPochFin)
open QCalculus.FiveTwoStokesQSeries (y)

/-- **The values of the series `y^k_m`**: they are the series of the bilinear formula at `X = q^{m-1}`. -/
theorem evals_plus {ρ : ℝ} {κ : ℂ} (hρ : 0 ≤ ρ) (h1 : ρ < 1) (hκ : ‖κ‖ ≤ ρ) (h0 : κ ≠ 0) (m : ℕ) : ∃ M v,
    Evals ρ κ (y ℂ 0 m) M (jetZero 2 κ (κ ^ m * κ⁻¹)) ∧
    Evals ρ κ (y ℂ 1 m) M (serOne 2 (m - 1) κ (κ ^ m * κ⁻¹)) ∧ Evals ρ κ (y ℂ 2 m) M v ∧
    2 * v + serOne 2 (m - 1) κ (κ ^ m * κ⁻¹) + (4 * lamTwoInf κ - 1 / 6) * jetZero 2 κ (κ ^ m * κ⁻¹) =
      serTwo 2 (m - 1) κ (κ ^ m * κ⁻¹) := by
  have e : ∀ k, QCalculus.FiveTwoStokesQSeries.plusTerm ℂ k m = fun n =>
      PowerSeries.C ((1 : ℂ) ^ n) * PowerSeries.X ^ (n * n + n * m) *
        QCalculus.FigureEightStokesQSeries.invQPoch ℂ n ^ 3 * QCalculus.FiveTwoStokesQSeries.weight ℂ k n (2 * n + m) :=
    fun k => funext fun n => by rw [QCalculus.FiveTwoStokesQSeries.plusTerm, one_pow, map_one, one_mul]
  have key : ∀ k, k < 3 → ∃ M, Evals ρ κ (y ℂ k m) M (∑' n, (κ ^ m * κ⁻¹) ^ n * (resCoef 2 κ 1 n *
      weightVal κ k n (2 * n + m))) := fun k hk => by
    obtain ⟨M, h⟩ := evals_series hρ h1 hκ (σ := 1) (s := m) (by simp) hk (ex := fun n => n * n + n * m) (fun n =>
      (Nat.div_le_self _ _).trans ((Nat.mul_le_mul_left n (Nat.sub_le n 1)).trans (Nat.le_add_right _ _)))
      (fun n => le_rfl) (e k ▸ QCalculus.FiveTwoStokesQSeries.adm_plus ℂ k m)
    refine ⟨M, ?_⟩
    rw [QCalculus.FiveTwoStokesQSeries.y, e]
    convert h using 1
    refine tsum_congr fun n => ?_
    have r : resCoef 2 κ 1 n = κ ^ (n * (n + 1)) * (qPochFin κ κ n)⁻¹ ^ 3 := by
      induction n with
      | zero => simp [resCoef, qPochFin]
      | succ n ih =>
        rw [resCoef, Finset.prod_range_succ, ← resCoef, ih, qPochFin, qPochFin, Finset.prod_range_succ, mul_inv, mul_pow,
          show (n + 1) * (n + 1 + 1) = n * (n + 1) + (n + 1) * 2 by ring, pow_add, mul_one, div_eq_mul_inv, ← inv_pow,
          pow_one, mul_comm (κ ^ n) κ]
        ring
    have x : κ ^ (n * n + n * m) = (κ ^ m * κ⁻¹) ^ n * κ ^ (n * (n + 1)) := by
      rw [mul_pow, inv_pow, ← pow_mul, show n * n + n * m = m * n + n * n by ring,
        show n * (n + 1) = n * n + n by ring, pow_add, pow_add]
      field_simp
    rw [one_pow, one_mul, r, x]; ring
  obtain ⟨M0, k0⟩ := key 0 (by norm_num)
  obtain ⟨M1, k1⟩ := key 1 (by norm_num)
  obtain ⟨M2, k2⟩ := key 2 (by norm_num)
  obtain ⟨u, hu, J⟩ := resSer_jet two_ne_zero h1 ‖κ ^ m * κ⁻¹‖
  obtain ⟨-, -, -, -, B⟩ := J κ (κ ^ m * κ⁻¹) hκ le_rfl
  have s0 := (hu.of_norm_bounded fun n => (B n).1).hasSum
  have s1 := (hu.of_norm_bounded fun n => (B n).2.1).hasSum
  have s2 := (hu.of_norm_bounded fun n => (B n).2.2).hasSum
  have w1 : ∀ n : ℕ, weightVal κ 1 n (2 * n + m) = resLog 2 κ n + serShift 2 (m - 1) κ := fun n => by
    simp only [weightVal, resLog, serShift]; push_cast; ring
  have w2 : ∀ n : ℕ, weightVal κ 2 n (2 * n + m) = ((resLog 2 κ n + serShift 2 (m - 1) κ) ^ 2 -
      (resLog 2 κ n + serShift 2 (m - 1) κ) - 3 * (lamTwoInf κ - lamTwo κ n)) / 2 := fun n => by
    rw [← w1]; rfl
  have v0 : ∑' n, (κ ^ m * κ⁻¹) ^ n * (resCoef 2 κ 1 n * weightVal κ 0 n (2 * n + m)) = jetZero 2 κ (κ ^ m * κ⁻¹) :=
    tsum_congr fun n => by simp [weightVal]
  have v1 : HasSum (fun n => (κ ^ m * κ⁻¹) ^ n * (resCoef 2 κ 1 n * weightVal κ 1 n (2 * n + m)))
      (serOne 2 (m - 1) κ (κ ^ m * κ⁻¹)) := by
    refine (s1.add (s0.mul_left (serShift 2 (m - 1) κ))).congr_fun fun n => ?_
    rw [w1]; ring
  have v2 := (s2.add ((s1.mul_left (serShift 2 (m - 1) κ - 1 / 2)).add
    (s0.mul_left ((serShift 2 (m - 1) κ ^ 2 - serShift 2 (m - 1) κ - 3 * lamTwoInf κ) / 2)))).congr_fun
    (g := fun n => (κ ^ m * κ⁻¹) ^ n * (resCoef 2 κ 1 n * weightVal κ 2 n (2 * n + m))) fun n => by dsimp only; rw [w2]; ring
  rw [v0] at k0
  rw [v1.tsum_eq] at k1
  have mono : ∀ {p M v}, Evals ρ κ p M v → M ≤ |M0| + |M1| + |M2| → Evals ρ κ p (|M0| + |M1| + |M2|) v := fun h l => by
    obtain ⟨⟨S, a, b⟩, c⟩ := h
    exact ⟨⟨S, a.trans l, b⟩, c⟩
  have a0 := le_abs_self M0
  have a1 := le_abs_self M1
  have a2 := le_abs_self M2
  refine ⟨_, _, mono k0 (by linarith [abs_nonneg M1, abs_nonneg M2]), mono k1 (by linarith [abs_nonneg M0, abs_nonneg M2]),
    mono k2 (by linarith [abs_nonneg M0, abs_nonneg M1]), ?_⟩
  rw [v2.tsum_eq]
  rw [show ∑' n, (κ ^ m * κ⁻¹) ^ n * resCoef 2 κ 1 n = jetZero 2 κ (κ ^ m * κ⁻¹) from rfl,
    show ∑' n, (κ ^ m * κ⁻¹) ^ n * (resCoef 2 κ 1 n * resLog 2 κ n) = jetOne 2 κ (κ ^ m * κ⁻¹) from rfl,
    show ∑' n, (κ ^ m * κ⁻¹) ^ n * (resCoef 2 κ 1 n * ((resLog 2 κ n ^ 2 + 3 * lamTwo κ n) / 2)) =
      jetTwo 2 κ (κ ^ m * κ⁻¹) from rfl]
  unfold serTwo serOne
  push_cast
  ring

end QOU.QCalculus.FiveTwoConnection
