import QOU.Transcendental.BraidKnotOctonion.ButruilleUniqueFlag.PlanarMap

/-!
# The invariant nearly Kähler structure of `SU(3)/U(1)²` is unique, step 3 of 11: `form_val`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleUniqueFlag`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.form_val`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open scoped Manifold ContDiff Topology

open MathlibExt.FlagFrame

theorem form_val {B : E6 →L[ℝ] E6 →L[ℝ] ℝ} (hB : ∀ g ∈ torusSU3, ∀ v w,
      B (fderiv ℝ (charted.move g) 0 v) (fderiv ℝ (charted.move g) 0 w) = B v w)
    {f : C3} (hf : f ∈ ({![-1, -1, 1], ![1, -1, -1], ![Complex.I, -Complex.I, -1],
      ![-Complex.I, -1, -Complex.I]} : Set C3)) {i j : Fin 3} {a b : ℂ}
    (ha : f i = a) (hb : f j = b) (z w : ℂ) :
    B (inC i (a * z)) (inC j (b * w)) = B (inC i z) (inC j w) := by
  obtain ⟨g, hg, h⟩ := four_torus f hf
  have h1 := hB g hg (inC i z) (inC j w)
  rwa [h, h, ha, hb] at h1

end QOU.Eightfold.ButruilleNK.Flag
