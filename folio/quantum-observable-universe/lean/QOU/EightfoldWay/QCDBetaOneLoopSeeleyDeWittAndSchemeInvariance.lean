/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Data.Fin.Basic
import Mathlib.Data.Nat.Choose.Sum
import Mathlib.Tactic.Abel
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring
import QOU.EightfoldWay.CasimirBetaZeroAndFanoColourBridge

/-!
# Stage-`T2` Koszul-Bicomplex 4D Background-Field Seeley–DeWitt Proof of `β₀`, Formal-Power-Series Scheme Invariance (`β₀, β₁` Invariant; `β₂, β₃` Scheme-Dependent), and Cleared 2-Loop Caswell–Jones `SU(N)` Package

Pure commutative-ring formalization (`[CommRing R]` / `[CommRing R] [LinearOrder R]
[IsStrictOrderedRing R]`, `0` `sorry`, `0` custom axioms, `0` `[Field]` binders, `0` coordinate-array
types, `0` `ℝ`/`ℂ`, `0` global instances) building the 4D continuum background-field `β₀`
proof directly through the **Koszul exterior / gauge-ghost bicomplex** and the **spinor Koszul
exterior algebra** `S = Λ•(W)` (`dim W = 2`, `rank S = 2² = 4`):

## Part I — Koszul-Bicomplex 4D Background-Field Seeley–DeWitt `a₂` Derivation of `β₀` (`11`, `-4`, `-1`)

### Part I-A: Koszul Gauge Resolution `0 → Ω⁰ ⊕ Ω⁰[-1] → Ω¹` & Supertrace
1. **Koszul gauge-ghost rank Euler characteristic:**
   On the gauge-fixed Yang–Mills BRST/Koszul resolution (1-form fluctuation at `p = 1`,
   ghost–antighost Koszul syzygy pair at `p = 0` with Koszul sign `-1` and multiplicity `2`),
   `χ_gauge(d) = C(d, 1) - 2 C(d, 0) = d - 2` (`= 2` transverse polarizations at `d = 4`).
2. **Diamagnetic & paramagnetic Koszul traces:**
   - Diamagnetic Seeley–DeWitt Koszul supertrace: `-(d - 2) / 24 * C_A` (cleared over `[CommRing R]`).
   - Paramagnetic Weitzenböck trace on `p`-forms: `4 * C(d - 2, p - 1) * F²`, verified explicitly
     at `d = 4, p = 1` via the `Fin 4` antisymmetric endomorphism trace
     `traceK4 (compK4 (2 F) (2 F)) = -4 * F²` (`⇒ +4 * F²` Euclidean with `i² = -1` for
     `E_vec = 2 i F`), and vanishing identically at `p = 0` (`ghost` has `E = 0`).
   - Combined Koszul gauge supertrace: `(24 - (d - 2)) / 24 * C_A = (26 - d) / 24 * C_A`,
     which times the Yang–Mills action factor `4` equals `(26 - d) / 6 * C_A` — hitting
     **`(11 / 3) C_A`** at `d = 4` (`22 / 6 = 11 / 3`) and vanishing identically at `d = 26`!

### Part I-B: Full Exterior Koszul Bicomplex Cancellation & `𝒩 = 4` SYM Multiplet Vanishing
- Proves over `[CommRing R]` that over the FULL exterior Koszul complex `Λ•(ℝ^d)` (`p = 0 .. d`):
  1. Alternating diamagnetic supertrace `∑_{p=0}^d (-1)^p C(d, p) = 0` for all `d ≥ 1`;
  2. Alternating paramagnetic supertrace `∑_{p=1}^{d-1} (-1)^p * 4 C(d - 2, p - 1) = 0` for all `d ≥ 3`!
- Proves the **`𝒩 = 4` SYM Koszul-multiplet cancellation**:
  `1` gauge sector (`+11 C_A`) `+ 4` adjoint Weyl/Majorana spinors (`-8 C_A`) `+ 6` real adjoint
  scalars (`-3 C_A`) `⇒ 3 β₀ = 0` (`6 β₀ = 22 C_A - 16 C_A - 6 C_A = 0`), establishing that
  **QCD asymptotic freedom (`11 C_A`) is the exact truncation defect of extracting the gauge
  Koszul resolution `Ω⁰ ⊕ Ω⁰[-1] → Ω¹` from the full self-canceling exterior Koszul bicomplex**.

### Part I-C: Spinor Koszul Exterior Factor `S = Λ•(W)` (`dim W = 2`, `rank = 4`) & `N34` Wiring
- Realizes the 4D spinor bundle explicitly as the Koszul exterior algebra
  `S = Λ•(W) = Λ^{even}(W) ⊕ Λ^{odd}(W)` (`S⁺ ⊕ S⁻` of rank `2 + 2 = 4`) with explicit Koszul
  exterior/interior operators `ε_a, ι_a` (`a ∈ {0, 1}`) satisfying the canonical anticommutation
  relations `{ε_a, ι_b} = δ_{ab} I₄`, `{ε_a, ε_b} = {ι_a, ι_b} = 0`, and chirality grading
  `γ₅ = diag(+1, +1, -1, -1)` (`tr(γ₅) = 0`, `{γ₅, ε_a} = {γ₅, ι_a} = 0`).
- Constructs the 4D Euclidean Clifford operators directly from the Koszul operators:
  `γ₀ = ε₀ + ι₀`, `γ₁ = i(ε₀ - ι₀)`, `γ₂ = ε₁ + ι₁`, `γ₃ = i(ε₁ - ι₁)`, proving
  `γ_μ γ_ν + γ_ν γ_μ = 2 δ_{μν} I₄` and `{γ₅, γ_μ} = 0` purely algebraically from the Koszul CAR!
- Proves the general 4-gamma trace identity
  `4 * tr(γ_μ γ_ν γ_ρ γ_σ) = 16 * (δ_{μν} δ_{ρσ} - δ_{μρ} δ_{νσ} + δ_{μσ} δ_{νρ})`
  and contracts with antisymmetric `F` to prove `4 * tr(S(F)²) = -32 * F²` (`tr(E_Dirac²) = +2 F²`),
  giving **`-(4/3) T_F`** per Dirac flavour (**`-(2/3) T_F`** per Weyl flavour), plus
  **`-(1/3) T_s`** per complex scalar (**`-(1/6) T_s`** per real scalar).
- Connects directly to `N34` (`CasimirBetaZeroAndFanoColourBridge.lean`: `C_A = 3`, `2 T_F = 1`)
  to prove `3 β₀(SU(3), n_f) = 33 - 2 n_f` (`= 21` at `n_f = 6`, positive iff `n_f ≤ 16`), while
  isolating the two open QOU bridge hypotheses (`d = 4` spacetime and spin-1 Weitzenböck coupling
  `E_vec = 2 i F`) in `SeeleyDeWittQOUHypotheses` (`qou-4rhd`, `qou-bwwr`).

## Part II — Exact Formal-Power-Series Scheme-Invariance Theorem over `[CommRing R]`
Matches `β̃(α̃(α)) = (dα̃/dα) β(α) (mod α⁶)` for `α̃ = α + c₁ α² + c₂ α³ + c₃ α⁴ + O(α⁵)`:
- `scheme_beta0_invariant`: `β̃₀ = β₀`;
- `scheme_beta1_invariant`: `β̃₁ = β₁`;
- `scheme_beta2_shift_and_freedom`: `β̃₂ = β₂ - c₁ β₁ + (c₂ - c₁²) β₀`, surjective when `IsUnit β₀`;
- `scheme_beta3_shift_and_freedom`: `β̃₃ = β₃ - 2 c₁ β₂ + c₁² β₁ + (2 c₃ - 6 c₁ c₂ + 4 c₁³) β₀`,
  surjective when `IsUnit (2 * β₀)`.

## Part III — Universal 2-Loop Caswell–Jones Cleared `SU(N)` Package & Banks–Zaks Window
Wires `3 β₁ = 34 C_A² - 20 C_A T_F n_f - 12 C_F T_F n_f` (explicitly noting `(34, 20, 12)` are
cited Caswell 1974 / Jones 1974 2-loop Feynman-integral coefficients, NOT derived from 1-loop
Seeley–DeWitt) to `N34` Casimirs (`C_A = 3`, `3 C_F = 4`, `2 T_F = 1`), proving
`3 β₁(SU(3), n_f) = 306 - 38 n_f` and the exact `SU(3)` Banks–Zaks conformal window
`(0 < 3 β₀ ∧ 3 β₁ < 0) ↔ 9 ≤ n_f ∧ n_f ≤ 16`.
-/

set_option autoImplicit false

namespace QOU.EightfoldWay.QCDBetaOneLoopSeeleyDeWittAndSchemeInvariance

open scoped BigOperators
open QOU.EightfoldWay.CasimirBetaZeroAndFanoColourBridge

/-! ==========================================================================
    PART I-A — KOSZUL GAUGE RESOLUTION `Ω⁰ ⊕ Ω⁰[-1] → Ω¹` & 4D VECTOR TRACE
    ========================================================================== -/

section KoszulGaugeResolutionAndVectorTrace

/-- Coordinate-free 4-component operator kernel `Fin 4 → Fin 4 → R` (no coordinate-array type). -/
abbrev Kernel4 (R : Type*) := Fin 4 → Fin 4 → R

/-- Kronecker delta `δ_{μν}` on `Fin 4` over `[CommRing R]`. -/
def delta4 {R : Type*} [CommRing R] (μ ν : Fin 4) : R :=
  if μ = ν then 1 else 0

/-- Identity 4-component kernel `idK4 μ ν = δ_{μν}`. -/
def idK4 {R : Type*} [CommRing R] : Kernel4 R :=
  delta4

/-- Composition of two 4-component kernels `(A ∘ B)_{μν} = ∑_ρ A_{μρ} B_{ρν}`. -/
def compK4 {R : Type*} [CommRing R] (A B : Kernel4 R) : Kernel4 R :=
  fun μ ν => ∑ ρ : Fin 4, A μ ρ * B ρ ν

/-- Trace of a 4-component kernel `tr(A) = ∑_μ A_{μμ}`. -/
def traceK4 {R : Type*} [CommRing R] (A : Kernel4 R) : R :=
  ∑ μ : Fin 4, A μ μ

/-- Scalar quadratic invariant `F² := ∑_{μ,ν} F_{μν} F_{μν}` of a 4D field strength. -/
def fieldStrengthSq {R : Type*} [CommRing R] (F : Kernel4 R) : R :=
  ∑ μ : Fin 4, ∑ ν : Fin 4, F μ ν * F μ ν

/-- Real part `2 F_{μν}` of the 4D Euclidean vector-gluon Weitzenböck endomorphism
`E_vec = 2 i F` in `Δ₁ = -D² I₄ - E_vec`. -/
def vecWeitzenbockReal {R : Type*} [CommRing R] (F : Kernel4 R) : Kernel4 R :=
  fun μ ν => 2 * F μ ν

