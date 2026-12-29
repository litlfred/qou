import Mathlib.LinearAlgebra.TensorProduct.Basic
import Mathlib.LinearAlgebra.Prod
import Mathlib.Tactic
import Mathlib.Algebra.Lie.Basic
import Mathlib.LinearAlgebra.TensorProduct.Map

/-!
# Braid relation ⟺ Leibniz rule

Answer to the owner's question (Dec 4 2026): *is there literature tying braid relations to a
Leibniz calculus?*  Yes: a binary operation is **self-distributive** (set level) or satisfies the
**Leibniz identity** (linear level) **exactly when** an explicit map built from it satisfies the
braid (Yang–Baxter) relation.  This file proves both equivalences, over any commutative ring.

## Set level (shelves)

For `op : X → X → X`, put `σ(a, b) = (b, op a b)`.  Then
`σ₁σ₂σ₁ = σ₂σ₁σ₂` on `X³` **iff** `op (op a b) c = op (op a c) (op b c)`
(`shelfBraid_braid_iff`).  Right multiplication `(· ◁ c)` is then an endomorphism of `◁`.

## Linear level (Leibniz algebras)

For an `R`-bilinear bracket `β` on a module `L`, put `V = R × L` (unit `𝟙 = (1, 0)`) and
`σ(u ⊗ v) = v ⊗ u + 𝟙 ⊗ [u, v]`, with `[u, v] = (0, β u.2 v.2)`.  Then
`σ₁σ₂σ₁ = σ₂σ₁σ₂` on `V ⊗ V ⊗ V` **iff**
`[[x, y], z] = [[x, z], y] + [x, [y, z]]` for all `x y z : L` (`leibnizBraid_braid_iff`),
i.e. **right bracketing by `z` is a derivation**: the Leibniz rule.  No antisymmetry is assumed,
so this covers (right) Leibniz algebras in Loday's sense, and Lie algebras as the special case
(`lie_leibnizBraided`).

No `sorry`; no empirical input.

## References
- V. Lebed, *Homologies of algebraic structures via braidings and quantum shuffles*,
  J. Algebra 391 (2013) 152–192, arXiv:1204.3312 (Leibniz algebras as braided systems).
- J. S. Carter, A. Crans, M. Elhamdadi, M. Saito, *Cohomology of categorical
  self-distributivity*, J. Homotopy Relat. Struct. 3 (2008), arXiv:math/0607417
  (Lie algebras give Yang–Baxter operators on `𝟙 ⊕ g`).
- J.-L. Loday, *Une version non commutative des algèbres de Lie: les algèbres de Leibniz*,
  Enseign. Math. 39 (1993).
-/

namespace QOU.Core.BraidLeibniz

/-! ### Set level -/

section Shelf

variable {X : Type*}

/-- `σ` acting on the first two factors of `X × X × X`. -/
def onFirst (σ : X × X → X × X) (t : X × X × X) : X × X × X :=
  ((σ (t.1, t.2.1)).1, (σ (t.1, t.2.1)).2, t.2.2)

/-- `σ` acting on the last two factors of `X × X × X`. -/
def onLast (σ : X × X → X × X) (t : X × X × X) : X × X × X :=
  (t.1, (σ (t.2.1, t.2.2)).1, (σ (t.2.1, t.2.2)).2)

/-- The braid (set-theoretic Yang–Baxter) relation `σ₁σ₂σ₁ = σ₂σ₁σ₂`. -/
def IsBraided (σ : X × X → X × X) : Prop :=
  ∀ t, onFirst σ (onLast σ (onFirst σ t)) = onLast σ (onFirst σ (onLast σ t))

/-- The shelf map `(a, b) ↦ (b, a ◁ b)`. -/
def shelfBraid (op : X → X → X) (p : X × X) : X × X := (p.2, op p.1 p.2)

