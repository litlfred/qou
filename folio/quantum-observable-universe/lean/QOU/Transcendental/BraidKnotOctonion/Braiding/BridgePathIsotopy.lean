/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Braiding.BridgePath
import QOU.Transcendental.BraidKnotOctonion.Braiding.BridgeAngularIsotopy

set_option autoImplicit false

/-!
# The straight paths give Δ-equivalent closures

The directions `Bridge.dirPath λ θ μ Θ t` and the data `Bridge.datPath D0 D1 t` move
continuously in `t`: the perimeter parametrisation `Bridge.peri` is built from finitely many
absolute values and minima, and everything else is affine in `t`. So when the angular closed
braid is good at every `t ∈ [0, 1]`, angular isotopy (`Bridge.deltaEquiv_angVert_of_isotopy`)
joins the closures at `t = 0` and `t = 1`.

## What is a THEOREM here

* `Bridge.deltaEquiv_angVert_of_paths` — **the closures at the two ends of the straight paths
  are Δ-equivalent when the braid is good all along.**

Archimedean step: T3 Bridge.deltaEquiv_angVert_of_paths

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set

namespace Bridge

variable {n : ℕ}

/-- **The straight paths give Δ-equivalent closures.** -/
theorem deltaEquiv_angVert_of_paths (M : ℕ) (hM : 3 ≤ M) (σ : Equiv.Perm (Fin n))
    (lam θ μ Θ : ℕ → ℝ) (D0 D1 : Fin n → ℕ → ℝ × ℝ)
    (hg : ∀ t ∈ Icc (0 : ℝ) 1, AngGood M σ (dirPath lam θ μ Θ t) (datPath D0 D1 t)) :
    DeltaEquiv
      (passClosure M σ (angVert (dirPath lam θ μ Θ 0) (datPath D0 D1 0)) hM
        (hg 0 ⟨le_rfl, zero_le_one⟩).passInjective)
      (passClosure M σ (angVert (dirPath lam θ μ Θ 1) (datPath D0 D1 1)) hM
        (hg 1 ⟨zero_le_one, le_rfl⟩).passInjective) := by
  have htri : Continuous tri := by unfold tri; fun_prop
  have hperi : Continuous peri := by unfold peri; fun_prop
  have hd : ∀ k, Continuous fun t : unitInterval => dirPath lam θ μ Θ t k := by
    intro k
    unfold dirPath
    exact ((continuous_const.sub continuous_subtype_val).mul continuous_const |>.add
      (continuous_subtype_val.mul continuous_const)).smul (hperi.comp
      (((continuous_const.sub continuous_subtype_val).mul continuous_const).add
        (continuous_subtype_val.mul continuous_const)))
  have hD : ∀ p k, Continuous fun t : unitInterval => datPath D0 D1 t p k := by
    intro p k
    unfold datPath
    exact ((continuous_const.sub continuous_subtype_val).smul continuous_const).add
      (continuous_subtype_val.smul continuous_const)
  have h := deltaEquiv_angVert_of_isotopy M hM σ (fun t => dirPath lam θ μ Θ t)
    (fun t => datPath D0 D1 t) hd hD (fun t => (hg t t.2).Y) (fun t => (hg t t.2).det)
    (fun t => (hg t t.2).sec) (fun t => (hg t t.2).slab)
  simpa only [Set.Icc.coe_zero, Set.Icc.coe_one] using h

end Bridge

end QOU.MathlibExt.PL
