import QOU.Transcendental.MassTheory.OrthoschemeTiling.MilnorWedgesSubsetInscribedTriangle

/-!
# `OrthoschemeTiling`, step 13 of 19: `perp_sign_relation`

Split from `QOU.Transcendental.MassTheory.OrthoschemeTiling` so that each module carries one archimedean step
(issue #12834). The file's overview is in `OrthoschemeTiling.lean`.

Archimedean step: T1 perp_sign_relation
-/

namespace QOU.Archimedean.HyperbolicVolume
open Real MeasureTheory Set
open QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller _root_.IdealTetrahedronConcavity

/-! ### 6. `⊇` — the sign relation, and the covering -/

/-- **The sign relation.**

The three edge functionals `w·v_t`, `w·v_{t+2γ}`, `w·v_{t+2γ+2α}` are three
linear functionals on a two-dimensional space, so they satisfy one relation;
`α+β+γ = π` makes its coefficients `sin 2α, sin 2β, sin 2γ` — all POSITIVE for
acute angles.  That positivity is the whole covering argument: it forbids the
two sign patterns that would leave a point of the triangle in no sector. -/
theorem perp_sign_relation {t α β γ : ℝ} (hsum : α + β + γ = π) (w : ℝ × ℝ) :
    Real.sin (2 * α) * (-(w.1 * Real.sin t) + w.2 * Real.cos t)
      + Real.sin (2 * β) * (-(w.1 * Real.sin (t + 2 * γ)) + w.2 * Real.cos (t + 2 * γ))
      + Real.sin (2 * γ)
          * (-(w.1 * Real.sin (t + (2 * γ + 2 * α)))
              + w.2 * Real.cos (t + (2 * γ + 2 * α))) = 0 := by
  have hb : Real.sin (2 * β)
      = -(Real.sin (2 * α) * Real.cos (2 * γ) + Real.cos (2 * α) * Real.sin (2 * γ)) := by
    rw [show 2 * β = 2 * π - (2 * α + 2 * γ) by linarith]
    simp [Real.sin_sub, Real.sin_add, Real.cos_add]
  rw [perp_add_expand t (2 * γ) w, perp_add_expand t (2 * γ + 2 * α) w, hb]
  simp only [Real.sin_add, Real.cos_add]
  linear_combination
    (-((-(w.1 * Real.sin t) + w.2 * Real.cos t) * Real.sin (2 * α)))
      * Real.sin_sq_add_cos_sq (2 * γ)

end QOU.Archimedean.HyperbolicVolume
