import Mathlib.RingTheory.PowerSeries.Basic
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.ArithmeticFunction
import Mathlib.Analysis.SpecialFunctions.Pow.Complex
import Mathlib.Analysis.SpecialFunctions.Complex.Log
import Mathlib.Analysis.Asymptotics.Defs
import Mathlib.MeasureTheory.Integral.IntegralEqImproper
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv

/-!
# QOU.MassTheory.McSpiritRolenModularResurgence — McSpirit–Rolen, Corollary 1.6 (modular resurgent series)

-- Ref: [arxiv-2505.00799v2] E. McSpirit, L. Rolen, *Quantum modular forms and resurgence*,
-- Corollary 1.6, p. 7 (a corollary of Theorem 1.5, Types 4–6; definitions §1, §2.1–§2.3;
-- median resummation Props. in §3.2).

**Scope.** Cor. 1.6: the asymptotic series of
* (a) Eichler integrals of half-integral-weight cusp forms (weight `2 − κ ∈ ½ + ℕ₀` on `Γ₀(N)`,
  `4 ∣ N`; Type 4 of Thm 1.5),
* (b) periodic functions of Maass waveforms with `s = 1/2` on `SL₂(ℤ)` (Type 5),
* (c) the periodic function of `E_{1/2}` (Type 6)
are *modular resurgent series*; the median resummation of each recovers the original function,
which is a holomorphic quantum modular form.

**Built here from Mathlib (concrete definitions).** Formal power series (`PowerSeries ℂ`);
Gevrey-1 (Def. 2.1); the shifted Borel transform (Def. 2.2, with `Complex.Gamma`); the asymptotic
expansion along the vertical geodesic at a real point (§2.1); the Möbius action of `SL₂(ℤ)`, the
cut plane `ℂ_γ = {z : cz + d ∉ ℝ_{≤0}}` and holomorphic quantum modularity (§1, the definition
before Thm 1.5); the `K`-Bessel function `K₀(x) = ∫₀^∞ e^{−x cosh t} dt`; the Eichler integral
`f̃(z) = Σ aₙ n^{1−k} qⁿ` (§2.2, eq. (eichler)); the Type-6 function `1 − 4 Σ d(n) qⁿ` (§2.3); the
Euler–Mascheroni constant as `lim (Hₙ − log n)`.

**Foundations (Mathlib lacks them).**
* `HalfIntegralCuspForm N m`: a cusp form of weight `k = m + ½` on `Γ₀(N)` (§2.2 Def.), given by
  its `q`-expansion with the transformation law under `Γ₀(N)`. The theta multiplier
  `ε_d^{2k} (c/d)` is a field `ν` with the source's formula imposed for `d > 0` (the source does not
  fix a convention for the Kronecker symbol at negative `d`). Also carried: the weight-`(2 − k)`
  multiplier `μ` of the Eichler-integral obstruction `χ₋₄(d) · ε_d^{2(2−k)} (c/d)` (§2.2), again
  with the formula imposed for `d > 0`.
* `MaassWaveformHalf`: a Maass waveform with `s = ½` on `SL₂(ℤ)` (§2.3): `SL₂(ℤ)`-invariant, with
  the Fourier–Whittaker expansion `u = √y Σ_{n≠0} Aₙ K₀(2π|n|y) e^{2πinx}` (this expansion forces
  `Δu = ¼u` term by term and zero constant term). Its periodic function is defined concretely.
* `ResurgenceTheory`: the predicate "modular resurgent series" and the median resummation
  operator `S^θ_med`. The paper does **not** define "modular resurgent" — it is Fantini–Rella's
  notion ([15]); §2.1 defines Borel/Laplace transforms, simple resurgence and median resummation
  only informally ("endless analytic continuation, see [13]"). Pinned properties: a modular
  resurgent series is Gevrey-1; `S^θ_med` is linear and returns the sum of a convergent series.

**Reading of "the asymptotic series".** For Type 4, the expansion at every cusp `−d/c`,
`γ ∈ Γ₀(N)`, `c ≠ 0` (Thm 1.5, "as `z` approaches `γ⁻¹(i∞)` along a geodesic"), resummed in the
variable `z + d/c` in direction `π/2`; for Types 5 and 6, the expansion at `0` (§3.1).

