import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Topology.Algebra.Order.Field
import Mathlib.Order.Filter.AtTopBot.Basic
import Mathlib.Tactic.Positivity

/-!
# Non-self-intersection: the categorical mass diverges at the exclusion radius

Archimedean side of `prop:non-self-intersection`. Under (K), the two-point
kernel for non-adjacent strands is `[2]_q / (r² − ħ_q²)`; under (B), the rest
of the two-point integral is bounded below by `B₀`. Then the mass satisfies
`m(d) ≥ [2]_q/(d² − ħ_q²) + B₀` at closest separation `d > |ħ_q|`, and this
file proves `m(d) → ∞` as `d ↓ |ħ_q|`. (K) and (B) are the statement's own
hypotheses, entering as the lower bound `hm`.
-/

open Filter Topology

namespace QOU.Transcendental.BraidsAndKnots.NonSelfIntersection

/-- **Non-self-intersection** ([`prop:non-self-intersection`]): for `q > 0`
    with `ħ_q = 1 − q⁻¹`, if the categorical mass is bounded below by the
    kernel term `[2]_q/(d² − ħ_q²)` plus a constant (hypotheses (K) and (B)),
    then it diverges as the closest separation `d` decreases to `|ħ_q|`.
    Proof: `d² − ħ_q² → 0⁺`, so its reciprocal times `[2]_q > 0` tends to `+∞`.
    Replaces `QOU.Braiding.non_self_intersection`, whose conclusion was a
    field of `NonSelfIntersectionContext`. -/
-- Ref: [leitner2026] climax-volume-mass/non-self-intersection-proof.md
theorem non_self_intersection_of_kernel {q B₀ : ℝ} (hq : 0 < q) (m : ℝ → ℝ)
    (hm : ∀ d, |1 - q⁻¹| < d → (q + q⁻¹) / (d ^ 2 - |1 - q⁻¹| ^ 2) + B₀ ≤ m d) :
    Tendsto m (𝓝[>] |1 - q⁻¹|) atTop := by
  set h := |1 - q⁻¹| with hdef
  have hh : 0 ≤ h := abs_nonneg _
  have hk : 0 < q + q⁻¹ := by positivity
  have hsq : Tendsto (fun d : ℝ => d ^ 2 - h ^ 2) (𝓝[>] h) (𝓝[>] 0) := by
    rw [tendsto_nhdsWithin_iff]
    constructor
    · have hc : Continuous (fun d : ℝ => d ^ 2 - h ^ 2) := by continuity
      have := hc.tendsto h
      simp only [sub_self] at this
      exact this.mono_left nhdsWithin_le_nhds
    · filter_upwards [self_mem_nhdsWithin] with d hd
      simp only [Set.mem_Ioi] at hd ⊢
      nlinarith
  have h1 : Tendsto (fun d : ℝ => (q + q⁻¹) / (d ^ 2 - h ^ 2)) (𝓝[>] h) atTop := by
    simpa [div_eq_mul_inv] using hsq.inv_tendsto_nhdsGT_zero.const_mul_atTop hk
  refine tendsto_atTop_mono' _ ?_ (tendsto_atTop_add_const_right _ B₀ h1)
  filter_upwards [self_mem_nhdsWithin] with d hd using hm d hd


/-- **Non-self-intersection from the logarithmic disc estimate.** The proof of
    `cor:non-self-intersection` shows that, near the closest pair, the kernel
    `[2]_q/(r² − ħ_q²)` integrates to at least a positive multiple `c` of
    `log (1/(d − h))`, with `h = |ħ_q|`, and (B) bounds the rest below by `B₀`.
    Given that lower bound for every `d > h`, the categorical mass diverges as
    `d ↓ h`. -/
-- Ref: [leitner2026] climax-volume-mass/non-self-intersection-proof.md
theorem non_self_intersection_of_log_bound {h c B₀ : ℝ} (hc : 0 < c) (m : ℝ → ℝ)
    (hm : ∀ d, h < d → c * Real.log (1 / (d - h)) + B₀ ≤ m d) :
    Tendsto m (𝓝[>] h) atTop := by
  have hsub : Tendsto (fun d : ℝ => d - h) (𝓝[>] h) (𝓝[>] 0) := by
    rw [tendsto_nhdsWithin_iff]
    constructor
    · have : Tendsto (fun d : ℝ => d - h) (𝓝 h) (𝓝 (h - h)) :=
        (continuous_id.sub continuous_const).tendsto h
      rw [sub_self] at this
      exact this.mono_left nhdsWithin_le_nhds
    · filter_upwards [self_mem_nhdsWithin] with d hd
      simp only [Set.mem_Ioi] at hd ⊢
      linarith
  have hinv : Tendsto (fun d : ℝ => 1 / (d - h)) (𝓝[>] h) atTop := by
    simpa [one_div] using hsub.inv_tendsto_nhdsGT_zero
  have hlog : Tendsto (fun d : ℝ => c * Real.log (1 / (d - h)) + B₀) (𝓝[>] h) atTop :=
    tendsto_atTop_add_const_right _ B₀
      ((Real.tendsto_log_atTop.comp hinv).const_mul_atTop hc)
  refine tendsto_atTop_mono' _ ?_ hlog
  filter_upwards [self_mem_nhdsWithin] with d hd using hm d hd

end QOU.Transcendental.BraidsAndKnots.NonSelfIntersection
