import Mathlib.Analysis.SpecialFunctions.Gamma.Beta
import Mathlib.RingTheory.Algebraic.Integral
import Mathlib.NumberTheory.JacobiSum.Basic
import MathlibExt.BetaSystem
import MathlibExt.HasseDavenportTwo

/-!
# Rohrlich–Lang in spectral-dual form: `Γ` monomials against Gauss monomials

Archimedean step: T2 `QOU.Transcendental.Zeta.GammaGaussSpectralDual.gamma_pow_eq_prod_beta`
(Euler's Beta integral, Mathlib `Complex.Gamma_mul_Gamma_eq_betaIntegral`) and
T2 `QOU.Transcendental.Zeta.GammaGaussSpectralDual.deligneKoblitzOgusAt_reflection`
(Euler reflection, Mathlib `Real.Gamma_mul_Gamma_one_sub`).

## The pairing

For a level `N`, the Fermat curve `x^N + y^N = 1` carries, for each exponent vector, a motive
whose period over `ℂ` is a Beta / `Γ` monomial at rationals with denominator `N`, and whose
Frobenius eigenvalue at a prime `p ≡ 1 (mod N)` is the matching Jacobi / Gauss monomial
(Weil 1952). A monomial is recorded by `m : ℚ →₀ ℤ` (`BetaSystem.Monomial`); its
*weight* `w_m(t) = Σ_a m(a) ⟨t a⟩` is the Hodge type on the period side and the Stickelberger
exponent on the spectral side.

* **Spectral side (known).** The Gauss monomial is a root of unity times `q^w` exactly when `m`
  is balanced, i.e. `w_m` is constant on the units mod `N`. This is Stickelberger's theorem
  read through the Koblitz–Ogus criterion. Here it is the cited class
  `StickelbergerTateType`.
* **Period side, one direction (known).** If `m` is balanced, the `Γ` monomial is algebraic
  times `π^w` (Deligne, absolute Hodge cycles on Fermat varieties; Koblitz–Ogus). Here it is the
  cited class `DeligneKoblitzOgus`, and its reflection instance is *proved*:
  `deligneKoblitzOgusAt_reflection`.
* **Period side, other direction (open).** If the `Γ` monomial is algebraic times a rational
  power of `π`, then `m` is balanced. This follows from Rohrlich's conjecture (every
  multiplicative relation among `Γ` values at rationals, `π` and algebraic numbers comes from the
  standard relations) because the standard relations are balanced (Koblitz–Ogus); the
  reflection case is `BetaSystem.isBalanced_reflection`. Here it is the named
  conjecture `RohrlichBalancedForm`, with no instance.

So in dual form Rohrlich–Lang reads: *a `Γ` monomial is a period of Tate type exactly when the
matching Gauss monomial is a Frobenius eigenvalue of Tate type.* The spectral half is a
theorem; the period half is the conjecture.

The shared algebra is proved on both sides: `gamma_pow_eq_prod_beta` here and
`GaussSumSpectralDual.gauss_pow_eq_prod_jacobi` are both instances of
`BetaSystem.pow_eq_prod_mul`.

The multiplication relations are the named `HasseDavenportProduct` (spectral side, a theorem of
Hasse–Davenport 1934, not yet in Mathlib); the `Γ` side is Gauss's multiplication formula.
Its cases `n = 1` and `n = 2` (the twin of Legendre duplication) are proved here
(`hasseDavenportProduct_two`, from `MathlibExt.HasseDavenportTwo`), so the named statement
reduces to orders `n ≥ 3` (`hasseDavenportProduct_of_three_le`).
-/

namespace QOU.Transcendental.Zeta.GammaGaussSpectralDual

open BetaSystem Complex

/-! ## The Beta law and its telescoping on the period side -/

