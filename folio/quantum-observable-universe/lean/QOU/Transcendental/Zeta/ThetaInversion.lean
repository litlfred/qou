import Mathlib.NumberTheory.LSeries.RiemannZeta

/-!
# θ-inversion: the one ζ-specific archimedean step in `s ↦ 1 − s`

For `x > 0`, `θ(1/x) = x^{1/2} θ(x)`, where `θ(x) = Σ_{n ∈ ℤ} exp(−π n² x)` is Mathlib's
`evenKernel 0`. This is Poisson summation for the Gaussian on `ℤ ⊂ ℝ`, the self-duality of the
archimedean place in Tate's thesis; Mathlib source `HurwitzZeta.evenKernel_functional_equation`
(`jacobiTheta₂_functional_equation`). It is the archimedean evaluation of an integer-index series,
with the rate `θ(x) − 1 = O(x^r)` at `∞` carried by `thetaPair`.

The other analytic input of the functional equation, the Mellin transfer, is ζ-independent and
lives in `MellinSelfDual`; the passage to Mathlib's `completedRiemannZeta` is the bridge
`Bridges.Periods.ZetaFunctionalEquationTheta`.

Not claimed: Poisson summation is a Mathlib theorem, used and named, not re-derived. Nothing here
bears on the location of the zeros; the Riemann hypothesis stays open.

Literature: Riemann (1859); Edwards, *Riemann's Zeta Function*, §1.6–1.7; Tate (1950) §2.5, §4.2.
Archimedean step: T2 `theta_inversion`.

No `sorry`, no `axiom`, no empirical value.
-/

namespace QOU.Transcendental.Zeta.ThetaInversion

open Complex HurwitzZeta

/-- **θ-inversion**: for `x > 0`, `θ(1/x) = x^{1/2} θ(x)` with
`θ = evenKernel 0 = Σ_{n ∈ ℤ} exp(−π n² ·)`. Poisson summation for the Gaussian. -/
theorem theta_inversion {x : ℝ} (hx : 0 < x) :
    evenKernel 0 (1 / x) = x ^ (1 / 2 : ℝ) * evenKernel 0 x := by
  rw [evenKernel_functional_equation 0 (1 / x), one_div_one_div, ← evenKernel_eq_cosKernel_of_zero,
    Real.div_rpow zero_le_one hx.le, Real.one_rpow, one_div_one_div]

/-- The θ pair, built with `theta_inversion` as its only functional-equation input: kernels
`f = g = θ`, weight `1/2`, root number `1`, constant terms `1`. Integrability and the decay of
`θ − 1` at `∞` (the rate of the T2 step) are read off Mathlib's pair. -/
noncomputable def thetaPair : WeakFEPair ℂ where
  f := ofReal ∘ evenKernel 0
  g := ofReal ∘ evenKernel 0
  k := 1 / 2
  ε := 1
  f₀ := 1
  g₀ := 1
  hf_int := (hurwitzEvenFEPair 0).hf_int
  hg_int := (hurwitzEvenFEPair 0).hf_int
  hk := one_half_pos
  hε := one_ne_zero
  h_feq x hx := by
    simp only [Function.comp_apply, theta_inversion (Set.mem_Ioi.mp hx), ofReal_mul, one_mul,
      smul_eq_mul]
  hf_top r := by simpa [hurwitzEvenFEPair] using (hurwitzEvenFEPair 0).hf_top r
  hg_top r := by simpa [hurwitzEvenFEPair] using (hurwitzEvenFEPair 0).hf_top r

end QOU.Transcendental.Zeta.ThetaInversion
