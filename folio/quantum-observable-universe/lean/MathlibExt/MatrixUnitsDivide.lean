/-
Copyright (c) 2026. Released under CC BY 4.0.
-/
import Mathlib.RingTheory.Spectrum.Prime.FreeLocus
import Mathlib.CategoryTheory.Linear.Basic
import Mathlib.CategoryTheory.Preadditive.Biproducts

/-!
# A ring homomorphism between matrix rings divides the sizes

A system of `k × k` matrix units in `End_S M`, `S` any ring, splits the module `M` into `k`
isomorphic summands: `M ≃ N^k` with `N` a direct summand of `M` (`MatrixUnits.exists_pow_equiv`). If `S` is
commutative and `M` is finite and projective, then `k` divides the rank of `M` at every prime
(`MatrixUnits.dvd_rankAtStalk`). Two consequences.

* A unital ring homomorphism from the `k × k` matrices over a ring to the `j × j` matrices over a
  nonzero commutative ring exists only if `k` divides `j` (`dvd_of_ringHom`); over a commutative
  ring it exists exactly then (`nonempty_iff_dvd`).
* Let `X` be an object of an `S`-linear category whose endomorphisms are the scalars, `S` nonzero.
  A unital ring homomorphism `End (X^k) → End (X^j)` exists only if `k` divides `j`
  (`dvd_of_end_biproduct`), so there is none for `0 < j < k`, surjective or not
  (`isEmpty_end_biproduct`).

No field, no simple object and no simple ring is used.
-/

namespace MathlibExt

open Module

/-- A complete system of matrix units in a ring: `u i j * u k l = δ_{jk} u i l`, `∑ u i i = 1`. -/
structure MatrixUnits (ι E : Type*) [Fintype ι] [DecidableEq ι] [Ring E] where
  u : ι → ι → E
  mul : ∀ i j k l, u i j * u k l = if j = k then u i l else 0
  sum : ∑ i, u i i = 1

namespace MatrixUnits

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- A ring homomorphism carries matrix units to matrix units. -/
def map {E F : Type*} [Ring E] [Ring F] (e : MatrixUnits ι E) (f : E →+* F) : MatrixUnits ι F where
  u i j := f (e.u i j)
  mul i j k l := by rw [← map_mul, e.mul]; split_ifs <;> simp
  sum := by rw [← map_sum, e.sum, map_one]

/-- The endomorphisms of `R^ι` that move the coordinate `j` to the place `i`. -/
def std (ι R : Type*) [Fintype ι] [DecidableEq ι] [Ring R] : MatrixUnits ι (End R (ι → R)) where
  u i j := (LinearMap.single R (fun _ => R) i).comp (LinearMap.proj j)
  mul i j k l := by
    ext v m
    by_cases h : j = k
    · subst h; simp
    · simp [h]
  sum := by
    refine LinearMap.ext fun v => ?_
    simp only [LinearMap.sum_apply]
    exact Finset.univ_sum_single v

section Split

variable {S M : Type*} [Ring S] [AddCommGroup M] [Module S M]

/-- Matrix units in `End_S M` identify `M` with a power of the image of one diagonal unit. -/
def powEquiv (e : MatrixUnits ι (End S M)) (o : ι) :
    M ≃ₗ[S] (ι → LinearMap.range (e.u o o)) where
  toFun m i := ⟨e.u o i m, e.u o i m, by rw [← Module.End.mul_apply, e.mul, if_pos rfl]⟩
  map_add' x y := by ext i; simp
  map_smul' c x := by ext i; simp
  invFun v := ∑ i, e.u i o (v i)
  left_inv m := by
    simp only [← Module.End.mul_apply, e.mul, if_true]
    rw [← LinearMap.sum_apply, e.sum, Module.End.one_apply]
  right_inv v := by
    ext i
    simp only [map_sum, ← Module.End.mul_apply, e.mul]
    rw [Finset.sum_eq_single i]
    · obtain ⟨m, hm⟩ := (v i).2
      rw [if_pos rfl, ← hm, ← Module.End.mul_apply, e.mul, if_pos rfl]
    · intro b _ hb
      rw [if_neg (Ne.symm hb), LinearMap.zero_apply]
    · intro h; exact absurd (Finset.mem_univ i) h

/-- **Matrix units split a module.** If `End_S M` contains matrix units of size `ι`, `ι` not
empty, then `M` is a power `N^ι` of a direct summand `N`. -/
theorem exists_pow_equiv [Nonempty ι] (e : MatrixUnits ι (End S M)) :
    ∃ N N' : Submodule S M, IsCompl N N' ∧ Nonempty (M ≃ₗ[S] (ι → N)) := by
  obtain ⟨o⟩ := ‹Nonempty ι›
  have h : IsIdempotentElem (e.u o o) := by rw [IsIdempotentElem, e.mul, if_pos rfl]
  exact ⟨_, _, LinearMap.IsIdempotentElem.isCompl h, ⟨e.powEquiv o⟩⟩

