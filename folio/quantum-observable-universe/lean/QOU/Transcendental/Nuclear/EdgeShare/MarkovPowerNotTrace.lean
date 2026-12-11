import QOU.Transcendental.Nuclear.EdgeShare.Endpoints
import QOU.Transcendental.Nuclear.EdgeShare.GeometricShareNotRational

/-!
# A Markov power with irrational exponent is no trace value

`z_D^√2` is a rational function of `q^(1/N)` for no `N ≥ 1`, so the alternative bulk share
`BulkShareIsMarkovPowerSqrtTwo` (`QOU/Core/BulkShareUnknownMechanism.lean`) is no Hecke/Markov
trace value. The proof works for any irrational exponent.

Issue qou#12781; audit `docs/audits/2026-12-07-tf-edge-share-gluing.md`. No measured value
appears.
-/

namespace QOU.Nuclear.EdgeShareTraceNoGo

open Polynomial

theorem markovPower_sqrtTwo_not_rational {N : ℕ} (hN : 0 < N) :
    ¬ ∃ P Q : ℝ[X], Q ≠ 0 ∧ ∀ s : ℝ, 0 < s →
      zD (s ^ N) ^ Real.sqrt 2 * Q.eval s = P.eval s := by
  rintro ⟨P, Q, hQ, hPQ⟩
  have zD_factor : ∀ s : ℝ, 0 < s → zD (s ^ N) = s ^ ((3 * N : ℕ) : ℤ) * (1 / ((s ^ N) ^ 2 + 1)) := by
    intro s hs; unfold zD; rw [zpow_natCast, pow_mul']; field_simp
  have cont_inv : ContinuousWithinAt (fun t : ℝ => 1 / ((t ^ N) ^ 2 + 1)) (Set.Ioi 0) 0 :=
    (Continuous.div continuous_const (by fun_prop) (fun t => by positivity)).continuousWithinAt
  have h := no_rational_share (N := N) (α := 0) (β := ((3 * N : ℕ) : ℤ)) (φ := Real.sqrt 2)
    (by push_cast; omega) irrational_sqrt_two (A := fun _ => 1) (gA := fun _ => 1) (B := zD)
    (gB := fun t => 1 / ((t ^ N) ^ 2 + 1)) (fun _ _ => by simp) zD_factor
    (fun _ _ => one_pos) (fun s _ => by positivity) one_pos (by positivity)
    continuousWithinAt_const cont_inv
  exact h ⟨P, Q, hQ, fun s hs => by simpa using hPQ s hs⟩

end QOU.Nuclear.EdgeShareTraceNoGo
