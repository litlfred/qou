import QOU.Transcendental.BraidsAndKnots.QBetaPerBlockChiClosedFormsReal.Taylor47DiffAtIterDeriv

/-!
# `QBetaPerBlockChiClosedFormsReal`, step 3 of 38: `Taylor47.iteratedDeriv_polysum_one`

Split from `QOU.Transcendental.BraidsAndKnots.QBetaPerBlockChiClosedFormsReal` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 Taylor47.iteratedDeriv_polysum_one
-/

namespace QOU.BraidKnot
open Topology
section QBetaTaylorOrders47
open Finset
lemma Taylor47.iteratedDeriv_polysum_one (c : ℕ → ℝ) (j : ℕ) :
    ∀ M : ℕ, iteratedDeriv j (fun x : ℝ => ∑ m ∈ range M, c m * x ^ m) 1
      = ∑ m ∈ range M, c m * (m.descFactorial j : ℝ) := by
  intro M
  induction M with
  | zero =>
    have key : ∀ i : ℕ, iteratedDeriv i (fun _ : ℝ => (0:ℝ)) = fun _ => 0 := fun i => by
      induction i with
      | zero => rfl
      | succ k ih => rw [iteratedDeriv_succ, ih]; funext x; simp
    simp only [Finset.range_zero, Finset.sum_empty, key j]
  | succ M ihM =>
    have hsplit : (fun x : ℝ => ∑ m ∈ range (M + 1), c m * x ^ m)
        = (fun x : ℝ => ∑ m ∈ range M, c m * x ^ m) + (fun x : ℝ => c M * x ^ M) := by
      funext x; simp [Finset.sum_range_succ]
    rw [hsplit, iteratedDeriv_add (by fun_prop) (by fun_prop), ihM,
        iteratedDeriv_const_mul (by fun_prop), Taylor47.iteratedDeriv_pow_eq M j,
        Finset.sum_range_succ]
    simp
end QBetaTaylorOrders47
end QOU.BraidKnot
