import Mathlib.NumberTheory.JacobiSum.Basic
import MathlibExt.HasseDavenportTwo
import MathlibExt.HasseDavenportComplex
import MathlibExt.HasseDavenportCharTwo

/-!
# The Hasse–Davenport product formula: the named statement and its reduction to orders `≥ 3`

Purely algebraic (finite fields, multiplicative and additive characters, Gauss sums); moved
out of `QOU.Transcendental.Zeta.GammaGaussSpectralDual` by the per-theorem strangler, with
declaration names and namespace unchanged. The spectral-dual reading (Gauss's multiplication
formula for `Γ`) stays in that module.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Zeta.GammaGaussSpectralDual

open Complex

section Spectral

variable {F : Type*} [Field F] [Fintype F]

variable (F) in
/-- **Hasse–Davenport product formula (cited theorem, Mathlib gap).** For `ρ` of exact order
`n` and `χ` with `χ ρ^j ≠ 1` for all `j < n`:
`∏_{j<n} g(χ ρ^j) = χ(n)^{-n} · g(χ^n) · ∏_{1 ≤ j < n} g(ρ^j)`
(Mathlib's Gauss sum of the trivial character is `g(1) = -1` for primitive `ψ`; the classical
statement has a factor `-1` and includes `j = 0` on the right, and the two cancel). Hasse–Davenport (1934). The spectral dual of Gauss's
multiplication formula for `Γ`. -/
def HasseDavenportProduct : Prop :=
  ∀ (n : ℕ) (ρ χ : MulChar F ℂ) (ψ : AddChar F ℂ), 0 < n → orderOf ρ = n → ψ.IsPrimitive →
    (∀ j < n, χ * ρ ^ j ≠ 1) →
    ∏ j ∈ Finset.range n, gaussSum (χ * ρ ^ j) ψ =
      (χ⁻¹ (n : F)) ^ n * gaussSum (χ ^ n) ψ * ∏ j ∈ Finset.Ico 1 n, gaussSum (ρ ^ j) ψ

/-- **Hasse–Davenport, order two (proved).** The `n = 2` case of `HasseDavenportProduct`, the
spectral twin of Legendre's duplication formula: `g(χ) g(χρ) = χ(2)^{-2} g(χ²) g(ρ)` for the
quadratic character `ρ`. Proved in `MathlibExt.HasseDavenportTwo` over any domain; here over
`ℂ`. -/
theorem hasseDavenportProduct_two (ρ χ : MulChar F ℂ)
    (ψ : AddChar F ℂ) (hρ : orderOf ρ = 2) (hψ : ψ.IsPrimitive) (h : ∀ j < 2, χ * ρ ^ j ≠ 1) :
    ∏ j ∈ Finset.range 2, gaussSum (χ * ρ ^ j) ψ =
      (χ⁻¹ ((2 : ℕ) : F)) ^ 2 * gaussSum (χ ^ 2) ψ * ∏ j ∈ Finset.Ico 1 2, gaussSum (ρ ^ j) ψ := by
  classical
  have h0 : χ ≠ 1 := by simpa using h 0 (by norm_num)
  have h1 : χ * ρ ≠ 1 := by simpa using h 1 (by norm_num)
  have hq : (Fintype.card F : ℂ) ≠ 0 := Nat.cast_ne_zero.mpr Fintype.card_ne_zero
  simp only [Finset.prod_range_succ, Finset.prod_range_zero, one_mul, pow_zero, mul_one,
    pow_one, Nat.Ico_succ_singleton, Finset.prod_singleton]
  rw [HasseDavenport.gaussSum_mul_gaussSum_of_orderOf_eq_two hρ h0 h1 hψ hq]
  norm_num

/-- **Hasse–Davenport, order one (trivial).** -/
theorem hasseDavenportProduct_one (ρ χ : MulChar F ℂ)
    (ψ : AddChar F ℂ) :
    ∏ j ∈ Finset.range 1, gaussSum (χ * ρ ^ j) ψ =
      (χ⁻¹ ((1 : ℕ) : F)) ^ 1 * gaussSum (χ ^ 1) ψ * ∏ j ∈ Finset.Ico 1 1, gaussSum (ρ ^ j) ψ := by
  simp

/-- **Reduction to orders `n ≥ 3`.** Since the cases `n = 1, 2` are proved, the named
`HasseDavenportProduct` follows from its instances of order at least three. -/
theorem hasseDavenportProduct_of_three_le
    (h : ∀ (n : ℕ) (ρ χ : MulChar F ℂ) (ψ : AddChar F ℂ), 3 ≤ n → orderOf ρ = n →
      ψ.IsPrimitive → (∀ j < n, χ * ρ ^ j ≠ 1) →
      ∏ j ∈ Finset.range n, gaussSum (χ * ρ ^ j) ψ =
        (χ⁻¹ (n : F)) ^ n * gaussSum (χ ^ n) ψ * ∏ j ∈ Finset.Ico 1 n, gaussSum (ρ ^ j) ψ) :
    HasseDavenportProduct F := by
  intro n ρ χ ψ hn hρ hψ hχ
  rcases (show n = 1 ∨ n = 2 ∨ 3 ≤ n by omega) with rfl | rfl | h3
  · exact hasseDavenportProduct_one ρ χ ψ
  · exact hasseDavenportProduct_two ρ χ ψ hρ hψ hχ
  · exact h n ρ χ ψ h3 hρ hψ hχ

/-- **Hasse–Davenport product formula, odd characteristic (proved).** Proved in
`MathlibExt.HasseDavenportComplex` from Stickelberger's congruence: the two sides agree up to a
root of unity that is `1` modulo a prime above `p` and lies in a cyclotomic field of degree too
small to contain a nontrivial `p`-power root of unity. -/
theorem hasseDavenportProduct_of_ringChar_ne_two (hp : ringChar F ≠ 2) :
    HasseDavenportProduct F :=
  fun _ ρ χ ψ _ hρ hψ hχ => HasseDavenport.hasseDavenport_complex hp χ ρ ψ hρ hψ hχ

/-- **Hasse–Davenport product formula (proved), every finite field.** Odd characteristic is
`hasseDavenportProduct_of_ringChar_ne_two`; characteristic two is proved in
`MathlibExt.HasseDavenportCharTwo` in the Witt vectors `𝕎 F`, where the ratio of the two sides is a
root of unity congruent to `1` modulo `4`. -/
theorem hasseDavenportProduct : HasseDavenportProduct F :=
  fun _ ρ χ ψ _ hρ hψ hχ => HasseDavenport.hasseDavenport_complex_all χ ρ ψ hρ hψ hχ

end Spectral

end QOU.Transcendental.Zeta.GammaGaussSpectralDual
