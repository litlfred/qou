/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import Mathlib.Analysis.Analytic.IsolatedZeros
import Mathlib.Analysis.Complex.CauchyIntegral
import Mathlib.Data.Real.Sqrt
import Mathlib.Topology.Algebra.Module.Cardinality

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
-/

namespace MathlibExt.Rado

open Set Filter Topology

/-- **A real-analytic function takes a value finitely often on a compact set**, unless the
value is taken at a rational point. If the level set were infinite it would accumulate at a
point of `Z`; by the identity theorem `h` would then be constant near that point, and so equal
to `v` at a nearby rational point of `O`. -/
theorem finite_level_of_not_rat {O Z : Set ℝ} {h : ℝ → ℝ} (hO : IsOpen O)
    (hh : AnalyticOnNhd ℝ h O) (hZ : IsCompact Z) (hZO : Z ⊆ O) {v : ℝ}
    (hv : ∀ t : ℚ, (t : ℝ) ∈ O → h t ≠ v) : {θ ∈ Z | h θ = v}.Finite := by
  by_contra hinf
  obtain ⟨θ₀, hθ₀Z, hacc⟩ :=
    Set.Infinite.exists_accPt_of_subset_isCompact hinf hZ (fun θ hθ => hθ.1)
  rw [accPt_iff_frequently_nhdsNE] at hacc
  have han : AnalyticAt ℝ (fun θ => h θ - v) θ₀ := (hh θ₀ (hZO hθ₀Z)).sub analyticAt_const
  rcases han.eventually_eq_zero_or_eventually_ne_zero with hev | hev
  · -- `h = v` on a neighbourhood of `θ₀`, which contains a rational point of `O`
    obtain ⟨U, hUsub, hUopen, hθU⟩ :=
      mem_nhds_iff.1 (hev.and (hO.mem_nhds (hZO hθ₀Z)))
    obtain ⟨t, ht⟩ := Rat.denseRange_cast.exists_mem_open hUopen ⟨θ₀, hθU⟩
    exact hv t (hUsub ht).2 (sub_eq_zero.1 (hUsub ht).1)
  · exact hacc (hev.mono fun θ hθ hθS => hθ (sub_eq_zero.2 hθS.2))

/-- The exceptional radii for one analytic function form a countable set. -/
theorem countable_badRadii (O : Set ℝ) (h : ℝ → ℝ) :
    {ρ : ℝ | 0 ≤ ρ ∧ ∃ t : ℚ, (t : ℝ) ∈ O ∧ h t = ρ ^ 2}.Countable := by
  refine ((Set.countable_range fun t : ℚ => Real.sqrt (h t))).mono ?_
  rintro ρ ⟨hρ, t, -, ht⟩
  exact ⟨t, by simp only [ht, Real.sqrt_sq hρ]⟩

/-- An open interval of reals is not covered by countably many points. -/
theorem exists_mem_Ioo_notMem_of_countable {a b : ℝ} (hab : a < b) {S : Set ℝ}
    (hS : Set.Countable S) : ∃ ρ ∈ Ioo a b, ρ ∉ S := by
  obtain ⟨ρ, hρ, hρS⟩ := (Set.Countable.dense_compl ℝ hS).exists_mem_open isOpen_Ioo (nonempty_Ioo.2 hab)
  exact ⟨ρ, hρS, hρ⟩

/-- **A generic radius.** For countably many real-analytic functions `h i`, each on an open
set `O i` with a compact subset `Z i`, almost every radius `ρ` in `(a, b)` has each level set
`{θ ∈ Z i | h i θ = ρ ^ 2}` finite. -/
theorem exists_generic_radius {ι : Type*} [Countable ι] {O Z : ι → Set ℝ} {h : ι → ℝ → ℝ}
    (hO : ∀ i, IsOpen (O i)) (hh : ∀ i, AnalyticOnNhd ℝ (h i) (O i))
    (hZ : ∀ i, IsCompact (Z i)) (hZO : ∀ i, Z i ⊆ O i) {a b : ℝ} (ha : 0 ≤ a) (hab : a < b) :
    ∃ ρ ∈ Ioo a b, ∀ i, {θ ∈ Z i | h i θ = ρ ^ 2}.Finite := by
  obtain ⟨ρ, hρ, hρS⟩ := exists_mem_Ioo_notMem_of_countable hab
    (Set.countable_iUnion fun i => countable_badRadii (O i) (h i))
  refine ⟨ρ, hρ, fun i => finite_level_of_not_rat (hO i) (hh i) (hZ i) (hZO i) ?_⟩
  intro t ht hteq
  exact hρS (Set.mem_iUnion.2 ⟨i, ha.trans hρ.1.le, t, ht, hteq⟩)

end MathlibExt.Rado
