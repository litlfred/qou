import QOU.Transcendental.BraidKnotOctonion.FiveTwoVolumeConstant.FiveTwoShapeCubic
import MathlibExt.FiveTwoCubicRational
import Mathlib.FieldTheory.IsAlgClosed.Classification
import Mathlib.Analysis.Complex.Cardinality
import Mathlib.Analysis.Complex.Polynomial.Basic

/-!
# `RamakrishnanRigidityFails`, step 1 of 2: `exists_ringEquiv_ofReal_eq_fiveTwoShape`

The overview is in `RamakrishnanRigidityFails.lean`.

A real root `r` of the `5₂` cubic and the `5₂` shape `y` (`Im y > 0`) are roots of the same
irreducible rational cubic (`FiveTwoCubicRational.irreducible_fiveTwoCubic`), so a field
automorphism of `ℂ` sends `r` to `y`. The proof is Steinitz's: `R = ℚ[X]/(p)` is a countable
field with two embeddings `f` (root ↦ `r`) and `g` (root ↦ `y`) into `ℂ`; transcendence bases
of `ℂ` over `R` through `f` and through `g` both have the cardinality of `ℂ`, so the
polynomial algebras on them are `R`-isomorphic, and `ℂ` is an algebraic closure of each
(`IsAlgClosed.isAlgClosure_of_transcendence_basis`), so the isomorphism extends
(`IsAlgClosure.equivOfEquiv`). The automorphism is not continuous: it moves a real number
off the real line.

-- Ref: [steinitz1910] E. Steinitz, Algebraische Theorie der Körper, J. Reine Angew. Math.
--   137 (1910) 167–309.

Archimedean step: T3 exists_ringEquiv_ofReal_eq_fiveTwoShape
-/

namespace QOU.Archimedean.RamakrishnanRigidityFails

open FiveTwoCubicRational QOU.Knot.FiveTwoVolume Cardinal Polynomial

/-- `ℂ` once more, to carry a second algebra structure over `ℚ[X]/(p)`. -/
def ComplexCopy : Type := ℂ

noncomputable instance : Field ComplexCopy := inferInstanceAs (Field ℂ)

instance : IsAlgClosed ComplexCopy := inferInstanceAs (IsAlgClosed ℂ)

/-- **An automorphism of `ℂ` moving a real root of the `5₂` cubic to the `5₂` shape.** -/
theorem exists_ringEquiv_ofReal_eq_fiveTwoShape {r : ℝ}
    (hr : r ^ 3 - 2 * r ^ 2 + 3 * r - 1 = 0) :
    ∃ σ : ℂ ≃+* ℂ, σ (r : ℂ) = fiveTwoShape := by
  haveI : Fact (Irreducible fiveTwoCubic) := ⟨irreducible_fiveTwoCubic⟩
  have ha : aeval (r : ℂ) fiveTwoCubic = 0 := by rw [aeval_fiveTwoCubic]; exact_mod_cast hr
  have hb : aeval fiveTwoShape fiveTwoCubic = 0 := by
    rw [aeval_fiveTwoCubic]; exact fiveTwoShape_cubic
  let R := AdjoinRoot fiveTwoCubic
  let f : R →+* ℂ := (AdjoinRoot.liftHom fiveTwoCubic (r : ℂ) ha).toRingHom
  let g : R →+* ℂ := (AdjoinRoot.liftHom fiveTwoCubic fiveTwoShape hb).toRingHom
  letI : Algebra R ℂ := f.toAlgebra
  letI : Algebra R ComplexCopy := (show R →+* ℂ from g).toAlgebra
  haveI : FaithfulSMul R ℂ :=
    (faithfulSMul_iff_algebraMap_injective R ℂ).2 (RingHom.injective _)
  haveI : FaithfulSMul R ComplexCopy :=
    (faithfulSMul_iff_algebraMap_injective R ComplexCopy).2 (RingHom.injective _)
  have hR : #R ≤ ℵ₀ := mk_adjoinRoot_le fiveTwoCubic
  have h₁ : ℵ₀ < #ℂ := by rw [Cardinal.mk_complex]; exact Cardinal.aleph0_lt_continuum
  have h₂ : ℵ₀ < #ComplexCopy := h₁
  obtain ⟨s, hs⟩ := exists_isTranscendenceBasis R ℂ
  obtain ⟨t, ht⟩ := exists_isTranscendenceBasis R ComplexCopy
  have cs := IsAlgClosed.cardinal_eq_cardinal_transcendence_basis_of_aleph0_lt' _ hs hR h₁
  have ct := IsAlgClosed.cardinal_eq_cardinal_transcendence_basis_of_aleph0_lt' _ ht hR h₂
  have e : s ≃ t := (Cardinal.eq.1 (cs.symm.trans ct)).some
  let A₁ := Algebra.adjoin R (Set.range ((↑) : s → ℂ))
  let A₂ := Algebra.adjoin R (Set.range ((↑) : t → ComplexCopy))
  let E : A₁ ≃ₐ[R] A₂ :=
    hs.1.aevalEquiv.symm.trans <|
      (AlgEquiv.ofAlgHom (MvPolynomial.rename e) (MvPolynomial.rename e.symm)
        (by ext; simp) (by ext; simp)).trans ht.1.aevalEquiv
  letI := IsAlgClosed.isAlgClosure_of_transcendence_basis _ hs
  letI := IsAlgClosed.isAlgClosure_of_transcendence_basis _ ht
  let σ : ℂ ≃+* ComplexCopy := IsAlgClosure.equivOfEquiv ℂ ComplexCopy E.toRingEquiv
  have hσ : ∀ x : R, σ (f x) = g x := fun x => by
    have h1 : f x = algebraMap A₁ ℂ (algebraMap R A₁ x) := rfl
    have h2 : g x = algebraMap A₂ ComplexCopy (algebraMap R A₂ x) := rfl
    rw [h1, h2, IsAlgClosure.equivOfEquiv_algebraMap]
    congr 1
    exact E.commutes x
  refine ⟨σ, ?_⟩
  have hf : f (AdjoinRoot.root fiveTwoCubic) = (r : ℂ) := AdjoinRoot.liftHom_root fiveTwoCubic ha
  have hg : g (AdjoinRoot.root fiveTwoCubic) = fiveTwoShape := AdjoinRoot.liftHom_root fiveTwoCubic hb
  have := hσ (AdjoinRoot.root fiveTwoCubic)
  rw [hf, hg] at this
  exact this

end QOU.Archimedean.RamakrishnanRigidityFails
