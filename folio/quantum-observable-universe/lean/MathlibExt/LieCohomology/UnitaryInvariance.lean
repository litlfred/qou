import MathlibExt.LieCohomology.DerDetermines
import MathlibExt.LieCohomology.LabelParity
import MathlibExt.LieCohomology.StarAlgebra

/-!
# Forms killed by the Lie algebra of a unitary group are fixed by the whole group

Let `A` be an algebra with involution, and consider alternating forms of degree `m ≤ n` on its
self-adjoint elements. This file proves that a form killed by the derivations `y ↦ x y - y x` with
`x* = -x` is fixed by the maps `y ↦ u y u*` with `u` unitary, in two cases:

* `derDetermines_herm_symmetric`: `A = End(V)` with the adjoint for a symmetric form with an
  orthonormal basis, and `2 n < dim V`. The orthogonal group is not connected, and the statement
  fails in high degree.
* `derDetermines_herm_quadratic`: `A = End(V)` over a quadratic extension, with a semilinear
  involution, and `n ≤ dim V`.

In both cases the form is the restriction of a form on `End(V)` that is invariant under all of
`GL(V)`. Products are treated in `DerDetermines.herm_pi`.
-/

set_option autoImplicit false

namespace LieCohomology

attribute [local instance 100] LieRing.ofAssociativeRing LieAlgebra.ofAssociativeAlgebra

open Function

universe u

section Transport

variable {R : Type*} [CommRing R] [StarRing R] [TrivialStar R] {S : Type*} [CommRing S]
variable [Algebra R S] {n : ℕ}

theorem DerDetermines.herm_congr {A B : Type u} [Ring A] [StarRing A] [Algebra R A] [StarModule R A]
    [Ring B] [StarRing B] [Algebra R B] [StarModule R B]
    (h : DerDetermines S (commDer R A) (unitarySubst R A) n) (e : B ≃⋆ₐ[R] A) :
    DerDetermines S (commDer R B) (unitarySubst R B) n :=
  h.congr_conj (hermEquiv e) (hermEquiv_conj e).1 (hermEquiv_conj e).2

theorem DerDetermines.herm_pi {ι : Type} [Fintype ι] [DecidableEq ι] {A : ι → Type u}
    [∀ i, Ring (A i)] [∀ i, StarRing (A i)] [∀ i, Algebra R (A i)] [∀ i, StarModule R (A i)]
    [StarModule R (∀ i, A i)]
    (h : ∀ i, DerDetermines S (commDer R (A i)) (unitarySubst R (A i)) n) :
    DerDetermines S (commDer R (∀ i, A i)) (unitarySubst R (∀ i, A i)) n :=
  (DerDetermines.pi h (fun _ => zero_mem_commDer R _) fun _ => id_mem_unitarySubst R _).congr_conj
    (hermPiEquiv R A) hermPiEquiv_conj.1 hermPiEquiv_conj.2

end Transport

/-! ## Symmetric forms -/

section Symmetric

variable {R : Type*} (S : Type*) [CommRing R] [CommRing S] [Algebra R S] {V : Type u}
variable [AddCommGroup V] [Module R V] {ι : Type*} [Fintype ι] [DecidableEq ι]
variable {B : LinearMap.BilinForm R V} {b : Module.Basis ι R V}

