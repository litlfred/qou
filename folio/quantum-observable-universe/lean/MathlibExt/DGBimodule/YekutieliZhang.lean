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
* `specialize_of_balanced_perfect`: over a commutative ring, for a balanced dualizing complex `X` that is isomorphic to a
  complex that is perfect in each degree. Such an `X` is rigid (`IsBalancedDualizing.isRigid`). The statement includes the
  Macaulay condition on each side.
* `specialize_of_balanced`: over a field, or a semisimple commutative ring, every balanced dualizing complex has this property.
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

/-- **Balanced dualizing complexes over the Rees algebra**, over a commutative ring. Let `X` be a balanced dualizing complex over
the Rees algebra of `A` that is isomorphic to a complex that is perfect over the base ring in each degree. Then `(X at t = 1)[-1]`
is a rigid dualizing complex over `A`. If `X` is Auslander, so is `(X at t = 1)[-1]`, and if `X` is Auslander and Macaulay for
its canonical dimension on one side, so is `(X at t = 1)[-1]` on that side. -/
theorem specialize_of_balanced_perfect {R A : Type u} [CommRing R] [Ring A] [Algebra R A] {Φ : RingFiltration R A}
    (hΦ : Φ.IsConnected) [IsNoetherianRing Φ.Rees] [IsNoetherianRing Φ.Reesᵐᵒᵖ] {X F : Bi Φ.reesGr}
    (hX : IsBalancedDualizing rees_graded X) (hF : IsPerfect F) (hFX : BiCpx.QIso F X) :
    IsRigidDualizing triv_graded (specialize hΦ.exhaustive X) ∧
      (X.IsAuslander → (specialize hΦ.exhaustive X).IsAuslander) ∧
      (X.IsAuslander → X.IsMacaulayLeft → (specialize hΦ.exhaustive X).IsMacaulayLeft) ∧
      (X.IsAuslander → X.swap.IsMacaulayLeft → (specialize hΦ.exhaustive X).swap.IsMacaulayLeft) :=
  have hr : IsRigidDualizing rees_graded X := ⟨hX.1, hX.isRigid hΦ.rees hΦ.rees_projective hF hFX⟩
  have h1 := specialize_of_rigid hΦ hr
  have h2 := specialize_isMacaulay hΦ.exhaustive hΦ.finite hr
  ⟨h1.1, h1.2, fun _ => h2.1, fun _ => h2.2⟩

/-- **Yekutieli–Zhang, Theorem 6.2**, for a field or a semisimple commutative ring `k`. Let `X` be a balanced dualizing complex
over the Rees algebra of `A`. Then `(X at t = 1)[-1]` is a rigid dualizing complex over `A`. If `X` is Auslander, so is
`(X at t = 1)[-1]`, and if `X` is Auslander and Macaulay for its canonical dimension on one side, so is `(X at t = 1)[-1]` on
that side.

Cited result: arxiv-math-9804005v3#theorem:6.2 -/
theorem specialize_of_balanced {k A : Type u} [CommRing k] [IsSemisimpleRing k] [Ring A] [Algebra k A] {Φ : RingFiltration k A}
    (hΦ : Φ.IsConnected) [IsNoetherianRing Φ.Rees] [IsNoetherianRing Φ.Reesᵐᵒᵖ] {X : Bi Φ.reesGr}
    (hX : IsBalancedDualizing rees_graded X) :
    IsRigidDualizing triv_graded (specialize hΦ.exhaustive X) ∧
      (X.IsAuslander → (specialize hΦ.exhaustive X).IsAuslander) ∧
      (X.IsAuslander → X.IsMacaulayLeft → (specialize hΦ.exhaustive X).IsMacaulayLeft) ∧
      (X.IsAuslander → X.swap.IsMacaulayLeft → (specialize hΦ.exhaustive X).swap.IsMacaulayLeft) := by
  obtain ⟨F, hF, hFX⟩ := hX.exists_perfect rees_graded (fun _ hn => reesGr_neg hn) (reesGr_finite hΦ.finite)
  exact specialize_of_balanced_perfect hΦ hX hF hFX

end MathlibExt.RigidDual.RingFiltration
