import QOU.Transcendental.MathlibExt.ConeProdGrowth.NormIteratedFDerivConeOpLe

/-!
# The growth of products of cone operators

Let `K` be a convex subset of a convex open set `U`, on which the iterated derivatives of a form
`η` of order at most `j` are bounded by `M`.  A product of `k` cone operators with vertices in `K`
and at distance at most `R` from the points of `K`, `R ≥ 1`, has derivatives of order at most `j`
bounded by a constant times `M Rᵏ` on `K`.  Products of cone operators are natural for linear maps.

* `SmoothForms.norm_iteratedFDeriv_coneProd_le`: the bound.
* `SmoothForms.pull_coneProd`: naturality.

Archimedean step: T3 `SmoothForms.norm_iteratedFDeriv_coneProd_le`
-/

namespace MathlibExt.SmoothForms

open AveragingZigzag HomotopyDescent Set TopologicalSpace Poincare MeasureTheory
open scoped ContDiff Topology

variable {Γ E F : Type} [Group Γ] [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F]
  [NormedSpace ℝ F] [CompleteSpace F] {U : Opens E}

omit [Group Γ] [CompleteSpace F] in
/-- **The growth of products of cone operators.** -/
theorem norm_iteratedFDeriv_coneProd_le (hU : Convex ℝ (U : Set E)) {K : Set E} (hKU : K ⊆ U)
    (hK : Convex ℝ K) (x : Γ → U) (k : ℕ) (γ : Fin k → Γ) (hx : ∀ i, (x (γ i) : E) ∈ K) {R : ℝ}
    (hR : 1 ≤ R) (hKR : ∀ i, ∀ y ∈ K, ‖y - x (γ i)‖ ≤ R) {j : ℕ} {M : ℝ} (t : TotalForms F U)
    (hM : ∀ n, ∀ i ≤ j, ∀ y ∈ K, ‖iteratedFDeriv ℝ i (t n).1 y‖ ≤ M) (n : ℕ) {i : ℕ} (hi : i ≤ j)
    {y : E} (hy : y ∈ K) :
    ‖iteratedFDeriv ℝ i (coneProd F hU x k γ t n).1 y‖ ≤ (2 ^ j * j.factorial * R) ^ k * M := by
  induction k generalizing t M with
  | zero =>
    rw [pow_zero, one_mul]
    exact hM n i hi y hy
  | succ k ih =>
    rw [pow_succ, mul_assoc]
    refine ih (Fin.tail γ) (fun i => hx i.succ) (fun i => hKR i.succ) (totalCone hU (x (γ 0)) t)
      fun n i hi y hy => ?_
    have hM0 : 0 ≤ M := (norm_nonneg _).trans (hM 0 0 j.zero_le y hy)
    refine (norm_iteratedFDeriv_coneOp_le hU hKU hK (hx 0) hR (hKR 0)
      (fun i' hi' => hM (n + 1) i' (hi'.trans hi)) hy).trans ?_
    rw [mul_right_comm]
    refine mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right ?_ (zero_le_one.trans hR)) hM0
    exact mul_le_mul (pow_le_pow_right₀ one_le_two hi) (by exact_mod_cast Nat.factorial_le hi)
      (Nat.cast_nonneg _) (by positivity)

end MathlibExt.SmoothForms
