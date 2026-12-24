import MathlibExt.DGBimodule.BalancedRigid

/-!
# A balanced dualizing complex is rigid

Content block `thm:balanced-dualizing-rigid`.
-/

set_option autoImplicit false

open MathlibExt.DGBimodule

namespace QOU.QuantumObservableUniverses

universe u

/-- **A balanced dualizing complex is a rigid dualizing complex.** The algebra `L` over the field `k` is left noetherian and
graded, zero in negative degrees, with `L_0 = k` and finite-dimensional parts. -/
theorem balanced_dualizing_rigid (k L : Type u) [Field k] [Ring L] [Algebra k L] [IsNoetherianRing L] (𝓛 : ℤ → Submodule k L)
    (h : IsGradedAlg 𝓛) (hn : ∀ n < 0, 𝓛 n = ⊥) (h0 : 𝓛 0 = 1) (hf : ∀ n, Module.Finite k (𝓛 n)) (X : Bi 𝓛)
    (hX : IsBalancedDualizing h X) : IsRigidDualizing h X :=
  ⟨hX.1, hX.isRigid h hn h0 hf⟩

end QOU.QuantumObservableUniverses
