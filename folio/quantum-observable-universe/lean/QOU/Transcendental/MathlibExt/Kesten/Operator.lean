import MathlibExt.WeightedGraph.Amenable
import Mathlib.Analysis.Normed.Lp.lpSpace
import Mathlib.Analysis.RCLike.Basic
import Mathlib.Analysis.NormedSpace.OperatorNorm.NormedSpace

/-!
# A weighted graph as a bounded operator on `ℓ²`

Let `N` be a symmetric, non-negative, locally finite matrix with a positive eigenvector. A bound `r` for its quadratic form on finitely
supported vectors is a bound for `N` on `ℓ²(I)` (`memℓp_act`). The inequality for finite sums is `WeightedGraph.sum_sq_le`, over an
ordered commutative ring. `WeightedGraph.l2op` is the operator.

Archimedean step: T3 memℓp_act

-- Ref: [kesten1959]; [popa1994].
-/

set_option autoImplicit false

open Finset

namespace MathlibExt.WeightedGraph

variable {I : Type*} [DecidableEq I] (G : WeightedGraph I ℝ) {𝕜 : Type*} [RCLike 𝕜]

/-- `(N x)_a = ∑_b N_{ab} x_b` for an arbitrary vector; the sum is finite. -/
noncomputable def act (x : I → 𝕜) (a : I) : 𝕜 := (G.N a).sum fun b n => (n : 𝕜) * x b

/-- A bound for the quadratic form on finitely supported vectors bounds `N` on `ℓ²`. -/
theorem memℓp_act {r : ℝ} (hr : 0 < r) (h : ∀ x : I →₀ ℝ, ip x (G.op x) ≤ r * ip x x) (x : lp (fun _ : I => 𝕜) 2) :
    ∃ hx : Memℓp (G.act x) 2, ‖(⟨G.act x, hx⟩ : lp (fun _ : I => 𝕜) 2)‖ ≤ r * ‖x‖ := by
  have hC : ∀ V : Finset I, ∑ b ∈ V, ‖x b‖ ^ 2 ≤ ‖x‖ ^ 2 := fun V => by
    simpa using lp.sum_rpow_le_norm_rpow (p := 2) (by norm_num) x V
  have key : ∀ F : Finset I, ∑ a ∈ F, ‖G.act x a‖ ^ 2 ≤ (r * ‖x‖) ^ 2 := fun F => by
    rw [mul_pow]
    refine (sum_le_sum fun a ha => pow_le_pow_left₀ (norm_nonneg _) ?_ 2).trans (G.sum_sq_le hr h (fun b => ‖x b‖) hC F)
    rw [act, Finsupp.sum_of_support_subset (G.N a) (G.support_subset_nbhd ha) (fun b n => (n : 𝕜) * x b) fun _ _ => by simp]
    refine (norm_sum_le _ _).trans (sum_le_sum fun b _ => ?_)
    rw [norm_mul, RCLike.norm_ofReal, abs_of_nonneg (G.nonneg a b)]
  refine ⟨memℓp_gen' (C := (r * ‖x‖) ^ 2) fun F => by simpa using key F, ?_⟩
  exact lp.norm_le_of_forall_sum_le (by norm_num) (by positivity) fun F => by
    simpa only [ENNReal.toReal_ofNat, Real.rpow_ofNat] using key F

variable (𝕜) in
/-- The matrix `N` as a bounded operator on `ℓ²(I)`. -/
noncomputable def l2op : lp (fun _ : I => 𝕜) 2 →L[𝕜] lp (fun _ : I => 𝕜) 2 :=
  have hD := G.form_le_of_le ((le_abs_self _).trans (by linarith : |G.D| ≤ |G.D| + 1)) G.form_le_D
  LinearMap.mkContinuous
    { toFun := fun x => ⟨G.act x, (G.memℓp_act (by positivity) hD x).1⟩
      map_add' := fun x y => by
        ext a
        simp only [lp.coeFn_add, Pi.add_apply, act, Finsupp.sum, mul_add, sum_add_distrib]
      map_smul' := fun t x => by
        ext a
        simp only [lp.coeFn_smul, Pi.smul_apply, act, Finsupp.sum, smul_eq_mul, mul_sum,
          RingHom.id_apply]
        exact sum_congr rfl fun b _ => mul_left_comm _ _ _ }
    (|G.D| + 1) fun x => (G.memℓp_act (by positivity) hD x).2

end MathlibExt.WeightedGraph
