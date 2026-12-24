import MathlibExt.DGBimodule.BalancedRigid

/-!
# A balanced dualizing complex is rigid

Content block `thm:balanced-dualizing-rigid`.
-/

set_option autoImplicit false

open MathlibExt.DGBimodule

namespace QOU.QuantumObservableUniverses

universe u

/-- **A balanced dualizing complex is a rigid dualizing complex.** The algebra `L` over the commutative ring `R` is left
noetherian and graded, zero in negative degrees, with `L_0 = R` and projective parts.

1. A balanced dualizing complex that is isomorphic, in the derived category of graded bimodules, to a complex `F` that is
   perfect over `R` in each degree is rigid.
2. If `R` is semisimple, for example a field, and the parts of `L` are finitely generated, then `F` exists for every balanced
   dualizing complex, so every balanced dualizing complex is rigid. -/
theorem balanced_dualizing_rigid (R L : Type u) [CommRing R] [Ring L] [Algebra R L] [IsNoetherianRing L] (𝓛 : ℤ → Submodule R L)
    (h : IsConn 𝓛) (hp : ∀ n, Module.Projective R (𝓛 n)) (X : Bi 𝓛) (hX : IsBalancedDualizing h.graded X) :
    ((∃ F, IsPerfect F ∧ BiCpx.QIso F X) → IsRigidDualizing h.graded X) ∧
      (IsSemisimpleRing R → (∀ n, Module.Finite R (𝓛 n)) →
        (∃ F, IsPerfect F ∧ BiCpx.QIso F X) ∧ IsRigidDualizing h.graded X) := by
  have key : (∃ F, IsPerfect F ∧ BiCpx.QIso F X) → IsRigidDualizing h.graded X := fun ⟨_, hF, hFX⟩ =>
    ⟨hX.1, hX.isRigid h hp hF hFX⟩
  exact ⟨key, fun _ hf => ⟨hX.exists_perfect h.graded h.nonneg hf, key (hX.exists_perfect h.graded h.nonneg hf)⟩⟩

end QOU.QuantumObservableUniverses
