import Mathlib.Algebra.Ring.Basic
import Mathlib.Algebra.Group.Hom.Defs

/-!
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.

# `QOU.BraidsAndKnots.MarkovTraceKMS` — a nondegenerate trace has no nontrivial KMS dynamics

A state `φ` is KMS at inverse temperature `β` for a dynamics `σ` when
`φ(x y) = φ(y σ_{iβ}(x))`; on a finite-dimensional algebra `σ_{iβ}` is an algebra automorphism
(Bratteli–Robinson, *Operator Algebras and Quantum Statistical Mechanics 2*, §5.3). For a
**trace** the left side is also `φ(y x)`, so the condition asks `φ(y (σ_{iβ}(x) - x)) = 0` for
every `y`. When the trace is nondegenerate this forces `σ_{iβ} = id`.

## Results

* `kms_twist_eq_id`: a nondegenerate trace `τ` with `τ(x y) = τ(y α(x))` for all `x, y` has
  `α = id`, for any map `α`. So the only twist under which a nondegenerate trace is KMS is the
  trivial one.
* `gibbs_density_central`: if a trace `τ` is a density `τ(x) = t(ρ x)` against a nondegenerate
  trace `t`, then `ρ` is central. Writing `ρ = e^{-βH}` makes `H` central too, so the dynamics
  `Ad(e^{itH})` is trivial.

Applied to the Markov trace on `H_n(q)` (nondegenerate where its Gram determinant in the `T_w` basis is a
unit, bean `qou-s7z2`): no nontrivial dynamics makes it a finite-temperature
equilibrium state. Its weights `ŷ_λ` on the Wedderburn blocks are the eigenvalues of a central
density, and `β` is then a free scale: only the products `β E_λ` are fixed.
-/

namespace QOU.BraidsAndKnots.MarkovTraceKMS

variable {A R : Type*} [Ring A] [CommRing R]

/-- **A nondegenerate trace is KMS only for the trivial twist.** -/
theorem kms_twist_eq_id (τ : A →+ R) (cyc : ∀ x y, τ (x * y) = τ (y * x))
    (nd : ∀ x, (∀ y, τ (y * x) = 0) → x = 0) (α : A → A)
    (hα : ∀ x y, τ (x * y) = τ (y * α x)) (x : A) : α x = x := by
  have h : α x - x = 0 := nd _ fun y => by
    rw [mul_sub, map_sub, ← hα, cyc, sub_self]
  exact sub_eq_zero.1 h

/-- **A tracial Gibbs density is central.** -/
theorem gibbs_density_central (t : A →+ R) (cyc_t : ∀ x y, t (x * y) = t (y * x))
    (nd : ∀ x, (∀ y, t (y * x) = 0) → x = 0) (ρ : A)
    (cyc_τ : ∀ x y, t (ρ * (x * y)) = t (ρ * (y * x))) (x : A) : ρ * x = x * ρ := by
  have h : ρ * x - x * ρ = 0 := nd _ fun y => by
    have e1 : t (y * (ρ * x)) = t (ρ * (x * y)) := by rw [cyc_t, mul_assoc]
    have e2 : t (y * (x * ρ)) = t (ρ * (y * x)) := by rw [← mul_assoc, cyc_t]
    rw [mul_sub, map_sub, e1, e2, cyc_τ, sub_self]
  exact sub_eq_zero.1 h

end QOU.BraidsAndKnots.MarkovTraceKMS
