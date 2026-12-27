import QOU.Transcendental.MathlibExt.FigureEightGrowth.EdgeExponents.SqLtTwo

/-!
# The exponents on the edges: `realExpo_nonpos`

A step of `EdgeExponents`.

Archimedean step: T3 realExpo_nonpos
-/

set_option autoImplicit false

open Complex Filter Topology Set
open QOU.MathlibExt (cLiTwo cLiTwo_one)
open scoped ComplexConjugate

namespace MathlibExt.FigureEightGrowth

variable {u : ℝ} (hu : 0 < u) (hu1 : 2 * Real.cosh u < 3)

include hu hu1 in
theorem realExpo_nonpos {v : ℝ} (h0 : 0 ≤ v) (h1 : v ≤ u) : realExpo u v ≤ 0 := by
  have hc : ContinuousOn (realExpo u) (Icc 0 u) := by
    unfold realExpo
    refine ((continuous_const.mul continuous_id).continuousOn.add ?_).sub ?_
    · exact continuousOn_reLi.comp (by fun_prop) fun t ht => by
        rw [mem_Iic]; linarith [ht.1]
    · exact continuousOn_reLi.comp (by fun_prop) fun t ht => by
        rw [mem_Iic]; linarith [ht.2]
  have hd : ∀ t ∈ Ioo 0 u, HasDerivAt (realExpo u)
      (u + Real.log (1 - Real.exp (-t - u)) + Real.log (1 - Real.exp (t - u))) t := fun t ht => by
    have a1 : HasDerivAt (fun t : ℝ => -t - u) (-1) t := ((hasDerivAt_id t).neg).sub_const u
    have a2 : HasDerivAt (fun t : ℝ => t - u) 1 t := (hasDerivAt_id t).sub_const u
    have b1 := (hasDerivAt_reLi (t := -t - u) (by linarith [ht.1])).comp t a1
    have b2 := (hasDerivAt_reLi (t := t - u) (by linarith [ht.2])).comp t a2
    refine ((((hasDerivAt_id t).const_mul u).add b1).sub b2).congr_deriv ?_
    ring
  have hA : AntitoneOn (realExpo u) (Icc 0 u) := by
    refine antitoneOn_of_deriv_nonpos (convex_Icc _ _) hc (fun t ht => ?_) fun t ht => ?_
    · rw [interior_Icc] at ht; exact (hd t ht).differentiableAt.differentiableWithinAt
    · rw [interior_Icc] at ht
      rw [(hd t ht).deriv]
      have e1 : Real.exp (-t - u) < 1 := Real.exp_lt_one_iff.2 (by linarith [ht.1])
      have e2 : Real.exp (t - u) < 1 := Real.exp_lt_one_iff.2 (by linarith [ht.2])
      have e3 : u + Real.log (1 - Real.exp (-t - u)) + Real.log (1 - Real.exp (t - u)) =
          Real.log (2 * Real.cosh u - 2 * Real.cosh t) := by
        have p1 : 0 < 1 - Real.exp (-t - u) := by linarith
        have p2 : 0 < 1 - Real.exp (t - u) := by linarith
        have k : 2 * Real.cosh u - 2 * Real.cosh t =
            Real.exp u * (1 - Real.exp (-t - u)) * (1 - Real.exp (t - u)) := by
          have a3 : Real.exp u * Real.exp (-u) = 1 := by rw [← Real.exp_add]; simp
          have a4 : Real.exp t * Real.exp (-t) = 1 := by rw [← Real.exp_add]; simp
          rw [show -t - u = -t +
              -u by ring, show t - u = t + -u by ring, Real.exp_add, Real.exp_add,
            Real.cosh_eq, Real.cosh_eq]
          linear_combination (Real.exp t + Real.exp (-t) - Real.exp (-u)) * a3 -
            Real.exp u * Real.exp (-u) ^ 2 * a4
        rw [k, Real.log_mul (by positivity) p2.ne', Real.log_mul (Real.exp_pos _).ne' p1.ne',
            Real.log_exp]
      rw [e3]
      have h5 : Real.cosh t < Real.cosh u := by
        rw [Real.cosh_lt_cosh, abs_of_pos ht.1, abs_of_pos hu]; exact ht.2
      have := Real.one_le_cosh t
      exact Real.log_nonpos (by linarith) (by linarith)
  have := hA ⟨le_rfl, hu.le⟩ ⟨h0, h1⟩ h0
  have e : realExpo u 0 = 0 := by unfold realExpo; simp
  linarith

end MathlibExt.FigureEightGrowth
