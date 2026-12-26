import QOU.Transcendental.BraidsAndKnots.AssociatorLaws.FiniteNorm

/-!
# Homomorphisms of finite-dimensional algebras are continuous

`continuous_algHom`: a homomorphism between finite-dimensional complex algebras is continuous.

Archimedean step: T3 `continuous_algHom`
-/

set_option autoImplicit false

namespace KZHolonomy

open QOU.KZ.AssociatorLaws

attribute [local instance 50] finNormedRing finNormedAlgebra finCompleteSpace

theorem continuous_algHom {A B : Type*} [NormedRing B] [NormedAlgebra ℂ B] [FiniteDimensional ℂ B] [Ring A] [Algebra ℂ A]
    [Module.Finite ℂ A] (f : B →ₐ[ℂ] A) : Continuous f := f.toLinearMap.continuous_of_finiteDimensional

end KZHolonomy