/-- **Telescoping on the period side**, as an instance of the abstract Beta system:
`Γ(a)^n = (∏_{k=1}^{n-1} B(a, k a)) · Γ(n a)` for `Re a > 0`. -/
theorem gamma_pow_eq_prod_beta (a : ℂ) (ha : 0 < a.re) (n : ℕ) (hn : 1 ≤ n) :
    Gamma a ^ n = (∏ k ∈ Finset.Ico 1 n, betaIntegral a (k • a)) * Gamma (n • a) := by
  refine pow_eq_prod_mul Gamma a (fun k => betaIntegral a (k • a)) n hn (fun k hk _ => ?_)
  have hk' : 0 < (k • a).re := by
    rw [nsmul_eq_mul, mul_re]; simp only [natCast_re, natCast_im, zero_mul, sub_zero]
    exact mul_pos (by exact_mod_cast hk) ha
  rw [Gamma_mul_Gamma_eq_betaIntegral ha hk', succ_nsmul', mul_comm]

/-! ## Monomials and the two sides -/

/-- The **`Γ` monomial** `∏_a Γ(⟨a⟩)^{m(a)}` (real, arguments reduced to `[0, 1)`). -/
noncomputable def gammaMonomial (m : Monomial) : ℝ :=
  m.prod fun a k => Real.Gamma ((Int.fract a : ℚ) : ℝ) ^ k

/-- The monomial lives at **level `N`**: every argument is `r / N` with `N ∤ r`. -/
def IsLevel (N : ℕ) (m : Monomial) : Prop :=
  ∀ a ∈ m.support, ∃ r : ℤ, a = (r : ℚ) / N ∧ ¬ (N : ℤ) ∣ r

/-- The `Γ` monomial is **of Tate type with weight `w`**: `π^{-w} ∏ Γ(⟨a⟩)^{m(a)}` is algebraic. -/
def GammaTateType (m : Monomial) (w : ℚ) : Prop :=
  IsAlgebraic ℚ (((gammaMonomial m / Real.pi ^ ((w : ℚ) : ℝ) : ℝ)) : ℂ)

/-- **Deligne / Koblitz–Ogus (cited theorem).** A balanced monomial at level `N` is of Tate type,
with weight its constant weight `w_m(1)`. Deligne, *Hodge cycles on abelian varieties*
(LNM 900, 1982), via Koblitz–Ogus (1979). Not formalised: it needs absolute Hodge cycles. -/
class DeligneKoblitzOgus : Prop where
  tate_of_balanced : ∀ (N : ℕ) (m : Monomial), 0 < N → IsLevel N m → IsBalanced N m →
    GammaTateType m (weight m 1)

/-- **Rohrlich's conjecture in balanced form (named conjecture, open).** If a `Γ` monomial at
level `N` is algebraic times a rational power of `π`, then the monomial is balanced. It follows
from Rohrlich's conjecture on relations among `Γ` values (Lang 1978), since the standard
relations are balanced. No instance. -/
class RohrlichBalancedForm : Prop where
  balanced_of_tate : ∀ (N : ℕ) (m : Monomial), 0 < N → IsLevel N m →
    (∃ w : ℚ, GammaTateType m w) → IsBalanced N m

/-! ## The proved instance: reflection -/

/-- `e^{iπq}` is a root of unity for rational `q`, hence algebraic. -/
theorem isAlgebraic_exp_pi_rat (q : ℚ) :
    IsAlgebraic ℚ (Complex.exp (Real.pi * q * Complex.I)) := by
  set z := Complex.exp (Real.pi * q * Complex.I)
  have hd : 0 < 2 * q.den := by positivity
  have hz : z ^ (2 * q.den) = 1 := by
    rw [← Complex.exp_nat_mul]
    have : ((2 * q.den : ℕ) : ℂ) * (Real.pi * q * Complex.I) =
        (q.num : ℂ) * (2 * Real.pi * Complex.I) := by
      have hq : (q : ℂ) = (q.num : ℂ) / (q.den : ℂ) := by
        rw [← Rat.cast_intCast, ← Rat.cast_natCast, ← Rat.cast_div, Rat.num_div_den]
      have hden : (q.den : ℂ) ≠ 0 := by exact_mod_cast q.den_ne_zero
      rw [hq]; push_cast; field_simp
    rw [this, Complex.exp_int_mul_two_pi_mul_I]
  exact ⟨Polynomial.X ^ (2 * q.den) - Polynomial.C 1, Polynomial.X_pow_sub_C_ne_zero hd 1,
    by simp [hz]⟩

