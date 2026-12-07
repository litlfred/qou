import Mathlib.NumberTheory.LSeries.RiemannZeta
import Mathlib.NumberTheory.EulerProduct.DirichletLSeries
import Mathlib.Analysis.SpecialFunctions.Gamma.Deligne
import Mathlib.Analysis.MellinTransform
import Mathlib.RingTheory.Polynomial.Pochhammer

/-!
# The continuation of `ζ` and of `Γ` as one adelic statement over `ℚ`

Tate's thesis (1950; Cassels–Fröhlich 1967, §§2–4) reads the completed zeta function as one
zeta integral over the idèles of `ℚ`, with the standard test function
`f = f_∞ ⊗ ⊗_p 1_{ℤ_p}`, `f_∞(x) = exp(−π x²)`:

  `Z(f, s) = ∫_{𝔸^×} f(x) |x|^s d^×x = ∏_v Z_v(f_v, s) = Γ_ℝ(s) · ∏_p (1 − p^(−s))⁻¹ = Λ(s)`.

`adelic_continuation` states, place by place and then globally, everything this identity says
about continuation, in one theorem:

* **(∞) the archimedean local integral is `Γ_ℝ`.** For `0 < Re s`,
  `2 · ∫_0^∞ exp(−π x²) x^(s−1) dx = Γ_ℝ(s)` (the factor `2` is the two halves of `ℝ^×`).
* **(Γ) the archimedean continuation is algebraic.** For every `s : ℂ` and `n : ℕ`,
  `(s)_n · Γ(s + n)⁻¹ = Γ(s)⁻¹`, with `(s)_n = s (s+1) ⋯ (s+n−1)` Mathlib's `ascPochhammer`,
  and `Γ⁻¹` is entire. This holds at every `s`, poles included: the continuation of `Γ` from
  `Re s > 0` to `ℂ` is this identity in the polynomial ring and nothing else. No fraction.
* **(p) each finite local integral is a geometric series.** For a prime `p` and `0 < Re s`,
  the shells `p^k ℤ_p^×` contribute `(p^(−s))^k`; the sum `L` satisfies `(1 − p^(−s)) L = 1`.
* **(𝔸) the global product, on `Re s > 1`.** `Λ(s) = Γ_ℝ(s) ζ(s)` and the Euler product
  `∏_p (1 − p^(−s))⁻¹` converges to `ζ(s)`.
* **(ξ) continuation and functional equation, fraction-free.** The entire `Λ₀` satisfies
  `Λ₀(1 − s) = Λ₀(s)`, and off `s = 0, 1`, `s (s − 1) Λ(s) = s (s − 1) Λ₀(s) + 1`. So
  `s (s − 1) Λ(s)` extends to the entire, `s ↦ 1 − s` symmetric function
  `s (s − 1) Λ₀(s) + 1` (`= 2 ξ(s)`), with no fraction in the polar part.

**What is input, named.** The global step (ξ) is Mathlib's `completedRiemannZeta₀_one_sub` and
`differentiable_completedZeta₀`, proved there by Poisson summation for the Jacobi theta function
on `ℤ ⊂ ℝ` and the Mellin FE-pair argument (Loeffler–Stoll, *Formalizing zeta and L-functions
in Lean*, 2025). Over `ℚ` this *is* Tate's adelic Poisson summation on `𝔸/ℚ`, after strong
approximation `𝔸 = ℚ + (ℝ × ℤ̂)` and `ℚ^× \ 𝔸^× ≅ ℝ_{>0} × ℤ̂^×`; that reduction is not
formalised here (Mathlib has `AdeleRing` but no Haar measure or Fourier transform on it), and
nothing here claims it. The Euler product is `riemannZeta_eulerProduct_hasProd`.

No `[Coev E]`, no `axiom`, no `sorry`, no empirical value.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Zeta.AdelicContinuation

open Complex Polynomial Filter Topology

/-- **(Γ) Algebraic continuation of `Γ`.** For every `s : ℂ` and `n : ℕ`,
`(s)_n · Γ(s + n)⁻¹ = Γ(s)⁻¹`. Holds at the poles `s ∈ −ℕ` too, where both sides are `0`. -/
theorem pochhammer_mul_inv_Gamma (s : ℂ) (n : ℕ) :
    (ascPochhammer ℂ n).eval s * (Gamma (s + n))⁻¹ = (Gamma s)⁻¹ := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [ascPochhammer_succ_eval, Nat.cast_succ, ← add_assoc]
    by_cases h : s + n = 0
    · have hs : s = -(n : ℂ) := by linear_combination h
      rw [h, mul_zero, zero_mul, hs, Gamma_neg_nat_eq_zero, inv_zero]
    · rw [Gamma_add_one _ h, mul_inv, ← mul_assoc, mul_assoc _ (s + n), mul_inv_cancel₀ h,
        mul_one, ih]

