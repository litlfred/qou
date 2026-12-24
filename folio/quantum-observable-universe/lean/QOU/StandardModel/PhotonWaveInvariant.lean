/-
  q-spherical waves: waves whose shells lie in an invariant subalgebra.

  Owner ruling 2026-12-07: "q-spherical" means U_q(𝔰𝔩₂)-invariant shells. On `H₃(q)`
  itself this is empty (Schur–Weyl–Jimbo: `H₃(q) = End_{U_q}(V^{⊗3})`), so the wave is
  read in `B = (O_q(S²) ⊗ End(V^{⊗3}))`, a U_q-module algebra, with shells in its
  invariant subalgebra `S = B^{U_q}`. U_q(𝔰𝔩₂), the Podleś sphere and the duality are
  not in Mathlib, so here `S` is any subring of any ring `B`; the U_q case is the
  instance `S = B^{U_q}`. A group acting by ring automorphisms gives the instance
  `FixedPoints.subring` (`isSphericalWave_fixedPoints_mul`).

  Proved, for any ring `B` and subring `S` (no numerics):
  * `IsSphericalWave.mul`: products of q-spherical waves are q-spherical, and observation
    stays multiplicative.
  * `isSphericalWave_C`: an observed element of `S` has the constant q-spherical wave.
  * `IsSphericalWave.observed_mem`: what is observed lies in `S`.

  -- Ref: [leitner2026] brings-surface, def:photon
-/
import QOU.StandardModel.PhotonWave
import Mathlib.Algebra.Algebra.Subalgebra.Operations

namespace QOU.PhotonWave

open PowerSeries

variable {B : Type*} [Ring B]

/-- A wave over `γ` whose every shell lies in the subring `S`. -/
def IsSphericalWave (S : Subring B) (γ : B) (Γ : PowerSeries B) : Prop :=
  IsWave γ Γ ∧ ∀ k, coeff k Γ ∈ S

theorem IsSphericalWave.observed_mem {S : Subring B} {γ : B} {Γ : PowerSeries B}
    (h : IsSphericalWave S γ Γ) : γ ∈ S := by
  have := h.2 0
  rwa [coeff_zero_eq_constantCoeff_apply, h.1] at this

theorem isSphericalWave_C {S : Subring B} {γ : B} (hγ : γ ∈ S) :
    IsSphericalWave S γ (C γ) := by
  refine ⟨isWave_C γ, fun k => ?_⟩
  rcases k with _ | k
  · simpa using hγ
  · simp [S.zero_mem]

/-- **Products of q-spherical waves are q-spherical.** -/
theorem IsSphericalWave.mul {S : Subring B} {γ γ' : B} {Γ Γ' : PowerSeries B}
    (h : IsSphericalWave S γ Γ) (h' : IsSphericalWave S γ' Γ') :
    IsSphericalWave S (γ * γ') (Γ * Γ') := by
  refine ⟨h.1.mul h'.1, fun k => ?_⟩
  rw [coeff_mul]
  exact S.sum_mem fun p _ => S.mul_mem (h.2 _) (h'.2 _)

/-- The group-action instance: shells fixed by a group acting by ring automorphisms. -/
theorem isSphericalWave_fixedPoints_mul {K E G : Type*} [CommRing K] [Ring E] [Algebra K E]
    [Monoid G] [MulSemiringAction G E] [SMulCommClass G K E] {γ γ' : E}
    {Γ Γ' : PowerSeries E}
    (h : IsSphericalWave ((FixedPoints.subring E G : Subring E)) γ Γ)
    (h' : IsSphericalWave ((FixedPoints.subring E G : Subring E)) γ' Γ') :
    IsSphericalWave ((FixedPoints.subring E G : Subring E)) (γ * γ') (Γ * Γ') :=
  h.mul h'

end QOU.PhotonWave