/-- `sin(π q)` is algebraic for rational `q`. -/
theorem isAlgebraic_sin_pi_rat (q : ℚ) : IsAlgebraic ℚ ((Real.sin (Real.pi * q) : ℝ) : ℂ) := by
  have hI : IsAlgebraic ℚ Complex.I :=
    ⟨Polynomial.X ^ 2 + Polynomial.C 1,
      (Polynomial.monic_X_pow_add_C (1 : ℚ) two_ne_zero).ne_zero, by simp⟩
  have hz := isAlgebraic_exp_pi_rat q
  have hzi : IsAlgebraic ℚ (Complex.exp (Real.pi * q * Complex.I))⁻¹ :=
    (IsAlgebraic.inv_iff).mpr hz
  have h2 : IsAlgebraic ℚ (2 : ℂ) := by
    simpa using isAlgebraic_algebraMap (R := ℚ) (A := ℂ) 2
  have hsin : ((Real.sin (Real.pi * q) : ℝ) : ℂ) =
      ((Complex.exp (Real.pi * q * Complex.I))⁻¹ - Complex.exp (Real.pi * q * Complex.I)) *
        Complex.I * (2 : ℂ)⁻¹ := by
    rw [Complex.ofReal_sin, Complex.sin, ← Complex.exp_neg]; push_cast; ring_nf
  rw [hsin]
  exact ((hzi.sub hz).mul hI).mul ((IsAlgebraic.inv_iff).mpr h2)

/-- **The reflection instance of Deligne / Koblitz–Ogus, proved.** For `a = r / N` with
`N ∤ r`, the monomial `[a] + [-a]` is of Tate type with its weight `1`:
`π^{-1} Γ(⟨a⟩) Γ(⟨-a⟩) = 1 / sin(π ⟨a⟩)` is algebraic. -/
theorem deligneKoblitzOgusAt_reflection {N : ℕ} (hN : 0 < N) {r : ℤ} (hr : ¬ (N : ℤ) ∣ r) :
    GammaTateType (Finsupp.single ((r : ℚ) / N) 1 + Finsupp.single (-((r : ℚ) / N)) 1)
      (weight (Finsupp.single ((r : ℚ) / N) 1 + Finsupp.single (-((r : ℚ) / N)) 1) 1) := by
  set x : ℚ := (r : ℚ) / N
  have hfx : Int.fract x ≠ 0 := by
    simpa [x] using fract_mul_ne_zero hN hr (t := 1) isCoprime_one_left
  have hne : x ≠ -x := by
    intro h; apply hfx
    have : x = 0 := by linarith
    simp [this]
  rw [weight_reflection hN hr isCoprime_one_left]
  unfold GammaTateType gammaMonomial
  have hG : ∀ y : ℚ, Int.fract y ≠ 0 → Real.Gamma ((Int.fract y : ℚ) : ℝ) ≠ 0 := by
    intro y hy
    refine (Real.Gamma_pos_of_pos ?_).ne'
    exact_mod_cast lt_of_le_of_ne (Int.fract_nonneg y) (Ne.symm hy)
  have hfnx : Int.fract (-x) ≠ 0 := by
    rw [Int.fract_neg hfx]; linarith [Int.fract_lt_one x]
  rw [Finsupp.prod_add_index (fun a _ => by simp) (fun a ha b₁ b₂ => by
      have ha' : a = x ∨ a = -x := by
        rcases Finset.mem_union.mp ha with h | h
        · left; simpa using Finsupp.support_single_subset h
        · right; simpa using Finsupp.support_single_subset h
      rcases ha' with rfl | rfl
      · exact zpow_add₀ (hG _ hfx) _ _
      · exact zpow_add₀ (hG _ hfnx) _ _)]
  rw [Finsupp.prod_single_index (by simp), Finsupp.prod_single_index (by simp)]
  simp only [zpow_one]
  have hrefl : Real.Gamma ((Int.fract x : ℚ) : ℝ) * Real.Gamma ((Int.fract (-x) : ℚ) : ℝ) =
      Real.pi / Real.sin (Real.pi * ((Int.fract x : ℚ) : ℝ)) := by
    rw [Int.fract_neg hfx]
    have : (((1 - Int.fract x : ℚ)) : ℝ) = 1 - ((Int.fract x : ℚ) : ℝ) := by push_cast; ring
    rw [this, Real.Gamma_mul_Gamma_one_sub]
  rw [hrefl]
  have hpi : Real.pi ≠ 0 := Real.pi_ne_zero
  have : Real.pi / Real.sin (Real.pi * ((Int.fract x : ℚ) : ℝ)) / Real.pi ^ ((1 : ℚ) : ℝ) =
      (Real.sin (Real.pi * ((Int.fract x : ℚ) : ℝ)))⁻¹ := by
    rw [Rat.cast_one, Real.rpow_one]; field_simp
  rw [this, Complex.ofReal_inv]
  exact (IsAlgebraic.inv_iff).mpr (isAlgebraic_sin_pi_rat _)

