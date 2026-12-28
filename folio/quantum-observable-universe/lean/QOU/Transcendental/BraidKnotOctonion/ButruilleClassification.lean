import MathlibExt.ThreeSymmetricClassification
import QOU.Transcendental.BraidKnotOctonion.ButruilleFourModels
import QOU.Transcendental.BraidKnotOctonion.ButruilleLocalMap.ExistsAlgebra
import QOU.Transcendental.BraidKnotOctonion.ButruilleFlagAlgebra
import QOU.Transcendental.BraidKnotOctonion.ButruilleS3S3Algebra
import QOU.Transcendental.BraidKnotOctonion.ButruilleS6Algebra
import QOU.Transcendental.BraidKnotOctonion.ButruilleTwistorAlgebra

/-!
# Butruille's classification of homogeneous strict nearly Kähler 6-manifolds

`butruilleThm1_fourModels` proves Butruille's Theorem 1. Each homogeneous strict nearly Kähler
6-manifold is a finite quotient of `S³ × S³`, `S⁶`, `ℂP³` or the flag manifold `SU(3)/U(1)²`, and
the invariant structure of each of the four models is unique up to homothety.

The proof does not use a transitive Lie group. The infinitesimal automorphisms of the unit frame at
a point form a Lie algebra of finite dimension (`exists_algebra`). It carries a nearly Kähler pair,
and the classification of these pairs shows that the isotropy has dimension `0`, `1`, `2`, `3`, `4`
or `8`. In each case the pair is the pair of one of the four models. The equality of the pairs gives
a local homothety to the model, and the local homotheties extend to a finite covering, because the
model is compact and simply connected.

| isotropy | model |
|---|---|
| `0`, `1`, `3` | `S³ × S³` |
| `2` | `SU(3)/U(1)²` |
| `4` | `ℂP³` |
| `8` | `S⁶` |

## References

* J.-B. Butruille, *Homogeneous nearly Kähler manifolds*, Theorem 1.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.butruilleThm1_fourModels`
-/

namespace QOU.Eightfold.ButruilleNK

open Module MathlibExt.ThreeSymmetric

/-- **Butruille's Theorem 1.** Each homogeneous strict nearly Kähler 6-manifold is a finite quotient
of `S³ × S³`, `S⁶`, `ℂP³` or the flag manifold, and the invariant structure of each model is unique
up to homothety.

Cited result: arxiv-math-0612655v1#theorem:1 -/
theorem butruilleThm1_fourModels {t : ℝ} (ht : 3 * t ^ 2 = 1) : ButruilleThm1 (fourModels ht) := by
  refine (butruilleThm1_iff ht).mpr fun X hX => ?_
  obtain ⟨x, hx⟩ := X.nk.strict
  obtain ⟨Γ, G, L, _, _, _, j, hj, inj, sur⟩ := exists_algebra hX x
  obtain ⟨ι, Λ, h⟩ := hj.exists_pair hx G inj sur
  obtain ⟨s, hs⟩ := exists_sq_eq_three
  rcases h.classification finrank_euclideanSpace_fin ((sq s).trans hs) with hd | hd | hd | hd | hd
  · exact Or.inl (SU2.isFiniteQuotientOf_modelS3S3 ht hX hx G hj inj sur (Or.inl hd.1))
  · exact Or.inr (Or.inr (Or.inr (Flag.isFiniteQuotientOf_modelFlag hX hx G hj inj sur hd)))
  · exact Or.inl (SU2.isFiniteQuotientOf_modelS3S3 ht hX hx G hj inj sur (Or.inr hd))
  · exact Or.inr (Or.inr (Or.inl (Twistor.isFiniteQuotientOf_modelCP3 hX hx G hj inj sur hd)))
  · exact Or.inr (Or.inl (S6.isFiniteQuotientOf_modelS6 hX hx G hj inj sur hd))

end QOU.Eightfold.ButruilleNK
