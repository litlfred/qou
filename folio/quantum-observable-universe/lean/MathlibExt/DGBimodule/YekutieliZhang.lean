import MathlibExt.DGBimodule.BalancedRigid
import MathlibExt.DGBimodule.ReesRigid
import MathlibExt.DGBimodule.MacaulayOne

/-!
# Yekutieli–Zhang, Theorem 6.2

`A` is an algebra with an increasing exhaustive filtration `F_0 ⊆ F_1 ⊆ …`, `F_0` the ground ring, and `L` its Rees algebra
`⊕ F_n tⁿ`, noetherian on both sides. For a dualizing complex `X` over `L`, `(X at t = 1)[-1]` is a complex of bimodules
over `L / (t - 1) = A`.

* `specialize_of_rigid`: over a commutative ring, with the `F_n` finitely generated projective. If `X` is rigid dualizing, so
  is `(X at t = 1)[-1]`; if `X` is also Auslander, so is `(X at t = 1)[-1]`.
* `specialize_of_balanced`: over a field, for a balanced dualizing complex `X`, which is rigid
  (`IsBalancedDualizing.isRigid`), with the Macaulay condition on each side.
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

/-- A balanced dualizing complex over the Rees algebra is rigid. -/
theorem rees_isRigidDualizing {k A : Type u} [Field k] [Ring A] [Algebra k A] {Φ : RingFiltration k A} (hΦ : Φ.IsConnected)
    [IsNoetherianRing Φ.Rees] {X : Bi Φ.reesGr} (hX : IsBalancedDualizing rees_graded X) : IsRigidDualizing rees_graded X := by
  refine ⟨hX.1, hX.isRigid rees_graded (fun _ hn => reesGr_neg hn) ?_ (reesGr_finite hΦ.finite)⟩
  refine le_antisymm (fun b hb => ?_) (Submodule.one_le.2 rees_graded.one_mem)
  obtain ⟨r, rfl⟩ := hΦ.rees.zero b hb
  exact Submodule.mem_one.2 ⟨r, rfl⟩

/-- **Yekutieli–Zhang, Theorem 6.2.** Let `X` be a balanced dualizing complex over the Rees algebra of `A`. Then
`(X at t = 1)[-1]` is a rigid dualizing complex over `A`. If `X` is Auslander, so is `(X at t = 1)[-1]`, and if `X` is
Auslander and Macaulay for its canonical dimension on one side, so is `(X at t = 1)[-1]` on that side.

Cited result: arxiv-math-9804005v3#theorem:6.2 -/
theorem specialize_of_balanced {k A : Type u} [Field k] [Ring A] [Algebra k A] {Φ : RingFiltration k A} (hΦ : Φ.IsConnected)
    [IsNoetherianRing Φ.Rees] [IsNoetherianRing Φ.Reesᵐᵒᵖ] {X : Bi Φ.reesGr} (hX : IsBalancedDualizing rees_graded X) :
    IsRigidDualizing triv_graded (specialize hΦ.exhaustive X) ∧
      (X.IsAuslander → (specialize hΦ.exhaustive X).IsAuslander) ∧
      (X.IsAuslander → X.IsMacaulayLeft → (specialize hΦ.exhaustive X).IsMacaulayLeft) ∧
      (X.IsAuslander → X.swap.IsMacaulayLeft → (specialize hΦ.exhaustive X).swap.IsMacaulayLeft) :=
  have hr := rees_isRigidDualizing hΦ hX
  have h1 := specialize_of_rigid hΦ hr
  have h2 := specialize_isMacaulay hΦ.exhaustive hΦ.finite hr
  ⟨h1.1, h1.2, fun _ => h2.1, fun _ => h2.2⟩

end MathlibExt.RigidDual.RingFiltration