**Source issues found here (escalated).**
1. *(c), "recovers".* The paper's own Prop. (eisenstein med), §3.2, gives
   `g = S^{π/2}_med(φ₀) + (1/2√z) ∫_Γ e^{−u/z} (−4 + 2 log(8πiu))/(2πiu) du/√(πu)`, i.e. median
   resummation of the power series `φ₀` recovers `g` only up to a term coming from the singular
   leading part `−8 (log(−2πiz) − γ)/(2πiz)` of the expansion (Prop. (eisenstein asymptotic)).
   We read (c) as: `g = (singular part) + S_med(φ₀)`, i.e. the singular part resums to itself.
   That identification of the contour integral with the singular part is **our reading**, not
   checked against the source (the contour `Γ` is only a figure).
2. *(b) is vacuous on `SL₂(ℤ)`.* `s = ½` means Laplace eigenvalue `λ = ¼`, and every Maass cusp
   form on `SL₂(ℤ)` has `λ > ¼` (the first eigenvalue is `λ₁ ≈ 91.14`; Roelcke–Selberg). So the
   class of Type 5 is empty and (b) holds vacuously. The interesting `s = ½` example (Cohen's form
   behind `σ(q)`) lives on `Γ₀(2)`, which the paper's §2.3 definition (written for `Γ₀(N)`) allows
   but Thm 1.5 / Cor. 1.6 do not. We state (b) as the source does.
3. *Weight range.* Cor. 1.2 takes `k ∈ ½ + ℕ` while Thm 1.5 (Type 4) takes `2 − κ ∈ ½ + ℕ₀`;
   Cor. 1.6 is a corollary of Thm 1.5, so we follow Thm 1.5: `k = m + ½`, `m : ℕ`.

**Proved here.** `borel_summable_of_gevrey1` (Lemma 2.3: the Borel transform of a Gevrey-1
series converges near `0`), and `type6_summable` (the `q`-series `Σ d(n) qⁿ` converges on `ℍ`).

## Errata (departures from the source)

Every place this file departs from the printed source is listed here, and is marked
`-- Erratum (x)` at the declaration that uses it.
**Status of every entry: unconfirmed reading.** The owner ruled on 2026-11-29 that these are
flagged as unconfirmed until the source PDF is checked. A statement here that rests on an
entry is the source's result *under that reading*, not the result as printed.

(a) *Cor. 1.6 (c), "recovers"* (source issue 1 above). Printed: median resummation of the
asymptotic series recovers the function. The paper's own Prop. (eisenstein med) gives an extra
contour term. Used: `g = (singular part) + S_med(φ₀)`; identifying that term with the singular
part is our reading. Used in `McSpiritRolenCor16c`.

(b) *Cor. 1.6 (b), not a change* (source issue 2). Stated as printed. On `SL₂(ℤ)` no Maass
cusp form has `s = ½`, so (b) is vacuous. Used in `McSpiritRolenCor16b`.

(c) *Weight range, a choice between two printed ranges* (source issue 3). Thm 1.5's
`2 − κ ∈ ½ + ℕ₀` is used, not Cor. 1.2's `k ∈ ½ + ℕ`. Used in `HalfIntegralCuspForm`.

## Provenance

Source: McSpirit–Rolen, arXiv:2505.00799v2, from the TeX source held at
`library/arxiv-2505.00799v2/source/`. The statement follows Cor. 1.6 and Thm 1.5 there. Every
change from them is listed above. Added 2026-11-29.

§7c: the base field is `ℂ` (complex power series, functions on `ℍ`, complex multipliers); the
group is `SL₂(ℤ)` and `Γ₀(N) ⊂ SL₂(ℤ)`, as in the source; Gevrey constants and the geodesic
parameter are real.

The cited result is the named hypothesis `McSpiritRolenCor16`; no axiom, no `sorry`.
-/

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open Complex Filter Topology Asymptotics
open scoped Real

/-! ## Formal power series: Gevrey-1 and the Borel transform (§2.1) -/

