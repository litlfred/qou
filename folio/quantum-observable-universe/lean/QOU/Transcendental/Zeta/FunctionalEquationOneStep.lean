import Mathlib.NumberTheory.LSeries.RiemannZeta

/-!
# The functional equation `Λ(1 − s) = Λ(s)` from θ-inversion: an exact step count

Riemann's θ proof of `s ↦ 1 − s`, cut at its joints so that every analytic step is named.

1. **θ-inversion (T2, the one ζ-specific step).** For `x > 0`,
   `θ(1/x) = x^{1/2} θ(x)`, where `θ(x) = Σ_{n ∈ ℤ} exp(−π n² x)` is Mathlib's `evenKernel 0`.
   This is Poisson summation for the Gaussian on `ℤ ⊂ ℝ`, the self-duality of the archimedean
   place in Tate's thesis. Its Mathlib source is `HurwitzZeta.evenKernel_functional_equation`
   (`jacobiTheta₂_functional_equation`). It is the archimedean evaluation of an integer-index
   series, with the rate `θ(x) − 1 = O(x^r)` at `∞` for every `r` carried alongside.
2. **The Mellin transfer (T3, independent of ζ).** For any pair of kernels with
   `f(1/x) = ε x^k g(x)` and rapid decay up to constants, the completed Mellin transform `Λ₀` is
   entire and `Λ₀(k − s) = ε Λ₀ᵍ(s)`: Mathlib's `WeakFEPair.functional_equation₀`. Its content is
   the invariance of the Haar measure `dx/x` on `ℝ_{>0}` under `x ↦ 1/x`, together with the
   splitting at `x = 1` that makes the transform entire. It never sees `ζ`; it is the same
   theorem for every self-dual kernel. Here it is used only through `selfDual_functional_equation₀`.
3. **Assembly (algebraic).** A kernel equal to its own dual (`f = g`, `ε = 1`, `f₀ = g₀`) has a
   self-dual pair, so `Λ₀(k − s) = Λ₀(s)`; with `k = 1/2` and `s ↦ s/2` this is
   `Λ₀(1 − s) = Λ₀(s)`. The passage between `Λ₀` and `Λ = Λ₀ − 1/s − 1/(1 − s)` is a rational
   identity (`completed_one_sub_iff`).

So the answer to "one archimedean step?" is: one ζ-specific step (θ-inversion), plus one
ζ-independent measure step (the Mellin transfer), plus algebra. The Mellin transfer cannot be
dropped: the functional equation is a statement about the continuation, and the continuation is
produced by an integral over `ℝ_{>0}`; the Hasse–Sondow continuation (algebraic in `s` term by
term) does not exhibit the `s ↦ 1 − s` symmetry, which lives in the Gaussian.

The passage from `Λ` to Mathlib's asymmetric `riemannZeta_one_sub` needs Γ-reflection and
Legendre duplication in addition (`GammaReflectionCut`, `GammaDuplicationCut`); it is not
repeated here.

Not claimed: Poisson summation and the Mellin transfer are Mathlib theorems, used and named, not
re-derived. Nothing here bears on the location of the zeros; the Riemann hypothesis stays open.

Literature: Riemann (1859); Edwards, *Riemann's Zeta Function*, §1.6–1.7; Tate (1950) §2.5,
§4.2; Mathlib `NumberTheory/LSeries/AbstractFuncEq`, `HurwitzZetaEven`.
Archimedean step: T2 `theta_inversion`.

No `sorry`, no `axiom`, no empirical value.
-/

namespace QOU.Transcendental.Zeta.FunctionalEquationOneStep

open Complex HurwitzZeta

/-- **θ-inversion** (the one ζ-specific archimedean step): for `x > 0`,
`θ(1/x) = x^{1/2} θ(x)` with `θ = evenKernel 0 = Σ_{n ∈ ℤ} exp(−π n² ·)`. Poisson summation for
the Gaussian, from Mathlib's `evenKernel_functional_equation`. -/
theorem theta_inversion {x : ℝ} (hx : 0 < x) :
    evenKernel 0 (1 / x) = x ^ (1 / 2 : ℝ) * evenKernel 0 x := by
  rw [evenKernel_functional_equation 0 (1 / x), one_div_one_div, ← evenKernel_eq_cosKernel_of_zero,
    Real.div_rpow zero_le_one hx.le, Real.one_rpow, one_div_one_div]