/-- **Braid relation ⟺ right self-distributivity.** -/
theorem shelfBraid_braid_iff (op : X → X → X) :
    IsBraided (shelfBraid op) ↔ ∀ a b c, op (op a b) c = op (op a c) (op b c) := by
  constructor
  · intro h a b c
    have := congrArg (fun t => t.2.2) (h (a, b, c))
    simpa [onFirst, onLast, shelfBraid] using this
  · rintro h ⟨a, b, c⟩
    simp only [onFirst, onLast, shelfBraid, Prod.mk.injEq, true_and]
    exact h a b c

end Shelf

/-! ### Linear level -/

section Leibniz

open TensorProduct

variable {R L : Type*} [CommRing R] [AddCommGroup L] [Module R L]

/-- The bilinear map `(u, v) ↦ v ⊗ u + 𝟙 ⊗ [u, v]` on `V = R × L`. -/
def braidBil (β : L →ₗ[R] L →ₗ[R] L) : (R × L) →ₗ[R] (R × L) →ₗ[R] (R × L) ⊗[R] (R × L) :=
  LinearMap.mk₂ R
    (fun u v => v ⊗ₜ u + ((1 : R), (0 : L)) ⊗ₜ LinearMap.inr R R L (β u.2 v.2))
    (by intro u u' v; simp only [Prod.snd_add, map_add, LinearMap.add_apply, tmul_add]; abel)
    (by intro c u v; simp only [Prod.smul_snd, map_smul, LinearMap.smul_apply, tmul_smul, smul_add])
    (by intro u v v'; simp only [Prod.snd_add, map_add, add_tmul, tmul_add]; abel)
    (by intro c u v
        simp only [Prod.smul_snd, map_smul, tmul_smul, smul_add, smul_tmul'])

/-- The Leibniz braiding `σ(u ⊗ v) = v ⊗ u + 𝟙 ⊗ [u, v]`. -/
def braid (β : L →ₗ[R] L →ₗ[R] L) : (R × L) ⊗[R] (R × L) →ₗ[R] (R × L) ⊗[R] (R × L) :=
  TensorProduct.lift (braidBil β)

@[simp] lemma braid_tmul (β : L →ₗ[R] L →ₗ[R] L) (u v : R × L) :
    braid β (u ⊗ₜ v) = v ⊗ₜ u + ((1 : R), (0 : L)) ⊗ₜ LinearMap.inr R R L (β u.2 v.2) := by
  simp only [braid, braidBil, lift.tmul, LinearMap.mk₂_apply]

variable (R L) in
/-- `V ⊗ (V ⊗ V)`. -/
abbrev V3 := (R × L) ⊗[R] ((R × L) ⊗[R] (R × L))

/-- `σ ⊗ id`, transported to `V ⊗ (V ⊗ V)`. -/
def braid₁ (β : L →ₗ[R] L →ₗ[R] L) : V3 R L →ₗ[R] V3 R L :=
  (TensorProduct.assoc R _ _ _).toLinearMap ∘ₗ (braid β).rTensor (R × L) ∘ₗ
    (TensorProduct.assoc R _ _ _).symm.toLinearMap

/-- `id ⊗ σ`. -/
def braid₂ (β : L →ₗ[R] L →ₗ[R] L) : V3 R L →ₗ[R] V3 R L := (braid β).lTensor (R × L)

@[simp] lemma braid₁_tmul (β : L →ₗ[R] L →ₗ[R] L) (u v w : R × L) :
    braid₁ β (u ⊗ₜ (v ⊗ₜ w)) =
      v ⊗ₜ (u ⊗ₜ w) + ((1 : R), (0 : L)) ⊗ₜ (LinearMap.inr R R L (β u.2 v.2) ⊗ₜ w) := by
  simp [braid₁, add_tmul]

@[simp] lemma braid₂_tmul (β : L →ₗ[R] L →ₗ[R] L) (u v w : R × L) :
    braid₂ β (u ⊗ₜ (v ⊗ₜ w)) =
      u ⊗ₜ (w ⊗ₜ v) + u ⊗ₜ (((1 : R), (0 : L)) ⊗ₜ LinearMap.inr R R L (β v.2 w.2)) := by
  simp [braid₂, tmul_add]

/-- The braid relation `σ₁σ₂σ₁ = σ₂σ₁σ₂` for the Leibniz braiding. -/
def LeibnizBraided (β : L →ₗ[R] L →ₗ[R] L) : Prop :=
  braid₁ β ∘ₗ braid₂ β ∘ₗ braid₁ β = braid₂ β ∘ₗ braid₁ β ∘ₗ braid₂ β

/-- The (right) Leibniz identity: `[·, z]` is a derivation of `[·, ·]`. -/
def IsLeibniz (β : L →ₗ[R] L →ₗ[R] L) : Prop :=
  ∀ x y z, β (β x y) z = β (β x z) y + β x (β y z)

/-- The projection `V ⊗ V ⊗ V → L`, `u ⊗ v ⊗ w ↦ u.1 v.1 w.2`, reading off the `𝟙 ⊗ 𝟙 ⊗ L`
component. -/
def proj : V3 R L →ₗ[R] L :=
  (TensorProduct.lid R L).toLinearMap ∘ₗ
    TensorProduct.map (LinearMap.fst R R L)
      ((TensorProduct.lid R L).toLinearMap ∘ₗ
        TensorProduct.map (LinearMap.fst R R L) (LinearMap.snd R R L))

@[simp] lemma proj_tmul (u v w : R × L) :
    proj (u ⊗ₜ[R] (v ⊗ₜ[R] w)) = u.1 • v.1 • w.2 := by
  simp [proj, smul_comm u.1 v.1]

/-- **Braid relation ⟺ Leibniz rule.** -/
theorem leibnizBraid_braid_iff (β : L →ₗ[R] L →ₗ[R] L) :
    LeibnizBraided β ↔ IsLeibniz β := by
  constructor
  · intro h x y z
    have := congrArg (fun f => proj (f ((0, x) ⊗ₜ[R] ((0, y) ⊗ₜ[R] (0, z))))) h
    simp only [LinearMap.comp_apply, braid₁_tmul, braid₂_tmul, map_add, proj_tmul] at this
    simpa [LinearMap.inr_apply] using this
  · intro h
    unfold LeibnizBraided
    apply TensorProduct.ext'
    intro u t
    induction t using TensorProduct.induction_on with
    | zero => simp
    | add a b ha hb => simp only [tmul_add, map_add, LinearMap.comp_apply] at *; rw [ha, hb]
    | tmul v w =>
      obtain ⟨a, x⟩ := u; obtain ⟨b, y⟩ := v; obtain ⟨c, z⟩ := w
      simp only [LinearMap.comp_apply, braid₁_tmul, braid₂_tmul, map_add]
      have hs : ∀ v : L, (LinearMap.inr R R L v).2 = v := fun _ => rfl
      simp only [hs, map_zero, LinearMap.zero_apply, tmul_zero, zero_tmul, add_zero,
        Prod.snd_zero]
      rw [h x y z, map_add, tmul_add, tmul_add]
      abel

/-- The Lie bracket of a Lie algebra, as a bilinear map. -/
def lieBil (K G : Type*) [CommRing K] [LieRing G] [LieAlgebra K G] : G →ₗ[K] G →ₗ[K] G :=
  LinearMap.mk₂ K (fun x y => ⁅x, y⁆) (fun _ _ _ => add_lie _ _ _) (fun _ _ _ => smul_lie _ _ _)
    (fun _ _ _ => lie_add _ _ _) (fun _ _ _ => lie_smul _ _ _)

/-- **Lie algebras are braided**: Jacobi is the Leibniz rule, so `σ` on `𝟙 ⊕ g` is a
Yang–Baxter operator (Carter–Crans–Elhamdadi–Saito). -/
theorem lie_leibnizBraided (K G : Type*) [CommRing K] [LieRing G] [LieAlgebra K G] :
    LeibnizBraided (lieBil K G) := by
  rw [leibnizBraid_braid_iff]
  intro x y z
  simp only [lieBil, LinearMap.mk₂_apply]
  rw [leibniz_lie x y z, ← lie_skew ⁅x, z⁆ y]
  abel

end Leibniz

end QOU.Core.BraidLeibniz
