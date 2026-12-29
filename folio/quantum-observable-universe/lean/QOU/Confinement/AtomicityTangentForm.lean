import Mathlib.Algebra.Lie.SkewAdjoint
import Mathlib.Tactic.LinearCombination

/-!
# Atomicity T6: the Lie algebra of a form-preserving group is skew for the form

Bean `qou-atsd-t6` (N = 3 front `qou-dm8q`). `AtomicityFormInvariance` reduced the Tannakian
class `SelfDualToSymplectic` to "every element of `Lie(G)` annihilates `ε`". This file proves
that statement from the defining property of the Tannaka group, with the Lie algebra taken in
its algebraic-group sense: the tangent vectors at `1` over the dual numbers `R[ε]`.

Everything is basis-free (owner ruling 2026-12-19: restate over `Module.End`). The fibre is an
`R`-module `V` over a commutative ring `R`, and the duality pairing is a bilinear form
`B : V → V → R`; no basis, no field.

* `V[ε] = R[ε] ⊗ V` is written as `V × V`, the pair `(v₀, v₁)` standing for `v₀ + ε v₁`
  (`ε² = 0`).
* `tangentPoint A` is `1 + ε A` acting on `V[ε]`: `(v₀, v₁) ↦ (v₀, v₁ + A v₀)`.
* `liftForm B` is the `R[ε]`-bilinear extension of `B`, with values `(c₀, c₁) = c₀ + ε c₁`
  written in `R × R`: `B(v₀ + ε v₁, w₀ + ε w₁) = B v₀ w₀ + ε (B v₀ w₁ + B v₁ w₀)`.
* A group `G` of `R[ε]`-points preserves the pairing if `liftForm B (g x) (g y) = liftForm B x y`.
  For the Tannaka group this is its definition: tensor automorphisms of the fibre functor
  commute with the morphism `ε : V ⊗ V → 𝟙`.
* `tangent_preserves_iff` : `1 + ε A` preserves `B` iff `A` is `B`-skew, i.e.
  `A ∈ skewAdjointLieSubalgebra B`.

So any Lie subalgebra `𝔤 ⊆ End(V)` contained in the tangent space of a form-preserving `G`
lies in the skew-adjoint Lie algebra of `B` (`SelfDualToSkewAdjoint`). When `B` is the
symplectic form `J` on `R^l ⊕ R^l`, that Lie algebra is `𝔰𝔭`; the coordinate class
`SelfDualToSymplectic` on main is this statement in the basis of `J`. What stays outside Lean
is only the identification of the categorical Tannaka group with a group of `R[ε]`-points and
of `Lie(G)` with its dual-number tangent space; both are definitions in the algebraic-group
setting (Demazure–Gabriel II §4, Milne *Algebraic Groups* Ch. 10), not theorems to prove.

Tier: proved (from the definitions above).
-/

namespace QOU.Atomicity.TangentForm

attribute [local instance 100] LieRing.ofAssociativeRing LieAlgebra.ofAssociativeAlgebra

variable {R V : Type*} [CommRing R] [AddCommGroup V] [Module R V]

/-- The tangent point `1 + ε A` acting on `V[ε] = V × V` (`(v₀, v₁)` is `v₀ + ε v₁`). -/
def tangentPoint (A : Module.End R V) : Module.End R (V × V) :=
  LinearMap.prod (LinearMap.fst R V V) (LinearMap.snd R V V + A ∘ₗ LinearMap.fst R V V)

@[simp] theorem tangentPoint_apply (A : Module.End R V) (x : V × V) :
    tangentPoint A x = (x.1, x.2 + A x.1) := rfl

/-- The `R[ε]`-bilinear extension of `B`, with value `c₀ + ε c₁` written as `(c₀, c₁)`. -/
def liftForm (B : LinearMap.BilinForm R V) (x y : V × V) : R × R :=
  (B x.1 y.1, B x.1 y.2 + B x.2 y.1)

/-- `g` preserves the lifted pairing on all of `V[ε]`. -/
def PreservesLift (B : LinearMap.BilinForm R V) (g : Module.End R (V × V)) : Prop :=
  ∀ x y, liftForm B (g x) (g y) = liftForm B x y

/-- **The tangent point preserves `B` iff `A` is `B`-skew.** -/
theorem tangent_preserves_iff (A : Module.End R V) (B : LinearMap.BilinForm R V) :
    PreservesLift B (tangentPoint A) ↔ A ∈ skewAdjointLieSubalgebra B := by
  change _ ↔ A ∈ B.skewAdjointSubmodule
  rw [LinearMap.mem_skewAdjointSubmodule]
  constructor
  · intro h v w
    have := congrArg Prod.snd (h (v, 0) (w, 0))
    simp only [liftForm, tangentPoint_apply, zero_add, map_zero, LinearMap.zero_apply,
      add_zero] at this
    simp only [Pi.neg_apply, map_neg]
    linear_combination this
  · intro h x y
    have hxy : B (A x.1) y.1 = -B x.1 (A y.1) := by
      rw [h x.1 y.1]; simp
    simp only [liftForm, tangentPoint_apply, map_add, LinearMap.add_apply, Prod.mk.injEq,
      true_and]
    linear_combination hxy

/-- The Lie algebra of a group lies in the skew-adjoint Lie algebra of `B`. -/
class SelfDualToSkewAdjoint (B : LinearMap.BilinForm R V)
    (𝔤 : LieSubalgebra R (Module.End R V)) : Prop where
  embeds : 𝔤 ≤ skewAdjointLieSubalgebra B

/-- **T6 from the Tannakian definition.** Let `G` be any set of `R[ε]`-points that preserve the
duality pairing (the Tannaka group commutes with `ε : V ⊗ V → 𝟙`). A Lie subalgebra whose
elements are tangent vectors of `G` lies in the skew-adjoint Lie algebra of the pairing. -/
theorem selfDualToSkewAdjoint_of_tangent (B : LinearMap.BilinForm R V)
    (G : Set (Module.End R (V × V))) (hG : ∀ g ∈ G, PreservesLift B g)
    (𝔤 : LieSubalgebra R (Module.End R V)) (hTan : ∀ A ∈ 𝔤, tangentPoint A ∈ G) :
    SelfDualToSkewAdjoint B 𝔤 :=
  ⟨fun A hA => (tangent_preserves_iff A B).mp (hG _ (hTan A hA))⟩

end QOU.Atomicity.TangentForm
