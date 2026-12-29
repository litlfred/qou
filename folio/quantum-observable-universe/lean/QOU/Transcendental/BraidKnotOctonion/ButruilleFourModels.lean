import QOU.Transcendental.BraidKnotOctonion.ButruilleUniqueS3S3
import QOU.Transcendental.BraidKnotOctonion.ButruilleUniqueS6
import QOU.Transcendental.BraidKnotOctonion.ButruilleUniqueFlag
import QOU.Transcendental.BraidKnotOctonion.ButruilleUniqueTwistor

/-!
# The four homogeneous strict nearly Kähler models

`fourModels` has the four model spaces of Butruille's Theorem 1: `S³ × S³`, `S⁶`, `ℂP³` and the flag
manifold `SU(3)/U(1)²`, each with its invariant strict nearly Kähler structure.

`butruilleThm1_iff`: for these models, Theorem 1 is equivalent to its classification clause. The
uniqueness of the invariant structure is proved for each of the four models. The classification
clause is proved in `ButruilleClassification`.

## References

* J.-B. Butruille, *Homogeneous nearly Kähler manifolds*, Theorem 1.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.butruilleThm1_iff`
-/

namespace QOU.Eightfold.ButruilleNK

/-- The four model spaces with their invariant strict nearly Kähler structures. -/
noncomputable def fourModels {t : ℝ} (ht : 3 * t ^ 2 = 1) : ButruilleTheory where
  s3s3 := SU2.modelS3S3 ht
  s6 := S6.modelS6
  cp3 := Twistor.modelCP3
  flag := Flag.modelFlag

/-- **Butruille's Theorem 1 is equivalent to its classification clause**: each homogeneous strict
nearly Kähler 6-manifold is a finite quotient of one of the four models. -/
theorem butruilleThm1_iff {t : ℝ} (ht : 3 * t ^ 2 = 1) :
    ButruilleThm1 (fourModels ht) ↔ ∀ X : NKManifold6, X.IsHomogeneous →
      IsFiniteQuotientOf X (fourModels ht).s3s3.X ∨ IsFiniteQuotientOf X (fourModels ht).s6.X ∨
        IsFiniteQuotientOf X (fourModels ht).cp3.X ∨
          IsFiniteQuotientOf X (fourModels ht).flag.X :=
  ⟨fun h => h.1, fun h => ⟨h, SU2.uniqueInvariant_modelS3S3 ht, S6.uniqueInvariant_modelS6,
    Twistor.uniqueInvariant_modelCP3, Flag.uniqueInvariant_modelFlag⟩⟩

end QOU.Eightfold.ButruilleNK
