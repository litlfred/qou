import QOU.MathlibExt.BringGenus.SectionDegree

/-!
# The degree `[F : k(f)]` does not grow under an algebraic base change

`K / k` algebraic, `L` generated over `K` by the image of `F`. For `f ∈ F` transcendental over `k`,
its image `f'` is transcendental over `K`, and `[L : K(f')] ≤ [F : k(f)]`: the field `L` is
generated over `K(f')` by the image of `F`, a field of degree `[F : k(f)]` over `k(f')`
(`IntermediateField.adjoin_rank_le_of_isAlgebraic`).
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
set_option synthInstance.maxHeartbeats 400000

open Polynomial

namespace RiemannRoch

namespace Hyperelliptic

universe u v w

/-- A field map `R → M` onto an intermediate field `S`, as a ring isomorphism `R ≃ S`. -/
noncomputable def equivOfRange {K R M : Type*} [Field K] [Field R] [Field M] [Algebra K M]
    (g : R →+* M) (S : IntermediateField K M) (hmem : ∀ u, g u ∈ S)
    (hsurj : ∀ y ∈ S, ∃ u, g u = y) : R ≃+* S :=
  RingEquiv.ofBijective (g.codRestrict S hmem)
    ⟨fun a b hab => g.injective (congrArg Subtype.val hab), fun ⟨y, hy⟩ => by
      obtain ⟨u, rfl⟩ := hsurj y hy; exact ⟨u, rfl⟩⟩

/-- Elements of `k(t)`, as values of `k(X) → M`. -/
theorem mem_adjoin_iff {K M : Type*} [Field K] [Field M] [Algebra K M] (g : RatFunc K →ₐ[K] M)
    {t : M} (hg : g RatFunc.X = t) :
    (∀ u, g u ∈ IntermediateField.adjoin K {t}) ∧
      ∀ y ∈ IntermediateField.adjoin K {t}, ∃ u, g u = y := by
  have hp : ∀ p : K[X], g (algebraMap K[X] (RatFunc K) p) = aeval t p := by
    intro p
    rw [← RatFunc.aeval_X_left_eq_algebraMap, ← Polynomial.aeval_algHom_apply, hg]
  refine ⟨fun u => ?_, fun y hy => ?_⟩
  · rw [← RatFunc.num_div_denom u, map_div₀, hp, hp]
    have hm : ∀ p : K[X], aeval t p ∈ IntermediateField.adjoin K {t} := fun p =>
      IntermediateField.algebra_adjoin_le_adjoin K _ (Polynomial.aeval_mem_adjoin_singleton K t)
    exact div_mem (hm _) (hm _)
  · have hle : IntermediateField.adjoin K {t} ≤ g.fieldRange := by
      rw [IntermediateField.adjoin_le_iff, Set.singleton_subset_iff]
      exact ⟨RatFunc.X, hg⟩
    obtain ⟨u, hu⟩ := hle hy
    exact ⟨u, hu⟩

section base

variable {k : Type u} [Field k] {F : Type v} [Field F] [Algebra k F]
  {K : Type*} [Field K] [Algebra k K] [Algebra.IsAlgebraic k K]
  {L : Type w} [Field L] [Algebra k L] [Algebra K L] [Algebra F L] [IsScalarTower k K L]
  [IsScalarTower k F L]

/-- The image of a transcendental element stays transcendental over an algebraic extension. -/
theorem transcendental_baseChange {f : F} (hf : Transcendental k f) :
    Transcendental K (algebraMap F L f) := by
  rw [← Algebra.IsAlgebraic.transcendental_iff (R := k)]
  intro ha
  apply hf
  exact (isAlgebraic_algHom_iff (IsScalarTower.toAlgHom k F L)
    (algebraMap F L).injective (a := f)).1 ha

