import QOU.Transcendental.InformationTheory.BraidDensity.CommutantObstruction.EqScalarOfForall

/-!
# not dense of commute

**The commutant obstruction.** If an operator `T` commutes with the images of all braid generators
and some vector is not an eigenvector of `T`, then the image of the braid group is not dense in
the special unitary group.

One step of `CommutantObstruction.lean`.

Archimedean step: T3 `not_dense_of_commute`
-/

namespace QOU.PathTower

open QOU.InformationTheory QOU.MathlibExt.Braid

section Obstruction

variable {W : Type*} [NormedAddCommGroup W] [InnerProductSpace ℂ W] [FiniteDimensional ℂ W]
  [CompleteSpace W]

/-- **The commutant obstruction.** If an operator `T` commutes with the images of all braid
generators and some vector is not an eigenvector of `T`, then the image of the braid group is not
dense in the special unitary group. -/
theorem not_dense_of_commute {n : ℕ} (ρ : BraidGroup n →* (W →L[ℂ] W)ˣ) {T : W →L[ℂ] W}
    (hT : ∀ i, (ρ (σ i) : W →L[ℂ] W) * T = T * ρ (σ i)) {v : W} (hv : ∀ c : ℂ, T v ≠ c • v) :
    ¬ FLWJonesWenzlDensity.BraidDense ρ (specialUnitary W) := by
  intro hD
  let S : Subgroup (W →L[ℂ] W)ˣ :=
    { carrier := {g | (g : W →L[ℂ] W) * T = T * g}
      one_mem' := by simp
      mul_mem' := fun {g h} hg hh => by
        show (g * h : W →L[ℂ] W) * T = T * (g * h)
        rw [mul_assoc, show (h : W →L[ℂ] W) * T = T * h from hh, ← mul_assoc,
          show (g : W →L[ℂ] W) * T = T * g from hg, mul_assoc]
      inv_mem' := fun {g} hg => by
        have hg : (g : W →L[ℂ] W) * T = T * g := hg
        show ((g⁻¹ : (W →L[ℂ] W)ˣ) : W →L[ℂ] W) * T = T * (g⁻¹ : (W →L[ℂ] W)ˣ)
        rw [Units.inv_mul_eq_iff_eq_mul, ← mul_assoc, hg, mul_assoc, Units.mul_inv, mul_one] }
  have hSc : IsClosed (S : Set (W →L[ℂ] W)ˣ) :=
    isClosed_eq (Units.continuous_val.mul continuous_const) (continuous_const.mul Units.continuous_val)
  have hS : ρ.range ≤ S := by
    rintro _ ⟨β, rfl⟩
    have h1 : (⊤ : Subgroup (BraidGroup n)) ≤ S.comap ρ := by
      rw [← (show Subgroup.closure (Set.range (σ : Fin n → BraidGroup n)) = ⊤ from
        PresentedGroup.closure_range_of _)]
      refine (Subgroup.closure_le _).2 ?_
      rintro _ ⟨i, rfl⟩; exact hT i
    exact h1 (Subgroup.mem_top β)
  have hle : specialUnitary W ≤ S := hD.trans (Subgroup.topologicalClosure_minimal _ hS hSc)
  obtain ⟨c, hc⟩ := exists_eq_smul_of_commute (fun g hg => hle hg) v
  exact hv c hc

end Obstruction

end QOU.PathTower
