import QOU.Transcendental.MassTheory.ObtuseWedgeDegenerate
import QOU.Transcendental.MassTheory.IdealTetObtuseReduction
import QOU.Transcendental.MassTheory.IdealTetEqChimney
import QOU.Transcendental.MassTheory.MostowIdealTetVolume

/-!
# `ObtuseTiling`, step 1 of 20: `volume_chordLine`

Split from `QOU.Transcendental.MassTheory.ObtuseTiling` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ObtuseTiling.lean`.

Archimedean step: T1 volume_chordLine
-/

namespace QOU.Archimedean.HyperbolicVolume
open _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

open Real Set MeasureTheory

/-- **A chord line is null.**  The companion of `volume_perpLine` for an
*affine* line: `{w | ⟨w,u_φ⟩ = c}` rather than `{w | ⟨w,v_φ⟩ = 0}`.

Two observations make it a corollary rather than a new measure-theoretic
argument.  First, the corresponding line **through the origin** is already a
`perpLine`, at the rotated angle `φ + π/2`:

    −⟨w, (sin(φ+π/2), −cos(φ+π/2))⟩ = −(w₁ cos φ + w₂ sin φ),

so it vanishes exactly where the chord functional does.  Second, the level set
at height `c` is that kernel translated by `c · u_φ`, and `volume` on `ℝ × ℝ` is
translation invariant.  (Mathlib's `Measure.addHaar_affineSubspace` would also
serve, at the cost of packaging the set as an `AffineSubspace`.) -/
theorem volume_chordLine (φ c : ℝ) :
    (volume : Measure (ℝ × ℝ))
        {w : ℝ × ℝ | w.1 * Real.cos φ + w.2 * Real.sin φ = c} = 0 := by
  have hpy := Real.sin_sq_add_cos_sq φ
  -- the translated point's perp-functional at `φ + π/2`, computed once
  have hkey : ∀ w : ℝ × ℝ,
      -((w.1 - c * Real.cos φ) * Real.sin (φ + π / 2))
        + (w.2 - c * Real.sin φ) * Real.cos (φ + π / 2)
      = -(w.1 * Real.cos φ + w.2 * Real.sin φ) + c := by
    intro w
    simp only [Real.sin_add, Real.cos_add, Real.sin_pi_div_two, Real.cos_pi_div_two]
    linear_combination c * hpy
  have hshift : {w : ℝ × ℝ | w.1 * Real.cos φ + w.2 * Real.sin φ = c}
      = (fun w : ℝ × ℝ => w + (-(c * Real.cos φ, c * Real.sin φ))) ⁻¹'
        {w : ℝ × ℝ | -(w.1 * Real.sin (φ + π / 2))
            + w.2 * Real.cos (φ + π / 2) = 0} := by
    ext w
    simp only [Set.mem_setOf_eq, Set.mem_preimage, Prod.fst_add, Prod.snd_add,
      Prod.fst_neg, Prod.snd_neg]
    rw [show w.1 + -(c * Real.cos φ) = w.1 - c * Real.cos φ from by ring,
      show w.2 + -(c * Real.sin φ) = w.2 - c * Real.sin φ from by ring, hkey w]
    constructor <;> intro h <;> linarith
  rw [hshift, measure_preimage_add_right]
  exact volume_perpLine _

end QOU.Archimedean.HyperbolicVolume
