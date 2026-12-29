/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import Mathlib.Analysis.Analytic.IsolatedZeros
import Mathlib.Analysis.Complex.CauchyIntegral
import Mathlib.Data.Real.Sqrt
import Mathlib.Topology.Algebra.Module.Cardinality

/-!
# Generic radii: circles that meet a fixed analytic curve finitely often: `finite_level_of_not_rat`

One step of `QOU.Transcendental.MathlibExt.Rado.Generic`.

Archimedean step: T3 `finite_level_of_not_rat`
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

end MathlibExt.Rado
