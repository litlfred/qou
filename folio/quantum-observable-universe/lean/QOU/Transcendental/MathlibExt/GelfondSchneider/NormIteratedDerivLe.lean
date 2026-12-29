import QOU.Transcendental.MathlibExt.GelfondSchneider.ExistsProdFactor
import Mathlib.Analysis.Complex.AbsMax

/-!
# The first nonzero derivative of an entire function with many zeros is small

Archimedean step: T1 norm_iteratedDeriv_le
-/

set_option autoImplicit false

namespace MathlibExt.GelfondSchneider

open Finset

/-- **The bound by the maximum principle.** All derivatives of order below `r` vanish on `S`, the circle around `a ∈ S` has distance at least `T`
from `S`, and `f` is bounded by `B` on it. -/
theorem norm_iteratedDeriv_le {f : ℂ → ℂ} (hf : Differentiable ℂ f) {S : Finset ℂ} {r : ℕ} (h : ∀ a ∈ S, ∀ k < r, iteratedDeriv k f a = 0)
    {a : ℂ} (ha : a ∈ S) {ρ T B : ℝ} (hρ : 0 < ρ) (hT : 0 < T) (h1 : ∀ z, ‖z - a‖ = ρ → ∀ b ∈ S, T ≤ ‖z - b‖) (h2 : ∀ z, ‖z - a‖ = ρ → ‖f z‖ ≤ B) :
    ‖iteratedDeriv r f a‖ * T ^ (r * #S) ≤ r.factorial * (∏ b ∈ S.erase a, ‖a - b‖ ^ r) * B := by
  obtain ⟨g, hg, e⟩ := exists_prod_factor hf S r h
  have h3 : iteratedDeriv r f a = r.factorial * ((∏ b ∈ S.erase a, (a - b) ^ r) * g a) := by
    have : f = fun z => (z - a) ^ r * ((∏ b ∈ S.erase a, (z - b) ^ r) * g z) := funext fun z => by
      rw [e, ← mul_prod_erase S _ ha, mul_assoc]
    rw [this]
    exact iteratedDeriv_pow_mul a r (h := fun z => (∏ b ∈ S.erase a, (z - b) ^ r) * g z) (by fun_prop)
  have h4 : ‖g a‖ ≤ B / T ^ (r * #S) := by
    refine Complex.norm_le_of_forall_mem_frontier_norm_le (U := Metric.ball a ρ) Metric.isBounded_ball hg.diffContOnCl (fun z hz => ?_)
      (subset_closure (Metric.mem_ball_self hρ))
    rw [frontier_ball a hρ.ne', mem_sphere_iff_norm] at hz
    rw [le_div_iff₀ (by positivity)]
    refine le_trans ?_ (h2 z hz)
    rw [e, norm_mul, mul_comm]
    refine mul_le_mul_of_nonneg_right ?_ (norm_nonneg _)
    rw [norm_prod, pow_mul, ← prod_const]
    exact prod_le_prod₀ (fun _ _ => by positivity) fun b hb => by rw [norm_pow]; exact pow_le_pow_left₀ hT.le (h1 z hz b hb) r
  rw [le_div_iff₀ (by positivity)] at h4
  rw [h3, norm_mul, norm_mul, norm_prod, Complex.norm_natCast]
  simp only [norm_pow]
  calc _ = (r.factorial * ∏ b ∈ S.erase a, ‖a - b‖ ^ r) * (‖g a‖ * T ^ (r * #S)) := by ring
    _ ≤ _ := mul_le_mul_of_nonneg_left h4 (by positivity)

end MathlibExt.GelfondSchneider