/-- Cyclic property of `traceK4`: `tr(A ∘ B) = tr(B ∘ A)` over any `[CommRing R]`. -/
theorem traceK4_comp_comm {R : Type*} [CommRing R] (A B : Kernel4 R) :
    traceK4 (compK4 A B) = traceK4 (compK4 B A) := by
  unfold traceK4 compK4
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl ?_
  intro μ _
  refine Finset.sum_congr rfl ?_
  intro ν _
  ring

/-- Rank-4 diamagnetic bundle trace `tr(I₄) = 4` directly from `Fin 4` summation. -/
theorem traceK4_idK4 {R : Type*} [CommRing R] :
    traceK4 (idK4 : Kernel4 R) = 4 := by
  unfold traceK4 idK4 delta4
  simp only [Fin.sum_univ_four, ↓reduceIte]
  norm_num

/-- **4D Vector-Gluon Weitzenböck Trace Theorem (`[CommRing R]`):**
For any antisymmetric 4D field strength `F : Kernel4 R` (`F μ ν = -F ν μ`), the explicit `Fin 4`
trace of `(2 F)²` equals `-4 * F²`. Hence, including the Euclidean `i² = -1` factor from
`E_vec = 2 i F` (`E_vec² = -(2 F)²`), the paramagnetic trace equals `+4 * F²` (`c_E^{vec} = 4`). -/
theorem vecWeitzenbock_trace_sq {R : Type*} [CommRing R]
    (F : Kernel4 R) (hAnti : ∀ μ ν : Fin 4, F μ ν = -F ν μ) :
    traceK4 (compK4 (vecWeitzenbockReal F) (vecWeitzenbockReal F)) = -4 * fieldStrengthSq F ∧
    -traceK4 (compK4 (vecWeitzenbockReal F) (vecWeitzenbockReal F)) = 4 * fieldStrengthSq F := by
  have htr : traceK4 (compK4 (vecWeitzenbockReal F) (vecWeitzenbockReal F)) =
      -4 * fieldStrengthSq F := by
    unfold traceK4 compK4 vecWeitzenbockReal fieldStrengthSq
    rw [Finset.mul_sum]
    refine Finset.sum_congr rfl ?_
    intro μ _
    rw [Finset.mul_sum]
    refine Finset.sum_congr rfl ?_
    intro ρ _
    rw [hAnti ρ μ]
    ring
  exact ⟨htr, by rw [htr]; ring⟩

/-- Rank of the `p`-form exterior bundle `Ω^p(ℝ^d)` as a ring element: `C(d, p)`. -/
def exteriorFormRank {R : Type*} [CommRing R] (d p : ℕ) : R :=
  (Nat.choose d p : R)

/-- Paramagnetic Weitzenböck trace coefficient `c_E(Ω^p)` on `p`-forms in `d` dimensions:
`0` for `p = 0` (ghost/scalar, `E = 0`) and `4 * C(d - 2, p - 1)` for `p ≥ 1`
(matching the explicit `Fin 4` trace `4 * C(2, 0) = 4` at `d = 4, p = 1`). -/
def exteriorParamagCoeff {R : Type*} [CommRing R] (d p : ℕ) : R :=
  if p = 0 then 0 else 4 * (Nat.choose (d - 2) (p - 1) : R)

/-- Koszul gauge-resolution rank Euler characteristic for `0 → Ω⁰ ⊕ Ω⁰[-1] → Ω¹`:
`χ_gauge(d) = C(d, 1) - 2 * C(d, 0) = d - 2` (1-form fluctuation minus ghost–antighost syzygy pair). -/
def koszulGaugeRankEuler {R : Type*} [CommRing R] (d : ℕ) : R :=
  exteriorFormRank d 1 - 2 * exteriorFormRank d 0

/-- Cleared Seeley–DeWitt `12 * b₄(Δ) = 6 * c_E - r` for a Laplace-type operator `Δ = -D² - E`
on a rank-`r` bundle with paramagnetic trace coefficient `tr(E²) = c_E * F²` and Euclidean bundle
curvature `tr(Ω_{μν} Ω_{μν}) = -r * F²`. -/
def clearedTwelveB4 {R : Type*} [CommRing R] (cE rank : R) : R :=
  6 * cE - rank

/-- Cleared `24 * b₄^{Koszul-gauge}` (equivalently `6 * β₀^{gauge+ghost}` after multiplying by
the Yang–Mills action factor `4`):
real-boson `1/2` weight on `Ω¹` (`12 b₄(Ω¹)`) minus complex-Grassmann ghost pair (`2 * 12 b₄(Ω⁰)`). -/
def koszulGaugeSupertraceSixBeta0 {R : Type*} [CommRing R] (d : ℕ) : R :=
  clearedTwelveB4 (exteriorParamagCoeff d 1) (exteriorFormRank d 1) -
    2 * clearedTwelveB4 (exteriorParamagCoeff d 0) (exteriorFormRank d 0)

/-- **Koszul Gauge Resolution Supertrace Theorem (`[CommRing R]`):**
For the gauge-fixed Yang–Mills Koszul resolution `0 → Ω⁰ ⊕ Ω⁰[-1] → Ω¹` in dimension `d ≥ 2`:
1. Koszul rank Euler characteristic `χ_gauge(d) = d - 2` (`= 2` transverse polarizations at `d = 4`);
2. Paramagnetic trace coefficient equals `4` on `Ω¹` (matching `vecWeitzenbock_trace_sq` at `d = 4`)
   and `0` on the ghost syzygy `Ω⁰`;
3. Cleared diamagnetic Koszul supertrace is `-(d - 2)` (i.e. `-(d - 2)/24 * C_A`), and total
   Koszul gauge supertrace is `24 - (d - 2) = 26 - d` (i.e. `(26 - d)/24 * C_A → (26 - d)/6 * C_A`),
   evaluating to **`22 = 2 * 11`** (`11/3 * C_A`) at `d = 4` and **`0`** at `d = 26`! -/
theorem koszul_gauge_resolution_supertrace {R : Type*} [CommRing R] (d : ℕ) :
    koszulGaugeRankEuler (R := R) d = (d : R) - 2 ∧
    koszulGaugeRankEuler (R := R) 4 = 2 ∧
    exteriorParamagCoeff (R := R) d 1 = 4 ∧
    exteriorParamagCoeff (R := R) d 0 = 0 ∧
    koszulGaugeSupertraceSixBeta0 (R := R) d = 24 - koszulGaugeRankEuler (R := R) d ∧
    koszulGaugeSupertraceSixBeta0 (R := R) d = 26 - (d : R) ∧
    koszulGaugeSupertraceSixBeta0 (R := R) 4 = 22 ∧
    koszulGaugeSupertraceSixBeta0 (R := R) 26 = 0 := by
  have h1 : ∀ k : ℕ, koszulGaugeRankEuler (R := R) k = (k : R) - 2 := by
    intro k
    unfold koszulGaugeRankEuler exteriorFormRank
    simp [Nat.choose_one_right, Nat.choose_zero_right]
  have h2 : ∀ k : ℕ, exteriorParamagCoeff (R := R) k 1 = 4 := by
    intro k
    unfold exteriorParamagCoeff
    simp [Nat.choose_zero_right]
  have h3 : ∀ k : ℕ, exteriorParamagCoeff (R := R) k 0 = 0 := by
    intro k
    unfold exteriorParamagCoeff
    simp
  have h4 : ∀ k : ℕ, koszulGaugeSupertraceSixBeta0 (R := R) k = 24 - koszulGaugeRankEuler (R := R) k := by
    intro k
    unfold koszulGaugeSupertraceSixBeta0 koszulGaugeRankEuler clearedTwelveB4
    rw [h2 k, h3 k]
    ring
  refine ⟨h1 d, ?_, h2 d, h3 d, h4 d, ?_, ?_, ?_⟩
  · rw [h1 4]; norm_num
  · rw [h4 d, h1 d]; ring
  · rw [h4 4, h1 4]; norm_num
  · rw [h4 26, h1 26]; norm_num

end KoszulGaugeResolutionAndVectorTrace

/-! ==========================================================================
    PART I-B — FULL EXTERIOR KOSZUL BICOMPLEX CANCELLATION & `𝒩 = 4` SYM
    ========================================================================== -/

section FullExteriorKoszulBicomplexAndN4SYM

/-- Alternating diamagnetic supertrace over the full exterior Koszul complex `Λ•(ℝ^d)`:
`∑_{p=0}^d (-1)^p C(d, p)`. -/
def fullExteriorDiamagSupertrace {R : Type*} [CommRing R] (d : ℕ) : R :=
  ∑ p ∈ Finset.range (d + 1), (-1 : R) ^ p * exteriorFormRank d p

/-- Alternating paramagnetic supertrace over the full exterior Koszul complex `Λ•(ℝ^d)`:
`∑_{p=0}^d (-1)^p * c_E(Ω^p) = ∑_{p=1}^{d-1} (-1)^p * 4 C(d - 2, p - 1)`. -/
def fullExteriorParamagSupertrace {R : Type*} [CommRing R] (d : ℕ) : R :=
  ∑ p ∈ Finset.range (d + 1), (-1 : R) ^ p * exteriorParamagCoeff d p

/-- Alternating total Seeley–DeWitt `12 * b₄` supertrace over the full exterior Koszul complex
`Λ•(ℝ^d)`: `∑_{p=0}^d (-1)^p * clearedTwelveB4 (c_E(Ω^p)) (rank(Ω^p))`. -/
def fullExteriorTotalB4Supertrace {R : Type*} [CommRing R] (d : ℕ) : R :=
  ∑ p ∈ Finset.range (d + 1),
    (-1 : R) ^ p * clearedTwelveB4 (exteriorParamagCoeff d p) (exteriorFormRank d p)

/-- **Full Exterior Koszul Bicomplex Cancellation Theorem (`[CommRing R]`):**
Over the FULL exterior Koszul complex `Λ•(ℝ^d)`:
1. For every `d ≥ 1`, the alternating diamagnetic supertrace `∑_{p=0}^d (-1)^p C(d, p) = 0`;
2. For every `d ≥ 3`, the alternating paramagnetic supertrace
   `∑_{p=0}^d (-1)^p c_E(Ω^p) = ∑_{p=1}^{d-1} (-1)^p * 4 C(d - 2, p - 1) = 0`;
3. Hence for every `d ≥ 3`, the full exterior Koszul bicomplex has **ZERO net 1-loop Seeley–DeWitt
   `b₄` supertrace** (`fullExteriorTotalB4Supertrace d = 0`), proving that QCD's `11 C_A` is the
   exact truncation defect of keeping only the gauge Koszul resolution `Ω⁰ ⊕ Ω⁰[-1] → Ω¹`! -/
