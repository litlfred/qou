import Mathlib.Analysis.Complex.Exponential
import Mathlib.Topology.Algebra.InfiniteSum.Basic
import Mathlib.Topology.Algebra.InfiniteSum.Field
import Mathlib.Topology.Algebra.InfiniteSum.NatInt
import Mathlib.Algebra.Order.GroupWithZero.Unbundled.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
import QOU.Transcendental.Nuclear.PhiBSArgumentIdentificationReal
import QOU.Transcendental.Nuclear.PhiBSArgumentIdentificationReal.ExistsCsVanishing

/-!
# `WindingGFTransform`, step 1 of 8: `reindexed`

Split from `QOU.Transcendental.Nuclear.WindingGFTransform` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 reindexed
-/

namespace QOU.QBeta.WindingGFTransform

open Complex

/-- **The 4₁ index annihilator (DGG eq C.7), expanded scalar form** — a
conditional class carrying the literature input. `s` is `√q̃` (so `q̃ = s²`
and the paper's `q^{k/2}` weights are `s^k`), and `I m e` is the real value
of the 3d-index at charge `(m,e)` (e.g. at a fixed evaluation point of the
q-series). The ten-term identity is the mechanical expansion of

  `L̂₄₁ = (q^{½}M̂ − q^{−½}M̂⁻¹)·ℓ̂⁻¹ − (M̂ − M̂⁻¹)(M̂² + M̂⁻² − M̂ − M̂⁻¹ − q − q⁻¹)
         + (q^{−½}M̂ − q^{½}M̂⁻¹)·ℓ̂`

with the trefoil-calibrated actions `M̂f(m,e) = q^{m/2}f(m,e−1)`,
`ℓ̂f(m,e) = −q^{e/2}f(m+1,e)`; the expansion is cross-checked to 1e−71
against the composed operator on certified engine values (qou-3bp8 W1). -/
class FourOneIndexAnnihilated (s : ℝ) (I : ℤ → ℤ → ℝ) : Prop where
  rel : ∀ m e : ℤ,
    -s ^ (m - e + 2) * I (m - 1) (e - 1) + s ^ (-m - e - 2) * I (m - 1) (e + 1)
      - s ^ (3 * m) * I m (e - 3) + s ^ (2 * m) * I m (e - 2)
      + s ^ (m - 2) * (s ^ (4 : ℤ) + s ^ (2 : ℤ) + 1) * I m (e - 1)
      - s ^ (-m - 2) * (s ^ (4 : ℤ) + s ^ (2 : ℤ) + 1) * I m (e + 1)
      - s ^ (-(2 * m)) * I m (e + 2) + s ^ (-(3 * m)) * I m (e + 3)
      - s ^ (e + m - 2) * I (m + 1) (e - 1) + s ^ (e - m + 2) * I (m + 1) (e + 1) = 0

/-- Reindex-and-scale helper: from a winding `HasSum` at argument `v`, the
`d`-shifted family scaled by a constant sums to the scaled total. -/
theorem reindexed {I' : ℤ → ℝ} {v : ℂ} {T : ℂ}
    (h : HasSum (fun e : ℤ => (I' e : ℂ) * v ^ e) T) (d : ℤ) (C : ℂ) :
    HasSum (fun e : ℤ => C * ((I' (e + d) : ℂ) * v ^ (e + d))) (C * T) := by
  have h1 : HasSum (fun e : ℤ => (I' (e + d) : ℂ) * v ^ (e + d)) T := by
    have h2 := ((Equiv.addRight d).hasSum_iff
      (f := fun e : ℤ => (I' e : ℂ) * v ^ e) (a := T)).mpr h
    simpa [Function.comp_def, Equiv.coe_addRight] using h2
  exact h1.mul_left C
end QOU.QBeta.WindingGFTransform
