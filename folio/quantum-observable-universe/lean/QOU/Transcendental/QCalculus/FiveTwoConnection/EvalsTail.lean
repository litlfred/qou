import QOU.Transcendental.QCalculus.FiveTwoConnection.EvalsQSum
import QOU.Transcendental.QCalculus.FiveTwoConnection.EvalsSmul
import QOU.Transcendental.MathlibExt.ConvergentSeries.EvalsGeometric
import QCalculus.FiveTwoStokesSource
import QOU.Transcendental.MathlibExt.PowerStateIntegral.LambertSwap
import QOU.Transcendental.MathlibExt.PowerStateIntegral.SeriesDefs

/-!
# The values of the tails of the two Lambert series

One step of the chain in `FiveTwoConnection.lean`.

Archimedean step: T3 evals_tail
-/

set_option autoImplicit false

namespace QOU.QCalculus.FiveTwoConnection

open Complex Set Filter Topology

open ConvergentSeries Complex.Faddeev
open QCalculus.FiveTwoStokesQSeries (E1 E2 geom geom_mul adm_E1 tail_one_succ tail_two_succ)

/-- **The tails** `∑_{j > n} qʲ/(1 − qʲ)` and `∑_{j > n} qʲ/(1 − qʲ)²`, with bounds that grow linearly in `n`. -/
theorem evals_tail {ρ : ℝ} {κ : ℂ} (hρ : 0 ≤ ρ) (h1 : ρ < 1) (hκ : ‖κ‖ ≤ ρ) : ∃ N : ℝ, 0 ≤ N ∧ ∀ n : ℕ,
    Evals ρ κ (E1 ℂ n) (N * (n + 1)) (lamOneInf κ - lamOne κ n) ∧
      Evals ρ κ (E2 ℂ n) (N * (n + 1)) (lamTwoInf κ - lamTwo κ n) := by
  have g0 : 0 ≤ (1 - ρ)⁻¹ := inv_nonneg.2 (by linarith)
  have g : ∀ s, Evals ρ κ (geom ℂ s) (1 - ρ)⁻¹ (1 - κ ^ (s + 1))⁻¹ := fun s =>
    evals_geometric hρ h1 hκ s (by rw [mul_comm]; exact geom_mul ℂ s)
  have mon : ∀ s, Evals ρ κ (PowerSeries.X ^ s) (ρ ^ s) (κ ^ s) := fun s => by
    simpa using evals_monomial ρ κ 1 s
  have t : ∀ s, Evals ρ κ (PowerSeries.X ^ (s + 1) * geom ℂ s) (ρ ^ (s + 1) * (1 - ρ)⁻¹) (κ ^ (s + 1) * (1 - κ ^ (s + 1))⁻¹) :=
    fun s => evals_mul hρ hκ (mon _) (g s)
  have s1 : Summable fun s : ℕ => ρ ^ (s + 1) := (summable_nat_add_iff 1).2 (summable_geometric_of_lt_one hρ h1)
  have s2 : Summable fun s : ℕ => ((s : ℝ) + 1) * ρ ^ (s + 1) := by
    have := (summable_nat_add_iff 1).2 (summable_pow_mul_geometric_of_norm_lt_one 1 (r := ρ) (by rwa [Real.norm_of_nonneg hρ]))
    refine this.congr fun s => ?_
    push_cast; ring
  have b1 : Evals ρ κ (E1 ℂ 0) (∑' s : ℕ, ρ ^ (s + 1) * (1 - ρ)⁻¹) (lamOneInf κ) := by
    have := evals_qSum hρ hκ (adm_E1 ℂ 0) (fun s => by simpa using t s) (s1.mul_right _)
    simpa [lamOneInf, div_eq_mul_inv, E1] using this
  have b2 : Evals ρ κ (E2 ℂ 0) (∑' s : ℕ, ((s : ℝ) + 1) * (ρ ^ (s + 1) * (1 - ρ)⁻¹)) (lamTwoInf κ) := by
    have c : ∀ s : ℕ, Evals ρ κ (((s : PowerSeries ℂ) + 1) * (PowerSeries.X ^ ((s + 1) * (0 + 1)) * geom ℂ s))
        (((s : ℝ) + 1) * (ρ ^ (s + 1) * (1 - ρ)⁻¹)) ((s + 1 : ℂ) * (κ ^ (s + 1) / (1 - κ ^ (s + 1)))) := fun s => by
      have m := evals_mul hρ hκ (evals_monomial ρ κ (s + 1) 0) (t s)
      have n : ‖(s + 1 : ℂ)‖ = (s : ℝ) + 1 := by
        rw [show (s + 1 : ℂ) = ((s + 1 : ℕ) : ℂ) by push_cast; ring, Complex.norm_natCast]; push_cast; ring
      simpa [n, div_eq_mul_inv] using m
    have := evals_qSum hρ hκ (fun s => (adm_E1 ℂ 0 s).mul_left ((s : PowerSeries ℂ) + 1)) c
      ((s2.mul_right (1 - ρ)⁻¹).congr fun s => by ring)
    rwa [(lambert_swap (hκ.trans_lt h1)).tsum_eq] at this
  have p1 : 0 ≤ ∑' s : ℕ, ρ ^ (s + 1) * (1 - ρ)⁻¹ := tsum_nonneg fun s => by positivity
  have p2 : 0 ≤ ∑' s : ℕ, ((s : ℝ) + 1) * (ρ ^ (s + 1) * (1 - ρ)⁻¹) := tsum_nonneg fun s => by positivity
  generalize ∑' s : ℕ, ρ ^ (s + 1) * (1 - ρ)⁻¹ = N1 at *
  generalize ∑' s : ℕ, ((s : ℝ) + 1) * (ρ ^ (s + 1) * (1 - ρ)⁻¹) = N2 at *
  have mono : ∀ {p M M' v}, Evals ρ κ p M v → M ≤ M' → Evals ρ κ p M' v := fun h l => by
    obtain ⟨⟨S, a, b⟩, c⟩ := h
    exact ⟨⟨S, a.trans l, b⟩, c⟩
  obtain ⟨G, hG⟩ : ∃ G, G = (1 - ρ)⁻¹ := ⟨_, rfl⟩
  rw [← hG] at g0 g t
  have pw : ∀ s : ℕ, ρ ^ (s + 1) ≤ 1 := fun s => pow_le_one₀ hρ h1.le
  refine ⟨N1 + N2 + G + G ^ 2, by positivity, fun n => ?_⟩
  induction n with
  | zero =>
    simp only [lamOne, lamTwo, Finset.range_zero, Finset.sum_empty, sub_zero, Nat.cast_zero, zero_add, mul_one]
    exact ⟨mono b1 (by nlinarith), mono b2 (by nlinarith)⟩
  | succ n ih =>
    obtain ⟨i1, i2⟩ := ih
    have u1 := evals_smul hρ hκ i1 (t n) 1 (-1)
    have u2 := evals_smul hρ hκ i2 (evals_mul hρ hκ (t n) (g n)) 1 (-1)
    rw [map_neg, map_one, one_mul, neg_one_mul, norm_neg, norm_one, one_mul, one_mul, one_mul, neg_one_mul] at u1 u2
    have e1 : E1 ℂ n + -(PowerSeries.X ^ (n + 1) * geom ℂ n) = E1 ℂ (n + 1) := by rw [tail_one_succ ℂ n]; ring
    have e2 : E2 ℂ n + -(PowerSeries.X ^ (n + 1) * geom ℂ n * geom ℂ n) = E2 ℂ (n + 1) := by
      rw [tail_two_succ ℂ n]; ring
    rw [e1] at u1
    rw [e2] at u2
    have q1 : ρ ^ (n + 1) * G ≤ G := mul_le_of_le_one_left g0 (pw n)
    have q2 : ρ ^ (n + 1) * G * G ≤ G ^ 2 := by rw [sq]; exact mul_le_mul_of_nonneg_right q1 g0
    constructor
    · convert mono u1 (?_ : _ ≤ (N1 + N2 + G + G ^ 2) * (((n + 1 : ℕ) : ℝ) + 1)) using 1
      · rw [lamOne, lamOne, Finset.sum_range_succ]; ring
      · push_cast; nlinarith [sq_nonneg G]
    · convert mono u2 (?_ : _ ≤ (N1 + N2 + G + G ^ 2) * (((n + 1 : ℕ) : ℝ) + 1)) using 1
      · rw [lamTwo, lamTwo, Finset.sum_range_succ, div_eq_mul_inv, ← inv_pow]; ring
      · push_cast; nlinarith [sq_nonneg G]

end QOU.QCalculus.FiveTwoConnection
