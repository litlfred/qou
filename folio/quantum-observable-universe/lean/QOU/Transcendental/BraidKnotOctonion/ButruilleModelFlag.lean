import QOU.Transcendental.BraidKnotOctonion.ButruilleModelFlag.SumInC

/-!
# The homogeneous nearly Kähler manifold `SU(3)/U(1)²`

The invariant metric with equal weights and the almost complex structure with the factors `i`, `-i`,
`i` are a strict nearly Kähler structure of the flag manifold (`tensorsNK`). `modelFlag` is the
homogeneous model of `SU(3)` with stabiliser the diagonal torus in
`QOU.Eightfold.ButruilleNK.ButruilleThm1`.

`toC_fderiv_torus`: the diagonal torus acts on the tangent space `ℂ³` of the base point by three
characters.

## References

* J.-B. Butruille, *Homogeneous nearly Kähler manifolds*, §5.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.four_torus`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open scoped Manifold ContDiff Topology

open MathlibExt.FlagFrame

/-- The four elements of the torus on the three lines. -/
theorem four_torus : ∀ f ∈ ({![-1, -1, 1], ![1, -1, -1], ![Complex.I, -Complex.I, -1],
      ![-Complex.I, -1, -Complex.I]} : Set C3), ∃ g ∈ torusSU3, ∀ i z,
      fderiv ℝ (charted.move g) 0 (inC i z) = inC i (f i * z) := by
  have key {a c : ℂ} {f : C3} (ha : a * star a = 1) (hc : c * star c = 1)
      (hf : f = ![star a * star (a * c), star a * c, c * (a * c)]) : ∃ g ∈ torusSU3, ∀ i z,
      fderiv ℝ (charted.move g) 0 (inC i z) = inC i (f i * z) := by
    obtain ⟨g, hg, h⟩ := exists_torus ha hc
    refine ⟨g, hg, fun i z => toC_inj ?_⟩
    rw [h, toC_inC, toC_inC, hf]
    fin_cases i <;> refine funext3 ?_ ?_ ?_ <;> simp
  rintro f (rfl | rfl | rfl | rfl)
  · exact key (a := 1) (c := -1) (by simp) (by simp) (funext3 (by simp) (by simp) (by simp))
  · exact key (a := -1) (c := 1) (by simp) (by simp) (funext3 (by simp) (by simp) (by simp))
  · exact key (a := 1) (c := -Complex.I) (by simp) (by simp)
      (funext3 (by simp) (by simp) (by simp))
  · exact key (a := Complex.I) (c := -Complex.I) (by simp) (by simp)
      (funext3 (by simp) (by simp) (by simp))

end QOU.Eightfold.ButruilleNK.Flag
