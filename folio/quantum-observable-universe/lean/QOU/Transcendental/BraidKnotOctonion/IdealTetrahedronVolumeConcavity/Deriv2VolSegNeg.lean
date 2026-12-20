import QOU.Transcendental.BraidKnotOctonion.IdealTetrahedronVolumeConcavity.HasDerivAtDvolSeg

/-!
# `IdealTetrahedronVolumeConcavity`, step 7 of 11: `deriv2_volSeg_neg`

Split from `QOU.Transcendental.BraidKnotOctonion.IdealTetrahedronVolumeConcavity` so that each module carries one archimedean step.
The file's overview is in `IdealTetrahedronVolumeConcavity.lean`. Statement and proof unchanged.

Archimedean step: T3 deriv2_volSeg_neg
-/

namespace IdealTetrahedronConcavity
open QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller Set
section Segment
variable (a b u v : ℝ)
variable {a b u v}

/-- **The second derivative is negative** whenever the direction is nonzero.

This is the step that reuses `hessian_neg_definite`: after `w = -u - v` is
substituted, the three `Λ''` terms ARE its quadratic form. -/
theorem deriv2_volSeg_neg {s : ℝ} (hs : s ∈ segSet a b u v) (hne : u ≠ 0 ∨ v ≠ 0) :
    deriv (deriv (volSeg a b u v)) s < 0 := by
  obtain ⟨h1, h2, h3⟩ := hs
  obtain ⟨p1, p2, p3⟩ := segSet_lt_pi (a := a) (b := b) (u := u) (v := v) ⟨h1, h2, h3⟩
  -- rewrite `deriv (volSeg …)` as the closed form near `s`, then differentiate
  have hd : HasDerivAt (deriv (volSeg a b u v))
      (-(Real.cos (a + s * u) / Real.sin (a + s * u)) * u * u +
        -(Real.cos (b + s * v) / Real.sin (b + s * v)) * v * v +
          -(Real.cos (Real.pi - a - b + s * (-u - v)) /
              Real.sin (Real.pi - a - b + s * (-u - v))) * (-u - v) * (-u - v)) s :=
    (hasDerivAt_dvolSeg ⟨h1, h2, h3⟩).congr_of_eventuallyEq
      (deriv_volSeg_eventuallyEq ⟨h1, h2, h3⟩)
  rw [hd.deriv]
  -- the triple at the segment point
  set t : AngleTriple :=
    { α := a + s * u, β := b + s * v, γ := Real.pi - a - b + s * (-u - v)
      hα := h1, hβ := h2, hγ := h3, sum := by ring } with ht
  have key := hessian_neg_definite t (x := u) (y := v) hne
  simp only [ht] at key
  nlinarith [key]

end Segment
end IdealTetrahedronConcavity
