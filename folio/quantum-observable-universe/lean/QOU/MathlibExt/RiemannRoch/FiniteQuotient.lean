import Mathlib.RingTheory.Ideal.Over
import Mathlib.RingTheory.Finiteness.Quotient

set_option autoImplicit false

theorem finite_quot {k A B : Type*} [CommRing k] [CommRing A] [CommRing B] [Algebra k A] [Algebra A B]
    [Algebra k B] [IsScalarTower k A B] [Module.Finite A B] (P : Ideal B)
    [Module.Finite k (A ⧸ P.comap (algebraMap A B))] : Module.Finite k (B ⧸ P) := by
  letI : Algebra (A ⧸ P.comap (algebraMap A B)) (B ⧸ P) :=
    Ideal.Quotient.algebraQuotientOfLEComap le_rfl
  haveI : Module.Finite (A ⧸ P.comap (algebraMap A B)) (B ⧸ P) :=
    Module.Finite.of_restrictScalars_finite A _ _
  exact Module.Finite.trans (A ⧸ P.comap (algebraMap A B)) (B ⧸ P)
