import QOU.Transcendental.MathlibExt.QGevreyOrder.CauchyMulOrder

/-!
# `QGevreyOrder`, step 39 of 41: `isQGevreyOrder_zero`

Split from `QOU.Transcendental.MathlibExt.QGevreyOrder` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file,
which holds step 1. Names and namespaces are unchanged.

Archimedean step: T2 isQGevreyOrder_zero
-/

namespace QGevreyOrder

open Filter Topology
variable {K : Type*} [NormedField K]

/-! ### The unhypothesised law, refuted inside Lean

`not_noCancellation_of_cauchyMul_eventually_zero` above shows `NoCancellation`
fails on the `q^{n²}` / formal-inverse pair — the mathematically strongest
witness, since both factors carry the *same positive order*.  Its Lean content is
that the hypothesis fails there; the pair itself lives in a Python witness.

The lemma below is the cheap complement: a fully machine-checked refutation of
the hypothesis-free statement, needing no external witness.  It exploits a
different mechanism — `Real.log 0 = 0`, so the zero sequence has order `0` — and
is therefore weaker as evidence but complete as a proof. -/

/-- **The identically-zero sequence has q-Gevrey order `0`**, for every base:
`‖0‖ = 0` and `Real.log 0 = 0`, so the defining ratio is identically `0`. -/
theorem isQGevreyOrder_zero (q : ℝ) : IsQGevreyOrder q 0 (fun _ : ℕ => (0 : K)) := by
  unfold IsQGevreyOrder
  refine Tendsto.congr' ?_ (tendsto_const_nhds (x := (0 : ℝ)))
  filter_upwards with n
  simp [logb]

end QGevreyOrder
