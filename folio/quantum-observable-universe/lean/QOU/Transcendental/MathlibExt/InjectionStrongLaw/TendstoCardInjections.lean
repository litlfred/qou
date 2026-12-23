import Mathlib.Analysis.SpecificLimits.Basic
import MathlibExt.InjectionPairs

/-!
# Sums over injections: the strong law

Archimedean step: T3 `tendsto_card_injections`

-- Ref: [blitvic2012-clt] §3, proof of Theorem 2 (arXiv:1205.4003v1)
-/

open Filter Topology
open InjectionPairs

namespace InjectionStrongLaw

/-- Almost all words of length `|I|` are injective. -/
theorem tendsto_card_injections (I : Type*) [Fintype I] [LinearOrder I] :
    Tendsto (fun N : ℕ => ((injections I N).card : ℝ) / (N : ℝ) ^ Fintype.card I) atTop (𝓝 1) := by
  simp only [card_injections]
  induction Fintype.card I with
  | zero => simp
  | succ n ih =>
    have h1 : Tendsto (fun N : ℕ => ((N - n : ℕ) : ℝ) / N) atTop (𝓝 1) := by
      have h2 : Tendsto (fun N : ℕ => 1 - (n : ℝ) / N) atTop (𝓝 1) := by
        have := tendsto_const_nhds (x := (1 : ℝ)).sub (tendsto_const_div_atTop_nhds_zero_nat (n : ℝ))
        rwa [sub_zero] at this
      refine h2.congr' ?_
      filter_upwards [eventually_ge_atTop (n + 1)] with N hN
      have hN0 : (N : ℝ) ≠ 0 := Nat.cast_ne_zero.2 (by omega)
      rw [Nat.cast_sub (by omega), sub_div, div_self hN0]
    have h3 := h1.mul ih
    rw [one_mul] at h3
    refine h3.congr fun N => ?_
    rw [Nat.descFactorial_succ, Nat.cast_mul, pow_succ', mul_div_mul_comm]

end InjectionStrongLaw