/-- A form killed by the orthogonal Lie algebra, with even function of labels, is fixed by the
orthogonal group. -/
theorem compLinearMap_eq_of_isEvenFun (hB : IsOrthonormalBasis B b) (hu : IsUnit (2 : R)) {m : ℕ}
    (e : Fin m ↪ ι) {M : Type*} [AddCommGroup M] [Module R M]
    {f : B.selfAdjointSubmodule [⋀^Fin m]→ₗ[R] M}
    (hf : ∀ d ∈ pairDer (skewAdjointLieSubalgebra B) B.selfAdjointSubmodule, sumUpdate d f = 0)
    (hE : IsEvenFun (labelFun hB f)) :
    ∀ a ∈ pairSubst (orthogonalConj B) B.selfAdjointSubmodule, f.compLinearMap a = f := by
  let _ : LieRingModule (Module.End R V) M := trivialLieRingModule _ _
  have : LieModule R (Module.End R V) M :=
    ⟨fun t _ _ => (smul_zero t).symm, fun t _ _ => (smul_zero t).symm⟩
  have : LieModule.IsTrivial (Module.End R V) M := ⟨fun _ _ => rfl⟩
  have h2 : ∀ x : M, (2 : ℕ) • x = 0 → x = 0 := eq_zero_of_two_nsmul_of_isUnit hu
  let T := orthogonalSymmetries M B
  have hP := hB.isSymmetricPair T hu orthogonalSymmetries_inner
  have hf' : ∀ x, sumUpdate (hP.adP x) f = 0 := fun x => hf _ ⟨x, x.2, fun _ => rfl⟩
  -- the restriction of a form on `End(V)` with the same cycle values
  obtain ⟨c, hc⟩ := exists_cycleValues_restrict hB e hu h2 (cycleValues hB e f)
  let F := (altInvariantEquiv b e h2 c : Module.End R V [⋀^Fin m]→ₗ[R] M).compLinearMap
    B.selfAdjointSubmodule.subtype
  have hF : F ∈ hP.invForms m :=
    restrict_mem_invForms hB T e hu orthogonalSymmetries_inner (fun _ _ => rfl) _
  have hFE := isEvenFun_labelFun hB hP h2 (orthogonalSymmetries_refl hB) (fun _ _ => rfl) hF.2
  have h0 : f - F = 0 := by
    have hO : ∀ x, sumUpdate (hP.adP x) (f - F) = 0 := fun x => by
      ext v
      have h₁ := DFunLike.congr_fun (hf' x) v
      have h₂ := DFunLike.congr_fun (hF.1 x) v
      rw [sumUpdate_apply] at h₁ h₂ ⊢
      simp only [AlternatingMap.sub_apply, Finset.sum_sub_distrib]
      rw [h₁, h₂]; exact sub_self _
    have hO' := isOrthogonalFun_labelFun hB hP hO
    have hv : cycleValues hB e (f - F) = 0 := by
      rw [map_sub, sub_eq_zero]; exact hc.symm
    refine eq_zero_of_cycleValue hB e hO' h2 hu (fun w i hi => ?_) fun σ => ?_
    · exact (congrArg₂ (· - ·) (hE w i hi) (hFE w i hi)).trans (sub_zero _)
    · by_cases hσ : σ.partition ∈ Nat.Partition.oddDistincts (Fintype.card (Fin m)) ∧
          ∀ i ∈ σ.partition.parts, i % 4 = 1
      · obtain ⟨τ, hτ⟩ := exists_conj_repr σ
        have h₀ : cycleValue hB e (f - F) (repr σ.partition) = 0 := congrFun hv ⟨_, hσ⟩
        rw [← hτ, cycleValue_conj hB e hO' h2, h₀, smul_zero]
      · exact cycleValue_eq_zero hB e hO' h2 σ hσ
  rw [sub_eq_zero.mp h0]
  exact ((hP.mem_invForms_iff (S := R) (fun _ _ => rfl) F).mp hF).2

/-- **Low degree forms for an orthogonal group.** -/
theorem derDetermines_orthogonal (hB : IsOrthonormalBasis B b) (hu : IsUnit (2 : R)) {n : ℕ}
    (hR : ∀ j : ℕ, Odd j → j ≤ 2 * n → IsUnit (j : R)) (hn : 2 * n < Fintype.card ι) :
    DerDetermines S (pairDer (skewAdjointLieSubalgebra B) B.selfAdjointSubmodule)
      (pairSubst (orthogonalConj B) B.selfAdjointSubmodule) n := by
  intro m hm M _ _ _ _ f hf
  have hc : Fintype.card (Fin m × Bool) = 2 * m := by
    rw [Fintype.card_prod, Fintype.card_fin, Fintype.card_bool, mul_comm]
  refine compLinearMap_eq_of_isEvenFun hB hu ((Fin.castLEEmb (by omega)).trans
    (Fintype.equivFin ι).symm.toEmbedding) hf (IsOrthogonalFun.isEvenFun ?_ (by omega) ?_)
  · let _ : LieRingModule (Module.End R V) M := trivialLieRingModule _ _
    have : LieModule.IsTrivial (Module.End R V) M := ⟨fun _ _ => rfl⟩
    exact isOrthogonalFun_labelFun hB
      (hB.isSymmetricPair (orthogonalSymmetries M B) hu orthogonalSymmetries_inner)
      fun x => hf _ ⟨x, x.2, fun _ => rfl⟩
  · intro j hj hjm x hx
    obtain ⟨c, hc'⟩ := (hR j hj (by omega)).exists_left_inv
    rw [← one_smul R x, ← hc', mul_smul, Nat.cast_smul_eq_nsmul, hx, smul_zero]

variable [StarRing R] [TrivialStar R] {A : Type u} [Ring A] [StarRing A] [Algebra R A]
variable [StarModule R A]

/-- **Low degree forms for an orthogonal group**, for the algebra `A = End(V)` with the adjoint. -/
theorem derDetermines_herm_symmetric (hB : IsOrthonormalBasis B b) (hu : IsUnit (2 : R))
    (e : A ≃ₐ[R] Module.End R V) (hs : ∀ X x y, B (e X x) y = B x (e (star X) y)) {n : ℕ}
    (hR : ∀ j : ℕ, Odd j → j ≤ 2 * n → IsUnit (j : R)) (hn : 2 * n < Fintype.card ι) :
    DerDetermines S (commDer R A) (unitarySubst R A) n := by
  obtain ⟨r, h₁, h₂⟩ := exists_hermEquiv_selfAdjoint hB e hs
  exact (derDetermines_orthogonal S hB hu hR hn).congr_conj r h₁ h₂

end Symmetric

/-! ## Semilinear involutions -/

section Semilinear

variable {R : Type*} {S : Type*} [CommRing R] [CommRing S] [StarRing S] [Algebra R S] {V : Type u}
variable [AddCommGroup V] [Module S V] [Module R V] [IsScalarTower R S V] {ι : Type*} [Fintype ι]
variable [DecidableEq ι] {ε : Sˣ}

/-- **Low degree forms for the fixed points of a semilinear involution**: inner automorphisms that
commute with `θ` fix the forms killed by the fixed points of `θ`. -/
theorem SemilinearInvolution.derDetermines (hq : IsQuadratic R S ε)
    (θ : SemilinearInvolution S (Module.End S V)) (b : Module.Basis ι S V) {G : Type*}
    (σ : G → Module.End S V →ₗ⁅R⁆ Module.End S V)
    (hinner : ∀ g, ∃ u : (Module.End S V)ˣ, ∀ X, σ g X = u * X * (u⁻¹ : (Module.End S V)ˣ)) {n : ℕ}
    (hn : n ≤ Fintype.card ι) :
    DerDetermines S (pairDer (θ.fixed hq) (θ.antifixed hq)) (pairSubst σ (θ.antifixed hq)) n := by
  intro m hm M _ _ _ _ f hf a ha
  let _ : LieRingModule (Module.End S V) M := trivialLieRingModule _ _
  have : LieModule R (Module.End S V) M :=
    ⟨fun t _ _ => (smul_zero t).symm, fun t _ _ => (smul_zero t).symm⟩
  have : LieModule.IsTrivial (Module.End S V) M := ⟨fun _ _ => rfl⟩
  let T := trivialSymmetries (fun _ : Unit => (LieHom.id : Module.End S V →ₗ⁅R⁆ Module.End S V)) M
  have hP := θ.isSymmetricPair hq T fun _ _ => rfl
  obtain ⟨F, hF⟩ := (hP.restrictForms_bijective m (fun _ _ _ _ => rfl) (θ.span_fixed hq)
    (θ.isBaseChange hq) (SemilinearInvolution.eq_zero_of_two_nsmul hq)).2
      ⟨f, fun x => hf _ ⟨x, x.2, fun _ => rfl⟩, fun _ => rfl⟩
  have hF' : ∀ v, (F : Module.End S V [⋀^Fin m]→ₗ[S] M) (fun i => (v i : Module.End S V)) = f v :=
    fun v => DFunLike.congr_fun (congrArg Subtype.val hF) v
  have hinv : (F : Module.End S V [⋀^Fin m]→ₗ[S] M) ∈ altInvariants S V M (Fin m) :=
    lieInvariantForms_end S V M m ▸ F.2
  obtain ⟨g, hg⟩ := ha
  obtain ⟨u, hu⟩ := hinner g
  ext v
  rw [AlternatingMap.compLinearMap_apply, ← hF', ← hF']
  refine Eq.trans ?_ (IsInvariant.conj b ((Fin.castLEEmb (hm.trans hn)).trans
    (Fintype.equivFin ι).symm.toEmbedding) hinv u fun i => (v i : Module.End S V))
  exact congrArg _ (funext fun i => (hg _).trans (hu _))

variable [StarRing R] [TrivialStar R] [StarRing (Module.End S V)] [StarModule S (Module.End S V)]
variable [StarModule R (Module.End S V)]

/-- **Low degree forms for a unitary group.** -/
theorem derDetermines_herm_quadratic (hq : IsQuadratic R S ε) (b : Module.Basis ι S V) {n : ℕ}
    (hn : n ≤ Fintype.card ι) :
    DerDetermines S (commDer R (Module.End S V)) (unitarySubst R (Module.End S V)) n := by
  obtain ⟨r, h₁, h₂⟩ := exists_hermEquiv_antifixed (V := V) hq
  exact ((negStar S V).derDetermines hq b starConj
    (fun g => ⟨⟨g.1, star g.1, g.2.2, g.2.1⟩, fun _ => rfl⟩) hn).congr_conj r h₁ h₂

end Semilinear

end LieCohomology
