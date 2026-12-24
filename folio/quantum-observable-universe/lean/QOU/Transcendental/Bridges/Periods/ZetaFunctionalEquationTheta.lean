import Mathlib.NumberTheory.LSeries.RiemannZeta
import QOU.Core.OneSubSymmetry
import QOU.Transcendental.Zeta.ThetaInversion
import QOU.Transcendental.Zeta.MellinSelfDual

/-!
# QOU.Transcendental.Bridges.Periods.ZetaFunctionalEquationTheta — `Λ(1 − s) = Λ(s)` from θ-inversion

Riemann's θ proof of `s ↦ 1 − s`, cut at its joints so that every analytic step has its own
module and every other step is algebra. This bridge only identifies the θ pair with Mathlib's
`hurwitzEvenFEPair 0` and carries the symmetry to Mathlib's name `completedRiemannZeta`.

1. **θ-inversion (T2, the one ζ-specific step).** `ThetaInversion.theta_inversion`:
   `θ(1/x) = x^{1/2} θ(x)`, Poisson summation for the Gaussian.
2. **The Mellin transfer (T3, independent of ζ).** `MellinSelfDual.thetaPair_functional_equation₀`:
   a self-dual kernel has `Λ₀(k − s) = Λ₀(s)`. Haar measure `dx/x` is invariant under `x ↦ 1/x`.
3. **Assembly (algebraic).** With `k = 1/2` and `s ↦ s/2` the θ pair gives `Λ₀(1 − s) = Λ₀(s)`;
   the passage to `Λ = Λ₀ − 1/s − 1/(1 − s)` is `Core.OneSubSymmetry.one_sub_symm_iff_of_sub`,
   over any ring, because the correction is itself symmetric.

So the answer to "one archimedean step?" is: one ζ-specific step (θ-inversion), plus one
ζ-independent measure step (the Mellin transfer), plus algebra. The Hasse–Sondow continuation
(algebraic in `s` term by term) does not exhibit the symmetry, which lives in the Gaussian.

The passage from `Λ` to Mathlib's asymmetric `riemannZeta_one_sub` needs Γ-reflection and
Legendre duplication in addition (`GammaReflectionCut`, `GammaDuplicationCut`).

Not claimed: nothing here bears on the location of the zeros; the Riemann hypothesis stays open.

Literature: Riemann (1859); Edwards, *Riemann's Zeta Function*, §1.6–1.7; Tate (1950) §2.5, §4.2.
Archimedean step: T3 `completedRiemannZeta_one_sub'` (the Mathlib-name bridge; its T2 and T3
inputs are `ThetaInversion` and `MellinSelfDual`, and it adds no analytic step of its own).

No `sorry`, no `axiom`, no empirical value.
-/

namespace QOU.Transcendental.Bridges.Periods.ZetaFunctionalEquationTheta

open Complex HurwitzZeta QOU.Transcendental.Zeta.ThetaInversion
  QOU.Transcendental.Zeta.MellinSelfDual

/-- **`Λ(1 − s) = Λ(s)` from θ-inversion**, through the θ pair's self-dual Mellin transfer and the
ring-level symmetry lemma. Same statement as Mathlib's `completedRiemannZeta_one_sub`. -/
theorem completedRiemannZeta_one_sub' (s : ℂ) :
    completedRiemannZeta (1 - s) = completedRiemannZeta s := by
  -- Step 1+2: `Λ₀(1 − s) = Λ₀(s)` from the θ pair.
  have h₀ : ∀ s : ℂ, completedRiemannZeta₀ (1 - s) = completedRiemannZeta₀ s := by
    intro s
    have h := thetaPair_functional_equation₀ (s / 2)
    have hk : ((thetaPair.k : ℝ) : ℂ) = 1 / 2 := by simp [thetaPair]
    -- The θ pair is Mathlib's pair for `ζ` (at `a = 0` the even and cosine kernels coincide).
    have hP : thetaPair = hurwitzEvenFEPair 0 := by
      unfold thetaPair hurwitzEvenFEPair
      congr 1 <;> simp [evenKernel_eq_cosKernel_of_zero]
    rw [hk, hP] at h
    simp only [completedRiemannZeta₀, completedHurwitzZetaEven₀]
    rw [show (1 - s) / 2 = 1 / 2 - s / 2 by ring, h]
  -- Step 3: the symmetric correction `1/s + 1/(1 − s)`.
  refine (QOU.Core.OneSubSymmetry.one_sub_symm_iff_of_sub (c := fun s : ℂ => 1 / s + 1 / (1 - s))
    (fun s => by rw [completedRiemannZeta_eq, sub_sub]) (fun s => ?_)).mp h₀ s
  simp only [sub_sub_cancel]; ring

end QOU.Transcendental.Bridges.Periods.ZetaFunctionalEquationTheta
