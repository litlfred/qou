import MathlibExt.LieCohomology.PartitionSeries
import MathlibExt.LieCohomology.SemilinearInvolution

attribute [local instance 100] LieRing.ofAssociativeRing LieAlgebra.ofAssociativeAlgebra

/-!
# The count at one place

The computations of the cohomology of `𝔤𝔩(V)` relative to an orthogonal group and relative to the
fixed points of a semilinear involution, in the form `HasCount`, which passes to products.

* `hasCount_orthogonal`: one generator in each degree `≡ 1 mod 4`;
* `SemilinearInvolution.hasCount_end`: one generator in each odd degree.

Both hold in degrees up to the rank of `V`.
-/

set_option autoImplicit false

namespace LieCohomology

universe u

/-- Two power series with the same coefficients up to degree `N` give the same count. -/
theorem HasCount.of_coeff_eq {R S : Type*} [CommRing R] [CommRing S] [Algebra R S] {P : Type u}
    [AddCommGroup P] [Module R P] {D A : Set (P →ₗ[R] P)} {N : ℕ} {φ ψ : PowerSeries ℕ}
    (h : HasCount S D A N φ) (hφ : ∀ n ≤ N, PowerSeries.coeff n φ = PowerSeries.coeff n ψ) :
    HasCount S D A N ψ := fun n hn M _ _ _ _ => by
  rw [← hφ n hn]; exact h n hn M

/-- Symmetries of `L` that act trivially on coefficients with trivial action. -/
def trivialSymmetries {R L : Type*} [CommRing R] [LieRing L] [LieAlgebra R L] {G : Type*}
    (σ : G → L →ₗ⁅R⁆ L) (M : Type*) [AddCommGroup M] [Module R M] [LieRingModule L M]
    [LieModule.IsTrivial L M] : Symmetries R L M G where
  onLie := σ
  onMod _ := LinearMap.id
  compat _ _ _ := by rw [trivial_lie_zero, trivial_lie_zero, map_zero]

section Orthogonal

variable {R : Type*} (S : Type*) [CommRing R] [CommRing S] [Algebra R S] {V : Type u}
variable [AddCommGroup V] [Module R V] {ι : Type*} [Fintype ι] [DecidableEq ι]
variable {B : LinearMap.BilinForm R V} {b : Module.Basis ι R V}

theorem isPair_orthogonal (hB : IsOrthonormalBasis B b) (hu : IsUnit (2 : R)) :
    IsPair (skewAdjointLieSubalgebra B) B.selfAdjointSubmodule (orthogonalConj B) :=
  let _ : LieRingModule (Module.End R V) R := trivialLieRingModule _ _
  have : LieModule.IsTrivial (Module.End R V) R := ⟨fun _ _ => rfl⟩
  (hB.isSymmetricPair (orthogonalSymmetries R B) hu orthogonalSymmetries_inner).isPair
    ⟨1, fun X => by
      change ((1 : (Module.End R V)ˣ)⁻¹ : (Module.End R V)ˣ) * X * (1 : (Module.End R V)ˣ) = X
      rw [inv_one, Units.val_one, one_mul, mul_one]⟩

/-- **The count at a real place, in general form.** -/
theorem hasCount_orthogonal (hB : IsOrthonormalBasis B b) (hu : IsUnit (2 : R)) {N : ℕ}
    (hN : N ≤ Fintype.card ι) :
    HasCount S (pairDer (skewAdjointLieSubalgebra B) B.selfAdjointSubmodule)
      (pairSubst (orthogonalConj B) B.selfAdjointSubmodule) N (realSeries N) := by
  refine hasCount_of_relCohomology _ fun n hn M _ _ _ _ _ _ _ => ?_
  have e : Fin n ↪ ι := (Fin.castLEEmb (hn.trans hN)).trans (Fintype.equivFin ι).symm.toEmbedding
  have hc : Fintype.card (DistinctOneModFour (Fintype.card (Fin n))) =
      PowerSeries.coeff n (realSeries N) := by
    rw [Fintype.card_fin]; exact card_distinctOneModFour hn
  exact ⟨orthogonalSymmetries M B, rfl, fun _ _ => rfl,
    hB.isSymmetricPair _ hu orthogonalSymmetries_inner,
    ⟨(relCohomologyOrthogonalGroupEquiv M hB e hu).trans
      (LinearEquiv.funCongrLeft R M (Fintype.equivFinOfCardEq hc).symm)⟩⟩

end Orthogonal

section Semilinear

variable {R : Type*} {S : Type*} [CommRing R] [CommRing S] [StarRing S] [Algebra R S] {V : Type u}
variable [AddCommGroup V] [Module S V] [Module R V] [IsScalarTower R S V] {ι : Type*} [Fintype ι]
variable [DecidableEq ι] {ε : Sˣ}

omit [Module R V] [IsScalarTower R S V] in
theorem SemilinearInvolution.isPair {L : Type*} [LieRing L] [LieAlgebra R L] [LieAlgebra S L]
    [IsScalarTower R S L] (hq : IsQuadratic R S ε) (θ : SemilinearInvolution S L) {G : Type*}
    (σ : G → L →ₗ⁅R⁆ L) (hσ : ∀ g x, σ g (θ.toAddMonoidHom x) = θ.toAddMonoidHom (σ g x))
    (hone : ∃ g, ∀ x, σ g x = x) : IsPair (θ.fixed hq) (θ.antifixed hq) σ :=
  let _ : LieRingModule L R := trivialLieRingModule _ _
  have : LieModule.IsTrivial L R := ⟨fun _ _ => rfl⟩
  (θ.isSymmetricPair hq (trivialSymmetries σ R) hσ).isPair hone

/-- **The count at a complex place, in general form.** -/
theorem SemilinearInvolution.hasCount_end (hq : IsQuadratic R S ε)
    (θ : SemilinearInvolution S (Module.End S V)) (b : Module.Basis ι S V) {G : Type*}
    (σ : G → Module.End S V →ₗ⁅R⁆ Module.End S V)
    (hσ : ∀ g x, σ g (θ.toAddMonoidHom x) = θ.toAddMonoidHom (σ g x))
    (hinner : ∀ g, ∃ u : (Module.End S V)ˣ, ∀ X, σ g X = u * X * (u⁻¹ : (Module.End S V)ˣ))
    {N : ℕ} (hN : N ≤ Fintype.card ι) :
    HasCount S (pairDer (θ.fixed hq) (θ.antifixed hq)) (pairSubst σ (θ.antifixed hq)) N
      (complexSeries N) := by
  refine hasCount_of_relCohomology _ fun n hn M _ _ _ _ _ _ _ => ?_
  have e : Fin n ↪ ι := (Fin.castLEEmb (hn.trans hN)).trans (Fintype.equivFin ι).symm.toEmbedding
  have hc : Fintype.card (OddDistinct (Fintype.card (Fin n))) =
      PowerSeries.coeff n (complexSeries N) := by
    rw [Fintype.card_fin]; exact card_oddDistinct hn
  exact ⟨trivialSymmetries σ M, rfl, fun _ _ => rfl, θ.isSymmetricPair hq _ hσ,
    ⟨(θ.relCohomologyEndEquiv hq (trivialSymmetries σ M) b n e hσ hinner fun _ _ => rfl).trans
      (LinearEquiv.funCongrLeft R M (Fintype.equivFinOfCardEq hc).symm)⟩⟩

end Semilinear

end LieCohomology