/-! ## The spectral side -/

section Spectral

variable {F : Type*} [Field F] [Fintype F]

/-- The character exponent attached to an argument `a = r / N`: `r mod N`. -/
noncomputable def charIndex (N : ℕ) (a : ℚ) : ℕ := Int.toNat (⌊(N : ℚ) * a⌋ % (N : ℤ))

/-- The **Gauss monomial** `∏_a g(χ^{r_a}, ψ)^{m(a)}` attached to `m` at level `N`. -/
noncomputable def gaussMonomial (N : ℕ) (χ : MulChar F ℂ) (ψ : AddChar F ℂ) (m : Monomial) : ℂ :=
  m.prod fun a k => gaussSum (χ ^ charIndex N a) ψ ^ k

/-- The Gauss monomial is **of Tate type with weight `w`**: a root of unity times `q^w`. -/
def GaussTateType (N : ℕ) (χ : MulChar F ℂ) (ψ : AddChar F ℂ) (m : Monomial) (w : ℚ) : Prop :=
  ∃ ζ : ℂ, (∃ n : ℕ, 0 < n ∧ ζ ^ n = 1) ∧
    gaussMonomial N χ ψ m = ζ * (Fintype.card F : ℂ) ^ ((w : ℚ) : ℂ)

/-- **Stickelberger, Tate-type form (cited theorem).** For `χ` of exact order `N` on `𝔽_q`
(so `q ≡ 1 mod N`) and `ψ` primitive, a level-`N` Gauss monomial is a root of unity times
`q^{w_m(1)}` exactly when `m` is balanced. Stickelberger (1890) factors the Gauss sums into prime
ideals with exponents `⟨t a⟩`; Koblitz–Ogus read the balance condition off it. Not formalised:
Mathlib has no Stickelberger theorem. -/
class StickelbergerTateType : Prop where
  tate_iff_balanced : ∀ (F : Type) [Field F] [Fintype F] (N : ℕ) (χ : MulChar F ℂ)
    (ψ : AddChar F ℂ), 0 < N → orderOf χ = N → ψ.IsPrimitive → ∀ m : Monomial, IsLevel N m →
    (GaussTateType N χ ψ m (weight m 1) ↔ IsBalanced N m)

/-- **Hasse–Davenport product formula (cited theorem, Mathlib gap).** For `ρ` of exact order
`n` and `χ` with `χ ρ^j ≠ 1` for all `j < n`:
`∏_{j<n} g(χ ρ^j) = χ(n)^{-n} · g(χ^n) · ∏_{1 ≤ j < n} g(ρ^j)`
(Mathlib's Gauss sum of the trivial character is `g(1) = -1` for primitive `ψ`; the classical
statement has a factor `-1` and includes `j = 0` on the right, and the two cancel). Hasse–Davenport (1934). The spectral dual of Gauss's
multiplication formula for `Γ`. -/
def HasseDavenportProduct (F : Type*) [Field F] [Fintype F] : Prop :=
  ∀ (n : ℕ) (ρ χ : MulChar F ℂ) (ψ : AddChar F ℂ), 0 < n → orderOf ρ = n → ψ.IsPrimitive →
    (∀ j < n, χ * ρ ^ j ≠ 1) →
    ∏ j ∈ Finset.range n, gaussSum (χ * ρ ^ j) ψ =
      (χ⁻¹ (n : F)) ^ n * gaussSum (χ ^ n) ψ * ∏ j ∈ Finset.Ico 1 n, gaussSum (ρ ^ j) ψ