/-- **Definition 2.1.** `φ = Σ aₙ zⁿ` is Gevrey-1 if `|aₙ| ≤ A Bⁿ Γ(n + 1)` (`Γ(n + 1) = n!`). -/
def IsGevrey1 (φ : PowerSeries ℂ) : Prop :=
  ∃ A B : ℝ, 0 < A ∧ 0 < B ∧ ∀ n, ‖PowerSeries.coeff n φ‖ ≤ A * B ^ n * (n.factorial : ℝ)

/-- **Definition 2.2.** The Borel transform with shift `κ`: `Σ aₙ zⁿ ↦ Σ aₙ / Γ(n + κ) uⁿ`. -/
noncomputable def borel (κ : ℂ) (φ : PowerSeries ℂ) : PowerSeries ℂ :=
  PowerSeries.mk fun n => PowerSeries.coeff n φ / Complex.Gamma (n + κ)

/-- **Lemma 2.3.** The Borel transform of a Gevrey-1 series converges absolutely on a disc
about `0`. -/
theorem borel_summable_of_gevrey1 {φ : PowerSeries ℂ} (h : IsGevrey1 φ) :
    ∃ r : ℝ, 0 < r ∧ Summable fun n => ‖PowerSeries.coeff n (borel 1 φ)‖ * r ^ n := by
  obtain ⟨A, B, hA, hB, hb⟩ := h
  refine ⟨1 / (2 * B), by positivity, ?_⟩
  have hgeo : Summable fun n : ℕ => A * (1 / 2 : ℝ) ^ n :=
    summable_geometric_two.mul_left A
  refine Summable.of_nonneg_of_le (fun n => by positivity) (fun n => ?_) hgeo
  have hfac : (0 : ℝ) < n.factorial := by exact_mod_cast Nat.factorial_pos n
  have hcoeff : PowerSeries.coeff n (borel 1 φ) = PowerSeries.coeff n φ / (n.factorial : ℂ) := by
    simp [borel, Complex.Gamma_nat_eq_factorial]
  rw [hcoeff, norm_div, Complex.norm_natCast]
  have h1 : ‖PowerSeries.coeff n φ‖ / (n.factorial : ℝ) ≤ A * B ^ n := by
    rw [div_le_iff₀ hfac]; exact hb n
  calc ‖PowerSeries.coeff n φ‖ / (n.factorial : ℝ) * (1 / (2 * B)) ^ n
      ≤ A * B ^ n * (1 / (2 * B)) ^ n := by gcongr
    _ = A * (1 / 2) ^ n := by
      rw [mul_assoc, ← mul_pow]; congr 2; field_simp

/-- The asymptotic expansion of `g` at the real point `x` along the vertical geodesic
`z = x + it`, `t → 0⁺`, in the variable `z − x` (§2.1). -/
def IsAsymptoticAt (g : ℂ → ℂ) (x : ℝ) (φ : PowerSeries ℂ) : Prop :=
  ∀ N : ℕ, (fun t : ℝ => g (x + I * t) -
      ∑ n ∈ Finset.range N, PowerSeries.coeff n φ * (I * t) ^ n) =O[𝓝[>] 0]
    (fun t : ℝ => (t : ℂ) ^ N)

/-! ## The modular side (§1, §2.2, §2.3) -/

/-- `SL₂(ℤ)` as Mathlib's special linear group. -/
abbrev SL2Z := Matrix.SpecialLinearGroup (Fin 2) ℤ

/-- Entries `a, b, c, d` of `γ ∈ SL₂(ℤ)`. -/
def SL2Z.a (γ : SL2Z) : ℤ := (γ : Matrix (Fin 2) (Fin 2) ℤ) 0 0
def SL2Z.b (γ : SL2Z) : ℤ := (γ : Matrix (Fin 2) (Fin 2) ℤ) 0 1
def SL2Z.c (γ : SL2Z) : ℤ := (γ : Matrix (Fin 2) (Fin 2) ℤ) 1 0
def SL2Z.d (γ : SL2Z) : ℤ := (γ : Matrix (Fin 2) (Fin 2) ℤ) 1 1

/-- The Möbius action `z ↦ (az + b)/(cz + d)`. -/
noncomputable def moebius (γ : SL2Z) (z : ℂ) : ℂ := (γ.a * z + γ.b) / (γ.c * z + γ.d)

