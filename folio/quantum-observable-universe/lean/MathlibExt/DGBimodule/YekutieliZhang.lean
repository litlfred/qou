import MathlibExt.DGBimodule.BalancedPerfect
import MathlibExt.DGBimodule.ReesRigid
import MathlibExt.DGBimodule.MacaulayOne

/-!
# Yekutieli–Zhang, Theorem 6.2

`A` is an algebra with an increasing exhaustive filtration `F_0 ⊆ F_1 ⊆ …`, `F_0` the ground ring, and `L` its Rees algebra
`⊕ F_n tⁿ`, noetherian on both sides. For a dualizing complex `X` over `L`, `(X at t = 1)[-1]` is a complex of bimodules
over `L / (t - 1) = A`.

* `specialize_of_rigid`: over a commutative ring, with the `F_n` finitely generated projective. If `X` is rigid dualizing, so
  is `(X at t = 1)[-1]`; if `X` is also Auslander, so is `(X at t = 1)[-1]`.
* `specialize_of_balanced`: over a commutative ring, for every balanced dualizing complex `X`. Such an `X` is rigid
  (`IsBalancedDualizing.isRigidDualizing`). The statement includes the Macaulay condition on each side.
-/

set_option autoImplicit false

open MulOpposite

namespace MathlibExt.RigidDual.RingFiltration

open DGBimodule

universe u

/-- **Rigid dualizing complexes pass from the Rees algebra to the filtered algebra**, over a commutative ring. -/
theorem specialize_of_rigid {R A : Type u} [CommRing R] [Ring A] [Algebra R A] {Φ : RingFiltration R A} (hΦ : Φ.IsConnected)
    [IsNoetherianRing Φ.Rees] [IsNoetherianRing Φ.Reesᵐᵒᵖ] {X : Bi Φ.reesGr} (hX : IsRigidDualizing rees_graded X) :
    IsRigidDualizing triv_graded (specialize hΦ.exhaustive X) ∧
      (X.IsAuslander → (specialize hΦ.exhaustive X).IsAuslander) :=
  ⟨specialize_isRigidDualizing hΦ hX, specialize_isAuslander hΦ.exhaustive hX⟩

/-- **Yekutieli–Zhang, Theorem 6.2**, over a commutative ring. Let `X` be a balanced dualizing complex over the Rees algebra of `A`.
Then `X` is rigid, and `(X at t = 1)[-1]` is a rigid dualizing complex over `A`. If `X` is Auslander, so is `(X at t = 1)[-1]`, and
if `X` is Auslander and Macaulay for its canonical dimension on one side, so is `(X at t = 1)[-1]` on that side.

Cited result: arxiv-math-9804005v3#theorem:6.2 -/
theorem specialize_of_balanced {R A : Type u} [CommRing R] [Ring A] [Algebra R A] {Φ : RingFiltration R A} (hΦ : Φ.IsConnected)
    [IsNoetherianRing Φ.Rees] [IsNoetherianRing Φ.Reesᵐᵒᵖ] {X : Bi Φ.reesGr} (hX : IsBalancedDualizing rees_graded X) :
    IsRigidDualizing triv_graded (specialize hΦ.exhaustive X) ∧
      (X.IsAuslander → (specialize hΦ.exhaustive X).IsAuslander) ∧
      (X.IsAuslander → X.IsMacaulayLeft → (specialize hΦ.exhaustive X).IsMacaulayLeft) ∧
      (X.IsAuslander → X.swap.IsMacaulayLeft → (specialize hΦ.exhaustive X).swap.IsMacaulayLeft) :=
  have hr : IsRigidDualizing rees_graded X := hX.isRigidDualizing hΦ.rees hΦ.rees_projective
  have h1 := specialize_of_rigid hΦ hr
  have h2 := specialize_isMacaulay hΦ.exhaustive hΦ.finite hr
  ⟨h1.1, h1.2, fun _ => h2.1, fun _ => h2.2⟩

end MathlibExt.RigidDual.RingFiltration