/-- **Hasse–Davenport, order two (proved).** The `n = 2` case of `HasseDavenportProduct`, the
spectral twin of Legendre's duplication formula: `g(χ) g(χρ) = χ(2)^{-2} g(χ²) g(ρ)` for the
quadratic character `ρ`. Proved in `MathlibExt.HasseDavenportTwo` over any domain; here over
`ℂ`. -/
theorem hasseDavenportProduct_two {F : Type*} [Field F] [Fintype F] (ρ χ : MulChar F ℂ)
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
theorem hasseDavenportProduct_one {F : Type*} [Field F] [Fintype F] (ρ χ : MulChar F ℂ)
    (ψ : AddChar F ℂ) :
    ∏ j ∈ Finset.range 1, gaussSum (χ * ρ ^ j) ψ =
      (χ⁻¹ ((1 : ℕ) : F)) ^ 1 * gaussSum (χ ^ 1) ψ * ∏ j ∈ Finset.Ico 1 1, gaussSum (ρ ^ j) ψ := by
  simp

/-- **Reduction to orders `n ≥ 3`.** Since the cases `n = 1, 2` are proved, the named
`HasseDavenportProduct` follows from its instances of order at least three. -/
theorem hasseDavenportProduct_of_three_le {F : Type*} [Field F] [Fintype F]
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

end Spectral

/-- **Rohrlich–Lang in dual form, the conditional half proved.** Under Stickelberger (cited) and
the balanced form of Rohrlich's conjecture (named, open): a level-`N` `Γ` monomial of Tate type
has a matching Gauss monomial of Tate type, for every finite field and character of order `N`.
The period side implies the spectral side; the converse is `DeligneKoblitzOgus`. -/
theorem gaussTate_of_gammaTate [StickelbergerTateType] [RohrlichBalancedForm]
    {F : Type} [Field F] [Fintype F] {N : ℕ} (hN : 0 < N) {χ : MulChar F ℂ}
    (hχ : orderOf χ = N) {ψ : AddChar F ℂ} (hψ : ψ.IsPrimitive) {m : Monomial}
    (hm : IsLevel N m) (h : ∃ w : ℚ, GammaTateType m w) :
    GaussTateType N χ ψ m (weight m 1) :=
  (StickelbergerTateType.tate_iff_balanced F N χ ψ hN hχ hψ m hm).mpr
    (RohrlichBalancedForm.balanced_of_tate N m hN hm h)

/-- **The converse direction, conditional on the cited theorems only.** Under Stickelberger and
Deligne / Koblitz–Ogus (both theorems in the literature, neither formalised): a Gauss monomial
of Tate type forces the `Γ` monomial to be of Tate type. -/
theorem gammaTate_of_gaussTate [StickelbergerTateType] [DeligneKoblitzOgus]
    {F : Type} [Field F] [Fintype F] {N : ℕ} (hN : 0 < N) {χ : MulChar F ℂ}
    (hχ : orderOf χ = N) {ψ : AddChar F ℂ} (hψ : ψ.IsPrimitive) {m : Monomial}
    (hm : IsLevel N m) (h : GaussTateType N χ ψ m (weight m 1)) :
    GammaTateType m (weight m 1) :=
  DeligneKoblitzOgus.tate_of_balanced N m hN hm
    ((StickelbergerTateType.tate_iff_balanced F N χ ψ hN hχ hψ m hm).mp h)

end QOU.Transcendental.Zeta.GammaGaussSpectralDual
