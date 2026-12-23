import QOU.Transcendental.HyperbolicVolume.Lorentz
import QOU.Core.HyperbolicVolume.Coordinates
import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Volume

set_option autoImplicit false

/-!
# Degenerate ideal tetrahedra: `vol_lin_null`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Degenerate`.

Archimedean step: T3 `vol_lin_null`
-/

open MeasureTheory Set Complex QOU.FluidDynamics

namespace QOU.HyperbolicVolume

/-! ### Linear functionals on Hermitian matrices, and the null sets they cut out -/

/-- **A sphere, plane or empty set in `H³` has volume zero**: for `x ≠ 0`, the set
`x₀(|z|² + t²) + x₁ Re z + x₂ Im z + x₃ = 0`. -/
theorem vol_lin_null {x : Fin 4 → ℝ} (hx : x ≠ 0) : H3.vol {p : H3 | lin x (liftH p) = 0} = 0 := by
  set A : Set (ℂ × ℝ) :=
    {q | x 0 * (‖q.1‖ ^ 2 + q.2 ^ 2) + x 1 * q.1.re + x 2 * q.1.im + x 3 = 0} with hAdef
  have hA : MeasurableSet A :=
    (isClosed_eq (by fun_prop) continuous_const).measurableSet
  rw [H3.vol, H3.isOpenEmbedding_coords.measurableEmbedding.comap_apply]
  have hM : H3.coords '' {p : H3 | lin x (liftH p) = 0} ⊆ A := by
    rintro _ ⟨p, hp, rfl⟩
    simp only [mem_setOf_eq, lin, liftH] at hp
    simp only [hAdef, mem_setOf_eq, H3.coords]
    linarith
  refine measure_mono_null hM ?_
  suffices h0 : (volume.prod volume : Measure (ℂ × ℝ)) A = 0 from
    withDensity_absolutelyContinuous _ _ h0
  rw [Measure.measure_prod_null hA]
  by_cases h0 : x 0 = 0
  · -- `x₀ = 0`: the slice over `z` is all of `ℝ` on a line, and empty off it
    have hline : volume {w : ℂ | x 1 * w.re + x 2 * w.im + x 3 = 0} = 0 := by
      by_cases h12 : x 1 = 0 ∧ x 2 = 0
      · have h3 : x 3 ≠ 0 := by
          intro h3; apply hx; funext i; fin_cases i
          · exact h0
          · exact h12.1
          · exact h12.2
          · exact h3
        have : {w : ℂ | x 1 * w.re + x 2 * w.im + x 3 = 0} = ∅ := by
          ext w; simp [h12.1, h12.2, h3]
        rw [this, measure_empty]
      · set a : ℂ := ⟨x 2, -x 1⟩
        have ha : a ≠ 0 := by
          intro h; apply h12
          have h1 := congrArg Complex.re h; have h2 := congrArg Complex.im h
          simp [a] at h1 h2; exact ⟨h2, h1⟩
        have hn : 0 < x 1 ^ 2 + x 2 ^ 2 := by
          rcases not_and_or.1 h12 with h | h
          · have := pow_pos (abs_pos.2 h) 2; rw [sq_abs] at this; nlinarith [sq_nonneg (x 2)]
          · have := pow_pos (abs_pos.2 h) 2; rw [sq_abs] at this; nlinarith [sq_nonneg (x 1)]
        set k := -x 3 / (x 1 ^ 2 + x 2 ^ 2)
        have hk : k * (x 1 ^ 2 + x 2 ^ 2) = -x 3 := div_mul_cancel₀ _ hn.ne'
        have : {w : ℂ | x 1 * w.re + x 2 * w.im + x 3 = 0}
            = {w : ℂ | cross a (w - ⟨k * x 1, k * x 2⟩) = 0} := by
          ext w; simp only [mem_setOf_eq, cross_eq, sub_re, sub_im, a]
          constructor <;> intro h <;> linarith
        rw [this]; exact volume_line ha _
    rw [Filter.EventuallyEq, ae_iff]
    refine measure_mono_null (fun z hz => ?_) hline
    simp only [mem_setOf_eq, Pi.zero_apply] at hz ⊢
    by_contra hne
    apply hz
    have : Prod.mk z ⁻¹' A = ∅ := by
      ext t; simp only [hAdef, mem_preimage, mem_setOf_eq, h0, zero_mul, zero_add,
        mem_empty_iff_false, iff_false]
      intro h; exact hne (by linarith)
    rw [this, measure_empty]
  · -- `x₀ ≠ 0`: each slice has at most two points
    refine Filter.Eventually.of_forall fun z => ?_
    set r := -(x 0 * ‖z‖ ^ 2 + x 1 * z.re + x 2 * z.im + x 3) / x 0
    have hsub : Prod.mk z ⁻¹' A ⊆ {Real.sqrt r, -Real.sqrt r} := by
      intro t ht
      simp only [hAdef, mem_preimage, mem_setOf_eq] at ht
      have htr : t ^ 2 = r := by
        rw [eq_div_iff h0]; linarith
      have hr : 0 ≤ r := htr ▸ sq_nonneg t
      have : t ^ 2 = Real.sqrt r ^ 2 := by rw [Real.sq_sqrt hr, htr]
      rcases sq_eq_sq_iff_eq_or_eq_neg.1 this with h | h
      · exact Or.inl h
      · exact Or.inr h
    exact measure_mono_null hsub ((Set.toFinite _).measure_zero _)

end QOU.HyperbolicVolume
