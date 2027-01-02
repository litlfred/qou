import Mathlib.Topology.Homotopy.Product
import Mathlib.AlgebraicTopology.FundamentalGroupoid.Basic

/-!
# The orbit loop of a continuous monoid action is central in `π₁`

Audit: `docs/audits/2026-12-08-bridge-a-p1-from-aether.md` §3, §4 (bean `qou-xp08`, open item 4:
the topology of `Conf_n`).

Let a topological monoid `G` act continuously on a space `X`. A loop `α` at `1` in `G` moves
every point `x` around the loop `t ↦ α(t) • x` (`orbitLoop`). That loop commutes, up to
homotopy rel endpoints, with **every** loop `γ` at `x` (`orbitLoop_central`): in `π₁(X, x)` the
class of the orbit loop is central.

Why: the map `(g, y) ↦ g • y` sends the square `α × γ` in `G × X` to `X`. In `G × X`, going
along `α` first and then `γ`, or `γ` first and then `α`, are both homotopic to the diagonal path
`α × γ`, since a path in a product is homotopic to any reparametrisation of its two coordinates
(`Path.Homotopic.comp_prod_eq_prod_comp`). The action sends the `α`-edge to the orbit loop and
the `γ`-edge to `γ`, because `1` acts trivially.

Used by `QOU.Transcendental.BraidsAndKnots.ConfigurationSpace.FullRotation`: the loop rotating a
configuration of points in `ℂ` once about the origin is central in `π₁(Conf_n(ℂ)/S_n)`.

Archimedean step: T3 orbitLoop_central (a homotopy of loops built from a continuous action;
cited geometric step, no number enters).
-/

namespace QOU.Transcendental.BraidsAndKnots.ConfigurationSpace

open unitInterval

variable {G X : Type*} [TopologicalSpace G] [TopologicalSpace X] [Monoid G] [MulAction G X]

/-- The orbit loop `t ↦ α(t) • x` of a loop `α` at `1` in the acting monoid. -/
def orbitLoop [ContinuousSMul G X] (α : Path (1 : G) 1) (x : X) : Path x x where
  toFun t := α t • x
  continuous_toFun := α.continuous.smul continuous_const
  source' := by simp
  target' := by simp

/-- **The orbit loop is central.** For every loop `γ` at `x`, `orbitLoop α x ⬝ γ` and
`γ ⬝ orbitLoop α x` are homotopic rel endpoints. -/
theorem orbitLoop_central [ContinuousSMul G X] (α : Path (1 : G) 1) {x : X} (γ : Path x x) :
    ((orbitLoop α x).trans γ).Homotopic (γ.trans (orbitLoop α x)) := by
  let F : C(G × X, X) := ⟨fun p => p.1 • p.2, continuous_smul⟩
  have key : ((α.prod (Path.refl x)).trans ((Path.refl (1 : G)).prod γ)).Homotopic
      (((Path.refl (1 : G)).prod γ).trans (α.prod (Path.refl x))) := by
    suffices h : Path.Homotopic.Quotient.mk ((α.prod (Path.refl x)).trans ((Path.refl (1 : G)).prod γ))
        = Path.Homotopic.Quotient.mk (((Path.refl (1 : G)).prod γ).trans (α.prod (Path.refl x))) from
      Quotient.exact h
    rw [Path.Homotopic.Quotient.mk_trans, Path.Homotopic.Quotient.mk_trans, ← Path.Homotopic.prod_lift,
      ← Path.Homotopic.prod_lift, Path.Homotopic.comp_prod_eq_prod_comp,
      Path.Homotopic.comp_prod_eq_prod_comp, ← Path.Homotopic.Quotient.mk_trans,
      ← Path.Homotopic.Quotient.mk_trans, ← Path.Homotopic.Quotient.mk_trans, ← Path.Homotopic.Quotient.mk_trans]
    congr 1
    · exact Quotient.sound ⟨(Path.Homotopy.transRefl α).trans (Path.Homotopy.reflTrans α).symm⟩
    · exact Quotient.sound ⟨(Path.Homotopy.reflTrans γ).trans (Path.Homotopy.transRefl γ).symm⟩
  have hmap := key.map F
  rw [Path.map_trans, Path.map_trans] at hmap
  have aux : ∀ {a b : X} (h : a = b) {p q : Path a a}, p.Homotopic q →
      (p.cast h.symm h.symm).Homotopic (q.cast h.symm h.symm) := by
    intro a b h p q hpq; subst h; exact hpq
  convert aux (one_smul G x) hmap using 1 <;> ext t <;>
    simp only [Path.trans_apply, Path.cast_coe, Path.map_coe, orbitLoop, F, Path.prod_coe,
      Path.refl_apply, Function.comp_apply, ContinuousMap.coe_mk, Path.coe_mk_mk] <;>
    split_ifs <;> simp

end QOU.Transcendental.BraidsAndKnots.ConfigurationSpace
