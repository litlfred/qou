import QOU.Transcendental.BraidKnotOctonion.IdealTetrahedronVolumeConcavity.DerivVolSegEventuallyEq

/-!
# `IdealTetrahedronVolumeConcavity`, step 6 of 11: `hasDerivAt_dvolSeg`

Split from `QOU.Transcendental.BraidKnotOctonion.IdealTetrahedronVolumeConcavity` so that each module carries one archimedean step.
The file's overview is in `IdealTetrahedronVolumeConcavity.lean`. Statement and proof unchanged.

Archimedean step: T3 hasDerivAt_dvolSeg
-/

namespace IdealTetrahedronConcavity
open QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller Set
section Segment
variable (a b u v : ℝ)
variable {a b u v}

/-- **Second derivative of the restriction**, via T1's `Λ'' = -cot`. -/
theorem hasDerivAt_dvolSeg {s : ℝ} (hs : s ∈ segSet a b u v) :
    HasDerivAt (dvolSeg a b u v)
      (-(Real.cos (a + s * u) / Real.sin (a + s * u)) * u * u +
        -(Real.cos (b + s * v) / Real.sin (b + s * v)) * v * v +
          -(Real.cos (Real.pi - a - b + s * (-u - v)) /
              Real.sin (Real.pi - a - b + s * (-u - v))) * (-u - v) * (-u - v)) s := by
  obtain ⟨h1, h2, h3⟩ := hs
  obtain ⟨p1, p2, p3⟩ := segSet_lt_pi (a := a) (b := b) (u := u) (v := v) ⟨h1, h2, h3⟩
  have e1 : HasDerivAt (fun t : ℝ => a + t * u) u s := by
    simpa using ((hasDerivAt_id s).mul_const u).const_add a
  have e2 : HasDerivAt (fun t : ℝ => b + t * v) v s := by
    simpa using ((hasDerivAt_id s).mul_const v).const_add b
  have e3 : HasDerivAt (fun t : ℝ => Real.pi - a - b + t * (-u - v)) (-u - v) s := by
    simpa using ((hasDerivAt_id s).mul_const (-u - v)).const_add (Real.pi - a - b)
  -- `Λ'` written as `deriv Lob`, differentiated by T1, then rewritten back
  have k1 : HasDerivAt (fun t : ℝ => -(Real.log (2 * Real.sin (a + t * u))) * u)
      (-(Real.cos (a + s * u) / Real.sin (a + s * u)) * u * u) s := by
    have base : HasDerivAt (fun t : ℝ => deriv Lob (a + t * u))
        (-(Real.cos (a + s * u) / Real.sin (a + s * u)) * u) s := by
      simpa [Function.comp] using (hasDerivAt_deriv_Lob h1 p1).comp s e1
    have heq : (fun t : ℝ => deriv Lob (a + t * u)) =ᶠ[nhds s]
        fun t : ℝ => -(Real.log (2 * Real.sin (a + t * u))) := by
      have hopen : IsOpen {t : ℝ | 0 < a + t * u ∧ a + t * u < Real.pi} := by
        have : {t : ℝ | 0 < a + t * u ∧ a + t * u < Real.pi} =
            (fun t : ℝ => a + t * u) ⁻¹' Ioo 0 Real.pi := by ext t; simp [Ioo]
        rw [this]; exact isOpen_Ioo.preimage (by fun_prop)
      filter_upwards [hopen.mem_nhds (show s ∈ _ from ⟨h1, p1⟩)] with t ht
      exact deriv_Lob ht.1 ht.2
    exact (base.congr_of_eventuallyEq heq.symm).mul_const u
  have k2 : HasDerivAt (fun t : ℝ => -(Real.log (2 * Real.sin (b + t * v))) * v)
      (-(Real.cos (b + s * v) / Real.sin (b + s * v)) * v * v) s := by
    have base : HasDerivAt (fun t : ℝ => deriv Lob (b + t * v))
        (-(Real.cos (b + s * v) / Real.sin (b + s * v)) * v) s := by
      simpa [Function.comp] using (hasDerivAt_deriv_Lob h2 p2).comp s e2
    have heq : (fun t : ℝ => deriv Lob (b + t * v)) =ᶠ[nhds s]
        fun t : ℝ => -(Real.log (2 * Real.sin (b + t * v))) := by
      have hopen : IsOpen {t : ℝ | 0 < b + t * v ∧ b + t * v < Real.pi} := by
        have : {t : ℝ | 0 < b + t * v ∧ b + t * v < Real.pi} =
            (fun t : ℝ => b + t * v) ⁻¹' Ioo 0 Real.pi := by ext t; simp [Ioo]
        rw [this]; exact isOpen_Ioo.preimage (by fun_prop)
      filter_upwards [hopen.mem_nhds (show s ∈ _ from ⟨h2, p2⟩)] with t ht
      exact deriv_Lob ht.1 ht.2
    exact (base.congr_of_eventuallyEq heq.symm).mul_const v
  have k3 : HasDerivAt
      (fun t : ℝ => -(Real.log (2 * Real.sin (Real.pi - a - b + t * (-u - v)))) * (-u - v))
      (-(Real.cos (Real.pi - a - b + s * (-u - v)) /
          Real.sin (Real.pi - a - b + s * (-u - v))) * (-u - v) * (-u - v)) s := by
    have base : HasDerivAt (fun t : ℝ => deriv Lob (Real.pi - a - b + t * (-u - v)))
        (-(Real.cos (Real.pi - a - b + s * (-u - v)) /
            Real.sin (Real.pi - a - b + s * (-u - v))) * (-u - v)) s := by
      simpa [Function.comp] using (hasDerivAt_deriv_Lob h3 p3).comp s e3
    have heq : (fun t : ℝ => deriv Lob (Real.pi - a - b + t * (-u - v))) =ᶠ[nhds s]
        fun t : ℝ => -(Real.log (2 * Real.sin (Real.pi - a - b + t * (-u - v)))) := by
      have hopen : IsOpen {t : ℝ | 0 < Real.pi - a - b + t * (-u - v) ∧
          Real.pi - a - b + t * (-u - v) < Real.pi} := by
        have : {t : ℝ | 0 < Real.pi - a - b + t * (-u - v) ∧
            Real.pi - a - b + t * (-u - v) < Real.pi} =
            (fun t : ℝ => Real.pi - a - b + t * (-u - v)) ⁻¹' Ioo 0 Real.pi := by
          ext t; simp [Ioo]
        rw [this]; exact isOpen_Ioo.preimage (by fun_prop)
      filter_upwards [hopen.mem_nhds (show s ∈ _ from ⟨h3, p3⟩)] with t ht
      exact deriv_Lob ht.1 ht.2
    exact (base.congr_of_eventuallyEq heq.symm).mul_const (-u - v)
  exact (k1.add k2).add k3

end Segment
end IdealTetrahedronConcavity
