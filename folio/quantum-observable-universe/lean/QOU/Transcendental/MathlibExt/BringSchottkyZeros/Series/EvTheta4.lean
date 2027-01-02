import QOU.Transcendental.MathlibExt.BringSchottkyZeros.Series.SummableQf

/-!
# Convergence of the theta constants: `ev_theta4`

One step towards the zeros of the Schottky relation on Bring's half-plane; see
`BringSchottkyZeros.lean`.

Archimedean step: T2 `ev_theta4`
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

theorem ev_theta4 (e h : Fin 4 → ℤ) : Ev (theta4 e h)
    fun z => ∑' n : Fin 4 → ℤ, (sgn (∑ i, h i * n i) : ℂ) * z ^ (qf e n).toNat := by
  have hQ := fun r (h0 : (0 : ℝ) ≤ r) (h1 : r < 1) => summable_qf e h0 h1
  refine ev_qs (fun n => ?_) hQ fun N => ?_
  · rw [sgn]; split <;> norm_num
  · have h1 := (hQ (1 / 2) (by norm_num) (by norm_num)).tendsto_cofinite_zero.eventually
      (gt_mem_nhds (show (0 : ℝ) < (1 / 2) ^ N by positivity))
    refine Set.Finite.subset h1 fun n hn => ?_
    simp only [Set.mem_compl_iff, Set.mem_setOf_eq, not_lt] at hn ⊢
    exact (congrArg _ hn.symm).le

end

end MathlibExt.BringSchottkyZeros