/-- **`[L : K(f')] ≤ [F : k(f)]`.** -/
theorem rank_baseChange_le
    (hL : ∀ S : IntermediateField K L, (∀ f, algebraMap F L f ∈ S) → S = ⊤)
    (f : F) [Fact (Transcendental k f)] [Fact (Transcendental K (algebraMap F L f))]
    (d : ℕ) (hd : Module.rank (RatFunc k) (Rebase k F f) ≤ d) :
    Module.rank (RatFunc K) (Rebase K L (algebraMap F L f)) ≤ d := by
  set f' := algebraMap F L f
  set φ : F →ₐ[k] L := IsScalarTower.toAlgHom k F L
  have hφf : φ f = f' := rfl
  -- `k(f') ⊆ φ(F)` and `k(f') ⊆ K(f')`
  set A : IntermediateField k L := IntermediateField.adjoin k {f'}
  set B : IntermediateField k L := φ.fieldRange
  set E : IntermediateField K L := IntermediateField.adjoin K {f'}
  have hAB : A ≤ B := by
    rw [IntermediateField.adjoin_le_iff, Set.singleton_subset_iff]; exact ⟨f, rfl⟩
  have hAE : A ≤ E.restrictScalars k := by
    rw [IntermediateField.adjoin_le_iff, Set.singleton_subset_iff]
    exact IntermediateField.mem_adjoin_simple_self K f'
  set B' : IntermediateField A L := IntermediateField.extendScalars hAB
  letI : Algebra A E := (IntermediateField.inclusion hAE).toRingHom.toAlgebra
  haveI : IsScalarTower A E L := IsScalarTower.of_algebraMap_eq fun _ => rfl
  -- `[φ(F) : k(f')] = [F : k(f)]`
  let g : RatFunc k →ₐ[k] L := φ.comp ((Rebase.equiv f).symm.toAlgHom.comp (Rebase.lift f))
  have hgX : g RatFunc.X = f' := by
    change φ (Rebase.lift f RatFunc.X) = f'; rw [Rebase.lift_X]; rfl
  obtain ⟨gm, gs⟩ := mem_adjoin_iff g hgX
  let i : RatFunc k ≃+* A := equivOfRange g.toRingHom A gm gs
  let j : Rebase k F f ≃+* B' :=
    equivOfRange (φ.toRingHom.comp (Rebase.equiv f).symm.toRingHom) B'
      (fun y => AlgHom.mem_fieldRange.2 ⟨y, rfl⟩)
      (fun y hy => by obtain ⟨u, hu⟩ := AlgHom.mem_fieldRange.1 hy; exact ⟨u, hu⟩)
  have hAB' : Cardinal.lift.{w} (Module.rank (RatFunc k) (Rebase k F f)) =
      Cardinal.lift.{v} (Module.rank A B') :=
    Algebra.lift_rank_eq_of_equiv_equiv i j (RingHom.ext fun _ => rfl)
  have hfin : Module.rank A B' < Cardinal.aleph0 := by
    have h1 : Cardinal.lift.{v} (Module.rank A B') ≤ d := by
      rw [← hAB']; exact (Cardinal.lift_le.2 hd).trans_eq (Cardinal.lift_natCast _)
    have h2 := (Cardinal.lift_le.{v}.1 (h1.trans_eq (Cardinal.lift_natCast.{v} d).symm))
    exact h2.trans_lt (Cardinal.nat_lt_aleph0 d)
  haveI : FiniteDimensional A B' := Module.rank_lt_aleph0_iff.1 hfin
  haveI : Algebra.IsAlgebraic A B' := Algebra.IsAlgebraic.of_finite A B'
  have hle := IntermediateField.adjoin_rank_le_of_isAlgebraic_right E B'
  -- `K(f')(φ(F)) = L`
  have htop : IntermediateField.adjoin E (B' : Set L) = ⊤ := by
    let T : IntermediateField K L :=
      (IntermediateField.adjoin E (B' : Set L)).toSubfield.toIntermediateField fun c =>
        (IntermediateField.adjoin E (B' : Set L)).algebraMap_mem
          ⟨algebraMap K L c, IntermediateField.algebraMap_mem E c⟩
    have hT := hL T fun y => IntermediateField.subset_adjoin E _ (show φ y ∈ B from ⟨y, rfl⟩)
    rw [eq_top_iff]
    intro y _
    have : y ∈ T := hT ▸ IntermediateField.mem_top
    exact this
  rw [htop, IntermediateField.rank_top'] at hle
  -- `[L : K(f')]` is the rank of `Rebase K L f'`
  let g' : RatFunc K →ₐ[K] L := (Rebase.equiv f').symm.toAlgHom.comp (Rebase.lift f')
  have hgX' : g' RatFunc.X = f' := by
    change Rebase.lift f' RatFunc.X = f'; rw [Rebase.lift_X]
  obtain ⟨gm', gs'⟩ := mem_adjoin_iff g' hgX'
  let i' : RatFunc K ≃+* E := equivOfRange g'.toRingHom E gm' gs'
  have hEL : Cardinal.lift.{w} (Module.rank (RatFunc K) (Rebase K L f')) =
      Cardinal.lift.{w} (Module.rank E L) :=
    Algebra.lift_rank_eq_of_equiv_equiv i' (Rebase.equiv f').symm.toRingEquiv
      (RingHom.ext fun _ => rfl)
  rw [Cardinal.lift_inj] at hEL
  rw [hEL]
  have h1 : Cardinal.lift.{v} (Module.rank A B') ≤ d := by
    rw [← hAB']; exact (Cardinal.lift_le.2 hd).trans_eq (Cardinal.lift_natCast _)
  have h2 := (Cardinal.lift_le.{v}.1 (h1.trans_eq (Cardinal.lift_natCast.{v} d).symm))
  exact hle.trans h2

end base

end Hyperelliptic

end RiemannRoch
