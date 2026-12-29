import BraidKnotOctonion.ButruilleHomogeneousNearlyKahler

/-!
# The homogeneous models are homogeneous

The group of a homogeneous model acts transitively by automorphisms, so the automorphism group acts
transitively.

## References

* J.-B. Butruille, *Homogeneous nearly Kähler manifolds*, §1.
-/

namespace QOU.Eightfold.ButruilleNK

/-- **A homogeneous model is homogeneous.** -/
theorem HomogeneousModel.isHomogeneous {G : Type} [Group G] {H : Subgroup G}
    (P : HomogeneousModel G H) : P.X.IsHomogeneous := fun x y => by
  obtain ⟨g, rfl⟩ := P.transitive x
  obtain ⟨h, rfl⟩ := P.transitive y
  refine ⟨P.act (h * g⁻¹), P.act_aut _, ?_⟩
  rw [← P.act_mul, inv_mul_cancel_right]

end QOU.Eightfold.ButruilleNK
