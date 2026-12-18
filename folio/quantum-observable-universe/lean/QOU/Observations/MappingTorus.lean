import Mathlib.Algebra.Group.Action.Basic
import Mathlib.Logic.Equiv.Defs

/-!
# Mapping tori, and conjugate monodromies give equivalent mapping tori (set level)

The algebraic half of (C1) in
`QOU.Observations.ConnectorVol41Chain.PuncturedTorusBundleCitations`: **mapping tori of
conjugate monodromies are the same.** This file works with the underlying sets; the topology
(the homeomorphism) is added in `QOU.Transcendental.Observations.MappingTorusHomeomorph`.

* `MappingTorus f s` is the quotient of `X × T` by `(x, t) ~ (f x, s t)`, for a map `f : X → X`
  and a shift `s : T → T`. With `T = ℝ` and `s t = t - 1` it is the usual mapping torus
  `X × [0, 1] / (x, 1) ∼ (f x, 0)`; nothing here uses any structure on `T`.
* `MappingTorus.map`: a map `h : X → Y` with `h ∘ f = g ∘ h` induces a map of mapping tori, and
  `MappingTorus.congrEquiv` makes it an equivalence when `h` is one.
* For a group `Γ` acting on a fibre `X`, the monodromy `γ` and its conjugate `δ γ δ⁻¹` are
  intertwined by `δ` (`smul_conj_intertwines`), so their mapping tori are equivalent
  (`conjEquiv`). The once-punctured torus with the linear action of `SL(2, ℤ)` is one such fibre.

-- Ref: [gueritaud2006] F. Guéritaud, Geom. Topol. 10 (2006) 1239-1284, §1 (the statement)
-/

namespace QOU.Observations.MappingTori

variable {X Y T : Type*}

/-- The gluing relation of the mapping torus: `(x, t) ~ (f x, s t)`. -/
def MappingTorusRel (f : X → X) (s : T → T) (p q : X × T) : Prop :=
  q = (f p.1, s p.2)

/-- The **mapping torus** of `f : X → X` along the shift `s : T → T`: the quotient of `X × T`
by `(x, t) ~ (f x, s t)`. -/
def MappingTorus (f : X → X) (s : T → T) : Type _ := Quot (MappingTorusRel f s)

namespace MappingTorus

/-- The quotient map `X × T → MappingTorus f s`. -/
def mk (f : X → X) (s : T → T) : X × T → MappingTorus f s := Quot.mk _

/-- The defining identification holds in the quotient. -/
theorem mk_glue (f : X → X) (s : T → T) (x : X) (t : T) :
    mk f s (x, t) = mk f s (f x, s t) :=
  Quot.sound rfl

/-- The map of mapping tori induced by `h : X → Y` intertwining `f` and `g`: `(x, t) ↦ (h x, t)`. -/
def map {f : X → X} {g : Y → Y} (s : T → T) (h : X → Y) (hc : ∀ x, h (f x) = g (h x)) :
    MappingTorus f s → MappingTorus g s :=
  Quot.map (Prod.map h id) (fun p q (hpq : q = (f p.1, s p.2)) => by
    subst hpq
    show (h (f p.1), s p.2) = (g (h p.1), s p.2)
    rw [hc])

/-- An equivalence `h : X ≃ Y` intertwining `f` and `g` induces an equivalence of mapping tori. -/
def congrEquiv {f : X → X} {g : Y → Y} (s : T → T) (h : X ≃ Y) (hc : ∀ x, h (f x) = g (h x)) :
    MappingTorus f s ≃ MappingTorus g s where
  toFun := map s h hc
  invFun := map s h.symm (fun y => by
    apply h.injective
    rw [h.apply_symm_apply, hc, h.apply_symm_apply])
  left_inv := by
    intro p
    induction p using Quot.ind with
    | mk p => exact congrArg (mk f s) (Prod.ext (h.symm_apply_apply p.1) rfl)
  right_inv := by
    intro p
    induction p using Quot.ind with
    | mk p => exact congrArg (mk g s) (Prod.ext (h.apply_symm_apply p.1) rfl)

end MappingTorus

/-! ### Group actions: conjugate monodromies -/

variable {Γ : Type*} [Group Γ] [MulAction Γ X]

/-- `δ` intertwines the monodromy `γ` with its conjugate `δ γ δ⁻¹`. -/
theorem smul_conj_intertwines (γ δ : Γ) (x : X) :
    δ • (γ • x) = (δ * γ * δ⁻¹) • (δ • x) := by
  rw [smul_smul, smul_smul, inv_mul_cancel_right]

/-- **Mapping tori of conjugate monodromies are equivalent**, by `(x, t) ↦ (δ • x, t)`. -/
def conjEquiv (s : T → T) (γ δ : Γ) :
    MappingTorus (fun x : X => γ • x) s ≃ MappingTorus (fun x : X => (δ * γ * δ⁻¹) • x) s :=
  MappingTorus.congrEquiv s (MulAction.toPerm δ) (smul_conj_intertwines γ δ)

end QOU.Observations.MappingTori
