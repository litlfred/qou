import QOU.Transcendental.BraidKnotOctonion.ButruilleFlagTensor.ContinuousSymmM

/-!
# The invariant tensors of the flag manifold, step 2 of 31: `contDiff_star`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleFlagTensor`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.contDiff_star`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open scoped ContDiff Topology

open MathlibExt.FlagFrame

instance : ConnectedSpace FlagM := by
  refine connectedSpace_iff_univ.mpr ⟨⟨((1 : SU 3) : FlagM), trivial⟩, ?_⟩
  refine isPreconnected_of_forall ((1 : SU 3) : FlagM) fun y _ => ?_
  obtain ⟨g, rfl⟩ := QuotientGroup.mk_surjective y
  have h1 : IsPreconnected (Set.range fun u : E6 => chartM.symm u) :=
    isPreconnected_range continuous_symmM
  have h2 : IsPreconnected (Set.range fun u : E6 => g • chartM.symm u) :=
    isPreconnected_range ((continuous_const_smul g).comp continuous_symmM)
  have h3 : g • chartM.symm 0 = (g : FlagM) := by
    rw [symm_zero]
    change ((g * 1 : SU 3) : FlagM) = _
    rw [mul_one]
  obtain ⟨x, hx⟩ := exists_den g
  have h : g • chartM.symm (ofC x) ∈ chartM.source := (mem_source g (ofC x)).mpr (by
    rw [den0, den2, toC_ofC]; exact hx)
  refine ⟨Set.range (fun u : E6 => chartM.symm u) ∪ Set.range fun u : E6 => g • chartM.symm u,
    Set.subset_univ _, Or.inl ⟨0, symm_zero⟩, Or.inr ⟨0, h3⟩, ?_⟩
  exact IsPreconnected.union' ⟨g • chartM.symm (ofC x), ⟨chartM (g • chartM.symm (ofC x)),
      chartM.left_inv h⟩, ⟨ofC x, rfl⟩⟩ h1 h2

/-- `1 / |P|²`. -/
noncomputable def nfP (u : E6) : ℝ := (lenP (toC u))⁻¹

/-- `1 / |Q|²`. -/
noncomputable def nfQ (u : E6) : ℝ := (lenQ (toC u))⁻¹

theorem contDiff_star {f : E6 → ℂ} (h : ContDiff ℝ ∞ f) : ContDiff ℝ ∞ fun u => star (f u) :=
  Complex.conjCLE.contDiff.comp h

end QOU.Eightfold.ButruilleNK.Flag
