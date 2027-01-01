import MathlibExt.DGBimodule.YekutieliZhang

/-!
# The dualizing complex of a filtered algebra from that of its Rees algebra

Content block `thm:rees-dualizing-complex`. `Φ` is a filtration of the `R`-algebra `A`, `Φ.Rees` is the Rees algebra, graded by
`Φ.reesGr`, and `specialize _ X` is the internal degree zero part of `X` with `t` inverted on both sides, shifted by `-1`.
-/

set_option autoImplicit false

open MulOpposite MathlibExt.DGBimodule MathlibExt.RigidDual MathlibExt.RigidDual.RingFiltration

namespace QOU.QuantumObservableUniverses

universe u

/-- **The dualizing complex of a filtered algebra.** The filtration is exhaustive with `F 0 = R` and finitely generated
projective steps, and its Rees algebra is noetherian on both sides.

1. A rigid dualizing complex `X` over the Rees algebra gives the rigid dualizing complex `specialize _ X` over `A`.
2. The Auslander condition passes from `X` to it.
3. The Macaulay condition passes too, on each side.
4. Every balanced dualizing complex over the Rees algebra is a rigid dualizing complex, so all of this applies to it. -/
theorem rees_dualizing_complex (R A : Type u) [CommRing R] [Ring A] [Algebra R A] (Φ : RingFiltration R A) (hΦ : Φ.IsConnected)
    [IsNoetherianRing Φ.Rees] [IsNoetherianRing Φ.Reesᵐᵒᵖ] (X : Bi Φ.reesGr) :
    (IsRigidDualizing rees_graded X →
      IsRigidDualizing triv_graded (specialize hΦ.exhaustive X) ∧
        (X.IsAuslander → (specialize hΦ.exhaustive X).IsAuslander) ∧
        (X.IsMacaulayLeft → (specialize hΦ.exhaustive X).IsMacaulayLeft) ∧
        (X.swap.IsMacaulayLeft → (specialize hΦ.exhaustive X).swap.IsMacaulayLeft)) ∧
    (IsBalancedDualizing rees_graded X → IsRigidDualizing rees_graded X) :=
  ⟨fun hX => ⟨(specialize_of_rigid hΦ hX).1, (specialize_of_rigid hΦ hX).2, specialize_isMacaulay hΦ.exhaustive hΦ.finite hX⟩,
    fun hX => hX.isRigidDualizing hΦ.rees hΦ.rees_projective⟩

end QOU.QuantumObservableUniverses