/-- `Γ₀(N) = {γ ∈ SL₂(ℤ) : N ∣ c}`. -/
def Gamma0 (N : ℕ) : Set SL2Z := {γ | (N : ℤ) ∣ γ.c}

/-- The cut plane `ℂ_γ = {z ∈ ℂ : cz + d ∈ ℂ ∖ ℝ_{≤0}}`. -/
def cutPlane (γ : SL2Z) : Set ℂ := {z | ¬ ∃ r : ℝ, r ≤ 0 ∧ (γ.c * z + γ.d : ℂ) = r}

/-- The upper half-plane as a subset of `ℂ`. -/
def upperHalf : Set ℂ := {z | 0 < z.im}

/-- **Holomorphic quantum modular form** of weight `κ` for `Γ`, with multiplier `μ` (§1): `g` is
holomorphic on `ℍ`, and for each `γ ∈ Γ` the obstruction `g − μ(γ) (cz + d)^{−κ} g(γz)` extends
holomorphically to `ℂ_γ`. -/
def IsHolQMF (g : ℂ → ℂ) (κ : ℂ) (Γ : Set SL2Z) (μ : SL2Z → ℂ) : Prop :=
  DifferentiableOn ℂ g upperHalf ∧
    ∀ γ ∈ Γ, ∃ H : ℂ → ℂ, DifferentiableOn ℂ H (cutPlane γ) ∧
      ∀ z ∈ upperHalf, H z = g z - μ γ * ((γ.c : ℂ) * z + γ.d) ^ (-κ) * g (moebius γ z)

/-- `ε_d` for odd `d`: `1` if `d ≡ 1 (mod 4)`, `i` if `d ≡ 3 (mod 4)`. -/
noncomputable def epsD (d : ℤ) : ℂ := if d % 4 = 1 then 1 else I

/-- `q = e^{2πinz}`. -/
noncomputable def qpow (n : ℕ) (z : ℂ) : ℂ := Complex.exp (2 * π * I * n * z)

/-- **Foundation: a cusp form of weight `k = m + ½` on `Γ₀(N)`, `4 ∣ N`** (§2.2), with its
`q`-expansion. Mathlib has no half-integral-weight forms. -/
structure HalfIntegralCuspForm (N m : ℕ) where
  four_dvd : 4 ∣ N
  f : ℂ → ℂ
  a : ℕ → ℂ
  a_zero : a 0 = 0
  nontrivial : ∃ n, a n ≠ 0
  qExpansion : ∀ z ∈ upperHalf, HasSum (fun n => a n * qpow n z) (f z)
  /-- The theta multiplier `ε_d^{2k} (c/d)` of the weight-`k` slash. -/
  ν : SL2Z → ℂ
  ν_formula : ∀ γ, 0 < γ.d → ν γ = epsD γ.d ^ (2 * m + 1) * (jacobiSym γ.c γ.d.toNat : ℂ)
  /-- `f = f|_k γ` for `γ ∈ Γ₀(N)`. -/
  modular : ∀ γ ∈ Gamma0 N, ∀ z ∈ upperHalf,
    f z = ν γ * ((γ.c : ℂ) * z + γ.d) ^ (-((m : ℂ) + 1 / 2)) * f (moebius γ z)
  /-- The multiplier `χ₋₄(d) ε_d^{2(2−k)} (c/d)` of the Eichler-integral obstruction (§2.2). -/
  μ : SL2Z → ℂ
  μ_formula : ∀ γ, 0 < γ.d →
    μ γ = (ZMod.χ₄ (γ.d : ZMod 4) : ℂ) * epsD γ.d ^ (3 - 2 * (m : ℤ)) *
      (jacobiSym γ.c γ.d.toNat : ℂ)

/-- The Eichler integral `f̃(z) = Σ aₙ n^{1−k} qⁿ` (§2.2). -/
noncomputable def HalfIntegralCuspForm.eichler {N m : ℕ} (F : HalfIntegralCuspForm N m)
    (z : ℂ) : ℂ :=
  ∑' n : ℕ, F.a n * (n : ℂ) ^ (1 - ((m : ℂ) + 1 / 2)) * qpow n z

