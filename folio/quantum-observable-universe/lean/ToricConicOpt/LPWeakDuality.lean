import MathlibContrib.ConicOptimization.LPWeakDuality

/-!
# `ToricConicOpt.LPWeakDuality` (import shim)

This module moved to `MathlibContrib.ConicOptimization.LPWeakDuality` in the `MathlibContrib` package of
litlfred/mathlib4 (epic qou-tcvs). This module re-exports it, so existing
`import ToricConicOpt.LPWeakDuality` lines keep working.
-/

namespace QOU.Optimization
open scoped BigOperators
variable {m n : ℕ} {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
/-- **`thm:lp-weak-duality-ordered-ring`, every item.** Over a linearly ordered commutative ring,
for a primal-feasible `x` and a dual-feasible `λ`: `aᵀλ ≤ cᵀx`; the duality gap `cᵀx − aᵀλ` is
non-negative; and if the two objectives are equal, then `x` minimises the primal program and `λ`
maximises the dual program. -/
theorem lp_weak_duality_every_item
    {A : Fin m → Fin n → R} {a : Fin m → R} {c : Fin n → R}
    {x : Fin n → R} {l : Fin m → R}
    (hp : PrimalFeasible A a x) (hd : DualFeasible A c l) :
    ∑ i, a i * l i ≤ ∑ j, c j * x j ∧
    0 ≤ ∑ j, c j * x j - ∑ i, a i * l i ∧
    (∑ i, a i * l i = ∑ j, c j * x j →
      (∀ y, PrimalFeasible A a y → ∑ j, c j * x j ≤ ∑ j, c j * y j) ∧
      ∀ k, DualFeasible A c k → ∑ i, a i * k i ≤ ∑ i, a i * l i) :=
  ⟨lp_weak_duality hp hd, sub_nonneg.2 (lp_weak_duality hp hd), fun h =>
    ⟨fun _ hy => h ▸ lp_weak_duality hy hd, fun _ hk => h ▸ lp_weak_duality hp hk⟩⟩

end QOU.Optimization

