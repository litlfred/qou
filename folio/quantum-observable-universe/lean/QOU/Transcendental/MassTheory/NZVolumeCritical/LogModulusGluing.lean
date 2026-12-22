import QOU.Transcendental.MassTheory.NZVolumeCritical.HasDerivAtTetVLine

/-!
# `NZVolumeCritical`, step 3 of 13: `logModulus_gluing`

Split from `QOU.Transcendental.MassTheory.NZVolumeCritical` so that each module carries one archimedean step.
The file's overview is in `NZVolumeCritical.lean`. Statement and proof unchanged.

Archimedean step: T3 logModulus_gluing
-/

namespace QOU.Archimedean.NZVolumeCritical
open Real Filter Topology QOU.Archimedean _root_.DilogReflection _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint QOU.Archimedean.BlochWignerPositive
open QOU.Archimedean.NeumannZagierBloch
set_option linter.unusedSimpArgs false
noncomputable section
variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- **The modulus half of the gluing equations holds at a volume maximum.** -/
theorem logModulus_gluing {A B : Module.End ℤ (ι → ℤ)} (hS : NZSymm A B) {α β : ι → ℝ}
    (h : IsVolMax A B α β) (k : ι) :
    ∑ j, ((ent A k j : ℝ) * (Real.log (Real.sin (β j)) - Real.log (Real.sin (α j + β j))) +
      (ent B k j : ℝ) * (Real.log (Real.sin (α j)) - Real.log (Real.sin (α j + β j)))) = 0 := by
  obtain ⟨hp, hg, hmax⟩ := h
  set u : ι → ℝ := fun j => (ent B k j : ℝ)
  set v : ι → ℝ := fun j => (ent A k j : ℝ)
  set g : ℝ → ℝ := fun t => totV (fun j => α j + t * u j) (fun j => β j + t * v j)
  have hev : ∀ᶠ t in 𝓝 (0 : ℝ), Pos (fun j => α j + t * u j) (fun j => β j + t * v j) := by
    refine eventually_all.2 fun j => ?_
    have cα : Continuous (fun t : ℝ => α j + t * u j) := by fun_prop
    have cβ : Continuous (fun t : ℝ => β j + t * v j) := by fun_prop
    have cs : Continuous (fun t : ℝ => (α j + t * u j) + (β j + t * v j)) := by fun_prop
    refine ((continuousAt_const.eventually_lt cα.continuousAt (by simpa using (hp j).1)).and
      ((continuousAt_const.eventually_lt cβ.continuousAt (by simpa using (hp j).2.1)).and
        (cs.continuousAt.eventually_lt continuousAt_const
          (by simpa using (hp j).2.2)))).mono fun t ht => ?_
    exact ⟨ht.1, ht.2.1, ht.2.2⟩
  have hloc : IsLocalMax g 0 := by
    refine hev.mono fun t ht => ?_
    have h0 : g 0 = totV α β := by simp [g]
    rw [h0]
    exact hmax _ _ ht (glue_line hS hg k t)
  have hd : HasDerivAt g (∑ j, -(u j * (Real.log (Real.sin (α j)) -
      Real.log (Real.sin (α j + β j))) + v j * (Real.log (Real.sin (β j)) -
      Real.log (Real.sin (α j + β j))))) 0 := by
    have : g = fun t => ∑ j ∈ Finset.univ, tetV (α j + t * u j) (β j + t * v j) := rfl
    rw [this]
    exact HasDerivAt.fun_sum fun j _ => hasDerivAt_tetV_line (hp j).1 (hp j).2.1 (hp j).2.2
  have hz := hloc.hasDerivAt_eq_zero hd
  rw [← neg_eq_zero, ← hz, ← Finset.sum_neg_distrib]
  exact Finset.sum_congr rfl fun j _ => by simp only [u, v]; ring

end
end QOU.Archimedean.NZVolumeCritical