/-- **(∞) The archimedean local zeta integral.** For `0 < Re s`,
`2 · ∫_0^∞ exp(−π x²) x^(s−1) dx = Γ_ℝ(s)`. -/
theorem two_mul_mellin_gaussian {s : ℂ} (hs : 0 < s.re) :
    2 * mellin (fun x : ℝ => ((Real.exp (-(Real.pi * x ^ 2)) : ℝ) : ℂ)) s = Gammaℝ s := by
  have hpi : (0 : ℝ) < Real.pi := Real.pi_pos
  -- `exp(−π x²) = g(x ^ 2)` on `x > 0`, with `g t = exp(−π t)`.
  have h1 : mellin (fun x : ℝ => ((Real.exp (-(Real.pi * x ^ 2)) : ℝ) : ℂ)) s
      = mellin (fun x : ℝ => ((Real.exp (-(Real.pi * x ^ (2 : ℝ))) : ℝ) : ℂ)) s := by
    simp_rw [Real.rpow_two]
  have h2 := mellin_comp_rpow (fun t : ℝ => ((Real.exp (-(Real.pi * t)) : ℝ) : ℂ)) s 2
  have h3 := mellin_comp_mul_left (fun t : ℝ => ((Real.exp (-t) : ℝ) : ℂ)) (s / 2) hpi
  have h4 : mellin (fun t : ℝ => ((Real.exp (-t) : ℝ) : ℂ)) (s / 2) = Gamma (s / 2) := by
    rw [← GammaIntegral_eq_mellin, Gamma_eq_integral (by simpa using div_pos hs two_pos)]
  rw [h1, h2]
  have e2 : ((2 : ℝ) : ℂ) = 2 := by norm_num
  rw [e2, h3, h4, Gammaℝ_def, neg_div]
  simp only [abs_two, Complex.real_smul, smul_eq_mul, Complex.ofReal_inv, Complex.ofReal_ofNat]
  ring

/-- **(p) The finite local zeta integral at a prime `p`.** For `0 < Re s` the shell sum
`Σ_k (p^(−s))^k` converges to some `L` with `(1 − p^(−s)) L = 1`. -/
theorem local_factor_geometric {p : ℕ} (hp : p.Prime) {s : ℂ} (hs : 0 < s.re) :
    ∃ L : ℂ, HasSum (fun k : ℕ => ((p : ℂ) ^ (-s)) ^ k) L ∧ (1 - (p : ℂ) ^ (-s)) * L = 1 := by
  have hlt : ‖(p : ℂ) ^ (-s)‖ < 1 := by
    have hp1 : (1 : ℝ) < p := by exact_mod_cast hp.one_lt
    rw [Complex.norm_natCast_cpow_of_pos hp.pos, Complex.neg_re]
    exact Real.rpow_lt_one_of_one_lt_of_neg hp1 (by linarith)
  refine ⟨(1 - (p : ℂ) ^ (-s))⁻¹, hasSum_geometric_of_norm_lt_one hlt, ?_⟩
  have hne : (1 : ℂ) - (p : ℂ) ^ (-s) ≠ 0 := by
    intro h
    have : (p : ℂ) ^ (-s) = 1 := by linear_combination -h
    rw [this, norm_one] at hlt
    exact lt_irrefl _ hlt
  exact mul_inv_cancel₀ hne

/-- **The continuation of `ζ` and of `Γ` as one adelic statement over `ℚ`.**
Place `∞`: the local integral is `Γ_ℝ`, and `Γ⁻¹` is entire with the algebraic shift
`(s)_n Γ(s+n)⁻¹ = Γ(s)⁻¹` for every `s`. Places `p`: geometric local factors. Globally on
`Re s > 1`: `Λ = Γ_ℝ ζ` with the Euler product. Everywhere: `Λ₀` entire and `s ↦ 1 − s`
symmetric, and `s (s−1) Λ = s (s−1) Λ₀ + 1` off `0, 1`. -/
theorem adelic_continuation :
    -- (∞) archimedean local integral
    (∀ s : ℂ, 0 < s.re →
      2 * mellin (fun x : ℝ => ((Real.exp (-(Real.pi * x ^ 2)) : ℝ) : ℂ)) s = Gammaℝ s) ∧
    -- (Γ) algebraic continuation of `Γ`
    (Differentiable ℂ fun s : ℂ => (Gamma s)⁻¹) ∧
    (∀ (s : ℂ) (n : ℕ), (ascPochhammer ℂ n).eval s * (Gamma (s + n))⁻¹ = (Gamma s)⁻¹) ∧
    -- (p) finite local integrals
    (∀ p : ℕ, p.Prime → ∀ s : ℂ, 0 < s.re →
      ∃ L : ℂ, HasSum (fun k : ℕ => ((p : ℂ) ^ (-s)) ^ k) L ∧ (1 - (p : ℂ) ^ (-s)) * L = 1) ∧
    -- (𝔸) the global product on `Re s > 1`
    (∀ s : ℂ, 1 < s.re →
      completedRiemannZeta s = Gammaℝ s * riemannZeta s ∧
      HasProd (fun p : Nat.Primes => (1 - (p : ℂ) ^ (-s))⁻¹) (riemannZeta s)) ∧
    -- (ξ) continuation and functional equation, fraction-free
    (Differentiable ℂ completedRiemannZeta₀) ∧
    (∀ s : ℂ, completedRiemannZeta₀ (1 - s) = completedRiemannZeta₀ s) ∧
    (∀ s : ℂ, s ≠ 0 → s ≠ 1 →
      s * (s - 1) * completedRiemannZeta s = s * (s - 1) * completedRiemannZeta₀ s + 1) := by
  refine ⟨fun s hs => two_mul_mellin_gaussian hs, differentiable_one_div_Gamma,
    pochhammer_mul_inv_Gamma,
    fun p hp s hs => local_factor_geometric hp hs, fun s hs => ⟨?_, ?_⟩,
    differentiable_completedZeta₀, completedRiemannZeta₀_one_sub, fun s hs0 hs1 => ?_⟩
  · have h0 : s ≠ 0 := by rintro rfl; simp at hs; linarith
    rw [riemannZeta_def_of_ne_zero h0, mul_div_cancel₀ _
      (Gammaℝ_ne_zero_of_re_pos (by linarith))]
  · exact riemannZeta_eulerProduct_hasProd hs
  · have h1 : (1 : ℂ) - s ≠ 0 := sub_ne_zero.mpr (Ne.symm hs1)
    rw [completedRiemannZeta_eq]
    field_simp
    ring

end QOU.Transcendental.Zeta.AdelicContinuation
