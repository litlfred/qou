import HeckeTemperleyLieb.TLRectFibreFull
import Mathlib.CategoryTheory.Idempotents.Karoubi

/-!
# The Temperley–Lieb category is the category of tensor powers of `K²` as comodules (M9a)

Milestones M7 and M8 give a functor `ρ : TLCat K δ ⥤ ModuleCat K` (`rhoF`), faithful over a
domain (`rhoF_faithful`), whose maps are exactly the `O(SU_p(2))`-comodule maps between the word
modules `(K²)^{⊗n}`, `p = q⁻¹` (`isComod_iff_exists`). This file packages the two facts as one
equivalence of categories and passes it to idempotent completions.

## Why a new category, and not `rhoF` itself

`rhoF` lands in `ModuleCat K`, where it is not full: a `K`-linear map `(K²)^{⊗n} → (K²)^{⊗m}` need
not commute with the coaction. The right target is the category `TPComod K p` whose objects are
the strand counts `n` (standing for the comodule `(K²)^{⊗n}`) and whose morphisms are the
`K`-linear maps that **are** comodule maps for the generating corepresentation `oqMatrix p` of
`O(SU_p(2))`. Comodule maps are closed under composition (`isComod_mul`), identities, sums and
scalars (`isComod_add`, `isComod_smul`), so this is a `K`-linear category. The comodule
property is the basis-free `IsComod`: `(F ⊗ id_A) ∘ coact n = coact m ∘ F`. The entries of the
corepresentation are elements of the noncommutative algebra `O(SU_p(2))`; they are never moved
past one another here, since every statement only composes `K`-linear maps.

## Main statements

* `TPComod K p`, with `Category`, `Preadditive` and `Linear K` instances.
* `rhoC hq hδ hp : TLCat K δ ⥤ TPComod K p`, the fibre functor with its comodule structure;
  `rhoC` is additive and `K`-linear.
* `rhoC_full` (every comodule map comes from `TLCat`; this is `isComod_iff_exists`, the first
  fundamental theorem, and needs every `[k]` to be a unit), `rhoC_faithful` (over a domain,
  `rhoM_injective`), `rhoC_essSurj` (`rhoC` is the identity on strand counts).
* `tlEquivComod : TLCat K δ ≌ TPComod K p`, under: `q` a unit, `δ = −(q + q⁻¹)`, `p = q⁻¹`,
  every Chebyshev number `[k + 1]` a unit, and `K` a domain.
* `karoubiMap F : Karoubi C ⥤ Karoubi D` for any functor `F`, and its fullness, faithfulness and
  essential surjectivity when `F` has them; hence `karoubiEquiv`.
* `karoubiTLEquivComod : Karoubi (TLCat K δ) ≌ Karoubi (TPComod K p)`, the **M9a** statement.
* Non-vacuity over `ℚ` at `q = 2`.

## What `Karoubi (TPComod K p)` is

An object of `Karoubi (TPComod K p)` is a pair `(n, e)` with `e` an idempotent comodule
endomorphism of `(K²)^{⊗n}`; a morphism `(n, e) → (m, e')` is a comodule map `f` with
`e' ∘ f ∘ e = f`. Over a ring, `(n, e)` stands for the direct summand `e((K²)^{⊗n})` of the
comodule `(K²)^{⊗n}`, which is a subcomodule because `e` is a comodule map, and the morphisms are
exactly the comodule maps between these summands (extend by zero on `ker e`). So
`Karoubi (TPComod K p)` is a model of **the category of comodule direct summands of tensor powers
of `K²`**. This file states the equivalence with the Karoubi envelope itself and does not build
the functor into a category of actual `O(SU_p(2))`-comodule modules (no such Mathlib category is
used in the corpus; `IsComod` is defined on the word modules only).

## Not proved here (M9b and M10)

* **M9b: every finite comodule is a summand of a sum of tensor powers.** That would identify
  `Karoubi (TPComod K p)` (after adding finite direct sums) with the whole category of finite
  `O(SU_p(2))`-comodules. It needs cosemisimplicity at generic `q`: a bi-invariant Haar functional
  on `O(SU_p(2))` (the corpus has only torus invariance, `haarState`) or an algebraic
  complete-reducibility argument, together with the fact that the matrix coefficients of the
  `(K²)^{⊗n}` span `O(SU_p(2))` (PBW). Over a general ring it is false as stated without
  further hypotheses (non-free or non-projective comodules are not summands of free ones), so the
  ring-first version must restrict to finitely generated projective comodules.
