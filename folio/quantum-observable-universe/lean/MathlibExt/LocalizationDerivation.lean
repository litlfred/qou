/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import Mathlib.Algebra.TrivSqZeroExt.Basic
import Mathlib.Algebra.MvPolynomial.Derivation
import Mathlib.RingTheory.Localization.Away.Basic
import Mathlib.Tactic.LinearCombination

/-!
# Derivations of a localisation

`exists_derivation`: a derivation of `A` extends to every localisation of `A`. `derivation_ext`: the extension is unique.
-/

set_option autoImplicit false

namespace LocalizationDerivation

section localization
variable {k A B : Type*} [CommRing k] [CommRing A] [CommRing B] [Algebra k A] [Algebra k B] [Algebra A B] [IsScalarTower k A B]
  (M : Submonoid A) [IsLocalization M B]
include M

/-- **A derivation extends to a localisation.** -/
theorem exists_derivation (D : Derivation k A A) : ∃ D' : Derivation k B B, ∀ a, D' (algebraMap A B a) = algebraMap A B (D a) := by
  obtain ⟨f, hf⟩ : ∃ f : A →ₐ[k] TrivSqZeroExt B B, ∀ a, (f a).fst = algebraMap A B a ∧ (f a).snd = algebraMap A B (D a) := by
    refine ⟨AlgHom.ofLinearMap
      { toFun := fun a => (algebraMap A B a, algebraMap A B (D a))
        map_add' := fun a b => Prod.ext (map_add _ _ _) ((congrArg (algebraMap A B) (map_add D a b)).trans (map_add (algebraMap A B) _ _))
        map_smul' := fun r a => Prod.ext (algebraMap.coe_smul k A B r a)
          ((congrArg _ (D.map_smul r a)).trans (algebraMap.coe_smul k A B r (D a))) } ?_ ?_, fun a => ⟨rfl, rfl⟩⟩
    · exact Prod.ext (map_one _) ((congrArg (algebraMap A B) D.map_one_eq_zero).trans (map_zero (algebraMap A B)))
    · refine fun a b => TrivSqZeroExt.ext ?_ ?_
      · rw [TrivSqZeroExt.fst_mul]; exact map_mul _ _ _
      · rw [TrivSqZeroExt.snd_mul]
        change algebraMap A B (D (a * b)) = algebraMap A B a • algebraMap A B (D b) + MulOpposite.op (algebraMap A B b) • algebraMap A B (D a)
        rw [Derivation.leibniz, map_add, smul_eq_mul, smul_eq_mul, map_mul, map_mul, smul_eq_mul, op_smul_eq_smul, smul_eq_mul]
  obtain ⟨F, hF⟩ : ∃ F : B →ₐ[k] TrivSqZeroExt B B, ∀ a, F (algebraMap A B a) = f a :=
    ⟨IsLocalization.liftAlgHom (M := M) (f := f) fun y => by
      rw [TrivSqZeroExt.isUnit_iff_isUnit_fst, (hf _).1]
      exact IsLocalization.map_units B y, fun a => IsLocalization.lift_eq _ a⟩
  have h1 : ∀ s, (F s).fst = s := fun s => by
    have : (TrivSqZeroExt.fstHom k B B).comp F = AlgHom.id k B := by
      refine IsLocalization.algHom_ext M (AlgHom.ext fun a => ?_)
      change (F (algebraMap A B a)).fst = algebraMap A B a
      rw [hF, (hf a).1]
    exact DFunLike.congr_fun this s
  refine ⟨Derivation.mk' ((TrivSqZeroExt.sndHom B B).restrictScalars k ∘ₗ F.toLinearMap) fun a b => ?_, fun a => ?_⟩
  · change (F (a * b)).snd = a • (F b).snd + b • (F a).snd
    rw [map_mul, TrivSqZeroExt.snd_mul, h1, h1, op_smul_eq_smul]
  · change (F (algebraMap A B a)).snd = _
    rw [hF, (hf a).2]

omit [Algebra k A] [IsScalarTower k A B] in
/-- Two derivations of a localisation that agree on the ring are equal. -/
theorem derivation_ext {D D' : Derivation k B B} (h : ∀ a, D (algebraMap A B a) = D' (algebraMap A B a)) : D = D' := by
  ext s
  obtain ⟨⟨f, m⟩, hs⟩ := IsLocalization.surj M s
  have hm := IsLocalization.map_units B m
  have e := (D.leibniz s (algebraMap A B m)).symm.trans (congrArg D hs)
  have e' := (D'.leibniz s (algebraMap A B m)).symm.trans (congrArg D' hs)
  simp only [smul_eq_mul] at e e'
  refine hm.mul_left_cancel ?_
  linear_combination e - e' - s * h m + h f
end localization

end LocalizationDerivation
