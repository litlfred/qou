import QOU.Transcendental.MathlibExt.BringSchottkyZeros.Series.EvTheta4

/-!
# Convergence of the theta constants: `ev_theta1`

One step towards the zeros of the Schottky relation on Bring's half-plane; see
`BringSchottkyZeros.lean`.

Archimedean step: T2 `ev_theta1`
-/

set_option autoImplicit false
open Complex hiding I
open Complex (I)
open Filter Topology PowerSeries BringSiegelFixedLine BringSchottkyRelation
  MathlibExt.BringSchottkyCoefficients
open MathlibExt.SingularModuli
open scoped Real

namespace MathlibExt.BringSchottkyZeros

noncomputable section

variable {f g : PowerSeries ℤ} {F G : ℂ → ℂ}

theorem ev_theta1 (ε δ : ℤ) {m : ℤ} (hm : 0 < m) : Ev (theta1 ε δ m)
    fun z => ∑' n : ℤ, (sgn (δ * n) : ℂ) * z ^ (m * (2 * n + ε) ^ 2).toNat := by
  have hQ : ∀ r : ℝ, 0 ≤ r → r < 1 → Summable fun n : ℤ => r ^ (m * (2 * n + ε) ^ 2).toNat :=
    fun r h0 h1 => by
      refine .of_nonneg_of_le (fun _ => by positivity) (fun n => ?_) (summable_sq ε h0 h1)
      refine pow_le_pow_of_le_one h0 h1.le (Int.toNat_le_toNat ?_)
      nlinarith [sq_nonneg (2 * n + ε)]
  refine ev_qs (fun n => ?_) hQ fun N => ?_
  · rw [sgn]; split <;> norm_num
  · have h1 := (hQ (1 / 2) (by norm_num) (by norm_num)).tendsto_cofinite_zero.eventually
      (gt_mem_nhds (show (0 : ℝ) < (1 / 2) ^ N by positivity))
    refine Set.Finite.subset h1 fun n hn => ?_
    simp only [Set.mem_compl_iff, Set.mem_setOf_eq, not_lt] at hn ⊢
    exact (congrArg _ hn.symm).le

end

end MathlibExt.BringSchottkyZeros
