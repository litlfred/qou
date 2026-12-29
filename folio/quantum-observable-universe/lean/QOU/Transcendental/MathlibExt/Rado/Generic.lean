/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Generic.ExistsMemIooNotMemOfCountable
import MathlibExt.Rado.SqCountable

/-!
# Generic radii: circles that meet a fixed analytic curve finitely often

Bean `qou-0nr6`, issue #16026: Radó's theorem for compact Riemann surfaces.

On a Riemann surface the chart changes are holomorphic, so a circle drawn in one chart is a
real-analytic curve in every other chart. This file proves the one-variable fact behind the
"generic radius" step: if `h` is real-analytic on an open set `O` and `Z ⊆ O` is compact, then
`h` takes the value `v` only finitely often on `Z`, unless `v` is a value of `h` at a rational
point of `O`. Those exceptional values form a countable set, so almost every radius `ρ` has
`ρ ^ 2` outside it, and the circle of radius `ρ` then meets the curve in finitely many points.

No axiom, no `sorry`.

The earlier results, one per module, are in `Generic/`.

Archimedean step: T3 `exists_generic_radius`
-/

namespace MathlibExt.Rado

open Set Filter Topology

/-- **A generic radius.** For countably many real-analytic functions `h i`, each on an open
set `O i` with a compact subset `Z i`, almost every radius `ρ` in `(a, b)` has each level set
`{θ ∈ Z i | h i θ = ρ ^ 2}` finite. -/
theorem exists_generic_radius {ι : Type*} [Countable ι] {O Z : ι → Set ℝ} {h : ι → ℝ → ℝ}
    (hO : ∀ i, IsOpen (O i)) (hh : ∀ i, AnalyticOnNhd ℝ (h i) (O i))
    (hZ : ∀ i, IsCompact (Z i)) (hZO : ∀ i, Z i ⊆ O i) {a b : ℝ} (ha : 0 ≤ a) (hab : a < b) :
    ∃ ρ ∈ Ioo a b, ∀ i, {θ ∈ Z i | h i θ = ρ ^ 2}.Finite := by
  obtain ⟨ρ, hρ, hρS⟩ := exists_mem_Ioo_notMem_of_countable hab
    (Set.countable_iUnion fun i => countable_setOf_nonneg_sq_eq (fun t : ℚ => (t : ℝ) ∈ O i)
      (fun t : ℚ => h i t))
  refine ⟨ρ, hρ, fun i => finite_level_of_not_rat (hO i) (hh i) (hZ i) (hZO i) ?_⟩
  intro t ht hteq
  exact hρS (Set.mem_iUnion.2 ⟨i, ha.trans hρ.1.le, t, ht, hteq⟩)

end MathlibExt.Rado