/-- `K₀(x) = ∫₀^∞ e^{−x cosh t} dt`, the `K`-Bessel function of order `s − ½ = 0`. -/
noncomputable def besselK0 (x : ℝ) : ℝ := ∫ t in Set.Ioi (0 : ℝ), Real.exp (-x * Real.cosh t)

/-- **Foundation: a Maass waveform with spectral parameter `s = ½` on `SL₂(ℤ)`** (§2.3). -/
structure MaassWaveformHalf where
  u : ℂ → ℂ
  A : ℤ → ℂ
  nontrivial : ∃ n, A n ≠ 0
  invariant : ∀ γ : SL2Z, ∀ z ∈ upperHalf, u (moebius γ z) = u z
  /-- The Fourier–Whittaker expansion `u = √y Σ_{n≠0} Aₙ K₀(2π|n|y) e^{2πinx}`. -/
  expansion : ∀ x y : ℝ, 0 < y →
    HasSum (fun n : ℤ => if n = 0 then 0 else
      A n * (Real.sqrt y * besselK0 (2 * π * |(n : ℝ)| * y) : ℝ) *
        Complex.exp (2 * π * I * n * x)) (u (x + y * I))

/-- The holomorphic periodic function `f(z) = Σ_{n>0} Aₙ n^{s−½} qⁿ = Σ_{n>0} Aₙ qⁿ` on `ℍ`. -/
noncomputable def MaassWaveformHalf.periodic (U : MaassWaveformHalf) (z : ℂ) : ℂ :=
  ∑' n : ℕ, U.A (n + 1) * qpow (n + 1) z

/-- The Type-6 function, the periodic function of `E_{1/2}` normalised as
`f(z) = 1 − 4 Σ_{n≥1} d(n) qⁿ` (§2.3). -/
noncomputable def type6 (z : ℂ) : ℂ :=
  1 - 4 * ∑' n : ℕ, (ArithmeticFunction.sigma 0 n : ℂ) * qpow n z

/-- The series `Σ d(n) qⁿ` converges absolutely on `ℍ` (`d(n) ≤ n`, `|q| < 1`). -/
theorem type6_summable {z : ℂ} (hz : z ∈ upperHalf) :
    Summable fun n : ℕ => (ArithmeticFunction.sigma 0 n : ℂ) * qpow n z := by
  set r : ℝ := Real.exp (-2 * π * z.im) with hr
  have hr0 : 0 ≤ r := (Real.exp_pos _).le
  have hr1 : ‖r‖ < 1 := by
    rw [Real.norm_eq_abs, abs_of_nonneg hr0, hr]
    have : 0 < z.im := hz
    have hneg : -2 * π * z.im < 0 := by nlinarith [Real.pi_pos]
    simpa using Real.exp_lt_exp.mpr hneg
  have hs : Summable fun n : ℕ => (n : ℝ) ^ 1 * r ^ n :=
    summable_pow_mul_geometric_of_norm_lt_one 1 hr1
  refine Summable.of_norm_bounded hs fun n => ?_
  have hq : ‖qpow n z‖ = r ^ n := by
    rw [qpow, Complex.norm_exp, hr, ← Real.exp_nat_mul]
    congr 1
    simp [Complex.mul_im, Complex.mul_re]
    ring
  rw [norm_mul, hq, Complex.norm_natCast, pow_one]
  gcongr
  have := Nat.card_divisors_le_self n
  simp only [ArithmeticFunction.sigma_zero_apply]
  exact_mod_cast this

/-- The Euler–Mascheroni constant `γ = lim (Hₙ − log n)`. -/
noncomputable def eulerGamma : ℝ :=
  limUnder atTop fun n : ℕ => (∑ k ∈ Finset.range n, (1 : ℝ) / (k + 1)) - Real.log n

/-- The singular leading part of the Type-6 expansion at `0`,
`−8 (log(−2πiz) − γ)/(2πiz)` (Prop. (eisenstein asymptotic), §3.1). -/
noncomputable def type6Singular (z : ℂ) : ℂ :=
  -8 * (Complex.log (-2 * π * I * z) - eulerGamma) / (2 * π * I * z)

