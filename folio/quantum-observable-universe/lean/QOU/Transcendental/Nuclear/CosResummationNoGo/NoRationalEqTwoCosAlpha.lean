import QOU.Transcendental.Nuclear.CosResummationNoGo.InfiniteZeros

/-!
# `CosResummationNoGo`, step 5 of 7: `no_rational_eq_two_cos_alpha`

Split from `QOU.Transcendental.Nuclear.CosResummationNoGo` so that each module carries one archimedean step
(per-theorem strangler, bean qou-pdix). The overview is in the root file, which holds
step 7 and imports this chain. Names and namespaces are unchanged.

Archimedean step: T3 no_rational_eq_two_cos_alpha
-/

namespace QOU.Transcendental.CosResummationNoGo

open Polynomial Real

/-- **No rational function equals `2 cos α`.** There are no real polynomials `p`, `r` with
`r ≠ 0` and `p(q) = 2 cos α(q) · r(q)` for every `q > 0` with `r(q) ≠ 0`. -/
theorem no_rational_eq_two_cos_alpha {p r : ℝ[X]} (hr : r ≠ 0)
    (h : ∀ q, 0 < q → r.eval q ≠ 0 → p.eval q = 2 * Real.cos (alpha q) * r.eval q) : False := by
  have hfin : {q : ℝ | r.IsRoot q}.Finite := by
    simpa [Polynomial.IsRoot] using (r.roots.toFinset.finite_toSet).subset (fun q hq => by
      simpa [Polynomial.mem_roots hr] using hq)
  have hp : p = 0 := by
    apply Polynomial.eq_zero_of_infinite_isRoot
    refine Set.Infinite.mono ?_ (infinite_zeros.diff hfin)
    rintro q ⟨⟨hq, hc⟩, hrq⟩
    simp [Polynomial.IsRoot, h q hq hrq, hc]
  have hcont : ContinuousAt (fun q => Real.cos (alpha q)) 1 :=
    Real.continuous_cos.continuousAt.comp (continuousOn_alpha.continuousAt (Ioi_mem_nhds one_pos))
  have hne : ∀ᶠ q in nhds (1 : ℝ), Real.cos (alpha q) ≠ 0 ∧ 0 < q := by
    refine (hcont.eventually_ne (by norm_num [alpha])).and (Ioi_mem_nhds one_pos)
  have hroots : {q : ℝ | Real.cos (alpha q) ≠ 0 ∧ 0 < q} ⊆ {q | r.IsRoot q} := by
    rintro q ⟨hc, hq⟩
    by_contra hrq
    have := h q hq hrq
    rw [hp, eval_zero] at this
    exact mul_ne_zero (mul_ne_zero two_ne_zero hc) hrq this.symm
  have hinf : {q : ℝ | Real.cos (alpha q) ≠ 0 ∧ 0 < q}.Infinite := by
    obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.1 hne
    rw [Real.ball_eq_Ioo] at hball
    exact (Set.Ioo_infinite (by linarith)).mono hball
  exact (hinf.mono hroots) hfin

end QOU.Transcendental.CosResummationNoGo
