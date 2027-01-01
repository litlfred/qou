import QOU.Transcendental.BraidKnotOctonion.ButruilleModelTwistor

/-!
# The invariant nearly Kähler structure of `Sp(2)/U(1)Sp(1)` is unique, step 1 of 7: `form_val`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleUniqueTwistor`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Twistor.form_val`
-/

namespace QOU.Eightfold.ButruilleNK.Twistor

open scoped Manifold ContDiff Topology

open MathlibExt.TwistorFrame

open MathlibExt.FlagFrame (funext3)

open Flag (C3 ofC toC inC ofCL toCL toC_ofC ofC_toC toC_zero toC_neg toC_inj toC_inC sum_inC
  sq_unit unit_sign form_line form_off planar_map)

theorem form_val {B : E6 →L[ℝ] E6 →L[ℝ] ℝ} (hB : ∀ g ∈ U1Sp1, ∀ v w,
      B (fderiv ℝ (charted.move g) 0 v) (fderiv ℝ (charted.move g) 0 w) = B v w)
    {f : C3} (hf : f ∈ factors) {i j : Fin 3} {a b : ℂ}
    (ha : f i = a) (hb : f j = b) (z w : ℂ) :
    B (inC i (a * z)) (inC j (b * w)) = B (inC i z) (inC j w) := by
  obtain ⟨g, hg, h⟩ := exists_factor f hf
  have h1 := hB g hg (inC i z) (inC j w)
  rwa [h, h, ha, hb] at h1

end QOU.Eightfold.ButruilleNK.Twistor