end Split

/-- The size of the matrix units divides the rank of a finite projective module at every prime. -/
theorem dvd_rankAtStalk {S M : Type*} [CommRing S] [AddCommGroup M] [Module S M]
    [Module.Finite S M] [Projective S M] (e : MatrixUnits ι (End S M)) (p : PrimeSpectrum S) :
    Fintype.card ι ∣ rankAtStalk (R := S) M p := by
  rcases isEmpty_or_nonempty ι with h | h
  · have h2 : (1 : End S M) = 0 := by rw [← e.sum, Finset.univ_eq_empty, Finset.sum_empty]
    have : Subsingleton M := ⟨fun a b => by
      rw [← Module.End.one_apply (R := S) a, ← Module.End.one_apply (R := S) b, h2]; rfl⟩
    rw [rankAtStalk_eq_zero_of_subsingleton]; exact dvd_zero _
  · obtain ⟨N, N', hc, ⟨f⟩⟩ := e.exists_pow_equiv
    have : Projective S N := Projective.of_split N.subtype (N.projectionOnto N' hc)
      (LinearMap.ext fun x => Submodule.linearProjOfIsCompl_apply_left hc x)
    have : Module.Finite S N := Module.Finite.of_surjective (N.projectionOnto N' hc)
      (LinearMap.range_eq_top.1 (Submodule.linearProjOfIsCompl_range hc))
    rw [rankAtStalk_eq_of_equiv f, rankAtStalk_pi, finsum_eq_sum_of_fintype, Finset.sum_const,
      Finset.card_univ, smul_eq_mul]
    exact dvd_mul_right _ _

/-- The size of the matrix units divides the rank of a free module over a nonzero ring. -/
theorem dvd_of_basis {S M κ : Type*} [CommRing S] [Nontrivial S] [AddCommGroup M] [Module S M]
    [Fintype κ] (b : Basis κ S M) (e : MatrixUnits ι (End S M)) :
    Fintype.card ι ∣ Fintype.card κ := by
  obtain ⟨p⟩ : Nonempty (PrimeSpectrum S) := inferInstance
  have := Module.Finite.of_basis b
  have := Module.Free.of_basis b
  have h := e.dvd_rankAtStalk p
  rwa [rankAtStalk_eq_finrank_of_free, Pi.natCast_apply, Module.finrank_eq_card_basis b] at h

end MatrixUnits

section Rings

variable {R S : Type*} [Ring R] [CommRing S] [Nontrivial S] {k j : ℕ}

/-- **Sizes divide.** A unital ring homomorphism from the `k × k` matrices over a ring to the
`j × j` matrices over a nonzero commutative ring exists only if `k` divides `j`. -/
theorem dvd_of_ringHom (f : End R (Fin k → R) →+* End S (Fin j → S)) : k ∣ j := by
  simpa using ((MatrixUnits.std (Fin k) R).map f).dvd_of_basis (Pi.basisFun S (Fin j))

/-- Over a nonzero commutative ring the homomorphism exists exactly when `k` divides `j`, and then
it can be taken linear: `φ` acts on each of the `j / k` blocks. -/
theorem nonempty_iff_dvd :
    Nonempty (End S (Fin k → S) →ₐ[S] End S (Fin j → S)) ↔ k ∣ j := by
  constructor
  · rintro ⟨f⟩; exact dvd_of_ringHom f.toRingHom
  · rintro ⟨m, rfl⟩
    let d : End S (Fin k → S) →ₐ[S] End S (Fin m → Fin k → S) :=
      AlgHom.ofLinearMap
        { toFun := fun φ => LinearMap.pi fun i => φ.comp (LinearMap.proj i)
          map_add' := fun _ _ => rfl
          map_smul' := fun _ _ => rfl } rfl (fun _ _ => rfl)
    let e : (Fin m → Fin k → S) ≃ₗ[S] (Fin (k * m) → S) :=
      (LinearEquiv.curry S S (Fin m) (Fin k)).symm.trans
        (LinearEquiv.funCongrLeft S S ((finProdFinEquiv.symm).trans (Equiv.prodComm _ _)))
    exact ⟨(e.conjAlgEquiv S).toAlgHom.comp d⟩

end Rings

section Category

open CategoryTheory CategoryTheory.Limits

universe v u

variable {C : Type u} [Category.{v} C] [Preadditive C]

/-- The matrix units of the sum of copies of an object: project to the place `j`, include at `i`. -/
noncomputable def biproductUnits {ι : Type} [Fintype ι] [DecidableEq ι] (X : C)
    [HasBiproduct fun _ : ι => X] : MatrixUnits ι (CategoryTheory.End (⨁ fun _ : ι => X)) where
  u i j := .of (biproduct.π (fun _ : ι => X) j ≫ biproduct.ι (fun _ : ι => X) i)
  mul i j k l := by
    ext1
    rw [End.mul_asHom]
    by_cases h : j = k
    · subst h; simp
    · simp [h, Ne.symm h]
  sum := by
    ext1
    rw [End.sum_asHom]
    exact biproduct.total

variable {S : Type*} [CommRing S] [Linear S C]

/-- Endomorphisms of `Y` act linearly on the morphisms from `X` to `Y`. -/
def postComp (S : Type*) [CommRing S] [Linear S C] (X Y : C) :
    CategoryTheory.End Y →+* Module.End S (X ⟶ Y) where
  toFun f := Linear.rightComp S X f.asHom
  map_one' := by ext g; exact Category.comp_id g
  map_mul' f g := by ext h; exact (Category.assoc h g.asHom f.asHom).symm
  map_zero' := by ext g; exact comp_zero
  map_add' f g := by ext h; exact Preadditive.comp_add _ _ _ h f.asHom g.asHom

/-- If the endomorphisms of `X` are the scalars, the morphisms from `X` to `X^κ` have a basis with
one element for each copy. -/
noncomputable def homBasis {κ : Type} [Fintype κ] [DecidableEq κ] (X : C)
    [HasBiproduct fun _ : κ => X] (hX : Function.Bijective fun s : S => s • 𝟙 X) :
    Basis κ S (X ⟶ ⨁ fun _ : κ => X) :=
  Basis.ofEquivFun (LinearEquiv.symm
    { toFun := fun a => ∑ i, a i • biproduct.ι (fun _ : κ => X) i
      map_add' := fun a b => by simp [add_smul, Finset.sum_add_distrib]
      map_smul' := fun c a => by simp [mul_smul, Finset.smul_sum]
      invFun := fun g i => (Equiv.ofBijective _ hX).symm (g ≫ biproduct.π _ i)
      left_inv := fun a => by
        funext i
        rw [Equiv.symm_apply_eq]
        simp [Preadditive.sum_comp, biproduct.ι_π]
      right_inv := fun g => by
        have h : ∀ i, ((Equiv.ofBijective _ hX).symm (g ≫ biproduct.π (fun _ : κ => X) i)) • 𝟙 X =
            g ≫ biproduct.π (fun _ : κ => X) i :=
          fun i => (Equiv.ofBijective _ hX).apply_symm_apply _
        calc _ = ∑ i, (g ≫ biproduct.π (fun _ : κ => X) i) ≫ biproduct.ι (fun _ : κ => X) i := by
              refine Finset.sum_congr rfl fun i _ => ?_
              conv_rhs => rw [← h i]
              rw [Linear.smul_comp, Category.id_comp]
          _ = g := by
              simp only [Category.assoc]
              rw [← Preadditive.comp_sum, biproduct.total, Category.comp_id] })

/-- **Sums of copies of one object.** Let the endomorphisms of `X` be the scalars of a nonzero
commutative ring. A unital ring homomorphism `End (X^k) → End (X^j)` exists only if `k ∣ j`. -/
theorem dvd_of_end_biproduct [Nontrivial S] {k j : ℕ} (X : C)
    [HasBiproduct fun _ : Fin k => X] [HasBiproduct fun _ : Fin j => X]
    (hX : Function.Bijective fun s : S => s • 𝟙 X)
    (f : CategoryTheory.End (⨁ fun _ : Fin k => X) →+* CategoryTheory.End (⨁ fun _ : Fin j => X)) :
    k ∣ j := by
  simpa using ((biproductUnits (ι := Fin k) X).map ((postComp S X _).comp f)).dvd_of_basis
    (homBasis X hX)

/-- There is no unital ring homomorphism from the endomorphisms of `k` copies of `X` to those of
`j` copies when `0 < j < k`, surjective or not. -/
theorem isEmpty_end_biproduct [Nontrivial S] {k j : ℕ} (X : C)
    [HasBiproduct fun _ : Fin k => X] [HasBiproduct fun _ : Fin j => X]
    (hX : Function.Bijective fun s : S => s • 𝟙 X) (h0 : 0 < j) (h : j < k) :
    IsEmpty (CategoryTheory.End (⨁ fun _ : Fin k => X) →+*
      CategoryTheory.End (⨁ fun _ : Fin j => X)) :=
  ⟨fun f => absurd (Nat.le_of_dvd h0 (dvd_of_end_biproduct X hX f)) (Nat.not_le.2 h)⟩

end Category

end MathlibExt