/-- **Self-dual assembly** (the Mellin transfer used once, then algebra): a functional-equation
pair whose two kernels, constants and root number coincide is its own dual, so its completed
Mellin transform is symmetric about `k/2`: `Λ₀(k − s) = Λ₀(s)`. -/
theorem selfDual_functional_equation₀ (P : WeakFEPair ℂ) (hfg : P.f = P.g) (hε : P.ε = 1)
    (h₀ : P.f₀ = P.g₀) (s : ℂ) : P.Λ₀ (P.k - s) = P.Λ₀ s := by
  have hsymm : P.symm = P := by
    obtain ⟨f, g, k, ε, f₀, g₀, _, _, _, _, _, _, _⟩ := P
    simp only at hfg hε h₀
    subst hfg hε h₀
    simp [WeakFEPair.symm]
  have h := P.functional_equation₀ s
  rwa [hsymm, hε, one_smul] at h

/-- The θ pair, built with `θ-inversion` as its only functional-equation input: kernels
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

/-- **`Λ₀(1 − s) = Λ₀(s)` from θ-inversion.** The statement is exactly Mathlib's
`completedRiemannZeta₀_one_sub`; this proof routes it through `theta_inversion` and the self-dual
assembly only. -/
theorem completedRiemannZeta₀_one_sub' (s : ℂ) :
    completedRiemannZeta₀ (1 - s) = completedRiemannZeta₀ s := by
  have h := selfDual_functional_equation₀ thetaPair rfl rfl rfl (s / 2)
  have hk : ((thetaPair.k : ℝ) : ℂ) = 1 / 2 := by simp [thetaPair]
  -- The θ pair is Mathlib's pair for `ζ` (at `a = 0` the even and cosine kernels coincide).
  have hP : thetaPair = hurwitzEvenFEPair 0 := by
    unfold thetaPair hurwitzEvenFEPair
    congr 1 <;> simp [evenKernel_eq_cosKernel_of_zero]
  rw [hk, hP] at h
  simp only [completedRiemannZeta₀, completedHurwitzZetaEven₀]
  rw [show (1 - s) / 2 = 1 / 2 - s / 2 by ring, h]

/-- **`Λ₀` and `Λ` carry the same functional equation** (a rational identity, no analysis):
`Λ = Λ₀ − 1/s − 1/(1 − s)` and the correction is itself symmetric under `s ↦ 1 − s`. -/
theorem completed_one_sub_iff :
    (∀ s : ℂ, completedRiemannZeta₀ (1 - s) = completedRiemannZeta₀ s) ↔
      ∀ s : ℂ, completedRiemannZeta (1 - s) = completedRiemannZeta s := by
  have hc : ∀ s : ℂ, 1 / (1 - s) + 1 / (1 - (1 - s)) = 1 / s + 1 / (1 - s) := by
    intro s; rw [sub_sub_cancel]; ring
  constructor
  · intro h s
    rw [completedRiemannZeta_eq, completedRiemannZeta_eq, h, sub_sub, sub_sub, hc]
  · intro h s
    have h1 := completedRiemannZeta_eq (1 - s)
    have h2 := completedRiemannZeta_eq s
    rw [h s] at h1
    linear_combination h2 - h1 + hc s

/-- **`Λ(1 − s) = Λ(s)` from θ-inversion**, through the self-dual assembly and the rational
identity. Same statement as Mathlib's `completedRiemannZeta_one_sub`. -/
theorem completedRiemannZeta_one_sub' (s : ℂ) :
    completedRiemannZeta (1 - s) = completedRiemannZeta s :=
  completed_one_sub_iff.mp completedRiemannZeta₀_one_sub' s

end QOU.Transcendental.Zeta.FunctionalEquationOneStep