theorem full_exterior_koszul_bicomplex_vanishing {R : Type*} [CommRing R]
    (d : ℕ) (hd1 : 1 ≤ d) :
    fullExteriorDiamagSupertrace (R := R) d = 0 ∧
    (3 ≤ d → fullExteriorParamagSupertrace (R := R) d = 0 ∧
      fullExteriorTotalB4Supertrace (R := R) d = 0) := by
  have hdiam : fullExteriorDiamagSupertrace (R := R) d = 0 := by
    unfold fullExteriorDiamagSupertrace exteriorFormRank
    have hrew :
        ∑ p ∈ Finset.range (d + 1), (-1 : R) ^ p * (Nat.choose d p : R) =
          ∑ p ∈ Finset.range (d + 1), (-1 : R) ^ p * (1 : R) ^ (d - p) * (Nat.choose d p : R) := by
      refine Finset.sum_congr rfl ?_
      intro p _
      simp only [one_pow, mul_one]
    rw [hrew, ← add_pow]
    have h0 : (-1 : R) + 1 = 0 := by ring
    rw [h0]
    exact zero_pow (by omega : d ≠ 0)
  refine ⟨hdiam, ?_⟩
  intro hd3
  have hparam : fullExteriorParamagSupertrace (R := R) d = 0 := by
    unfold fullExteriorParamagSupertrace exteriorParamagCoeff
    obtain ⟨m, rfl⟩ : ∃ m, d = m + 2 := ⟨d - 2, by omega⟩
    have hm1 : 1 ≤ m := by omega
    rw [Finset.sum_range_succ']
    simp only [↓reduceIte, mul_zero, add_zero]
    rw [Finset.sum_range_succ]
    have hlast : Nat.choose m (m + 1) = 0 := Nat.choose_eq_zero_of_lt (by omega)
    simp only [Nat.add_sub_cancel, Nat.succ_ne_zero, ↓reduceIte, hlast, Nat.cast_zero,
      mul_zero, add_zero]
    have hfac :
        ∑ x ∈ Finset.range (m + 1), (-1 : R) ^ (x + 1) * (4 * (Nat.choose m x : R)) =
          (-4 : R) * ∑ x ∈ Finset.range (m + 1),
            (-1 : R) ^ x * (1 : R) ^ (m - x) * (Nat.choose m x : R) := by
      rw [Finset.mul_sum]
      refine Finset.sum_congr rfl ?_
      intro x _
      rw [pow_succ, one_pow, mul_one]
      ring
    rw [hfac, ← add_pow]
    have h0 : (-1 : R) + 1 = 0 := by ring
    rw [h0, zero_pow (by omega : m ≠ 0), mul_zero]
  have htot : fullExteriorTotalB4Supertrace (R := R) d = 0 := by
    unfold fullExteriorTotalB4Supertrace clearedTwelveB4
    have hsplit :
        ∑ p ∈ Finset.range (d + 1),
          (-1 : R) ^ p * (6 * exteriorParamagCoeff d p - exteriorFormRank d p) =
        6 * fullExteriorParamagSupertrace (R := R) d - fullExteriorDiamagSupertrace (R := R) d := by
      unfold fullExteriorParamagSupertrace fullExteriorDiamagSupertrace
      rw [Finset.mul_sum, ← Finset.sum_sub_distrib]
      refine Finset.sum_congr rfl ?_
      intro p _
      ring
    rw [hsplit, hparam, hdiam]
    ring
  exact ⟨hparam, htot⟩

/-- Cleared `6 * β₀` for a general `d`-dimensional gauge theory with `n_W` 4D Weyl fermions
(Dynkin index `T_W`, each half of a Dirac fermion: `2 * 4 = clearedTwelveB4 2 4 = 8`) and `n_rs`
real scalars (Dynkin index `T_rs`, each half of a complex scalar: `clearedTwelveB4 0 1 = -1`):
`6 * β₀ = (26 - d) * C_A - 4 * T_W * n_W - T_rs * n_rs`. -/
def clearedSixBeta0WeylRealScalar {R : Type*} [CommRing R]
    (d : ℕ) (C_A T_W n_W T_rs n_rs : R) : R :=
  koszulGaugeSupertraceSixBeta0 d * C_A -
    4 * T_W * n_W +
    clearedTwelveB4 0 1 * T_rs * n_rs

/-- **`𝒩 = 4` SYM Koszul-Multiplet Cancellation Theorem (`[CommRing R]`):**
In `d = 4` with all matter in the adjoint representation (`T_W = C_A`, `T_rs = C_A`):
1. `1` gauge Koszul resolution (`+22 C_A`, i.e. `+11/3 * C_A` in `β₀`),
2. `4` adjoint Weyl/Majorana spinors (`-16 C_A`, i.e. `-8/3 * C_A` in `β₀`, where `2 * 4 = 8 = 12 b₄(-⧸D²)`),
3. `6` real adjoint scalars (`-6 C_A`, i.e. `-3/3 * C_A` in `β₀`),
sum identically to **`0`** (`6 β₀(𝒩 = 4) = 22 C_A - 16 C_A - 6 C_A = 0`, `3 β₀ = 11 C_A - 8 C_A - 3 C_A = 0`)! -/
theorem n4_sym_koszul_multiplet_beta0_vanishes {R : Type*} [CommRing R] (C_A : R) :
    (2 * (4 : R) = clearedTwelveB4 2 4) ∧
    koszulGaugeSupertraceSixBeta0 (R := R) 4 * C_A = 22 * C_A ∧
    clearedSixBeta0WeylRealScalar 4 C_A C_A 4 C_A 6 = 0 ∧
    (11 * C_A - 2 * C_A * 4 - 3 * C_A = 0) := by
  have hg := (koszul_gauge_resolution_supertrace (R := R) 4).2.2.2.2.2.2.1
  refine ⟨by unfold clearedTwelveB4; norm_num, ?_, ?_, by ring⟩
  · rw [hg]
  · unfold clearedSixBeta0WeylRealScalar clearedTwelveB4
    rw [hg]
    ring

end FullExteriorKoszulBicomplexAndN4SYM

/-! ==========================================================================
    PART I-C — SPINOR KOSZUL EXTERIOR FACTOR `S = Λ•(W)` (`rank 2 + 2 = 4`)
    ========================================================================== -/

section AbstractClifford4DTrace

/-- Abstract 4D Euclidean Clifford algebra with an `R`-linear cyclic trace normalized by `tr(1) = 4`
over any commutative ring `[CommRing R]` (zero coordinate-array types, zero `[Field]` binders). -/
structure EuclideanClifford4D (R : Type*) [CommRing R] (C : Type*) [Ring C] where
  smulR : R → C → C
  smulR_add : ∀ (r : R) (x y : C), smulR r (x + y) = smulR r x + smulR r y
  smulR_mul_left : ∀ (r : R) (x y : C), smulR r (x * y) = smulR r x * y
  smulR_mul_right : ∀ (r : R) (x y : C), smulR r (x * y) = x * smulR r y
  smulR_one : ∀ (x : C), smulR 1 x = x
  smulR_zero : ∀ (x : C), smulR 0 x = 0
  smulR_mul : ∀ (r s : R) (x : C), smulR (r * s) x = smulR r (smulR s x)
  gamma : Fin 4 → C
  clifford_anticomm : ∀ μ ν : Fin 4,
    gamma μ * gamma ν + gamma ν * gamma μ = smulR (2 * delta4 μ ν) (1 : C)
  tr : C → R
  tr_zero : tr 0 = 0
  tr_add : ∀ x y : C, tr (x + y) = tr x + tr y
  tr_neg : ∀ x : C, tr (-x) = -tr x
  tr_smulR : ∀ (r : R) (x : C), tr (smulR r x) = r * tr x
  tr_one : tr (1 : C) = 4
  tr_cyc : ∀ x y : C, tr (x * y) = tr (y * x)

/-- Linearity of `cl.tr` over finite sums (constructive via `[DecidableEq ι]`). -/
theorem EuclideanClifford4D.tr_sum {R : Type*} [CommRing R] {C : Type*} [Ring C]
    (cl : EuclideanClifford4D R C) {ι : Type*} [DecidableEq ι] (s : Finset ι) (f : ι → C) :
    cl.tr (∑ i ∈ s, f i) = ∑ i ∈ s, cl.tr (f i) := by
  refine Finset.induction_on s ?_ ?_
  · simp [cl.tr_zero]
  · intro a s ha ih
    rw [Finset.sum_insert ha, cl.tr_add, ih, Finset.sum_insert ha]

/-- **2-Gamma Cleared Trace Identity (`[CommRing R]`):**
`2 * tr(γ_μ γ_ν) = 8 * δ_{μν}` directly from `γ_μ γ_ν + γ_ν γ_μ = 2 δ_{μν} 1`, cyclicity, and
`tr(1) = 4`. -/
theorem EuclideanClifford4D.two_mul_tr_gamma2 {R : Type*} [CommRing R] {C : Type*} [Ring C]
    (cl : EuclideanClifford4D R C) (μ ν : Fin 4) :
    2 * cl.tr (cl.gamma μ * cl.gamma ν) = 8 * delta4 μ ν := by
  have h1 := congrArg cl.tr (cl.clifford_anticomm μ ν)
  rw [cl.tr_add, cl.tr_cyc (cl.gamma ν) (cl.gamma μ), cl.tr_smulR, cl.tr_one] at h1
  linear_combination h1

/-- **4-Gamma Cleared Trace Identity (`[CommRing R]`):**
Moving `γ_μ` past `γ_ν, γ_ρ, γ_σ` via the Clifford anticommutation relation and applying trace
cyclicity proves unconditionally over ANY `[CommRing R]`:
`4 * tr(γ_μ γ_ν γ_ρ γ_σ) = 16 * (δ_{μν} δ_{ρσ} - δ_{μρ} δ_{νσ} + δ_{μσ} δ_{νρ})`. -/
theorem EuclideanClifford4D.four_mul_tr_gamma4 {R : Type*} [CommRing R] {C : Type*} [Ring C]
    (cl : EuclideanClifford4D R C) (μ ν ρ σ : Fin 4) :
    4 * cl.tr (cl.gamma μ * cl.gamma ν * cl.gamma ρ * cl.gamma σ) =
      16 * (delta4 μ ν * delta4 ρ σ - delta4 μ ρ * delta4 ν σ + delta4 μ σ * delta4 ν ρ) := by
  have hmv : ∀ a b : Fin 4,
      cl.gamma a * cl.gamma b = cl.smulR (2 * delta4 a b) 1 - cl.gamma b * cl.gamma a := by
    intro a b
    exact eq_sub_of_add_eq (cl.clifford_anticomm a b)
  have hstep1 :
      cl.gamma μ * cl.gamma ν * cl.gamma ρ * cl.gamma σ =
        cl.smulR (2 * delta4 μ ν) (cl.gamma ρ * cl.gamma σ) -
          cl.gamma ν * (cl.gamma μ * cl.gamma ρ) * cl.gamma σ := by
    rw [hmv μ ν, sub_mul, sub_mul]
    have hsm : cl.smulR (2 * delta4 μ ν) (1 : C) * cl.gamma ρ * cl.gamma σ =
        cl.smulR (2 * delta4 μ ν) (cl.gamma ρ * cl.gamma σ) := by
      rw [← cl.smulR_mul_left, one_mul, ← cl.smulR_mul_left]
    rw [hsm]
    simp only [mul_assoc]
  have hstep2 :
      cl.gamma ν * (cl.gamma μ * cl.gamma ρ) * cl.gamma σ =
        cl.smulR (2 * delta4 μ ρ) (cl.gamma ν * cl.gamma σ) -
          cl.gamma ν * cl.gamma ρ * (cl.gamma μ * cl.gamma σ) := by
    rw [hmv μ ρ, mul_sub, sub_mul]
    have hsm : cl.gamma ν * cl.smulR (2 * delta4 μ ρ) (1 : C) * cl.gamma σ =
        cl.smulR (2 * delta4 μ ρ) (cl.gamma ν * cl.gamma σ) := by
      rw [← cl.smulR_mul_right, mul_one, ← cl.smulR_mul_left]
    rw [hsm]
    simp only [mul_assoc]
  have hstep3 :
      cl.gamma ν * cl.gamma ρ * (cl.gamma μ * cl.gamma σ) =
        cl.smulR (2 * delta4 μ σ) (cl.gamma ν * cl.gamma ρ) -
          cl.gamma ν * cl.gamma ρ * cl.gamma σ * cl.gamma μ := by
    rw [hmv μ σ, mul_sub]
    have hsm : cl.gamma ν * cl.gamma ρ * cl.smulR (2 * delta4 μ σ) (1 : C) =
        cl.smulR (2 * delta4 μ σ) (cl.gamma ν * cl.gamma ρ) := by
      rw [← cl.smulR_mul_right, mul_one]
    rw [hsm]
    simp only [mul_assoc]
  have hcomb :
      cl.gamma μ * cl.gamma ν * cl.gamma ρ * cl.gamma σ +
        cl.gamma ν * cl.gamma ρ * cl.gamma σ * cl.gamma μ =
      cl.smulR (2 * delta4 μ ν) (cl.gamma ρ * cl.gamma σ) +
        (-(cl.smulR (2 * delta4 μ ρ) (cl.gamma ν * cl.gamma σ)) +
          cl.smulR (2 * delta4 μ σ) (cl.gamma ν * cl.gamma ρ)) := by
    rw [hstep1, hstep2, hstep3]
    abel
  have htr := congrArg cl.tr hcomb
  have hcyc :
      cl.tr (cl.gamma ν * cl.gamma ρ * cl.gamma σ * cl.gamma μ) =
        cl.tr (cl.gamma μ * cl.gamma ν * cl.gamma ρ * cl.gamma σ) := by
    rw [cl.tr_cyc (cl.gamma ν * cl.gamma ρ * cl.gamma σ) (cl.gamma μ)]
    simp only [mul_assoc]
  rw [cl.tr_add, hcyc, cl.tr_add, cl.tr_add, cl.tr_neg,
    cl.tr_smulR, cl.tr_smulR, cl.tr_smulR] at htr
  have h2a := cl.two_mul_tr_gamma2 ρ σ
  have h2b := cl.two_mul_tr_gamma2 ν σ
  have h2c := cl.two_mul_tr_gamma2 ν ρ
  linear_combination 2 * htr + 2 * delta4 μ ν * h2a - 2 * delta4 μ ρ * h2b + 2 * delta4 μ σ * h2c

/-- Spinor curvature contraction `S(F) := ∑_{μ,ν} F_{μν} γ_μ γ_ν` (so `E_Dirac = -(i/2) S(F)`
and `4 E_Dirac² = -S(F)²`). -/
def EuclideanClifford4D.diracCurvSum {R : Type*} [CommRing R] {C : Type*} [Ring C]
    (cl : EuclideanClifford4D R C) (F : Kernel4 R) : C :=
  ∑ μ : Fin 4, ∑ ν : Fin 4, cl.smulR (F μ ν) (cl.gamma μ * cl.gamma ν)

/-- **4D Dirac Spinor Paramagnetic Trace Theorem (`[CommRing R]`):**
For ANY 4D Euclidean Clifford algebra `cl` and ANY antisymmetric field strength `F`
(`F μ ν = -F ν μ`, `F μ μ = 0`), contracting `four_mul_tr_gamma4` proves:
`4 * tr(S(F)²) = -32 * F²` over ANY `[CommRing R]`.
Since `E_Dirac = -(i/2) S(F)` obeys `4 E_Dirac² = -S(F)²`, this gives `16 * tr(E_Dirac²) = 32 * F²`,
i.e. `tr(E_Dirac²) = +2 * F²` (`c_E^{Dirac} = 2`, proved without division on strictly ordered rings). -/
theorem EuclideanClifford4D.diracCurvSum_sq_trace_cleared {R : Type*} [CommRing R]
    {C : Type*} [Ring C] (cl : EuclideanClifford4D R C)
    (F : Kernel4 R)
    (hAnti : ∀ μ ν : Fin 4, F μ ν = -F ν μ)
    (hDiag : ∀ μ : Fin 4, F μ μ = 0) :
    4 * cl.tr (cl.diracCurvSum F * cl.diracCurvSum F) = -32 * fieldStrengthSq F := by
  have hexp :
      cl.diracCurvSum F * cl.diracCurvSum F =
        ∑ μ : Fin 4, ∑ ν : Fin 4, ∑ ρ : Fin 4, ∑ σ : Fin 4,
          cl.smulR (F μ ν * F ρ σ) (cl.gamma μ * cl.gamma ν * cl.gamma ρ * cl.gamma σ) := by
    unfold EuclideanClifford4D.diracCurvSum
    rw [Finset.sum_mul]
    refine Finset.sum_congr rfl ?_
    intro μ _
    rw [Finset.sum_mul]
    refine Finset.sum_congr rfl ?_
    intro ν _
    rw [Finset.mul_sum]
    refine Finset.sum_congr rfl ?_
    intro ρ _
    rw [Finset.mul_sum]
    refine Finset.sum_congr rfl ?_
    intro σ _
    rw [← cl.smulR_mul_left, ← cl.smulR_mul_right, ← cl.smulR_mul]
    simp only [mul_assoc]
  rw [hexp, cl.tr_sum, Finset.mul_sum]
  have hinner :
      ∑ μ : Fin 4, 4 * cl.tr (∑ ν : Fin 4, ∑ ρ : Fin 4, ∑ σ : Fin 4,
        cl.smulR (F μ ν * F ρ σ) (cl.gamma μ * cl.gamma ν * cl.gamma ρ * cl.gamma σ)) =
      ∑ μ : Fin 4, ∑ ν : Fin 4, ∑ ρ : Fin 4, ∑ σ : Fin 4,
        16 * (F μ ν * F ρ σ) *
          (delta4 μ ν * delta4 ρ σ - delta4 μ ρ * delta4 ν σ + delta4 μ σ * delta4 ν ρ) := by
    refine Finset.sum_congr rfl ?_
    intro μ _
    rw [cl.tr_sum, Finset.mul_sum]
    refine Finset.sum_congr rfl ?_
    intro ν _
    rw [cl.tr_sum, Finset.mul_sum]
    refine Finset.sum_congr rfl ?_
    intro ρ _
    rw [cl.tr_sum, Finset.mul_sum]
    refine Finset.sum_congr rfl ?_
    intro σ _
    rw [cl.tr_smulR]
    have h4 := cl.four_mul_tr_gamma4 μ ν ρ σ
    linear_combination (F μ ν * F ρ σ) * h4
  rw [hinner]
  have hsum_eval :
      ∑ μ : Fin 4, ∑ ν : Fin 4, ∑ ρ : Fin 4, ∑ σ : Fin 4,
        16 * (F μ ν * F ρ σ) *
          (delta4 μ ν * delta4 ρ σ - delta4 μ ρ * delta4 ν σ + delta4 μ σ * delta4 ν ρ) =
      ∑ μ : Fin 4, ∑ ν : Fin 4, (-32) * (F μ ν * F μ ν) := by
    refine Finset.sum_congr rfl ?_
    intro μ _
    refine Finset.sum_congr rfl ?_
    intro ν _
    have hcol :
        ∑ ρ : Fin 4, ∑ σ : Fin 4,
          16 * (F μ ν * F ρ σ) *
            (delta4 μ ν * delta4 ρ σ - delta4 μ ρ * delta4 ν σ + delta4 μ σ * delta4 ν ρ) =
        16 * F μ ν * (delta4 μ ν * (∑ ρ : Fin 4, F ρ ρ) - F μ ν + F ν μ) := by
      have hsplit :
          ∀ ρ σ : Fin 4,
            16 * (F μ ν * F ρ σ) *
              (delta4 μ ν * delta4 ρ σ - delta4 μ ρ * delta4 ν σ + delta4 μ σ * delta4 ν ρ) =
            16 * F μ ν * delta4 μ ν * (F ρ σ * delta4 ρ σ) -
              16 * F μ ν * (F ρ σ * (delta4 μ ρ * delta4 ν σ)) +
              16 * F μ ν * (F ρ σ * (delta4 μ σ * delta4 ν ρ)) := by
        intro ρ σ; ring
      simp_rw [hsplit, Finset.sum_add_distrib, Finset.sum_sub_distrib, ← Finset.mul_sum]
      have hs1 : ∑ ρ : Fin 4, ∑ σ : Fin 4, F ρ σ * delta4 ρ σ = ∑ ρ : Fin 4, F ρ ρ := by
        refine Finset.sum_congr rfl ?_
        intro ρ _
        simp [delta4]
      have hs2 : ∑ ρ : Fin 4, ∑ σ : Fin 4, F ρ σ * (delta4 μ ρ * delta4 ν σ) = F μ ν := by
        simp [delta4]
      have hs3 : ∑ ρ : Fin 4, ∑ σ : Fin 4, F ρ σ * (delta4 μ σ * delta4 ν ρ) = F ν μ := by
        simp [delta4]
      rw [hs1, hs2, hs3]
      ring
    rw [hcol]
    have htrF : ∑ ρ : Fin 4, F ρ ρ = 0 := by
      refine Finset.sum_eq_zero ?_
      intro ρ _
      exact hDiag ρ
    rw [htrF, hAnti ν μ]
    ring
  rw [hsum_eval]
  unfold fieldStrengthSq
  rw [Finset.mul_sum]
  refine Finset.sum_congr rfl ?_
  intro μ _
  rw [Finset.mul_sum]

/-- Un-cleared Dirac paramagnetic trace `tr(S(F)²) = -8 * F²` (so `tr(E_Dirac²) = +2 * F²`)
over any strictly ordered commutative ring (cancelling the positive integer `4`). -/
theorem EuclideanClifford4D.diracCurvSum_sq_trace_ordered
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {C : Type*} [Ring C] (cl : EuclideanClifford4D R C)
    (F : Kernel4 R)
    (hAnti : ∀ μ ν : Fin 4, F μ ν = -F ν μ)
    (hDiag : ∀ μ : Fin 4, F μ μ = 0) :
    cl.tr (cl.diracCurvSum F * cl.diracCurvSum F) = -8 * fieldStrengthSq F := by
  have h := cl.diracCurvSum_sq_trace_cleared F hAnti hDiag
  linarith

end AbstractClifford4DTrace

section KoszulSpinorExteriorAlgebra

/-- Concrete associative ring wrapper on `Kernel4 R` representing `End(Λ•(W))` for `dim W = 2`
with basis `0 ↦ 1`, `1 ↦ e₁ ∧ e₂` (`S⁺ = Λ^{even}(W)`), `2 ↦ e₁`, `3 ↦ e₂` (`S⁻ = Λ^{odd}(W)`),
using zero coordinate-array types. -/
structure EndK4 (R : Type*) where
  val : Kernel4 R

/-- Extensionality for `EndK4 R`. -/
theorem EndK4.ext {R : Type*} {A B : EndK4 R} (h : ∀ i j : Fin 4, A.val i j = B.val i j) :
    A = B := by
  cases A; cases B; congr; funext i j; exact h i j

set_option warn.classDefReducibility false in
/-- Constructive ring structure on `EndK4 R` (direct `Fin 4` kernel composition; intentionally not
a global typeclass instance). -/
def endK4Ring (R : Type*) [CommRing R] : Ring (EndK4 R) where
  add A B := ⟨fun i j => A.val i j + B.val i j⟩
  add_assoc A B C := EndK4.ext fun i j => add_assoc (A.val i j) (B.val i j) (C.val i j)
  zero := ⟨fun _ _ => 0⟩
  zero_add A := EndK4.ext fun i j => zero_add (A.val i j)
  add_zero A := EndK4.ext fun i j => add_zero (A.val i j)
  nsmul n A := ⟨fun i j => n • A.val i j⟩
  nsmul_zero A := EndK4.ext fun i j => zero_nsmul (A.val i j)
  nsmul_succ n A := EndK4.ext fun i j => succ_nsmul (A.val i j) n
  neg A := ⟨fun i j => -A.val i j⟩
  sub A B := ⟨fun i j => A.val i j - B.val i j⟩
  sub_eq_add_neg A B := EndK4.ext fun i j => sub_eq_add_neg (A.val i j) (B.val i j)
  zsmul z A := ⟨fun i j => z • A.val i j⟩
  zsmul_zero' A := EndK4.ext fun i j => zero_zsmul (A.val i j)
  zsmul_succ' n A := EndK4.ext fun i j => by
    change ((n + 1 : ℕ) : ℤ) • A.val i j = ((n : ℕ) : ℤ) • A.val i j + A.val i j
    rw [Nat.cast_add, Nat.cast_one, add_zsmul, one_zsmul]
  zsmul_neg' n A := EndK4.ext fun i j => by
    change Int.negSucc n • A.val i j = -(((n + 1 : ℕ) : ℤ) • A.val i j)
    rw [negSucc_zsmul, natCast_zsmul]
  neg_add_cancel A := EndK4.ext fun i j => neg_add_cancel (A.val i j)
  add_comm A B := EndK4.ext fun i j => add_comm (A.val i j) (B.val i j)
  mul A B := ⟨compK4 A.val B.val⟩
  one := ⟨idK4⟩
  mul_assoc A B C := EndK4.ext fun i j => by
    change compK4 (compK4 A.val B.val) C.val i j = compK4 A.val (compK4 B.val C.val) i j
    simp only [compK4, Fin.sum_univ_four]
    ring
  one_mul A := EndK4.ext fun i j => by
    change compK4 idK4 A.val i j = A.val i j
    fin_cases i <;> simp [compK4, idK4, delta4]
  mul_one A := EndK4.ext fun i j => by
    change compK4 A.val idK4 i j = A.val i j
    fin_cases j <;> simp [compK4, idK4, delta4]
  left_distrib A B C := EndK4.ext fun i j => by
    change compK4 A.val (fun a b => B.val a b + C.val a b) i j =
      compK4 A.val B.val i j + compK4 A.val C.val i j
    simp only [compK4, Fin.sum_univ_four]
    ring
  right_distrib A B C := EndK4.ext fun i j => by
    change compK4 (fun a b => A.val a b + B.val a b) C.val i j =
      compK4 A.val C.val i j + compK4 B.val C.val i j
    simp only [compK4, Fin.sum_univ_four]
    ring
  zero_mul A := EndK4.ext fun i j => by
    change compK4 (fun _ _ => (0 : R)) A.val i j = 0
    simp [compK4]
  mul_zero A := EndK4.ext fun i j => by
    change compK4 A.val (fun _ _ => (0 : R)) i j = 0
    simp [compK4]

/-- Koszul exterior multiplication operator `ε_a = e_a ∧ (-)` on `S = Λ•(W)` (`a : Fin 2`)
in the graded basis `(1, e₁ ∧ e₂ | e₁, e₂)`:
- `ε₀`: `1 ↦ e₁` (`0 ↦ 2`), `e₂ ↦ e₁ ∧ e₂` (`3 ↦ 1`);
- `ε₁`: `1 ↦ e₂` (`0 ↦ 3`), `e₁ ↦ -e₁ ∧ e₂` (`2 ↦ -1`). -/
def koszulExtOp {R : Type*} [CommRing R] : Fin 2 → Kernel4 R
  | ⟨0, _⟩ => fun i j => if (i = 2 ∧ j = 0) ∨ (i = 1 ∧ j = 3) then 1 else 0
  | ⟨1, _⟩ => fun i j => if i = 3 ∧ j = 0 then 1 else if i = 1 ∧ j = 2 then -1 else 0

/-- Koszul interior contraction operator `ι_a = ε_aᵀ` on `S = Λ•(W)` (`a : Fin 2`). -/
def koszulIntOp {R : Type*} [CommRing R] (a : Fin 2) : Kernel4 R :=
  fun i j => koszulExtOp a j i

/-- Koszul parity / chirality grading operator `γ₅ = diag(+1, +1, -1, -1)` separating
`S⁺ = Λ^{even}(W)` (rank `2`) from `S⁻ = Λ^{odd}(W)` (rank `2`). -/
def koszulChiralityGrading {R : Type*} [CommRing R] : Kernel4 R :=
  fun i j => if i = j then (if i.val < 2 then 1 else -1) else 0

/-- Scalar scaling on `Kernel4 R`. -/
def smulK4 {R : Type*} [CommRing R] (r : R) (A : Kernel4 R) : Kernel4 R :=
  fun i j => r * A i j

/-- Pointwise addition on `Kernel4 R`. -/
def addK4 {R : Type*} [CommRing R] (A B : Kernel4 R) : Kernel4 R :=
  fun i j => A i j + B i j

/-- Pointwise subtraction on `Kernel4 R`. -/
def subK4 {R : Type*} [CommRing R] (A B : Kernel4 R) : Kernel4 R :=
  fun i j => A i j - B i j

/-- **4D Euclidean Clifford Operators Constructed Directly from Koszul Exterior/Interior Operators:**
On `S = Λ•(W)` (`dim W = 2`, `rank = 4`) over any `[CommRing R]` with `imUnit² = -1`:
- `γ₀ = ε₀ + ι₀`,
- `γ₁ = imUnit * (ε₀ - ι₀)`,
- `γ₂ = ε₁ + ι₁`,
- `γ₃ = imUnit * (ε₁ - ι₁)`. -/
def koszulSpinorGamma {R : Type*} [CommRing R] (imUnit : R) : Fin 4 → Kernel4 R
  | ⟨0, _⟩ => addK4 (koszulExtOp 0) (koszulIntOp 0)
  | ⟨1, _⟩ => smulK4 imUnit (subK4 (koszulExtOp 0) (koszulIntOp 0))
  | ⟨2, _⟩ => addK4 (koszulExtOp 1) (koszulIntOp 1)
  | ⟨3, _⟩ => smulK4 imUnit (subK4 (koszulExtOp 1) (koszulIntOp 1))

/-- **Koszul Canonical Anticommutation Relations (CAR) & Chirality Grading on `S = Λ•(W)` (`[CommRing R]`):**
Proves directly on `S = Λ^{even}(W) ⊕ Λ^{odd}(W)`:
1. `{ε_a, ε_b} = 0` and `{ι_a, ι_b} = 0`;
2. `{ε_a, ι_b} = δ_{ab} I₄`;
3. `γ₅² = I₄`, `tr(γ₅) = 0` (equal Weyl ranks `2 = 2`), and `{γ₅, ε_a} = {γ₅, ι_a} = 0`! -/
theorem koszul_spinor_car_and_chirality {R : Type*} [CommRing R] :
    (∀ a b : Fin 2, ∀ i j : Fin 4,
      compK4 (koszulExtOp (R := R) a) (koszulExtOp b) i j +
        compK4 (koszulExtOp b) (koszulExtOp a) i j = 0) ∧
    (∀ a b : Fin 2, ∀ i j : Fin 4,
      compK4 (koszulIntOp (R := R) a) (koszulIntOp b) i j +
        compK4 (koszulIntOp b) (koszulIntOp a) i j = 0) ∧
    (∀ a b : Fin 2, ∀ i j : Fin 4,
      compK4 (koszulExtOp (R := R) a) (koszulIntOp b) i j +
        compK4 (koszulIntOp b) (koszulExtOp a) i j = (if a = b then idK4 i j else 0)) ∧
    (∀ i j : Fin 4, compK4 (koszulChiralityGrading (R := R)) koszulChiralityGrading i j = idK4 i j) ∧
    traceK4 (koszulChiralityGrading (R := R)) = 0 ∧
    (∀ a : Fin 2, ∀ i j : Fin 4,
      compK4 (koszulChiralityGrading (R := R)) (koszulExtOp a) i j +
        compK4 (koszulExtOp a) koszulChiralityGrading i j = 0) ∧
    (∀ a : Fin 2, ∀ i j : Fin 4,
      compK4 (koszulChiralityGrading (R := R)) (koszulIntOp a) i j +
        compK4 (koszulIntOp a) koszulChiralityGrading i j = 0) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro a b i j
    fin_cases a <;> fin_cases b <;> fin_cases i <;> fin_cases j <;>
      simp [compK4, koszulExtOp]
  · intro a b i j
    fin_cases a <;> fin_cases b <;> fin_cases i <;> fin_cases j <;>
      simp [compK4, koszulIntOp, koszulExtOp]
  · intro a b i j
    fin_cases a <;> fin_cases b <;> fin_cases i <;> fin_cases j <;>
      simp [compK4, koszulIntOp, koszulExtOp, idK4, delta4]
  · intro i j
    fin_cases i <;> fin_cases j <;>
      simp [compK4, koszulChiralityGrading, idK4, delta4]
  · simp [traceK4, koszulChiralityGrading, Fin.sum_univ_four]
  · intro a i j
    fin_cases a <;> fin_cases i <;> fin_cases j <;>
      simp [compK4, koszulChiralityGrading, koszulExtOp]
  · intro a i j
    fin_cases a <;> fin_cases i <;> fin_cases j <;>
      simp [compK4, koszulChiralityGrading, koszulIntOp, koszulExtOp]

/-- Helper: bilinearity of `compK4` for algebraic assembly of Clifford anticommutators from CAR. -/
private lemma compK4_add_left {R : Type*} [CommRing R] (A B C : Kernel4 R) (i j : Fin 4) :
    compK4 (addK4 A B) C i j = compK4 A C i j + compK4 B C i j := by
  simp only [compK4, addK4, Fin.sum_univ_four]; ring

private lemma compK4_add_right {R : Type*} [CommRing R] (A B C : Kernel4 R) (i j : Fin 4) :
    compK4 A (addK4 B C) i j = compK4 A B i j + compK4 A C i j := by
  simp only [compK4, addK4, Fin.sum_univ_four]; ring

private lemma compK4_sub_left {R : Type*} [CommRing R] (A B C : Kernel4 R) (i j : Fin 4) :
    compK4 (subK4 A B) C i j = compK4 A C i j - compK4 B C i j := by
  simp only [compK4, subK4, Fin.sum_univ_four]; ring

private lemma compK4_sub_right {R : Type*} [CommRing R] (A B C : Kernel4 R) (i j : Fin 4) :
    compK4 A (subK4 B C) i j = compK4 A B i j - compK4 A C i j := by
  simp only [compK4, subK4, Fin.sum_univ_four]; ring

private lemma compK4_smul_left {R : Type*} [CommRing R] (r : R) (A B : Kernel4 R) (i j : Fin 4) :
    compK4 (smulK4 r A) B i j = r * compK4 A B i j := by
  simp only [compK4, smulK4, Fin.sum_univ_four]; ring

private lemma compK4_smul_right {R : Type*} [CommRing R] (r : R) (A B : Kernel4 R) (i j : Fin 4) :
    compK4 A (smulK4 r B) i j = r * compK4 A B i j := by
  simp only [compK4, smulK4, Fin.sum_univ_four]; ring

/-- **Koszul-Constructed 4D Clifford Anticommutation & Chirality Anticommutation (`[CommRing R]`):**
Proves purely algebraically from `koszul_spinor_car_and_chirality` (no 256-case expansion!) that
the Koszul exterior/interior operators `koszulSpinorGamma imUnit` satisfy:
1. `γ_μ ∘ γ_ν + γ_ν ∘ γ_μ = 2 δ_{μν} I₄` for all `μ, ν : Fin 4`;
2. `γ₅ ∘ γ_μ + γ_μ ∘ γ₅ = 0` for all `μ : Fin 4` (every `γ_μ` maps `S⁺ ↔ S⁻`). -/
theorem koszulSpinorGamma_anticomm_and_chirality {R : Type*} [CommRing R]
    (imUnit : R) (hi : imUnit * imUnit = -1) :
    (∀ μ ν i j : Fin 4,
      compK4 (koszulSpinorGamma imUnit μ) (koszulSpinorGamma imUnit ν) i j +
        compK4 (koszulSpinorGamma imUnit ν) (koszulSpinorGamma imUnit μ) i j =
      2 * delta4 μ ν * idK4 i j) ∧
    (∀ μ i j : Fin 4,
      compK4 koszulChiralityGrading (koszulSpinorGamma imUnit μ) i j +
        compK4 (koszulSpinorGamma imUnit μ) koszulChiralityGrading i j = 0) := by
  obtain ⟨hEE, hII, hEI, _, _, hGE, hGI⟩ := koszul_spinor_car_and_chirality (R := R)
  have hEI00 : ∀ i j, compK4 (koszulExtOp (R := R) 0) (koszulIntOp 0) i j +
      compK4 (koszulIntOp 0) (koszulExtOp 0) i j = idK4 i j := fun i j => by simpa using hEI 0 0 i j
  have hEI11 : ∀ i j, compK4 (koszulExtOp (R := R) 1) (koszulIntOp 1) i j +
      compK4 (koszulIntOp 1) (koszulExtOp 1) i j = idK4 i j := fun i j => by simpa using hEI 1 1 i j
  have hEI01 : ∀ i j, compK4 (koszulExtOp (R := R) 0) (koszulIntOp 1) i j +
      compK4 (koszulIntOp 1) (koszulExtOp 0) i j = 0 := fun i j => by simpa using hEI 0 1 i j
  have hEI10 : ∀ i j, compK4 (koszulExtOp (R := R) 1) (koszulIntOp 0) i j +
      compK4 (koszulIntOp 0) (koszulExtOp 1) i j = 0 := fun i j => by simpa using hEI 1 0 i j
  refine ⟨?_, ?_⟩
  · intro μ ν i j
    fin_cases μ <;> fin_cases ν <;>
      simp [koszulSpinorGamma, delta4, compK4_add_left, compK4_add_right, compK4_sub_left,
        compK4_sub_right, compK4_smul_left, compK4_smul_right]
    · linear_combination hEE 0 0 i j + hII 0 0 i j + 2 * hEI00 i j
    · linear_combination imUnit * (hEE 0 0 i j - hII 0 0 i j)
    · linear_combination hEE 0 1 i j + hII 0 1 i j + hEI01 i j + hEI10 i j
    · linear_combination imUnit * (hEE 0 1 i j - hII 0 1 i j - hEI01 i j + hEI10 i j)
    · linear_combination imUnit * (hEE 0 0 i j - hII 0 0 i j)
    · linear_combination imUnit * imUnit * (hEE 0 0 i j + hII 0 0 i j - 2 * hEI00 i j) -
        2 * idK4 i j * hi
    · linear_combination imUnit * (hEE 0 1 i j - hII 0 1 i j + hEI01 i j - hEI10 i j)
    · linear_combination imUnit * imUnit * (hEE 0 1 i j + hII 0 1 i j - hEI01 i j - hEI10 i j)
    · linear_combination hEE 1 0 i j + hII 1 0 i j + hEI10 i j + hEI01 i j
    · linear_combination imUnit * (hEE 1 0 i j - hII 1 0 i j - hEI10 i j + hEI01 i j)
    · linear_combination hEE 1 1 i j + hII 1 1 i j + 2 * hEI11 i j
    · linear_combination imUnit * (hEE 1 1 i j - hII 1 1 i j)
    · linear_combination imUnit * (hEE 1 0 i j - hII 1 0 i j + hEI10 i j - hEI01 i j)
    · linear_combination imUnit * imUnit * (hEE 1 0 i j + hII 1 0 i j - hEI10 i j - hEI01 i j)
    · linear_combination imUnit * (hEE 1 1 i j - hII 1 1 i j)
    · linear_combination imUnit * imUnit * (hEE 1 1 i j + hII 1 1 i j - 2 * hEI11 i j) -
        2 * idK4 i j * hi
  · intro μ i j
    fin_cases μ <;>
      simp only [koszulSpinorGamma, compK4_add_left, compK4_add_right, compK4_sub_left,
        compK4_sub_right, compK4_smul_left, compK4_smul_right]
    · linear_combination hGE 0 i j + hGI 0 i j
    · linear_combination imUnit * (hGE 0 i j - hGI 0 i j)
    · linear_combination hGE 1 i j + hGI 1 i j
    · linear_combination imUnit * (hGE 1 i j - hGI 1 i j)

/-- Constructive non-vacuous witness of `EuclideanClifford4D R (EndK4 R)` built directly from
the spinor Koszul exterior algebra `S = Λ•(W)` (`dim W = 2`, rank `4`) over any `[CommRing R]`
carrying `imUnit² = -1` (zero global instances, zero coordinate-array types). -/
def koszulEuclideanClifford4D {R : Type*} [CommRing R]
    (imUnit : R) (hi : imUnit * imUnit = -1) :
    @EuclideanClifford4D R _ (EndK4 R) (endK4Ring R) :=
  letI : Ring (EndK4 R) := endK4Ring R
  { smulR := fun r A => ⟨smulK4 r A.val⟩
    smulR_add := fun r A B => EndK4.ext fun i j => mul_add r (A.val i j) (B.val i j)
    smulR_mul_left := fun r A B => EndK4.ext fun i j =>
      (compK4_smul_left r A.val B.val i j).symm
    smulR_mul_right := fun r A B => EndK4.ext fun i j =>
      (compK4_smul_right r A.val B.val i j).symm
    smulR_one := fun A => EndK4.ext fun i j => one_mul (A.val i j)
    smulR_zero := fun A => EndK4.ext fun i j => zero_mul (A.val i j)
    smulR_mul := fun r s A => EndK4.ext fun i j => mul_assoc r s (A.val i j)
    gamma := fun μ => ⟨koszulSpinorGamma imUnit μ⟩
    clifford_anticomm := fun μ ν => EndK4.ext fun a b =>
      (koszulSpinorGamma_anticomm_and_chirality imUnit hi).1 μ ν a b
    tr := fun A => traceK4 A.val
    tr_zero := by change traceK4 (fun _ _ => (0 : R)) = 0; simp [traceK4]
    tr_add := fun A B => by
      change ∑ μ : Fin 4, (A.val μ μ + B.val μ μ) = (∑ μ : Fin 4, A.val μ μ) + ∑ μ : Fin 4, B.val μ μ
      exact Finset.sum_add_distrib
    tr_neg := fun (A : EndK4 R) => by
      change ∑ μ : Fin 4, (-(A.val μ μ)) = -(∑ μ : Fin 4, A.val μ μ)
      exact Finset.sum_neg_distrib (s := Finset.univ) (f := fun μ : Fin 4 => A.val μ μ)
    tr_smulR := fun r A => by
      change ∑ μ : Fin 4, (r * A.val μ μ) = r * ∑ μ : Fin 4, A.val μ μ
      rw [Finset.mul_sum]
    tr_one := traceK4_idK4
    tr_cyc := fun A B => traceK4_comp_comm A.val B.val }

end KoszulSpinorExteriorAlgebra

section SeeleyDeWittAssemblyAndN34Wiring

/-- Cleared `6 * β₀` assembled from the Koszul gauge resolution `Ω⁰ ⊕ Ω⁰[-1] → Ω¹`, the spinor
Koszul factor `S = Λ•(W)` (`r = 4`, `c_E = 2`), and complex scalars (`r = 1`, `c_E = 0`). -/
def clearedSixBeta0KoszulSeeleyDeWitt {R : Type*} [CommRing R]
    (d : ℕ) (C_A T_F n_f T_s n_s : R) : R :=
  koszulGaugeSupertraceSixBeta0 d * C_A -
    clearedTwelveB4 2 4 * T_F * n_f +
    2 * clearedTwelveB4 0 1 * T_s * n_s

/-- Cleared `3 * β₀` in 4D: `11 * C_A - 4 * T_F * n_f - T_s * n_s`. -/
def clearedThreeBeta0 {R : Type*} [CommRing R] (C_A T_F n_f T_s n_s : R) : R :=
  11 * C_A - 4 * T_F * n_f - T_s * n_s

/-- **Koszul-Bicomplex 4D Seeley–DeWitt Grand Theorem (`[CommRing R]`):**
Combines the Koszul gauge-resolution supertrace (`26 - d`), the spinor Koszul factor `S = Λ•(W)`
(`-8 = 2 * (-4)` per Dirac flavour, `-4 = 2 * (-2)` per Weyl flavour), and complex scalars
(`-2 = 2 * (-1)` per complex scalar, `-1` per real scalar):
1. At `d = 4`, `clearedSixBeta0KoszulSeeleyDeWitt 4 C_A T_F n_f T_s n_s =
   2 * (11 * C_A - 4 * T_F * n_f - T_s * n_s)`;
2. With `2 * T_F = 1`, `n_s = 0`, and `C_A = casimirAdj N = N`, recovers
   `2 * threeBetaZeroQCD N n_f = 2 * (11 N - 2 n_f)` directly from `CasimirBetaZeroAndFanoColourBridge`. -/
theorem seeley_dewitt_koszul_beta0_grand_theorem {R : Type*} [CommRing R]
    (C_A T_F n_f T_s n_s N : R) (hTF : 2 * T_F = 1) :
    (-clearedTwelveB4 2 (4 : R) = -8) ∧
    (2 * clearedTwelveB4 0 (1 : R) = -2) ∧
    (clearedSixBeta0KoszulSeeleyDeWitt 4 C_A T_F n_f T_s n_s =
      2 * clearedThreeBeta0 C_A T_F n_f T_s n_s) ∧
    (clearedSixBeta0KoszulSeeleyDeWitt 4 (casimirAdj N) T_F n_f 0 0 =
      2 * threeBetaZeroQCD N n_f) := by
  have hg4 := (koszul_gauge_resolution_supertrace (R := R) 4).2.2.2.2.2.2.1
  refine ⟨?_, ?_, ?_, ?_⟩
  · unfold clearedTwelveB4; norm_num
  · unfold clearedTwelveB4; norm_num
  · unfold clearedSixBeta0KoszulSeeleyDeWitt clearedThreeBeta0 clearedTwelveB4
    rw [hg4]; ring
  · unfold clearedSixBeta0KoszulSeeleyDeWitt clearedTwelveB4 threeBetaZeroQCD
      threeBetaZeroFromLoop casimirAdj twoDynkinFund
    rw [hg4]
    linear_combination -4 * n_f * hTF

/-- **Honest QOU Bridge Boundary (`qou-4rhd`, `qou-bwwr`):**
Explicitly isolates the two continuum inputs needed to connect the discrete `N34` colour-volume
pin (`sixChooseThreeRing rankN = 6 ↔ rankN = 3`) to the 4D Koszul Seeley–DeWitt coefficient
`β₀ = (11/3) C_A - (4/3) T_F n_f`:
1. `spacetimeDim = 4` (giving Koszul gauge supertrace `26 - d = 22 = 2 * 11`);
2. `vecParamagCoeff = 4` (the spin-1 background-field Weitzenböck trace `tr(E_vec²) = 4 F²`
   for `E_vec = 2 i F`).
This guarantees zero overclaim that the braid/Casimir layer alone derives `11`. -/
structure SeeleyDeWittQOUHypotheses (R : Type*) [CommRing R] where
  rankN : R
  h_n34_pin : sixChooseThreeRing rankN = 6
  spacetimeDim : ℕ
  h_dim4 : spacetimeDim = 4
  vecParamagCoeff : R
  h_weitzenbock : vecParamagCoeff = 4

/-- From `SeeleyDeWittQOUHypotheses R`, proves `rankN = 3`, `6 * β₀ = 2 * (33 - 2 * n_f)`,
`3 * β₀(n_f = 6) = 21`, and asymptotic freedom `0 < 3 * β₀ ↔ n_f ≤ 16`. -/
theorem seeley_dewitt_qou_su3_bridge
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (H : SeeleyDeWittQOUHypotheses R) (T_F : R) (hTF : 2 * T_F = 1) (nf : ℕ) :
    H.rankN = 3 ∧
    ((clearedTwelveB4 H.vecParamagCoeff (exteriorFormRank H.spacetimeDim 1) -
        2 * clearedTwelveB4 0 (exteriorFormRank H.spacetimeDim 0)) * casimirAdj H.rankN -
      clearedTwelveB4 2 4 * T_F * (nf : R) =
      2 * threeBetaZeroQCD 3 (nf : R)) ∧
    threeBetaZeroQCD (3 : R) 6 = 21 ∧
    ((0 : R) < threeBetaZeroQCD 3 (nf : R) ↔ nf ≤ 16) := by
  have hN : H.rankN = 3 := (n34_unique_rank_three_volume_ring H.rankN).mp H.h_n34_pin
  refine ⟨hN, ?_, ?_, (qcd_asymptotic_freedom_iff_le_sixteen (R := R)).2 nf⟩
  · rw [hN, H.h_dim4, H.h_weitzenbock]
    simp only [clearedTwelveB4, exteriorFormRank, casimirAdj, threeBetaZeroQCD,
      threeBetaZeroFromLoop, twoDynkinFund, Nat.choose_one_right, Nat.choose_zero_right,
      Nat.cast_ofNat, Nat.cast_one]
    linear_combination -4 * (nf : R) * hTF
  · exact (threeBetaZeroQCD_at_three_and_ewVev_bridge (R := R) (nf : R)).2.2.2.1

end SeeleyDeWittAssemblyAndN34Wiring

/-! ==========================================================================
    PART II — FORMAL-POWER-SERIES SCHEME INVARIANCE OVER `[CommRing R]`
    ========================================================================== -/

section FormalPowerSeriesSchemeInvariance

/-- Exact coefficients of `(1 + 2 c₁ α + 3 c₂ α² + 4 c₃ α³)(β₀ α² + β₁ α³ + β₂ α⁴ + β₃ α⁵)`
modulo `α⁶` (the chain-rule LHS `-(dα̃/dα) * β(α)`). -/
def chainRuleLhsCoeffs {R : Type*} [CommRing R] (c1 c2 c3 b0 b1 b2 b3 : R) :
    R × R × R × R :=
  ( b0,
    b1 + 2 * c1 * b0,
    b2 + 2 * c1 * b1 + 3 * c2 * b0,
    b3 + 2 * c1 * b2 + 3 * c2 * b1 + 4 * c3 * b0 )

/-- Exact coefficients of `β̃₀ α̃² + β̃₁ α̃³ + β̃₂ α̃⁴ + β̃₃ α̃⁵` modulo `α⁶` where
`α̃ = α + c₁ α² + c₂ α³ + c₃ α⁴` (the chain-rule RHS `-β̃(α̃)`). -/
def chainRuleRhsCoeffs {R : Type*} [CommRing R] (c1 c2 c3 bt0 bt1 bt2 bt3 : R) :
    R × R × R × R :=
  ( bt0,
    bt1 + 2 * c1 * bt0,
    bt2 + 3 * c1 * bt1 + (c1 ^ 2 + 2 * c2) * bt0,
    bt3 + 4 * c1 * bt2 + (3 * c1 ^ 2 + 3 * c2) * bt1 + (2 * c1 * c2 + 2 * c3) * bt0 )

/-- Exact scheme-transformed 3-loop coefficient `β̃₂ = β₂ - c₁ β₁ + (c₂ - c₁²) β₀`. -/
def schemeTransformedBeta2 {R : Type*} [CommRing R] (c1 c2 b0 b1 b2 : R) : R :=
  b2 - c1 * b1 + (c2 - c1 ^ 2) * b0

/-- Exact scheme-transformed 4-loop coefficient
`β̃₃ = β₃ - 2 c₁ β₂ + c₁² β₁ + (2 c₃ - 6 c₁ c₂ + 4 c₁³) β₀`. -/
def schemeTransformedBeta3 {R : Type*} [CommRing R] (c1 c2 c3 b0 b1 b2 b3 : R) : R :=
  b3 - 2 * c1 * b2 + c1 ^ 2 * b1 + (2 * c3 - 6 * c1 * c2 + 4 * c1 ^ 3) * b0

/-- **Exact Truncated Chain-Rule Equivalence (`mod α⁶`) Over Any `[CommRing R]`:**
Matching the `α², α³, α⁴, α⁵` coefficients of `β̃(α̃(α)) = (dα̃/dα) β(α)` holds if and only if
- `β̃₀ = β₀` (universal 1-loop scheme invariance),
- `β̃₁ = β₁` (universal 2-loop scheme invariance),
- `β̃₂ = β₂ - c₁ β₁ + (c₂ - c₁²) β₀`, and
- `β̃₃ = β₃ - 2 c₁ β₂ + c₁² β₁ + (2 c₃ - 6 c₁ c₂ + 4 c₁³) β₀`. -/
theorem scheme_chain_rule_iff {R : Type*} [CommRing R]
    (c1 c2 c3 b0 b1 b2 b3 bt0 bt1 bt2 bt3 : R) :
    chainRuleRhsCoeffs c1 c2 c3 bt0 bt1 bt2 bt3 = chainRuleLhsCoeffs c1 c2 c3 b0 b1 b2 b3 ↔
      (bt0 = b0 ∧
       bt1 = b1 ∧
       bt2 = schemeTransformedBeta2 c1 c2 b0 b1 b2 ∧
       bt3 = schemeTransformedBeta3 c1 c2 c3 b0 b1 b2 b3) := by
  unfold chainRuleRhsCoeffs chainRuleLhsCoeffs schemeTransformedBeta2 schemeTransformedBeta3
  simp only [Prod.mk.injEq]
  constructor
  · rintro ⟨h2, h3, h4, h5⟩
    have hb0 : bt0 = b0 := h2
    have hb1 : bt1 = b1 := by linear_combination h3 - 2 * c1 * hb0
    have hb2 : bt2 = b2 - c1 * b1 + (c2 - c1 ^ 2) * b0 := by
      linear_combination h4 - 3 * c1 * hb1 - (c1 ^ 2 + 2 * c2) * hb0
    have hb3 : bt3 = b3 - 2 * c1 * b2 + c1 ^ 2 * b1 + (2 * c3 - 6 * c1 * c2 + 4 * c1 ^ 3) * b0 := by
      linear_combination h5 - 4 * c1 * hb2 - (3 * c1 ^ 2 + 3 * c2) * hb1 -
        (2 * c1 * c2 + 2 * c3) * hb0
    exact ⟨hb0, hb1, hb2, hb3⟩
  · rintro ⟨rfl, rfl, rfl, rfl⟩
    refine ⟨rfl, by ring, by ring, by ring⟩

/-- **1-Loop Scheme Invariance (`β̃₀ = β₀`):** immediate consequence of the chain rule `mod α⁶`. -/
theorem scheme_beta0_invariant {R : Type*} [CommRing R]
    (c1 c2 c3 b0 b1 b2 b3 bt0 bt1 bt2 bt3 : R)
    (h : chainRuleRhsCoeffs c1 c2 c3 bt0 bt1 bt2 bt3 =
         chainRuleLhsCoeffs c1 c2 c3 b0 b1 b2 b3) :
    bt0 = b0 :=
  ((scheme_chain_rule_iff c1 c2 c3 b0 b1 b2 b3 bt0 bt1 bt2 bt3).mp h).1

/-- **2-Loop Scheme Invariance (`β̃₁ = β₁`):** immediate consequence of the chain rule `mod α⁶`. -/
theorem scheme_beta1_invariant {R : Type*} [CommRing R]
    (c1 c2 c3 b0 b1 b2 b3 bt0 bt1 bt2 bt3 : R)
    (h : chainRuleRhsCoeffs c1 c2 c3 bt0 bt1 bt2 bt3 =
         chainRuleLhsCoeffs c1 c2 c3 b0 b1 b2 b3) :
    bt1 = b1 :=
  ((scheme_chain_rule_iff c1 c2 c3 b0 b1 b2 b3 bt0 bt1 bt2 bt3).mp h).2.1

/-- **3-Loop Scheme Shift (`β̃₂ = β₂ - c₁ β₁ + (c₂ - c₁²) β₀`) & Complete Scheme Freedom:**
Whenever `IsUnit b0`, for ANY target `b2Target : R`, there exists a pure `c₁ = 0` redefinition
`α̃ = α + c₂ α³` realizing `β̃₂ = b2Target` (in particular, `b2Target = 0` is achievable in
't Hooft's scheme!). -/
theorem scheme_beta2_shift_and_freedom {R : Type*} [CommRing R]
    (b0 b1 b2 b2Target : R) (hu : IsUnit b0) :
    (∀ c1 c2 c3 b3 bt0 bt1 bt2 bt3 : R,
      chainRuleRhsCoeffs c1 c2 c3 bt0 bt1 bt2 bt3 =
        chainRuleLhsCoeffs c1 c2 c3 b0 b1 b2 b3 →
      bt2 = b2 - c1 * b1 + (c2 - c1 ^ 2) * b0) ∧
    (∃ c2 : R, schemeTransformedBeta2 0 c2 b0 b1 b2 = b2Target) := by
  refine ⟨fun c1 c2 c3 b3 bt0 bt1 bt2 bt3 h =>
      ((scheme_chain_rule_iff c1 c2 c3 b0 b1 b2 b3 bt0 bt1 bt2 bt3).mp h).2.2.1, ?_⟩
  rcases hu with ⟨u, rfl⟩
  refine ⟨(b2Target - b2) * (↑u⁻¹ : R), ?_⟩
  unfold schemeTransformedBeta2
  have hinv : (↑u⁻¹ : R) * (↑u : R) = 1 := u.inv_mul
  linear_combination (b2Target - b2) * hinv

/-- **4-Loop Scheme Shift (`β̃₃ = β₃ - 2 c₁ β₂ + c₁² β₁ + (2 c₃ - 6 c₁ c₂ + 4 c₁³) β₀`) & Freedom:**
Whenever `IsUnit (2 * b0)`, for ANY target `b3Target : R`, there exists a pure `c₁ = c₂ = 0`
redefinition `α̃ = α + c₃ α⁴` realizing `β̃₃ = b3Target` (while leaving `β₀, β₁, β₂` unchanged!). -/
theorem scheme_beta3_shift_and_freedom {R : Type*} [CommRing R]
    (b0 b1 b2 b3 b3Target : R) (hu : IsUnit (2 * b0)) :
    (∀ c1 c2 c3 bt0 bt1 bt2 bt3 : R,
      chainRuleRhsCoeffs c1 c2 c3 bt0 bt1 bt2 bt3 =
        chainRuleLhsCoeffs c1 c2 c3 b0 b1 b2 b3 →
      bt3 = b3 - 2 * c1 * b2 + c1 ^ 2 * b1 + (2 * c3 - 6 * c1 * c2 + 4 * c1 ^ 3) * b0) ∧
    (∃ c3 : R,
      schemeTransformedBeta2 0 0 b0 b1 b2 = b2 ∧
      schemeTransformedBeta3 0 0 c3 b0 b1 b2 b3 = b3Target) := by
  refine ⟨fun c1 c2 c3 bt0 bt1 bt2 bt3 h =>
      ((scheme_chain_rule_iff c1 c2 c3 b0 b1 b2 b3 bt0 bt1 bt2 bt3).mp h).2.2.2, ?_⟩
  rcases hu with ⟨u, huEq⟩
  refine ⟨(b3Target - b3) * (↑u⁻¹ : R), ?_, ?_⟩
  · unfold schemeTransformedBeta2; ring
  · unfold schemeTransformedBeta3
    have hinv : (↑u⁻¹ : R) * (2 * b0) = 1 := by
      rw [← huEq]
      exact u.inv_mul
    linear_combination (b3Target - b3) * hinv

end FormalPowerSeriesSchemeInvariance

/-! ==========================================================================
    PART III — 2-LOOP CASWELL–JONES CLEARED `SU(N)` PACKAGE & BANKS–ZAKS WINDOW
    ========================================================================== -/

section CaswellJonesTwoLoopAndBanksZaks

/-- Cleared 2-loop Caswell–Jones beta coefficient
`3 * β₁(C_A, C_F, T_F, n_f) = 34 * C_A² - 20 * C_A * T_F * n_f - 12 * C_F * T_F * n_f`
in the `a_s = α_s / (4π)` normalization (`β₀ = (11/3) C_A - (4/3) T_F n_f`).
**Honest attribution:** The integer coefficients `(34, 20, 12)` are the cited Caswell (1974) /
Jones (1974) 2-loop Feynman-integral coefficients; they are NOT derived from 1-loop Seeley–DeWitt. -/
def clearedThreeBeta1CaswellJones {R : Type*} [CommRing R] (C_A C_F T_F nf : R) : R :=
  34 * C_A ^ 2 - 20 * C_A * T_F * nf - 12 * C_F * T_F * nf

/-- Denominator-cleared `3 * N * β₁(SU(N), n_f)` using `C_A = N`, `2 N C_F = N² - 1`, `2 T_F = 1`:
`3 N β₁(SU(N), n_f) = 34 N³ - (13 N² - 3) n_f`. -/
def clearedThreeNBeta1SUN {R : Type*} [CommRing R] (N nf : R) : R :=
  34 * casimirAdj N ^ 3 - 10 * casimirAdj N ^ 2 * twoDynkinFund * nf -
    3 * twoNCasimirFund N * twoDynkinFund * nf

/-- Denominator-cleared `3 * β₁(SU(3), n_f) = 306 - 38 * n_f` (`β₁ = 102 - (38/3) n_f`). -/
def clearedThreeBeta1SU3 {R : Type*} [CommRing R] (nf : R) : R :=
  34 * casimirAdj (3 : R) ^ 2 - 10 * casimirAdj (3 : R) * twoDynkinFund * nf -
    2 * (threeCasimirFund3 : R) * twoDynkinFund * nf

/-- **Caswell–Jones `SU(N)` & `SU(3)` Wiring to `N34` Casimirs (`[CommRing R]`):**
1. Whenever `C_A = N`, `2 N C_F = N² - 1`, and `2 T_F = 1`, `N * clearedThreeBeta1CaswellJones`
   equals `clearedThreeNBeta1SUN N nf = 34 N³ - (13 N² - 3) nf`;
2. At `N = 3` (`C_A = 3`, `3 C_F = 4`, `2 T_F = 1`), `clearedThreeBeta1CaswellJones = 306 - 38 nf`,
   giving `3 * β₁(3, n_f) = (192, 154, 116, 78, 2, -36)` at `n_f = (3, 4, 5, 6, 8, 9)`
   (`β₁(3, 6) = 26`, `β₁(3, 3) = 64`). -/
theorem caswell_jones_sun_and_su3_identities {R : Type*} [CommRing R]
    (N C_F T_F nf : R) (hCF : 2 * N * C_F = twoNCasimirFund N) (hTF : 2 * T_F = 1)
    (C_F3 : R) (hCF3 : 3 * C_F3 = threeCasimirFund3) :
    (N * clearedThreeBeta1CaswellJones (casimirAdj N) C_F T_F nf = clearedThreeNBeta1SUN N nf) ∧
    (clearedThreeNBeta1SUN N nf = 34 * N ^ 3 - (13 * N ^ 2 - 3) * nf) ∧
    (clearedThreeBeta1CaswellJones (casimirAdj (3 : R)) C_F3 T_F nf = clearedThreeBeta1SU3 nf) ∧
    (clearedThreeBeta1SU3 nf = 306 - 38 * nf) ∧
    (clearedThreeBeta1SU3 (3 : R) = 192 ∧
     clearedThreeBeta1SU3 (4 : R) = 154 ∧
     clearedThreeBeta1SU3 (5 : R) = 116 ∧
     clearedThreeBeta1SU3 (6 : R) = 78 ∧
     clearedThreeBeta1SU3 (8 : R) = 2 ∧
     clearedThreeBeta1SU3 (9 : R) = -36) := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · unfold clearedThreeBeta1CaswellJones clearedThreeNBeta1SUN casimirAdj twoNCasimirFund twoDynkinFund at *
    linear_combination -10 * N ^ 2 * nf * hTF - 6 * T_F * nf * hCF - 3 * (N ^ 2 - 1) * nf * hTF
  · unfold clearedThreeNBeta1SUN casimirAdj twoNCasimirFund twoDynkinFund; ring
  · unfold clearedThreeBeta1CaswellJones clearedThreeBeta1SU3 casimirAdj threeCasimirFund3 twoDynkinFund at *
    linear_combination -30 * nf * hTF - 4 * T_F * nf * hCF3 - 8 * nf * hTF
  · unfold clearedThreeBeta1SU3 casimirAdj threeCasimirFund3 twoDynkinFund; ring
  · unfold clearedThreeBeta1SU3 casimirAdj threeCasimirFund3 twoDynkinFund
    refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num⟩

/-- **Exact `SU(3)` Banks–Zaks Conformal Window Theorem (`[IsStrictOrderedRing R]`):**
For every natural flavour count `nf : ℕ`:
1. `0 < 3 β₀(3, nf) ↔ nf ≤ 16` (asymptotic freedom);
2. `3 β₁(3, nf) < 0 ↔ 9 ≤ nf` (2-loop screening sign flip: `+2` at `nf = 8`, `-36` at `nf = 9`);
3. `(0 < 3 β₀(3, nf) ∧ 3 β₁(3, nf) < 0) ↔ (9 ≤ nf ∧ nf ≤ 16)` (exact `SU(3)` Banks–Zaks window!). -/
theorem su3_banks_zaks_conformal_window
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] (nf : ℕ) :
    ((0 : R) < threeBetaZeroQCD 3 (nf : R) ↔ nf ≤ 16) ∧
    (clearedThreeBeta1SU3 (nf : R) < 0 ↔ 9 ≤ nf) ∧
    (((0 : R) < threeBetaZeroQCD 3 (nf : R) ∧ clearedThreeBeta1SU3 (nf : R) < 0) ↔
      (9 ≤ nf ∧ nf ≤ 16)) := by
  have hAF : (0 : R) < threeBetaZeroQCD 3 (nf : R) ↔ nf ≤ 16 :=
    (qcd_asymptotic_freedom_iff_le_sixteen (R := R)).2 nf
  have hB1 : clearedThreeBeta1SU3 (nf : R) < 0 ↔ 9 ≤ nf := by
    have heq : clearedThreeBeta1SU3 (nf : R) = ((306 - 38 * (nf : ℤ) : ℤ) : R) := by
      unfold clearedThreeBeta1SU3 casimirAdj threeCasimirFund3 twoDynkinFund
      push_cast
      ring
    rw [heq, Int.cast_lt_zero]
    omega
  exact ⟨hAF, hB1, ⟨fun ⟨h1, h2⟩ => ⟨hB1.mp h2, hAF.mp h1⟩, fun ⟨h9, h16⟩ => ⟨hAF.mpr h16, hB1.mpr h9⟩⟩⟩

end CaswellJonesTwoLoopAndBanksZaks

end QOU.EightfoldWay.QCDBetaOneLoopSeeleyDeWittAndSchemeInvariance
