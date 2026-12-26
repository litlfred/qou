import Mathlib.LinearAlgebra.TensorProduct.Tower
import MathlibExt.LieCohomology.KunnethInvariants

/-!
# When invariance under a Lie algebra implies invariance under a group

Let `D` be a set of endomorphisms of a module `P`, acting on multilinear maps as derivations, and `A`
a set of endomorphisms acting by substitution. `DerDetermines S D A n` says that in degrees up to `n`
every alternating map on `P` killed by `D` is fixed by `A`. In the applications `D` is the action of
the Lie algebra of a group, and `A` is the action of the group, which need not be connected.

The property passes to products (`DerDetermines.prod`, `DerDetermines.pi`), and it is carried along
isomorphisms (`DerDetermines.congr`). It descends from `S`-modules to `R`-modules when `R` is a
direct summand of `S` (`DerDetermines.descend`).
-/

set_option autoImplicit false

namespace LieCohomology

open Function

universe u

variable {R : Type*} (S : Type*) [CommRing R] [CommRing S] [Algebra R S]

/-- In degrees up to `n`, the alternating maps to `S`-modules that are killed by the derivations `D`
are fixed by the substitutions `A`. -/
def DerDetermines {P : Type u} [AddCommGroup P] [Module R P] (D A : Set (P →ₗ[R] P)) (n : ℕ) : Prop :=
  ∀ m ≤ n, ∀ (M : Type u) [AddCommGroup M] [Module R M] [Module S M] [IsScalarTower R S M]
    (f : P [⋀^Fin m]→ₗ[R] M), (∀ d ∈ D, sumUpdate d f = 0) → ∀ a ∈ A, f.compLinearMap a = f

variable {S} {n : ℕ}

