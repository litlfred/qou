import QOU.Transcendental.Zeta.ThetaInversion

/-!
# The Mellin transfer for a self-dual kernel (ζ-independent)

For any pair of kernels with `f(1/x) = ε x^k g(x)` and rapid decay up to constants, the completed
Mellin transform `Λ₀` is entire and `Λ₀(k − s) = ε Λ₀ᵍ(s)`: Mathlib's
`WeakFEPair.functional_equation₀`. Its content is the invariance of the Haar measure `dx/x` on
`ℝ_{>0}` under `x ↦ 1/x`, with the splitting at `x = 1` that makes the transform entire. It never
sees ζ. A kernel equal to its own dual gives `Λ₀(k − s) = Λ₀(s)`. The theorem below states this
for the θ pair of `ThetaInversion`; its proof uses only `f = g`, `ε = 1`, `f₀ = g₀`, so it is the
same argument for every self-dual kernel.

This is the second analytic step of `s ↦ 1 − s` (the first is `ThetaInversion`). It cannot be
dropped: the functional equation is a statement about the continuation, and the continuation is
produced by an integral over `ℝ_{>0}`.

Not claimed: the Mellin transfer is a Mathlib theorem, used and named, not re-derived.

Literature: Tate (1950) §4.2; Mathlib `NumberTheory/LSeries/AbstractFuncEq`.
Archimedean step: T3 `thetaPair_functional_equation₀`.

No `sorry`, no `axiom`, no empirical value.
-/

namespace QOU.Transcendental.Zeta.MellinSelfDual

open QOU.Transcendental.Zeta.ThetaInversion

/-- **Self-dual Mellin transfer for θ**: the θ pair is its own dual (same kernel, root number `1`,
same constant), so its completed Mellin transform is symmetric about `k/2 = 1/4`:
`Λ₀(k − s) = Λ₀(s)`. The proof is `WeakFEPair.functional_equation₀` plus `P.symm = P`. -/
theorem thetaPair_functional_equation₀ (s : ℂ) :
    thetaPair.Λ₀ (thetaPair.k - s) = thetaPair.Λ₀ s := by
  have hsymm : thetaPair.symm = thetaPair := by
    simp [WeakFEPair.symm, thetaPair]
  have h := thetaPair.functional_equation₀ s
  rwa [hsymm, show thetaPair.ε = 1 from rfl, one_smul] at h

end QOU.Transcendental.Zeta.MellinSelfDual
