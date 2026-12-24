import MathlibExt.DGBimodule.Macaulay
import MathlibExt.DGBimodule.ReesSetup

/-! Statement for review. -/

set_option autoImplicit false

open MulOpposite

namespace MathlibExt.RigidDual.RingFiltration

open DGBimodule

universe u

/-- **Rigid dualizing complexes pass from the Rees algebra to the filtered algebra**, over a commutative ring. `X` is a
graded rigid dualizing complex over the Rees algebra, which is noetherian on both sides. Then `(X at t = 1)[-1]` is a rigid
dualizing complex over `A`, and it is Auslander if `X` is. -/
def ReesRigidStatement : Prop :=
  ∀ (R A : Type u) [CommRing R] [Ring A] [Algebra R A] (Φ : RingFiltration R A) (hΦ : Φ.IsConnected)
    [IsNoetherianRing Φ.Rees] [IsNoetherianRing Φ.Reesᵐᵒᵖ] (X : Bi Φ.reesGr),
    IsRigidDualizing rees_graded X →
      IsRigidDualizing triv_graded (specialize hΦ.exhaustive X) ∧
      (X.IsAuslander → (specialize hΦ.exhaustive X).IsAuslander)

/-- The Macaulay condition, over a field, on each side. -/
def ReesMacaulayStatement : Prop :=
  ∀ (k A : Type u) [Field k] [Ring A] [Algebra k A] (Φ : RingFiltration k A) (hΦ : Φ.IsConnected)
    [IsNoetherianRing Φ.Rees] [IsNoetherianRing Φ.Reesᵐᵒᵖ] (X : Bi Φ.reesGr),
    IsRigidDualizing rees_graded X →
      (X.IsMacaulayLeft → (specialize hΦ.exhaustive X).IsMacaulayLeft) ∧
      (X.swap.IsMacaulayLeft → (specialize hΦ.exhaustive X).swap.IsMacaulayLeft)

/-- **Yekutieli–Zhang, Theorem 6.2**, for a balanced dualizing complex over the Rees algebra. -/
def YekutieliZhang62 : Prop :=
  ∀ (k A : Type u) [Field k] [Ring A] [Algebra k A] (Φ : RingFiltration k A) (hΦ : Φ.IsConnected)
    [IsNoetherianRing Φ.Rees] [IsNoetherianRing Φ.Reesᵐᵒᵖ] (X : Bi Φ.reesGr),
    IsBalancedDualizing rees_graded X →
      IsRigidDualizing triv_graded (specialize hΦ.exhaustive X) ∧
      (X.IsAuslander → (specialize hΦ.exhaustive X).IsAuslander) ∧
      (X.IsAuslander → X.IsMacaulayLeft → (specialize hΦ.exhaustive X).IsMacaulayLeft) ∧
      (X.IsAuslander → X.swap.IsMacaulayLeft → (specialize hΦ.exhaustive X).swap.IsMacaulayLeft)

/-- **A balanced dualizing complex is rigid** (Van den Bergh, Proposition 8.2 (2)), over a connected graded algebra. -/
def BalancedRigidStatement : Prop :=
  ∀ (k L : Type u) [Field k] [Ring L] [Algebra k L] [IsNoetherianRing L] [IsNoetherianRing Lᵐᵒᵖ] (𝓛 : ℤ → Submodule k L)
    (h : IsGradedAlg 𝓛), (∀ n < 0, 𝓛 n = ⊥) → 𝓛 0 = 1 → (∀ n, Module.Finite k (𝓛 n)) →
    ∀ X : Bi 𝓛, IsBalancedDualizing h X → IsRigid h X

end MathlibExt.RigidDual.RingFiltration