* Direct sums: neither `TLCat K δ` nor `TPComod K p` has biproducts here, so the equivalence is of
  Karoubi envelopes, not of additive envelopes.
* M10: monoidal and braided structure of the equivalence, and `p_n ↦ V_n`.
* Faithfulness over a ring that is not a domain (the diagram maps `ρ(d)` need not be linearly
  independent there).

-- Ref: [lehrer-zhang] G. I. Lehrer, R. B. Zhang, *Strongly multiplicity free modules for Lie
-- algebras and quantum groups*, J. Algebra 306 (2006); [frenkel-khovanov1997] I. Frenkel,
-- M. Khovanov, *Canonical bases in tensor products and graphical calculus for U_q(sl₂)*,
-- Duke Math. J. 87 (1997).
-/

set_option autoImplicit false

universe u

namespace QOU.HeckeTemperleyLieb.TLRectFibre

open CategoryTheory CategoryTheory.Idempotents RTL RTL.Assoc QOU.HeckeTemperleyLieb.TLRect
open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov Coproduct

-- Lean v4.32: restore the pre-v4.32 defeq behaviour for definitional synonyms inside
-- `simp`/`rw` (Mathlib idiom).
set_option backward.isDefEq.respectTransparency false

/-! ## The category of tensor powers of `K²` as comodules -/

section TPComod

variable (K : Type u) [CommRing K] (p : Kˣ)

/-- The `K`-submodule of `O(SU_p(2))`-comodule maps `(K²)^{⊗n} → (K²)^{⊗m}`: the linear maps `F`
with `(F ⊗ id) ∘ coact n = coact m ∘ F` for the generating corepresentation `oqMatrix p`. A
submodule because the comodule condition is linear in `F` (`isComod_add`, `isComod_smul`). -/
def comodHom (n m : ℕ) :
    Submodule K (((Fin n → Fin 2) → K) →ₗ[K] ((Fin m → Fin 2) → K)) where
  carrier := {F | IsComod (QOU.AlgebraicSubstrate.OqSU2 K p) (oqMatrix p) F}
  add_mem' := isComod_add
  zero_mem' := isComod_zero
  smul_mem' r _ h := isComod_smul r h

/-- The objects of the category of tensor powers of the fundamental `O(SU_p(2))`-comodule: the
strand counts `n`, standing for `(K²)^{⊗n}`. A structure, so that the category instance does
not land on `ℕ`. -/
structure TPComod (K : Type u) [CommRing K] (p : Kˣ) : Type where
  /-- The number of tensor factors. -/
  n : ℕ

variable {K p}

/-- Morphisms are the comodule maps; composition is composition of linear maps, closed by
`isComod_mul`, and the identity is a comodule map by `isComod_one`. -/
instance : Category.{u} (TPComod K p) where
  Hom X Y := comodHom K p X.n Y.n
  id X := ⟨LinearMap.id, isComod_one X.n⟩
  comp f g := ⟨g.1 ∘ₗ f.1, isComod_mul f.2 g.2⟩

theorem TPComod.comp_val {X Y Z : TPComod K p} (f : X ⟶ Y) (g : Y ⟶ Z) :
    (f ≫ g).1 = g.1 ∘ₗ f.1 := rfl

theorem TPComod.id_val (X : TPComod K p) : (𝟙 X : X ⟶ X).1 = LinearMap.id := rfl

@[ext]
theorem TPComod.hom_ext {X Y : TPComod K p} {f g : X ⟶ Y} (h : f.1 = g.1) : f = g :=
  Subtype.ext h

instance (X Y : TPComod K p) : AddCommGroup (X ⟶ Y) :=
  inferInstanceAs (AddCommGroup (comodHom K p X.n Y.n))

instance (X Y : TPComod K p) : Module K (X ⟶ Y) :=
  inferInstanceAs (Module K (comodHom K p X.n Y.n))

theorem TPComod.add_val {X Y : TPComod K p} (f g : X ⟶ Y) : (f + g).1 = f.1 + g.1 := rfl

theorem TPComod.smul_val {X Y : TPComod K p} (r : K) (f : X ⟶ Y) : (r • f).1 = r • f.1 := rfl

/-- `TPComod K p` is preadditive: composition of linear maps is biadditive. -/
instance : Preadditive (TPComod K p) where
  homGroup _ _ := inferInstance
  add_comp _ _ _ f f' g := TPComod.hom_ext (LinearMap.comp_add f.1 f'.1 g.1)
  comp_add _ _ _ f g g' := TPComod.hom_ext (LinearMap.add_comp f.1 g'.1 g.1)