/-! ## The resurgence foundation (§2.1; "modular resurgent" from [15]) -/

/-- **Foundation: modular resurgent series and median resummation.** Mathlib has no resurgence
theory (endless continuation, Stokes constants, directional Laplace transforms of continued Borel
transforms). The fields record the properties §2.1 states. -/
structure ResurgenceTheory where
  /-- Fantini–Rella's "modular resurgent series". -/
  ModularResurgent : PowerSeries ℂ → Prop
  gevrey : ∀ φ, ModularResurgent φ → IsGevrey1 φ
  /-- `medianResum φ θ` is `S^θ_med(φ)`, a function of the resummation variable. -/
  medianResum : PowerSeries ℂ → ℝ → ℂ → ℂ
  medianResum_add : ∀ φ ψ θ z, medianResum (φ + ψ) θ z = medianResum φ θ z + medianResum ψ θ z
  /-- A convergent series is its own Borel–Laplace sum, in every direction (§2.1, after Def. 2.5),
  at points of the half-plane `Re(z e^{−iθ}) > 0` inside the disc of convergence. -/
  medianResum_convergent : ∀ φ (F : ℂ → ℂ) (r : ℝ),
    (∀ w : ℂ, ‖w‖ < r → HasSum (fun n => PowerSeries.coeff n φ * w ^ n) (F w)) →
    ∀ (θ : ℝ) (z : ℂ), ‖z‖ < r → 0 < (z * Complex.exp (-(θ : ℂ) * I)).re → medianResum φ θ z = F z

/-- **(a)** Eichler integrals of half-integral-weight cusp forms. -/
def McSpiritRolenCor16a (R : ResurgenceTheory) : Prop :=
  ∀ (N m : ℕ) (F : HalfIntegralCuspForm N m),
    (∀ γ ∈ Gamma0 N, γ.c ≠ 0 → ∀ φ, IsAsymptoticAt F.eichler (-(γ.d : ℝ) / γ.c) φ →
      R.ModularResurgent φ ∧
        ∀ z ∈ upperHalf, F.eichler z = R.medianResum φ (π / 2) (z + γ.d / γ.c)) ∧
    IsHolQMF F.eichler (2 - ((m : ℂ) + 1 / 2)) (Gamma0 N) F.μ

-- Erratum (b): stated as printed; vacuous on `SL₂(ℤ)` (no Maass cusp form with `s = ½`).
/-- **(b)** Periodic functions of Maass waveforms with `s = ½` on `SL₂(ℤ)` (weight `κ = 1`). -/
def McSpiritRolenCor16b (R : ResurgenceTheory) : Prop :=
  ∀ U : MaassWaveformHalf,
    (∀ φ, IsAsymptoticAt U.periodic 0 φ →
      R.ModularResurgent φ ∧ ∀ z ∈ upperHalf, U.periodic z = R.medianResum φ (π / 2) z) ∧
    IsHolQMF U.periodic 1 Set.univ (fun _ => 1)

-- Erratum (a): the singular leading part is split off; the printed (c) has no such term.
/-- **(c)** The periodic function of `E_{1/2}` (weight `κ = 1`), with the singular leading part of
its expansion split off (reading 1 of the module docstring). -/
def McSpiritRolenCor16c (R : ResurgenceTheory) : Prop :=
  (∀ φ, IsAsymptoticAt (fun z => type6 z - type6Singular z) 0 φ →
    R.ModularResurgent φ ∧
      ∀ z ∈ upperHalf, type6 z = type6Singular z + R.medianResum φ (π / 2) z) ∧
  IsHolQMF type6 1 Set.univ (fun _ => 1)

/-- **McSpirit–Rolen, Corollary 1.6** (named hypothesis): (a), (b) and (c).

Cited result: arxiv-2505.00799v2#corollary:1.6 -/
def McSpiritRolenCor16 (R : ResurgenceTheory) : Prop :=
  McSpiritRolenCor16a R ∧ McSpiritRolenCor16b R ∧ McSpiritRolenCor16c R

end QOU.MassTheory.McSpiritRolenModularResurgence
