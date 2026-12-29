import QOU.Transcendental.QCalculus.FiveTwoConnection.EvalsSeries

/-!
# The series on the other side converge

One step of the chain in `FiveTwoConnection.lean`.

Archimedean step: T3 evals_minus
-/

set_option autoImplicit false

namespace QOU.QCalculus.FiveTwoConnection

open Complex Set Filter Topology

open ConvergentSeries

/-- The series `z^k_κ` converge in the unit disc. -/
theorem evals_minus {ρ : ℝ} {κ : ℂ} (hρ : 0 ≤ ρ) (h1 : ρ < 1) (hκ : ‖κ‖ ≤ ρ) {k : ℕ} (hk : k < 3) (m : ℕ) :
    ∃ M v, Evals ρ κ (QCalculus.FiveTwoStokesQSeries.z ℂ k m) M v := by
  have e : QCalculus.FiveTwoStokesQSeries.minusTerm ℂ k m = fun n =>
      PowerSeries.C ((-1 : ℂ) ^ n) * PowerSeries.X ^ (n * (n - 1) / 2 + n * m) *
        QCalculus.FigureEightStokesQSeries.invQPoch ℂ n ^ 3 * QCalculus.FiveTwoStokesQSeries.weight ℂ k n (n + m) :=
    funext fun n => by rw [QCalculus.FiveTwoStokesQSeries.minusTerm, map_pow, map_neg, map_one]
  obtain ⟨M, h⟩ := evals_series hρ h1 hκ (σ := -1) (s := m) (by simp) hk (fun n => Nat.le_add_right _ _)
    (fun n => (by omega : n + m ≤ 2 * n + m)) (e ▸ QCalculus.FiveTwoStokesQSeries.adm_minus ℂ k m)
  exact ⟨M, _, by rw [QCalculus.FiveTwoStokesQSeries.z, e]; exact h⟩

end QOU.QCalculus.FiveTwoConnection
