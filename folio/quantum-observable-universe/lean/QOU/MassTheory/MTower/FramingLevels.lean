import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Topology.Algebra.InfiniteSum.Real

/-!
# Choice (a): the radial levels and the one-strand framing tower (F9, 2026-12-01)

* `theta_plus`, `theta_minus`: in the def's per-strand normalisation a positive kink multiplies the
  Markov value by `[2]·z_D = q²` and a negative kink by `[2]·(z_D − h) = q⁻²` (the ribbon twist).
* `kinked_unknot_normalised`: the def's framing factor `(1+q²)ⁿ q^{−n−2w}` exactly cancels the
  kinks: the `m`-kinked unknot `σ₁⋯σ_m ∈ B_{m+1}` (Markov value `z_D^m`) has normalised value `[2]`
  for every `m`.
* `level_weight_eq_deframing`: `q^{−(2m+1)} = q⁻¹ · (q²)^{−m}`, i.e. the level weight is the
  per-strand prefactor times the inverse ribbon twist (the de-framing of framing `m`).
* `negative_framings_not_summable`: for `x > 0` the levels `K = q^{2m+1}` (negative framings) give
  terms `log (1 + x K) ≥ log (1 + x) > 0`, so the series is not summable: finiteness selects `m ≥ 0`.

No `sorry`, no axiom.
-/

namespace QOU.MTower.FramingLevels

variable {q : ℝ}

theorem theta_plus (hq : 0 < q) : (q + q⁻¹) * (q ^ 3 / (q ^ 2 + 1)) = q ^ 2 := by
  have h0 : q ≠ 0 := hq.ne'
  have h1 : q ^ 2 + 1 ≠ 0 := by positivity
  field_simp; try ring

theorem theta_minus (hq : 0 < q) :
    (q + q⁻¹) * (q ^ 3 / (q ^ 2 + 1) - (q - q⁻¹)) = q⁻¹ ^ 2 := by
  have h0 : q ≠ 0 := hq.ne'
  have h1 : q ^ 2 + 1 ≠ 0 := by positivity
  field_simp; try ring

theorem kinked_unknot_normalised (hq : 0 < q) (m : ℕ) :
    (1 + q ^ 2) ^ (m + 1) * (q ^ (m + 1 + 2 * m))⁻¹ * (q ^ 3 / (q ^ 2 + 1)) ^ m = q + q⁻¹ := by
  have h0 : q ≠ 0 := hq.ne'
  have h1 : q ^ 2 + 1 ≠ 0 := by positivity
  have h1' : 1 + q ^ 2 ≠ 0 := by positivity
  rw [div_pow, show (1 + q ^ 2) = (q ^ 2 + 1) by ring]
  field_simp
  ring

theorem level_weight_eq_deframing (m : ℕ) :
    (q ^ (2 * m + 1))⁻¹ = q⁻¹ * ((q ^ 2) ^ m)⁻¹ := by
  rw [← pow_mul, pow_succ, mul_inv, mul_comm]

theorem negative_framings_not_summable (hq : 1 < q) {x : ℝ} (hx : 0 < x) :
    ¬ Summable (fun m : ℕ => Real.log (1 + x * q ^ (2 * m + 1))) := by
  intro hs
  have ht := hs.tendsto_atTop_zero
  have hpos : 0 < Real.log (1 + x) := Real.log_pos (by linarith)
  have hge : ∀ m : ℕ, Real.log (1 + x) ≤ Real.log (1 + x * q ^ (2 * m + 1)) := by
    intro m
    have h1 : 1 ≤ q ^ (2 * m + 1) := one_le_pow₀ hq.le
    refine Real.log_le_log (by linarith) ?_
    nlinarith
  have := ht.eventually (gt_mem_nhds hpos)
  obtain ⟨m, hm⟩ := this.exists
  linarith [hge m]

end QOU.MTower.FramingLevels