theorem DerDetermines.prod {P Q : Type u} [AddCommGroup P] [Module R P] [AddCommGroup Q] [Module R Q]
    {D A : Set (P →ₗ[R] P)} {D' A' : Set (Q →ₗ[R] Q)} (h : DerDetermines S D A n)
    (h' : DerDetermines S D' A' n) (hD : 0 ∈ D) (hD' : 0 ∈ D') (hA : LinearMap.id ∈ A)
    (hA' : LinearMap.id ∈ A') :
    DerDetermines S (Set.image2 LinearMap.prodMap D D') (Set.image2 LinearMap.prodMap A A') n := by
  intro m hm M _ _ _ _ f hf
  have h₀ : f ∈ invAlt S (Set.image2 LinearMap.prodMap D D')
      (Set.image2 LinearMap.prodMap {LinearMap.id} {LinearMap.id}) m M := by
    refine ⟨hf, ?_⟩
    rintro _ ⟨_, rfl, _, rfl, rfl⟩
    rw [LinearMap.prodMap_id]
    exact f.compLinearMap_id
  refine ((mem_invAlt_prod S hD hD' hA hA' f).mpr fun a => ?_).2
  obtain ⟨⟨h₁, -⟩, h₂⟩ := (mem_invAlt_prod S hD hD' (Set.mem_singleton _) (Set.mem_singleton _) f).mp h₀ a
  have ha := Finset.mem_antidiagonal.mp a.2
  exact ⟨⟨h₁, h _ (by omega) _ _ h₁⟩, fun x => ⟨(h₂ x).1, h' _ (by omega) _ _ (h₂ x).1⟩⟩

theorem DerDetermines.congr {P Q : Type u} [AddCommGroup P] [Module R P] [AddCommGroup Q]
    [Module R Q] {D A : Set (P →ₗ[R] P)} {D' A' : Set (Q →ₗ[R] Q)} (h : DerDetermines S D A n)
    (r : Q ≃ₗ[R] P) (hD : ∀ d ∈ D, ∃ d' ∈ D', r.toLinearMap ∘ₗ d' = d ∘ₗ r.toLinearMap)
    (hA' : ∀ a' ∈ A', ∃ a ∈ A, r.toLinearMap ∘ₗ a' = a ∘ₗ r.toLinearMap) :
    DerDetermines S D' A' n := by
  intro m hm M _ _ _ _ g hg a' ha'
  obtain ⟨f, rfl⟩ : ∃ f : P [⋀^Fin m]→ₗ[R] M, f.compLinearMap r.toLinearMap = g :=
    ⟨g.compLinearMap r.symm.toLinearMap, by ext v; simp⟩
  obtain ⟨a, ha, hr⟩ := hA' a' ha'
  rw [AlternatingMap.compLinearMap_assoc, hr, ← AlternatingMap.compLinearMap_assoc,
    h m hm M f (fun d hd => ?_) a ha]
  obtain ⟨d', hd', hr'⟩ := hD d hd
  ext v
  have h₁ := DFunLike.congr_fun (hg d' hd') fun i => r.symm (v i)
  rw [sumUpdate_apply] at h₁ ⊢
  refine Eq.trans (Finset.sum_congr rfl fun i _ => ?_) h₁
  refine congrArg f (funext fun k => ?_)
  rcases eq_or_ne k i with rfl | hk
  · simpa using (LinearMap.congr_fun hr' (r.symm (v k))).symm
  · simp [hk]

/-- `DerDetermines`, carried along an isomorphism that matches the two sets of maps. -/
theorem DerDetermines.congr_conj {P Q : Type u} [AddCommGroup P] [Module R P] [AddCommGroup Q]
    [Module R Q] {D A : Set (P →ₗ[R] P)} {D' A' : Set (Q →ₗ[R] Q)} (h : DerDetermines S D A n)
    (r : Q ≃ₗ[R] P) (hD : ∀ d, r.toLinearMap ∘ₗ d ∘ₗ r.symm.toLinearMap ∈ D ↔ d ∈ D')
    (hA : ∀ a, r.toLinearMap ∘ₗ a ∘ₗ r.symm.toLinearMap ∈ A ↔ a ∈ A') : DerDetermines S D' A' n := by
  refine h.congr r (fun d hd => ⟨r.symm.toLinearMap ∘ₗ d ∘ₗ r.toLinearMap, (hD _).mp ?_, ?_⟩)
    fun a ha => ⟨_, (hA a).mpr ha, LinearMap.ext fun x => by simp⟩
  · convert hd using 1
    exact LinearMap.ext fun x => by simp
  · exact LinearMap.ext fun x => by simp

theorem derDetermines_of_subsingleton {P : Type u} [AddCommGroup P] [Module R P] [Subsingleton P]
    (D A : Set (P →ₗ[R] P)) : DerDetermines S D A n :=
  fun _ _ _ _ _ _ _ f _ _ _ => AlternatingMap.ext fun _ =>
    congrArg f (funext fun _ => Subsingleton.elim _ _)

theorem DerDetermines.pi {ι : Type} [Fintype ι] {P : ι → Type u} [∀ i, AddCommGroup (P i)]
    [∀ i, Module R (P i)] {D A : ∀ i, Set (P i →ₗ[R] P i)} (h : ∀ i, DerDetermines S (D i) (A i) n)
    (hD : ∀ i, 0 ∈ D i) (hA : ∀ i, LinearMap.id ∈ A i) :
    DerDetermines S (piSet D) (piSet A) n := by
  revert P
  refine Fintype.induction_empty_option (P := fun ι _ => ∀ {P : ι → Type u}
    [∀ i, AddCommGroup (P i)] [∀ i, Module R (P i)] {D A : ∀ i, Set (P i →ₗ[R] P i)},
    (∀ i, DerDetermines S (D i) (A i) n) → (∀ i, 0 ∈ D i) →
    (∀ i, LinearMap.id ∈ A i) → DerDetermines S (piSet D) (piSet A) n) ?_ ?_ ?_ ι
  · intro α β _ e ih P _ _ D A h hD hA
    refine (ih (P := fun a => P (e a)) (D := fun a => D (e a)) (A := fun a => A (e a))
      (fun a => h _) (fun a => hD _) fun a => hA _).congr (LinearEquiv.piCongrLeft R P e).symm ?_ ?_
    · rintro _ ⟨d, hd, rfl⟩
      obtain ⟨d', rfl⟩ := (Equiv.piCongrLeft (fun i => P i →ₗ[R] P i) e).symm.surjective d
      refine ⟨_, ⟨d', fun i => ?_, rfl⟩, rfl⟩
      obtain ⟨a, rfl⟩ := e.surjective i
      exact hd a
    · rintro _ ⟨d, hd, rfl⟩
      exact ⟨_, ⟨fun a => d (e a), fun a => hd _, rfl⟩, rfl⟩
  · intro P _ _ D A _ _ _
    exact derDetermines_of_subsingleton _ _
  · intro α _ ih P _ _ D A h hD hA
    refine ((h none).prod (ih (P := fun a => P (some a)) (D := fun a => D (some a))
      (A := fun a => A (some a)) (fun a => h _) (fun a => hD _) fun a => hA _) (hD none)
      ⟨0, fun a => hD _, rfl⟩ (hA none) ⟨fun _ => LinearMap.id, fun a => hA _, rfl⟩).congr
        (LinearEquiv.piOptionEquivProd R) ?_ ?_
    · rintro _ ⟨d₀, h₀, _, ⟨d, hd, rfl⟩, rfl⟩
      exact ⟨_, ⟨fun i => i.rec d₀ d, fun i => by cases i; exacts [h₀, hd _], rfl⟩, rfl⟩
    · rintro _ ⟨d, hd, rfl⟩
      exact ⟨_, ⟨d none, hd _, _, ⟨fun a => d (some a), fun a => hd _, rfl⟩, rfl⟩, rfl⟩

/-- Change of the ring that acts on the coefficients. -/
theorem DerDetermines.of_algHom {S' : Type*} [CommRing S'] [Algebra R S'] {P : Type u}
    [AddCommGroup P] [Module R P] {D A : Set (P →ₗ[R] P)} (h : DerDetermines S D A n)
    (ψ : S →ₐ[R] S') : DerDetermines S' D A n := by
  intro m hm M _ _ _ _ f hf
  let _ : Module S M := Module.compHom M ψ.toRingHom
  have : IsScalarTower R S M := ⟨fun r s x => by
    change ψ (r • s) • x = r • ψ s • x
    rw [map_smul, smul_assoc]⟩
  exact h m hm M f hf

/-- The coefficients may be `R`-modules, if `R` is a direct summand of `S`. -/
theorem DerDetermines.descend {S : Type} [CommRing S] [Algebra R S] (ρ : S →ₗ[R] R) (hρ : ρ 1 = 1)
    {P : Type u} [AddCommGroup P] [Module R P] {D A : Set (P →ₗ[R] P)} (h : DerDetermines S D A n) :
    DerDetermines R D A n := by
  intro m hm M _ _ i₁ i₂ f hf a ha
  -- `M` has two equal structures of `R`-module; keep the first
  clear i₂ i₁
  have hf' : ∀ d ∈ D, sumUpdate d ((TensorProduct.mk R S M 1).compAlternatingMap f) = 0 :=
    fun d hd => by
      ext v
      have h₁ := congrArg (TensorProduct.mk R S M 1) (DFunLike.congr_fun (hf d hd) v)
      rw [sumUpdate_apply, map_sum, AlternatingMap.zero_apply, map_zero] at h₁
      rw [sumUpdate_apply]
      exact h₁
  have hinj : ∀ x : M, TensorProduct.lid R M (ρ.rTensor M (TensorProduct.mk R S M 1 x)) = x :=
    fun x => by
      rw [TensorProduct.mk_apply, LinearMap.rTensor_tmul, TensorProduct.lid_tmul, hρ, one_smul]
  ext v
  exact (hinj _).symm.trans ((congrArg (fun z => TensorProduct.lid R M (ρ.rTensor M z))
    (DFunLike.congr_fun (h m hm (TensorProduct R S M) _ hf' a ha) v)).trans (hinj _))

end LieCohomology
