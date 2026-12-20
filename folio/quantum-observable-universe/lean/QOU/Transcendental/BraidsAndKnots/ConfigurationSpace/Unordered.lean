import Mathlib.Topology.Algebra.ConstMulAction
import Mathlib.Topology.Algebra.MulAction
import Mathlib.Topology.Constructions.SumProd
import Mathlib.GroupTheory.Perm.Basic

/-!
# Ordered and unordered configuration spaces

Audit: `docs/audits/2026-12-08-bridge-a-p1-from-aether.md` §3, §4 (bean `qou-xp08`, open item 4).

* `Conf n X`: the ordered configuration space, injective maps `Fin n → X` with the subspace
  topology of `X^n`.
* `UConf n X = Conf n X / S_n`: the unordered configuration space, the orbit space of the
  relabelling action `σ • x = x ∘ σ⁻¹`, with the quotient topology. For `X = ℂ` its fundamental
  group is Artin's braid group `B_n` (Artin 1925; Fox–Neuwirth 1962): **cited, not proved here**;
  see the audit for what Mathlib lacks.
* A monoid acting on `X` acts on both, pointwise, because each `g • ·` is injective when `G` is a
  group. A continuous action stays continuous: on `Conf n X` coordinatewise, and on `UConf n X`
  because the quotient map is open (`MulAction.isOpenQuotientMap_quotientMk`) and an open
  quotient map times the identity is again a quotient map (`IsOpenQuotientMap.prodMap`).

Definitions and instances only; the theorem using them is in `FullRotation`.

Archimedean step: T3 none (definitions only: the configuration spaces and their actions).
-/

namespace QOU.Transcendental.BraidsAndKnots.ConfigurationSpace

/-- The ordered configuration space of `n` distinct points of `X`. -/
def Conf (n : ℕ) (X : Type*) : Type _ := {x : Fin n → X // Function.Injective x}

variable {n : ℕ} {X G : Type*}

instance [TopologicalSpace X] : TopologicalSpace (Conf n X) := instTopologicalSpaceSubtype

/-- Relabelling the points: `σ • x = x ∘ σ⁻¹`. -/
instance : MulAction (Equiv.Perm (Fin n)) (Conf n X) where
  smul σ x := ⟨x.1 ∘ ⇑σ⁻¹, x.2.comp (Equiv.injective σ⁻¹)⟩
  one_smul _ := rfl
  mul_smul _ _ _ := rfl

instance [TopologicalSpace X] : ContinuousConstSMul (Equiv.Perm (Fin n)) (Conf n X) where
  continuous_const_smul σ := continuous_induced_rng.2
    (continuous_pi fun i => (continuous_apply (σ⁻¹ i)).comp continuous_subtype_val)

/-- The unordered configuration space `Conf n X / S_n`. -/
def UConf (n : ℕ) (X : Type*) : Type _ :=
  MulAction.orbitRel.Quotient (Equiv.Perm (Fin n)) (Conf n X)

instance [TopologicalSpace X] : TopologicalSpace (UConf n X) :=
  inferInstanceAs (TopologicalSpace (Quotient (MulAction.orbitRel (Equiv.Perm (Fin n)) (Conf n X))))

/-- The class of an ordered configuration. -/
def UConf.mk (x : Conf n X) : UConf n X := Quotient.mk _ x

section Group

variable [Group G] [MulAction G X]

/-- A group acting on `X` moves configurations pointwise. -/
instance : MulAction G (Conf n X) where
  smul g x := ⟨fun i => g • x.1 i, fun _ _ h => x.2 (smul_left_cancel g h)⟩
  one_smul _ := Subtype.ext (funext fun _ => one_smul G _)
  mul_smul g h _ := Subtype.ext (funext fun _ => mul_smul g h _)

instance : SMulCommClass G (Equiv.Perm (Fin n)) (Conf n X) where
  smul_comm _ _ _ := rfl

/-- The action descends to unordered configurations, since it commutes with relabelling. -/
instance : MulAction G (UConf n X) where
  smul g := Quotient.map' (g • ·) fun x y ⟨σ, hσ⟩ => ⟨σ, by
    show σ • (g • y) = g • x
    rw [← hσ]; rfl⟩
  one_smul x := Quotient.inductionOn' x fun y => congrArg (Quotient.mk _) (one_smul G y)
  mul_smul g h x := Quotient.inductionOn' x fun y => congrArg (Quotient.mk _) (mul_smul g h y)

variable [TopologicalSpace G] [TopologicalSpace X] [ContinuousSMul G X]

instance : ContinuousSMul G (Conf n X) where
  continuous_smul := continuous_induced_rng.2 (continuous_pi fun i =>
    continuous_fst.smul ((continuous_apply i).comp (continuous_subtype_val.comp continuous_snd)))

instance : ContinuousSMul G (UConf n X) where
  continuous_smul := by
    have hq := IsOpenQuotientMap.prodMap (IsOpenQuotientMap.id (X := G))
      (MulAction.isOpenQuotientMap_quotientMk (Γ := Equiv.Perm (Fin n)) (T := Conf n X))
    refine hq.continuous_comp_iff.mp ?_
    exact continuous_quot_mk.comp continuous_smul

end Group

end QOU.Transcendental.BraidsAndKnots.ConfigurationSpace
