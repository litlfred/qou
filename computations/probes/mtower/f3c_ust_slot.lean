import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# M_tower front F3c — K2: one radial level of the slot polylog as a spanning-tree log-det

Probe-side Lean for `computations/probes/mtower/f3c_kenyon_ust_probe.py` (K2; epic `qou-mfx2`).
Status: **proved (reformulation)**, per the lead: it restates `ln(1 + y)` as the log of a
spanning-tree count; it does not derive the radial weights.

Network: two vertices joined by a unit edge and an edge of conductance `a > 0`. Its Laplacian is
`[[1+a, −(1+a)], [−(1+a), 1+a]]`; grounding one vertex leaves the `1 × 1` reduced Laplacian
`(1 + a)`, whose determinant (= weighted spanning-tree count) is `1 + a`.

* `reduced_laplacian_det`: `det !![1 + a] = 1 + a`.
* `ust_edge_prob_deriv`: with `a = y e^u` (`u = ln x`), `d/du ln(1 + y e^u) = y e^u / (1 + y e^u)`,
  the probability that the `a`-edge is the spanning tree (Kirchhoff: `a / (1 + a)`). Summed over
  levels `y = q^{−(2m+1)}` and multiplied by `h`, this is `df/d ln x` (probe K2, 7e-71).

Kenyon's Theorem 1.1 (library `arxiv-math-ph-0202018v1`, sec-001) is cited, not formalised here.
No `sorry`, no axiom.
-/

namespace QOU.MTowerF3c

theorem reduced_laplacian_det (a : ℝ) : Matrix.det !![1 + a] = 1 + a := by
  simp [Matrix.det_unique]

theorem ust_edge_prob_deriv (y u : ℝ) (hy : 0 < y) :
    HasDerivAt (fun t => Real.log (1 + y * Real.exp t)) (y * Real.exp u / (1 + y * Real.exp u)) u := by
  have hpos : 0 < 1 + y * Real.exp u := by positivity
  have h1 : HasDerivAt (fun t => 1 + y * Real.exp t) (y * Real.exp u) u := by
    simpa using ((Real.hasDerivAt_exp u).const_mul y).const_add 1
  have := h1.log hpos.ne'
  simpa [div_eq_mul_inv, mul_comm] using this

end QOU.MTowerF3c