/-- `TPComod K p` is `K`-linear: composition of linear maps is `K`-bilinear. -/
instance : Linear K (TPComod K p) where
  homModule _ _ := inferInstance
  smul_comp _ _ _ r f g := TPComod.hom_ext (LinearMap.comp_smul g.1 r f.1)
  comp_smul _ _ _ f r g := TPComod.hom_ext (LinearMap.smul_comp r g.1 f.1)

end TPComod

/-! ## The fibre functor into `TPComod`, and the equivalence -/

section Equiv

variable {K : Type u} [CommRing K] {q δ : K} (hq : IsUnit q) (hδ : δ = -(q + Ring.inverse q))
  {p : Kˣ} (hp : (p : K) = Ring.inverse q)

/-- **The fibre functor with its comodule structure.** On objects `n ↦ n`; a morphism `f` of
`TLCat K δ` goes to `ρ(f) = rhoM q f`, which is an `O(SU_p(2))`-comodule map by M8
(`isComod_rhoM'`). Functoriality is that of `rhoF` (`rhoM_comp`, `rhoM_id'`). -/
noncomputable def rhoC : TLCat K δ ⥤ TPComod K p where
  obj X := ⟨X.n⟩
  map f := ⟨rhoM q f, isComod_rhoM' hq hδ hp f⟩
  map_id X := TPComod.hom_ext (rhoM_id' X)
  map_comp f g := TPComod.hom_ext (rhoM_comp hq hδ f g)

theorem rhoC_map_val {X Y : TLCat K δ} (f : X ⟶ Y) : ((rhoC hq hδ hp).map f).1 = rhoM q f := rfl

/-- `rhoC` forgets to `rhoF`: the underlying linear map of `rhoC.map f` is `rhoF.map f`. -/
theorem rhoC_map_val_eq_rhoF {X Y : TLCat K δ} (f : X ⟶ Y) :
    ((rhoC hq hδ hp).map f).1 = ((rhoF hq hδ).map f).hom := rfl

instance : (rhoC hq hδ hp).Additive where
  map_add {_ _ f g} := TPComod.hom_ext (rhoM_add q f g)

instance : (rhoC hq hδ hp).Linear K where
  map_smul {_ _} f r := TPComod.hom_ext (rhoM_smul q r f)

/-- `rhoC` is the identity on strand counts, so it is essentially surjective (indeed bijective
on objects). -/
theorem rhoC_essSurj : (rhoC hq hδ hp).EssSurj where
  mem_essImage Y := ⟨⟨Y.n⟩, ⟨Iso.refl _⟩⟩

/-- **Fullness (M8, first fundamental theorem).** If every Chebyshev number `[k + 1]` at
`δ = −(q + q⁻¹)` is a unit, every comodule map `(K²)^{⊗n} → (K²)^{⊗m}` is `ρ(f)` for a morphism
`f : n → m` of `TLCat K δ` (`isComod_iff_exists`). -/
theorem rhoC_full (hg : ∀ k : ℕ, IsUnit (qint δ (k + 1))) : (rhoC hq hδ hp).Full where
  map_surjective {X Y} g := by
    obtain ⟨f, hf⟩ := (isComod_iff_exists hq hδ hp X.n Y.n (fun k _ => hg k) g.1).1 g.2
    exact ⟨f, TPComod.hom_ext hf⟩

/-- **Faithfulness (M7).** Over a domain, `ρ` is injective on every `Hom(n, m)`
(`rhoM_injective`: the diagram maps are linearly independent). -/
theorem rhoC_faithful [IsDomain K] : (rhoC hq hδ hp).Faithful where
  map_injective {X Y} _ _ h := rhoM_injective hq hδ X.n Y.n (congrArg Subtype.val h)

/-- `rhoC` is an equivalence of categories: full, faithful and essentially surjective. -/
theorem rhoC_isEquivalence [IsDomain K] (hg : ∀ k : ℕ, IsUnit (qint δ (k + 1))) :
    (rhoC hq hδ hp).IsEquivalence where
  faithful := rhoC_faithful hq hδ hp
  full := rhoC_full hq hδ hp hg
  essSurj := rhoC_essSurj hq hδ hp

/-- **The Temperley–Lieb category is the category of tensor powers of `K²` with the
`O(SU_p(2))`-comodule maps.** Over a domain `K`, with `q` a unit, `δ = −(q + q⁻¹)`, `p = q⁻¹` and
every `[k + 1]` a unit, `rhoC : TLCat K δ ⥤ TPComod K p` is an equivalence. Fullness is the first
fundamental theorem of invariant theory for `U_q(sl₂)` (quantum Schur–Weyl duality); faithfulness
is the linear independence of the Temperley–Lieb diagram maps. -/
noncomputable def tlEquivComod [IsDomain K] (hg : ∀ k : ℕ, IsUnit (qint δ (k + 1))) :
    TLCat K δ ≌ TPComod K p :=
  haveI := rhoC_isEquivalence hq hδ hp hg
  (rhoC hq hδ hp).asEquivalence

theorem tlEquivComod_functor [IsDomain K] (hg : ∀ k : ℕ, IsUnit (qint δ (k + 1))) :
    (tlEquivComod hq hδ hp hg).functor = rhoC hq hδ hp := rfl

end Equiv

/-! ## Functors on Karoubi envelopes

Mathlib's `FunctorExtension` builds the extension of a functor to Karoubi envelopes as part of a
universal property, but not the statement that it preserves fullness, faithfulness and essential
surjectivity. It is short to do directly: a functor `F` sends an idempotent `e` to the idempotent
`F e`, and a morphism `f` with `e' ≫ … ` to `F f`. -/

section KaroubiMap

variable {C : Type*} [Category C] {D : Type*} [Category D] (F : C ⥤ D)

/-- The functor `Karoubi C ⥤ Karoubi D` induced by `F`: `(X, e) ↦ (F X, F e)`, `f ↦ F f`.
`F e` is idempotent because `F` preserves composition. -/
@[simps]
def karoubiMap : Karoubi C ⥤ Karoubi D where
  obj P := ⟨F.obj P.X, F.map P.p, by rw [← F.map_comp, P.idem]⟩
  map f := ⟨F.map f.f, by dsimp only; rw [← F.map_comp, ← F.map_comp, f.comm]⟩
  map_id P := Karoubi.hom_ext _ _ (by simp)
  map_comp f g := Karoubi.hom_ext _ _ (by simp)

instance [F.Faithful] : (karoubiMap F).Faithful where
  map_injective {P Q} f g h := by
    apply Karoubi.hom_ext
    exact F.map_injective (congrArg Karoubi.Hom.f h)

/-- Fullness passes to Karoubi envelopes: a morphism `g : (F X, F e) → (F Y, F e')` has
`g.f = F f` for some `f`, and `f = e ≫ f ≫ e'` because `F` is faithful. -/
instance [F.Full] [F.Faithful] : (karoubiMap F).Full where
  map_surjective {P Q} g := by
    refine ⟨⟨F.preimage g.f, F.map_injective ?_⟩, Karoubi.hom_ext _ _ (by simp)⟩
    simp only [Functor.map_comp, Functor.map_preimage]
    exact g.comm

/-- Essential surjectivity passes to Karoubi envelopes when `F` is also full and faithful: for
`(Y, e)`, pick `X` with `i : F X ≅ Y` and pull `i ≫ e ≫ i⁻¹` back along `F`; the resulting
idempotent on `X` maps to a summand isomorphic to `(Y, e)` by `i ≫ e` and `e ≫ i⁻¹`. -/
instance [F.Full] [F.Faithful] [F.EssSurj] : (karoubiMap F).EssSurj where
  mem_essImage Q := by
    let X := F.objPreimage Q.X
    let i : F.obj X ≅ Q.X := F.objObjPreimageIso Q.X
    have hidem : F.preimage (i.hom ≫ Q.p ≫ i.inv) ≫ F.preimage (i.hom ≫ Q.p ≫ i.inv) =
        F.preimage (i.hom ≫ Q.p ≫ i.inv) := by
      apply F.map_injective
      simp only [Functor.map_comp, Functor.map_preimage, Category.assoc, Iso.inv_hom_id_assoc,
        Q.idem_assoc]
    refine ⟨⟨X, F.preimage (i.hom ≫ Q.p ≫ i.inv), hidem⟩, ⟨?_⟩⟩
    refine
      { hom := ⟨i.hom ≫ Q.p, ?_⟩
        inv := ⟨Q.p ≫ i.inv, ?_⟩
        hom_inv_id := ?_
        inv_hom_id := ?_ }
    · simp [i, Functor.map_preimage]
    · simp [i, Functor.map_preimage]
    · apply Karoubi.hom_ext
      simp [i, Functor.map_preimage]
    · apply Karoubi.hom_ext
      simp [i]

/-- An equivalence `C ≌ D` induces an equivalence of Karoubi envelopes. -/
noncomputable def karoubiEquiv (e : C ≌ D) : Karoubi C ≌ Karoubi D :=
  haveI : (karoubiMap e.functor).IsEquivalence := {}
  (karoubiMap e.functor).asEquivalence

theorem karoubiEquiv_functor (e : C ≌ D) : (karoubiEquiv e).functor = karoubiMap e.functor := rfl

end KaroubiMap

/-! ## M9a: idempotent completions -/

section M9a

variable {K : Type u} [CommRing K] {q δ : K} (hq : IsUnit q) (hδ : δ = -(q + Ring.inverse q))
  {p : Kˣ} (hp : (p : K) = Ring.inverse q)

/-- **M9a: the Karoubi envelope of the Temperley–Lieb category is the category of comodule
summands of tensor powers.** Over a domain `K`, with `q` a unit, `δ = −(q + q⁻¹)`, `p = q⁻¹` and
every `[k + 1]` a unit, `Karoubi (TLCat K δ)` is equivalent to `Karoubi (TPComod K p)`: the pairs
`(n, e)` with `e` an idempotent `O(SU_p(2))`-comodule endomorphism of `(K²)^{⊗n}`, i.e. the
comodule direct summands `e((K²)^{⊗n})` with the comodule maps between them. The functor is
`ρ` on Jones–Wenzl-type idempotents: `(n, e) ↦ (n, ρ(e))`. That every finite comodule arises
this way (M9b) is not claimed. -/
noncomputable def karoubiTLEquivComod [IsDomain K] (hg : ∀ k : ℕ, IsUnit (qint δ (k + 1))) :
    Karoubi (TLCat K δ) ≌ Karoubi (TPComod K p) :=
  karoubiEquiv (tlEquivComod hq hδ hp hg)

/-- The equivalence is `ρ` applied to idempotents: it sends `(n, e)` to `(n, ρ(e))`. -/
theorem karoubiTLEquivComod_functor [IsDomain K] (hg : ∀ k : ℕ, IsUnit (qint δ (k + 1))) :
    (karoubiTLEquivComod hq hδ hp hg).functor = karoubiMap (rhoC hq hδ hp) := rfl

end M9a

/-! ## Non-vacuity -/

/-- Over `ℚ` at `q = 2` (`p = 2⁻¹`, `δ = −(2 + 2⁻¹)`) all hypotheses hold, and the Karoubi
envelope of `TLCat` is equivalent to that of `TPComod`. -/
noncomputable example :
    Karoubi (TLCat ℚ (-((2 : ℚ) + Ring.inverse 2))) ≌
      Karoubi (TPComod ℚ (Units.mk0 (Ring.inverse 2) (by norm_num))) :=
  karoubiTLEquivComod (q := (2 : ℚ)) (by norm_num) rfl rfl (fun k => isUnit_qint_two k)

/-- At `q = 2` the hypotheses of fullness hold, and every comodule map
`(ℚ²)^{⊗n} → (ℚ²)^{⊗m}` (here as a morphism of `TPComod`) is `ρ` of a Temperley–Lieb morphism. -/
example (n m : ℕ)
    (g : (⟨n⟩ : TPComod ℚ (Units.mk0 (Ring.inverse 2) (by norm_num))) ⟶ ⟨m⟩) :
    ∃ f : (⟨n⟩ : TLCat ℚ (-((2 : ℚ) + Ring.inverse 2))) ⟶ ⟨m⟩,
      (rhoC (q := (2 : ℚ)) (by norm_num) rfl rfl).map f = g :=
  (rhoC_full (q := (2 : ℚ)) (by norm_num) rfl rfl (fun k => isUnit_qint_two k)).map_surjective g

/-- The hom-sets of the last example are inhabited by diagram maps: the cup
`ρ(∪) : (ℚ²)^{⊗0} → (ℚ²)^{⊗2}` is a morphism of `TPComod` at `q = 2` (M8). -/
noncomputable example : (⟨0⟩ : TPComod ℚ (Units.mk0 (Ring.inverse 2) (by norm_num))) ⟶ ⟨2⟩ :=
  ⟨rhoL (2 : ℚ) (TLRect.Cup 0), isComod_rho_oqSU2 (by norm_num) rfl _⟩

/-- The equivalence of the un-completed categories at `q = 2`. -/
noncomputable example :
    TLCat ℚ (-((2 : ℚ) + Ring.inverse 2)) ≌ TPComod ℚ (Units.mk0 (Ring.inverse 2) (by norm_num)) :=
  tlEquivComod (q := (2 : ℚ)) (by norm_num) rfl rfl (fun k => isUnit_qint_two k)

end QOU.HeckeTemperleyLieb.TLRectFibre
