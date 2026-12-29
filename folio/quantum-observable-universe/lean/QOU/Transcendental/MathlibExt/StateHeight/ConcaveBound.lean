import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals

/-!
# A concave function below its maximum

One step towards the size of the state integrals near `b = 0`.

Archimedean step: T3 concave_bound
-/

set_option autoImplicit false

namespace Complex.StateHeight

open MeasureTheory Set Filter Topology

/-- A concave function with a critical point at `0` and second derivative at most `−κ` on `[−1, 1]` lies below
`φ(0) − (κ/2) min(v², |v|)`. -/
theorem concave_bound {φ φ₁ φ₂ : ℝ → ℝ} {κ : ℝ} (hκ : 0 ≤ κ) (h1 : ∀ v, HasDerivAt φ (φ₁ v) v)
    (h2 : ∀ v, HasDerivAt φ₁ (φ₂ v) v) (h0 : φ₁ 0 = 0) (n2 : ∀ v, φ₂ v ≤ 0) (k2 : ∀ v, |v| ≤ 1 → φ₂ v ≤ -κ) (v : ℝ) :
    φ v ≤ φ 0 - κ / 2 * min (v ^ 2) |v| := by
  -- the half line, for any such function
  have half : ∀ (φ φ₁ φ₂ : ℝ → ℝ), (∀ v, HasDerivAt φ (φ₁ v) v) → (∀ v, HasDerivAt φ₁ (φ₂ v) v) → φ₁ 0 = 0 →
      (∀ v, φ₂ v ≤ 0) → (∀ v, |v| ≤ 1 → φ₂ v ≤ -κ) → ∀ v : ℝ, 0 ≤ v → φ v ≤ φ 0 - κ / 2 * min (v ^ 2) |v| := by
    intro φ φ₁ φ₂ h1 h2 h0 n2 k2 v hv
    have a1 : ∀ v ∈ Icc (0 : ℝ) 1, φ₁ v ≤ -(κ * v) := fun v hv => by
      have m : AntitoneOn (fun v => φ₁ v + κ * v) (Icc 0 1) := by
        have d : ∀ v, HasDerivAt (fun v => φ₁ v + κ * v) (φ₂ v + κ * 1) v := fun v => (h2 v).add ((hasDerivAt_id v).const_mul κ)
        refine antitoneOn_of_deriv_nonpos (convex_Icc 0 1) (fun v _ => (d v).continuousAt.continuousWithinAt)
          (fun v _ => (d v).differentiableAt.differentiableWithinAt) fun v hv => ?_
        rw [interior_Icc] at hv
        rw [(d v).deriv]
        have := k2 v (by rw [abs_of_pos hv.1]; exact hv.2.le)
        linarith
      have := m ⟨le_rfl, zero_le_one⟩ hv hv.1
      simp only [h0, mul_zero, add_zero] at this
      linarith
    have a2 : ∀ v : ℝ, 1 ≤ v → φ₁ v ≤ -κ := fun v hv => by
      have m : Antitone φ₁ := antitone_of_hasDerivAt_nonpos h2 n2
      have := a1 1 ⟨zero_le_one, le_rfl⟩
      linarith [m hv]
    have b1 : ∀ v ∈ Icc (0 : ℝ) 1, φ v ≤ φ 0 - κ / 2 * v ^ 2 := fun v hv => by
      have m : AntitoneOn (fun v => φ v + κ / 2 * v ^ 2) (Icc 0 1) := by
        have d : ∀ v, HasDerivAt (fun v => φ v + κ / 2 * v ^ 2) (φ₁ v + κ / 2 * (2 * v)) v := fun v => by
          simpa using (h1 v).fun_add ((hasDerivAt_pow 2 v).const_mul (κ / 2))
        refine antitoneOn_of_deriv_nonpos (convex_Icc 0 1) (fun v _ => (d v).continuousAt.continuousWithinAt)
          (fun v _ => (d v).differentiableAt.differentiableWithinAt) fun v hv => ?_
        rw [interior_Icc] at hv
        rw [(d v).deriv]
        linarith [a1 v ⟨hv.1.le, hv.2.le⟩]
      have := m ⟨le_rfl, zero_le_one⟩ hv hv.1
      simp only at this
      linarith
    rw [abs_of_nonneg hv]
    rcases le_total v 1 with h | h
    · refine (b1 v ⟨hv, h⟩).trans ?_
      have : min (v ^ 2) v ≤ v ^ 2 := min_le_left _ _
      nlinarith
    · have m : AntitoneOn (fun v => φ v + κ * v) (Ici 1) := by
        have d : ∀ v, HasDerivAt (fun v => φ v + κ * v) (φ₁ v + κ * 1) v := fun v => (h1 v).add ((hasDerivAt_id v).const_mul κ)
        refine antitoneOn_of_deriv_nonpos (convex_Ici 1) (fun v _ => (d v).continuousAt.continuousWithinAt)
          (fun v _ => (d v).differentiableAt.differentiableWithinAt) fun v hv => ?_
        rw [interior_Ici] at hv
        rw [(d v).deriv]
        linarith [a2 v (le_of_lt hv)]
      have c1 := m (mem_Ici.2 le_rfl) (mem_Ici.2 h) h
      have c2 := b1 1 ⟨zero_le_one, le_rfl⟩
      have : min (v ^ 2) v ≤ v := min_le_right _ _
      simp only at c1
      nlinarith
  rcases le_total 0 v with hv | hv
  · exact half φ φ₁ φ₂ h1 h2 h0 n2 k2 v hv
  · have n1 : ∀ v : ℝ, HasDerivAt (fun v : ℝ => -v) (-1) v := fun v => hasDerivAt_neg v
    have := half (fun v => φ (-v)) (fun v => -φ₁ (-v)) (fun v => φ₂ (-v))
      (fun v => ((h1 (-v)).comp v (n1 v)).congr_deriv (by ring))
      (fun v => ((h2 (-v)).comp v (n1 v)).neg.congr_deriv (by ring)) (by simp [h0]) (fun v => n2 _)
      (fun v hv => k2 _ (by rwa [abs_neg])) (-v) (by linarith)
    simpa using this

end Complex.StateHeight
