import MathlibExt.DGBimodule.BalancedPerfect

/-!
# A balanced dualizing complex is rigid

Content block `thm:balanced-dualizing-rigid`.
-/

set_option autoImplicit false

open MathlibExt.DGBimodule

namespace QOU.QuantumObservableUniverses

universe u

/-- **A balanced dualizing complex is a rigid dualizing complex.** The algebra `L` over the commutative ring `R` is left
noetherian and graded, zero in negative degrees, with `L_0 = R` and projective parts. Every balanced dualizing complex `X` over
`L` is isomorphic, in the derived category of graded bimodules, to a complex that is perfect over `R` in each degree, and it is a
rigid dualizing complex. -/
theorem balanced_dualizing_rigid (R L : Type u) [CommRing R] [Ring L] [Algebra R L] [IsNoetherianRing L] (𝓛 : ℤ → Submodule R L)
    (h : IsConn 𝓛) (hp : ∀ n, Module.Projective R (𝓛 n)) (X : Bi 𝓛) (hX : IsBalancedDualizing h.graded X) :
    (∃ F, IsPerfect F ∧ BiCpx.QIso F X) ∧ IsRigidDualizing h.graded X :=
  ⟨hX.exists_perfect h hp, hX.isRigidDualizing h hp⟩

end QOU.QuantumObservableUniverses
