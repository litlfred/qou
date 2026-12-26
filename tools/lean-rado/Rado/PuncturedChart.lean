/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import Mathlib.Analysis.SpecialFunctions.Complex.Arg
import Mathlib.Geometry.Manifold.ChartedSpace

/-!
# Punctured chart neighbourhoods are preconnected

Bean `qou-eutb`, step 3. A space modelled on `ℂ` has, at every point, arbitrarily small open
neighbourhoods whose punctured version is preconnected: the preimage of a small disc under a
chart. This is the local input `FiniteTriangulation.link_connected` needs.

No axiom, no `sorry`.
-/

namespace MathlibExt.Rado

open Set Metric Complex Topology

/-- A punctured disc in `ℂ` is preconnected: it is the image of a strip in polar coordinates. -/
theorem isPreconnected_ball_diff_center (c : ℂ) (r : ℝ) : IsPreconnected (ball c r \ {c}) := by
  have h : ball c r \ {c} =
      (fun p : ℝ × ℝ => c + (p.1 : ℂ) * exp ((p.2 : ℂ) * I)) '' (Ioo 0 r ×ˢ univ) := by
    ext z
    simp only [mem_sdiff, mem_ball, mem_singleton_iff, mem_image, mem_prod, mem_Ioo, mem_univ,
      and_true, Prod.exists]
    constructor
    · rintro ⟨hz, hne⟩
      refine ⟨‖z - c‖, arg (z - c), ⟨norm_pos_iff.2 (sub_ne_zero.2 hne), ?_⟩, ?_⟩
      · rwa [← dist_eq_norm]
      · rw [norm_mul_exp_arg_mul_I]; ring
    · rintro ⟨a, b, ⟨ha, har⟩, rfl⟩
      have hn : ‖(a : ℂ) * exp ((b : ℂ) * I)‖ = a := by
        rw [norm_mul, norm_exp_ofReal_mul_I, mul_one, Complex.norm_real, Real.norm_eq_abs,
          abs_of_pos ha]
      refine ⟨?_, fun h => ?_⟩
      · rw [dist_eq_norm, add_sub_cancel_left, hn]; exact har
      · have h0 : (a : ℂ) * exp ((b : ℂ) * I) = 0 := by
          have := congrArg (· - c) h
          simpa using this
        rw [← hn, h0, norm_zero] at ha
        exact lt_irrefl _ ha
  rw [h]
  exact (isPreconnected_Ioo.prod isPreconnected_univ).image _ (by fun_prop)

/-- At every point of a space modelled on `ℂ` there are arbitrarily small open neighbourhoods
whose punctured version is preconnected. -/
theorem exists_open_punctured_preconnected {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X]
    (x : X) {U : Set X} (hU : U ∈ 𝓝 x) :
    ∃ N ⊆ U, IsOpen N ∧ x ∈ N ∧ IsPreconnected (N \ {x}) := by
  set φ := chartAt ℂ x
  have hx : x ∈ φ.source := mem_chart_source ℂ x
  have hW : φ '' (U ∩ φ.source) ∈ 𝓝 (φ x) :=
    φ.image_mem_nhds hx (Filter.inter_mem hU (φ.open_source.mem_nhds hx))
  have hT : φ.target ∈ 𝓝 (φ x) := φ.open_target.mem_nhds (φ.map_source hx)
  obtain ⟨r, hr, hball⟩ := Metric.mem_nhds_iff.1 (Filter.inter_mem hW hT)
  refine ⟨φ.source ∩ φ ⁻¹' ball (φ x) r, ?_, φ.isOpen_inter_preimage isOpen_ball,
    ⟨hx, mem_ball_self hr⟩, ?_⟩
  · rintro y ⟨hy, hyb⟩
    obtain ⟨z, ⟨hzU, hzs⟩, hzy⟩ := (hball hyb).1
    rwa [← φ.injOn hzs hy hzy]
  · have : (φ.source ∩ φ ⁻¹' ball (φ x) r) \ {x} = φ.symm '' (ball (φ x) r \ {φ x}) := by
      ext y
      simp only [mem_sdiff, mem_inter_iff, mem_preimage, mem_singleton_iff, mem_image]
      constructor
      · rintro ⟨⟨hy, hyb⟩, hne⟩
        exact ⟨φ y, ⟨hyb, fun h => hne (φ.injOn hy hx h)⟩, φ.left_inv hy⟩
      · rintro ⟨z, ⟨hzb, hne⟩, rfl⟩
        have hzt := (hball hzb).2
        refine ⟨⟨φ.map_target hzt, by rw [φ.right_inv hzt]; exact hzb⟩, fun h => hne ?_⟩
        rw [← φ.right_inv hzt, h]
    rw [this]
    exact (isPreconnected_ball_diff_center _ _).image _
      (φ.continuousOn_symm.mono fun z hz => (hball hz.1).2)

end MathlibExt.Rado
