/-
Copyright (c) 2026 Quantum Observable Universe. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Quantum Observable Universe Formalization
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring


/-!
# Tier-1 SM Wall 5: `B_3` Garside-Conjugation Amphichirality of `(σ₀ σ₁⁻¹)^k` & Tree-Level Strong-CP Vanishing (`θ_QCD^tree = 0`)

Stage-`T2` (`[CommRing R]` / `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, `0 sorry`,
`0` custom axioms, `0 Matrix`, `0` post-transcription `Module`/`LinearMap`/`Algebra`,
`0 Classical`, `0 noncomputable`, `0 [Field]`, `0 ℝ/ℂ`, `0` empirical literals,
`selected = "none"`) formalisation attacking Standard Model Wall 5 (`#15319`, extending `#15273`
`Su3ColourK0K4LevelThreeChannelAndStrongCpFraming.lean`):

1. **Section 1 (Universal `B_3` Artin Braid & `[Monoid A]` Garside-Cyclic Amphichirality for All `k ∈ ℤ`):**
   - In `#15273`, a single chiral `2`-strand torus braid `T(2, 9) = σ₀⁹` had writhe `w = +9 ≠ 0`
     and non-vanishing bar-asymmetry under `q ↔ q⁻¹`, leaving `ColorSectorCPEvenPremise` open.
   - Here we analyse the framework's `3`-strand colour-singlet gluon-unit carrier
     `g = σ₀ σ₁⁻¹ ∈ B_3` (`w = 0`, whose cube `g³ = (σ₀ σ₁⁻¹)³` is the Borromean baryon core).
   - Under homomorphic CP / mirror reversal (`mirror(σ_i^{±1}) = σ_i^{∓1}`),
     `g = σ₀ σ₁⁻¹ ↦ g_bar = σ₀⁻¹ σ₁`. Conjugating first by `σ₀` gives
     `σ₀ (σ₀⁻¹ σ₁) σ₀⁻¹ = σ₁ σ₀⁻¹`, and conjugating next by the `3`-strand Garside half-twist
     `Δ₃ = σ₀ σ₁ σ₀` (via `Δ₃ σ₁ = σ₀ Δ₃` and `Δ₃ σ₀⁻¹ = σ₁⁻¹ Δ₃`) gives
     `Δ₃ (σ₁ σ₀⁻¹) Δ₃⁻¹ = σ₀ σ₁⁻¹ = g`.
   - Thus with `W = Δ₃ σ₀` (`W⁻¹ = σ₀⁻¹ Δ₃⁻¹`), we prove **both** in the literal free `3`-strand
     Artin braid word quotient `Braid3Eq` on `List Int` **and** in every `[Monoid A]` carrying an
     `ArtinBraid3Presentation A` that
     `W · mirror(g^k) · W⁻¹ = g^k` **for all `k ∈ ℤ`** (and likewise `Δ₃ · mirror_anti(g^k) · Δ₃⁻¹ = g^k`
     under order-reversing adjoint mirror `mirror_anti(g) = σ₁ σ₀⁻¹`).

2. **Section 2 (6D Free `R`-Algebra `H_3(R, q)`, Universal Level-`N` Ocneanu Bar-Equivariance, & Closed-Form Chebyshev Traces):**
   - Constructs the explicit `6`-basis associative free `R`-algebra `H3Elem R`
     (`{1, T₀, T₁, T₀ T₁, T₁ T₀, T₀ T₁ T₀}`, `T_i² = 1 + (q - q⁻¹) T_i`) and the exact `R`-algebra
     mirror isomorphism `Phi (q - q⁻¹) : H_3(R, q⁻¹) ≃ H_3(R, q)` sending `T_i^{(q⁻¹)} ↦ (T_i^{(q)})⁻¹`.
   - Proves the universal Kazhdan–Lusztig bar-equivariant trace theorem (`bar (τ (g^k)) = τ (g^k)`
     and `τ (g^k) - bar (τ (g^k)) = 0` for all `k ∈ ℤ`) for every conjugation-invariant,
     bar-equivariant trace functional `τ : H_3(R, q) → R`.
   - Proves that because `[N]_q · (q - q⁻¹) = q^N - q⁻^N` (i.e. `z_N(q) - z_N(q⁻¹) = q - q⁻¹` for
     `z_N(q) = q^N / [N]_q`), **every** level-`N` (`N ∈ ℕ`) Schur–Weyl / Ocneanu Markov trace on
     `H_3(R, q)` is identically bar-equivariant under `Phi (q - q⁻¹)` and conjugation-invariant,
     forcing the cleared level-`N` bar-odd CP-violating part
     `tr_M^{(N),cleared}(q, q⁻¹; g^k) - tr_M^{(N),cleared}(q⁻¹, q; g^k) = 0` **identically for all
     `N ∈ ℕ` and all `k ∈ ℤ`** (including both level-`2` `z_D = q² / [2]_q` and level-`3`
     `z_3 = q³ / [3]_q`).
   - Derives the exact cubic annihilator `(g - 1)(g² - (1 - q² - q⁻²) g + 1) = 0` in `H_3(R, q)`
     and proves by `3`-step Chebyshev induction the explicit `(q, q⁻¹)`-symmetric polynomial closed
     forms for `tr_M^{(2),cleared}(g^k)` and `tr_M^{(3),cleared}(g^k)` across all `k ∈ ℤ`.

3. **Section 3 (Chiral `T(2, 9)` Asymmetry vs Balanced Singlet Cancellation & Narrowed Wall-5 Premise):**
   - Proves over `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` (`1 < q`, where across the
     framework `q(x) > 1` varies locally across spacetime patches while `q_0` denotes our local
     ambient patch benchmark) that a single chiral `T(2, 9) = T₀⁹` has strictly positive bar-odd
     Markov trace at both level `2` and level `3`, whereas the balanced `T(2, 9) ⊕ mirror(T(2, 9))`
     singlet combination and every `3 × 3` balanced colour-singlet flux-tube configuration cancel
     the bar-odd Markov trace and writhe framing identically to `0`.
   - Isolates the narrowed zero-instance `AmphichiralGluonSingletVacuumPremise R`
     (`selected = "none"`, discharging tree-level `θ_QCD^tree = 0` conditionally on colour-singlet
     states lying in the `W`-amphichiral / balanced-singlet subspace) separately from the radiative
     electroweak CKM quark-mass phase residual `ElectroweakLoopThetaBarResidualPremise R`.
-/

namespace QOU.EightfoldWay.GarsideAmphichiralityAndTreeLevelStrongCpVanishing

/-! ## Section 1: Universal `B_3` Artin Braid & `[Monoid A]` Garside-Cyclic Amphichirality (`k ∈ ℤ`) -/

/-- Integer-exponent power carrier `zpowPair x xi k` in any `[Monoid A]` for an invertible pair
`(x, xi)` representing `x^k` (`k ≥ 0`) and `(x⁻¹)^{|k|}` (`k < 0`). -/
def zpowPair {A : Type*} [Monoid A] (x xi : A) : Int → A
  | Int.ofNat n => x ^ n
  | Int.negSucc n => xi ^ (n + 1)

@[simp] theorem zpowPair_zero {A : Type*} [Monoid A] (x xi : A) :
    zpowPair x xi 0 = 1 := pow_zero x

@[simp] theorem zpowPair_ofNat {A : Type*} [Monoid A] (x xi : A) (n : Nat) :
    zpowPair x xi (Int.ofNat n) = x ^ n := rfl

@[simp] theorem zpowPair_negSucc {A : Type*} [Monoid A] (x xi : A) (n : Nat) :
    zpowPair x xi (Int.negSucc n) = xi ^ (n + 1) := rfl

/-- Conjugation by an invertible pair `(w, wi)` (`w * wi = 1`, `wi * w = 1`) transports `x ^ n`
to `y ^ n` for every `n : ℕ` whenever `w * x * wi = y`. -/
theorem conj_pow_eq {A : Type*} [Monoid A] {w wi x y : A}
    (hwR : w * wi = 1) (hwL : wi * w = 1) (hxy : w * x * wi = y) :
    ∀ n : Nat, w * x ^ n * wi = y ^ n
  | 0 => by simp [hwR]
  | n + 1 => by
    calc w * x ^ (n + 1) * wi
        = w * (x ^ n * x) * wi := by rw [pow_succ]
      _ = (w * x ^ n) * 1 * (x * wi) := by simp [mul_assoc]
      _ = (w * x ^ n) * (wi * w) * (x * wi) := by rw [hwL]
      _ = (w * x ^ n * wi) * (w * x * wi) := by simp only [mul_assoc]
      _ = y ^ n * y := by rw [conj_pow_eq hwR hwL hxy n, hxy]
      _ = y ^ (n + 1) := by rw [← pow_succ]

/-- Conjugation by `(w, wi)` transports all integer powers `zpowPair x xi k` (`k ∈ ℤ`) to
`zpowPair y yi k` whenever `w * x * wi = y` and `w * xi * wi = yi`. -/
theorem conj_zpowPair_eq {A : Type*} [Monoid A] {w wi x xi y yi : A}
    (hwR : w * wi = 1) (hwL : wi * w = 1)
    (hx : w * x * wi = y) (hxi : w * xi * wi = yi) :
    ∀ k : Int, w * zpowPair x xi k * wi = zpowPair y yi k
  | Int.ofNat n => conj_pow_eq hwR hwL hx n
  | Int.negSucc n => conj_pow_eq hwR hwL hxi (n + 1)

/-- Universal `3`-strand Artin braid presentation inside any `[Monoid A]` (covering the free Artin
braid group `B_3`, the Iwahori–Hecke algebra `H_3(R, q)`, and every group/algebra quotient). -/
structure ArtinBraid3Presentation (A : Type*) [Monoid A] where
  s0 : A
  s0i : A
  s1 : A
  s1i : A
  s0_mul_inv : s0 * s0i = 1
  inv_mul_s0 : s0i * s0 = 1
  s1_mul_inv : s1 * s1i = 1
  inv_mul_s1 : s1i * s1 = 1
  braid_rel : s0 * s1 * s0 = s1 * s0 * s1

namespace ArtinBraid3Presentation

variable {A : Type*} [Monoid A] (P : ArtinBraid3Presentation A)

/-- The `3`-strand Garside fundamental half-twist `Δ₃ = σ₀ σ₁ σ₀`. -/
def garsideDelta : A := P.s0 * P.s1 * P.s0

/-- Explicit inverse `Δ₃⁻¹ = σ₀⁻¹ σ₁⁻¹ σ₀⁻¹` of the Garside half-twist. -/
def garsideDeltaInv : A := P.s0i * P.s1i * P.s0i

/-- The `4`-crossing amphichiral conjugator `W = Δ₃ σ₀ = σ₀ σ₁ σ₀²`. -/
def amphichiralConjW : A := P.garsideDelta * P.s0

/-- Explicit inverse `W⁻¹ = σ₀⁻¹ Δ₃⁻¹ = σ₀⁻² σ₁⁻¹ σ₀⁻¹`. -/
def amphichiralConjWInv : A := P.s0i * P.garsideDeltaInv

/-- The `3`-strand zero-writhe gluon unit `g = σ₀ σ₁⁻¹`. -/
def gluonUnit : A := P.s0 * P.s1i

/-- Explicit inverse `g⁻¹ = σ₁ σ₀⁻¹` of the gluon unit. -/
def gluonUnitInv : A := P.s1 * P.s0i

/-- Homomorphic CP / mirror image `mirror(g) = σ₀⁻¹ σ₁` (`σ_i^{±1} ↦ σ_i^{∓1}`, word-order preserving). -/
def gluonUnitMirrorHom : A := P.s0i * P.s1

/-- Homomorphic CP / mirror image `mirror(g⁻¹) = σ₁⁻¹ σ₀` of `g⁻¹`. -/
def gluonUnitMirrorHomInv : A := P.s1i * P.s0

/-- Anti-homomorphic adjoint mirror image `mirror_anti(g) = (σ₀ σ₁⁻¹)^† = σ₁ σ₀⁻¹`. -/
def gluonUnitMirrorAnti : A := P.s1 * P.s0i

/-- Anti-homomorphic adjoint mirror image `mirror_anti(g⁻¹) = (σ₁ σ₀⁻¹)^† = σ₀ σ₁⁻¹`. -/
def gluonUnitMirrorAntiInv : A := P.s0 * P.s1i

/-- The `6`-crossing zero-writhe Borromean baryon core `g³ = (σ₀ σ₁⁻¹)³`. -/
def borromeanCore : A := P.gluonUnit ^ 3

/-- Homomorphic CP / mirror image `(σ₀⁻¹ σ₁)³` of the Borromean baryon core. -/
def borromeanCoreMirrorHom : A := P.gluonUnitMirrorHom ^ 3

theorem garsideDelta_mul_inv : P.garsideDelta * P.garsideDeltaInv = 1 := by
  unfold garsideDelta garsideDeltaInv
  calc (P.s0 * P.s1 * P.s0) * (P.s0i * P.s1i * P.s0i)
      = P.s0 * P.s1 * (P.s0 * P.s0i) * P.s1i * P.s0i := by simp only [mul_assoc]
    _ = P.s0 * (P.s1 * P.s1i) * P.s0i := by rw [P.s0_mul_inv]; simp only [mul_one, mul_assoc]
    _ = P.s0 * P.s0i := by rw [P.s1_mul_inv, mul_one]
    _ = 1 := P.s0_mul_inv

theorem inv_mul_garsideDelta : P.garsideDeltaInv * P.garsideDelta = 1 := by
  unfold garsideDelta garsideDeltaInv
  calc (P.s0i * P.s1i * P.s0i) * (P.s0 * P.s1 * P.s0)
      = P.s0i * P.s1i * (P.s0i * P.s0) * P.s1 * P.s0 := by simp only [mul_assoc]
    _ = P.s0i * (P.s1i * P.s1) * P.s0 := by rw [P.inv_mul_s0]; simp only [mul_one, mul_assoc]
    _ = P.s0i * P.s0 := by rw [P.inv_mul_s1, mul_one]
    _ = 1 := P.inv_mul_s0

theorem amphichiralConjW_mul_inv : P.amphichiralConjW * P.amphichiralConjWInv = 1 := by
  unfold amphichiralConjW amphichiralConjWInv
  calc (P.garsideDelta * P.s0) * (P.s0i * P.garsideDeltaInv)
      = P.garsideDelta * (P.s0 * P.s0i) * P.garsideDeltaInv := by simp only [mul_assoc]
    _ = P.garsideDelta * P.garsideDeltaInv := by rw [P.s0_mul_inv, mul_one]
    _ = 1 := P.garsideDelta_mul_inv

theorem inv_mul_amphichiralConjW : P.amphichiralConjWInv * P.amphichiralConjW = 1 := by
  unfold amphichiralConjW amphichiralConjWInv
  calc (P.s0i * P.garsideDeltaInv) * (P.garsideDelta * P.s0)
      = P.s0i * (P.garsideDeltaInv * P.garsideDelta) * P.s0 := by simp only [mul_assoc]
    _ = P.s0i * P.s0 := by rw [P.inv_mul_garsideDelta, mul_one]
    _ = 1 := P.inv_mul_s0

theorem gluonUnit_mul_inv : P.gluonUnit * P.gluonUnitInv = 1 := by
  unfold gluonUnit gluonUnitInv
  calc (P.s0 * P.s1i) * (P.s1 * P.s0i)
      = P.s0 * (P.s1i * P.s1) * P.s0i := by simp only [mul_assoc]
    _ = P.s0 * P.s0i := by rw [P.inv_mul_s1, mul_one]
    _ = 1 := P.s0_mul_inv

theorem inv_mul_gluonUnit : P.gluonUnitInv * P.gluonUnit = 1 := by
  unfold gluonUnit gluonUnitInv
  calc (P.s1 * P.s0i) * (P.s0 * P.s1i)
      = P.s1 * (P.s0i * P.s0) * P.s1i := by simp only [mul_assoc]
    _ = P.s1 * P.s1i := by rw [P.inv_mul_s0, mul_one]
    _ = 1 := P.s1_mul_inv

/-- Garside generator flip `Δ₃ σ₁ = σ₀ Δ₃`. -/
theorem garsideDelta_mul_s1 : P.garsideDelta * P.s1 = P.s0 * P.garsideDelta := by
  unfold garsideDelta
  calc (P.s0 * P.s1 * P.s0) * P.s1
      = P.s0 * (P.s1 * P.s0 * P.s1) := by simp only [mul_assoc]
    _ = P.s0 * (P.s0 * P.s1 * P.s0) := by rw [← P.braid_rel]

/-- Garside generator flip `Δ₃ σ₀ = σ₁ Δ₃`. -/
theorem garsideDelta_mul_s0 : P.garsideDelta * P.s0 = P.s1 * P.garsideDelta := by
  unfold garsideDelta
  calc (P.s0 * P.s1 * P.s0) * P.s0
      = (P.s1 * P.s0 * P.s1) * P.s0 := by rw [P.braid_rel]
    _ = P.s1 * (P.s0 * P.s1 * P.s0) := by simp only [mul_assoc]

/-- Inverse Garside generator flip `Δ₃ σ₀⁻¹ = σ₁⁻¹ Δ₃`. -/
theorem garsideDelta_mul_s0i : P.garsideDelta * P.s0i = P.s1i * P.garsideDelta := by
  calc P.garsideDelta * P.s0i
      = 1 * P.garsideDelta * P.s0i := by rw [one_mul]
    _ = (P.s1i * P.s1) * P.garsideDelta * P.s0i := by rw [← P.inv_mul_s1]
    _ = P.s1i * (P.s1 * P.garsideDelta) * P.s0i := by simp only [mul_assoc]
    _ = P.s1i * (P.garsideDelta * P.s0) * P.s0i := by rw [← P.garsideDelta_mul_s0]
    _ = P.s1i * P.garsideDelta * (P.s0 * P.s0i) := by simp only [mul_assoc]
    _ = P.s1i * P.garsideDelta := by rw [P.s0_mul_inv, mul_one]

/-- Inverse Garside generator flip `Δ₃ σ₁⁻¹ = σ₀⁻¹ Δ₃`. -/
theorem garsideDelta_mul_s1i : P.garsideDelta * P.s1i = P.s0i * P.garsideDelta := by
  calc P.garsideDelta * P.s1i
      = 1 * P.garsideDelta * P.s1i := by rw [one_mul]
    _ = (P.s0i * P.s0) * P.garsideDelta * P.s1i := by rw [← P.inv_mul_s0]
    _ = P.s0i * (P.s0 * P.garsideDelta) * P.s1i := by simp only [mul_assoc]
    _ = P.s0i * (P.garsideDelta * P.s1) * P.s1i := by rw [← P.garsideDelta_mul_s1]
    _ = P.s0i * P.garsideDelta * (P.s1 * P.s1i) := by simp only [mul_assoc]
    _ = P.s0i * P.garsideDelta := by rw [P.s1_mul_inv, mul_one]

/-- Step (i) of Route 5A: `σ₀ · (σ₀⁻¹ σ₁) · σ₀⁻¹ = σ₁ σ₀⁻¹`. -/
theorem s0_conj_gluonUnitMirrorHom :
    P.s0 * P.gluonUnitMirrorHom * P.s0i = P.gluonUnitMirrorAnti := by
  unfold gluonUnitMirrorHom gluonUnitMirrorAnti
  calc P.s0 * (P.s0i * P.s1) * P.s0i
      = (P.s0 * P.s0i) * P.s1 * P.s0i := by simp only [mul_assoc]
    _ = P.s1 * P.s0i := by rw [P.s0_mul_inv, one_mul]

/-- Step (ii) of Route 5A: `Δ₃ · (σ₁ σ₀⁻¹) · Δ₃⁻¹ = σ₀ σ₁⁻¹ = g`. -/
theorem garsideDelta_conj_gluonUnitMirrorAnti :
    P.garsideDelta * P.gluonUnitMirrorAnti * P.garsideDeltaInv = P.gluonUnit := by
  unfold gluonUnitMirrorAnti gluonUnit
  calc P.garsideDelta * (P.s1 * P.s0i) * P.garsideDeltaInv
      = (P.garsideDelta * P.s1) * P.s0i * P.garsideDeltaInv := by simp only [mul_assoc]
    _ = (P.s0 * P.garsideDelta) * P.s0i * P.garsideDeltaInv := by rw [P.garsideDelta_mul_s1]
    _ = P.s0 * (P.garsideDelta * P.s0i) * P.garsideDeltaInv := by simp only [mul_assoc]
    _ = P.s0 * (P.s1i * P.garsideDelta) * P.garsideDeltaInv := by rw [P.garsideDelta_mul_s0i]
    _ = P.s0 * P.s1i * (P.garsideDelta * P.garsideDeltaInv) := by simp only [mul_assoc]
    _ = P.s0 * P.s1i := by rw [P.garsideDelta_mul_inv, mul_one]

/-- Inverse anti-mirror Garside conjugacy: `Δ₃ · (σ₀ σ₁⁻¹) · Δ₃⁻¹ = σ₁ σ₀⁻¹ = g⁻¹`. -/
theorem garsideDelta_conj_gluonUnitMirrorAntiInv :
    P.garsideDelta * P.gluonUnitMirrorAntiInv * P.garsideDeltaInv = P.gluonUnitInv := by
  unfold gluonUnitMirrorAntiInv gluonUnitInv
  calc P.garsideDelta * (P.s0 * P.s1i) * P.garsideDeltaInv
      = (P.garsideDelta * P.s0) * P.s1i * P.garsideDeltaInv := by simp only [mul_assoc]
    _ = (P.s1 * P.garsideDelta) * P.s1i * P.garsideDeltaInv := by rw [P.garsideDelta_mul_s0]
    _ = P.s1 * (P.garsideDelta * P.s1i) * P.garsideDeltaInv := by simp only [mul_assoc]
    _ = P.s1 * (P.s0i * P.garsideDelta) * P.garsideDeltaInv := by rw [P.garsideDelta_mul_s1i]
    _ = P.s1 * P.s0i * (P.garsideDelta * P.garsideDeltaInv) := by simp only [mul_assoc]
    _ = P.s1 * P.s0i := by rw [P.garsideDelta_mul_inv, mul_one]

/-- Fundamental `W = Δ₃ σ₀` single-power amphichirality: `W · (σ₀⁻¹ σ₁) · W⁻¹ = σ₀ σ₁⁻¹`. -/
theorem amphichiralConjW_conj_gluonUnitMirrorHom :
    P.amphichiralConjW * P.gluonUnitMirrorHom * P.amphichiralConjWInv = P.gluonUnit := by
  unfold amphichiralConjW amphichiralConjWInv
  calc (P.garsideDelta * P.s0) * P.gluonUnitMirrorHom * (P.s0i * P.garsideDeltaInv)
      = P.garsideDelta * (P.s0 * P.gluonUnitMirrorHom * P.s0i) * P.garsideDeltaInv := by
        simp only [mul_assoc]
    _ = P.garsideDelta * P.gluonUnitMirrorAnti * P.garsideDeltaInv := by
        rw [P.s0_conj_gluonUnitMirrorHom]
    _ = P.gluonUnit := P.garsideDelta_conj_gluonUnitMirrorAnti

/-- Fundamental `W = Δ₃ σ₀` negative-power amphichirality: `W · (σ₁⁻¹ σ₀) · W⁻¹ = σ₁ σ₀⁻¹`. -/
theorem amphichiralConjW_conj_gluonUnitMirrorHomInv :
    P.amphichiralConjW * P.gluonUnitMirrorHomInv * P.amphichiralConjWInv = P.gluonUnitInv := by
  unfold amphichiralConjW amphichiralConjWInv gluonUnitMirrorHomInv
  have hs0 : P.s0 * (P.s1i * P.s0) * P.s0i = P.gluonUnitMirrorAntiInv := by
    unfold gluonUnitMirrorAntiInv
    calc P.s0 * (P.s1i * P.s0) * P.s0i
        = P.s0 * P.s1i * (P.s0 * P.s0i) := by simp only [mul_assoc]
      _ = P.s0 * P.s1i := by rw [P.s0_mul_inv, mul_one]
  calc (P.garsideDelta * P.s0) * (P.s1i * P.s0) * (P.s0i * P.garsideDeltaInv)
      = P.garsideDelta * (P.s0 * (P.s1i * P.s0) * P.s0i) * P.garsideDeltaInv := by
        simp only [mul_assoc]
    _ = P.garsideDelta * P.gluonUnitMirrorAntiInv * P.garsideDeltaInv := by rw [hs0]
    _ = P.gluonUnitInv := P.garsideDelta_conj_gluonUnitMirrorAntiInv

/-- **Main Route-5A Theorem (`[Monoid A]` Universal `B_3` Amphichirality for All `k ∈ ℤ`).**
In every monoid `A` carrying a `3`-strand Artin braid presentation, `W = Δ₃ σ₀` conjugates the
homomorphic CP mirror `(σ₀⁻¹ σ₁)^k` of every integer power `k ∈ ℤ` of the gluon unit back to
`(σ₀ σ₁⁻¹)^k`, and `Δ₃` conjugates the anti-homomorphic mirror `(σ₁ σ₀⁻¹)^k` back to `(σ₀ σ₁⁻¹)^k`. -/
theorem amphichiralConjW_mirrorHom_and_anti_zpow (k : Int) :
    P.amphichiralConjW *
        zpowPair P.gluonUnitMirrorHom P.gluonUnitMirrorHomInv k *
        P.amphichiralConjWInv =
      zpowPair P.gluonUnit P.gluonUnitInv k ∧
      P.garsideDelta *
        zpowPair P.gluonUnitMirrorAnti P.gluonUnitMirrorAntiInv k *
        P.garsideDeltaInv =
      zpowPair P.gluonUnit P.gluonUnitInv k :=
  ⟨conj_zpowPair_eq P.amphichiralConjW_mul_inv P.inv_mul_amphichiralConjW
      P.amphichiralConjW_conj_gluonUnitMirrorHom
      P.amphichiralConjW_conj_gluonUnitMirrorHomInv k,
   conj_zpowPair_eq P.garsideDelta_mul_inv P.inv_mul_garsideDelta
      P.garsideDelta_conj_gluonUnitMirrorAnti
      P.garsideDelta_conj_gluonUnitMirrorAntiInv k⟩

/-- Specialization of Route 5A at `k = 3`: the Borromean baryon core `(σ₀ σ₁⁻¹)³` is `W`-conjugate
to its CP mirror `(σ₀⁻¹ σ₁)³` in every `3`-strand Artin braid presentation. -/
theorem borromeanCore_amphichiral :
    P.amphichiralConjW * P.borromeanCoreMirrorHom * P.amphichiralConjWInv = P.borromeanCore :=
  (P.amphichiralConjW_mirrorHom_and_anti_zpow 3).1

end ArtinBraid3Presentation

/-- Exact inductive word-equivalence relation of the free `3`-strand Artin braid group `B_3` on
signed crossing words `List Int` (`±1` for `σ₀^{±1}`, `±2` for `σ₁^{±1}`). -/
inductive Braid3Eq : List Int → List Int → Prop
  | refl (u : List Int) : Braid3Eq u u
  | symm {u v : List Int} : Braid3Eq u v → Braid3Eq v u
  | trans {u v w : List Int} : Braid3Eq u v → Braid3Eq v w → Braid3Eq u w
  | append {u₁ u₂ v₁ v₂ : List Int} :
      Braid3Eq u₁ u₂ → Braid3Eq v₁ v₂ → Braid3Eq (u₁ ++ v₁) (u₂ ++ v₂)
  | s0_cancel : Braid3Eq [1, -1] []
  | s0i_cancel : Braid3Eq [-1, 1] []
  | s1_cancel : Braid3Eq [2, -2] []
  | s1i_cancel : Braid3Eq [-2, 2] []
  | artin : Braid3Eq [1, 2, 1] [2, 1, 2]

/-- Homomorphic CP / mirror reversal on `B_3` signed braid words (`σ_i^{±1} ↦ σ_i^{∓1}`). -/
def wordMirror (w : List Int) : List Int := w.map (- ·)

/-- `n`-fold word concatenation in `List Int`. -/
def repWord (w : List Int) : Nat → List Int
  | 0 => []
  | n + 1 => repWord w n ++ w

/-- Signed `B_3` word representing `g^k = (σ₀ σ₁⁻¹)^k` for every `k ∈ ℤ`. -/
def gluonWordZPow : Int → List Int
  | Int.ofNat n => repWord [1, -2] n
  | Int.negSucc n => repWord [2, -1] (n + 1)

theorem wordMirror_repWord (w : List Int) :
    ∀ n : Nat, wordMirror (repWord w n) = repWord (wordMirror w) n
  | 0 => rfl
  | n + 1 => by
    simp only [repWord, wordMirror, List.map_append]
    exact congrArg (· ++ w.map (- ·)) (wordMirror_repWord w n)

theorem braid3Eq_delta_cancel : Braid3Eq ([1, 2, 1] ++ [-1, -2, -1]) [] := by
  have h1 : Braid3Eq ([1, 2, 1] ++ [-1, -2, -1]) ([1, 2] ++ [1, -1] ++ [-2, -1]) :=
    Braid3Eq.refl _
  have h2 : Braid3Eq ([1, 2] ++ [1, -1] ++ [-2, -1]) ([1, 2] ++ [] ++ [-2, -1]) :=
    Braid3Eq.append (Braid3Eq.append (Braid3Eq.refl [1, 2]) Braid3Eq.s0_cancel)
      (Braid3Eq.refl [-2, -1])
  have h3 : Braid3Eq ([1, 2] ++ [] ++ [-2, -1]) ([1] ++ [2, -2] ++ [-1]) :=
    Braid3Eq.refl _
  have h4 : Braid3Eq ([1] ++ [2, -2] ++ [-1]) ([1] ++ [] ++ [-1]) :=
    Braid3Eq.append (Braid3Eq.append (Braid3Eq.refl [1]) Braid3Eq.s1_cancel)
      (Braid3Eq.refl [-1])
  exact Braid3Eq.trans h1
    (Braid3Eq.trans h2 (Braid3Eq.trans h3 (Braid3Eq.trans h4 Braid3Eq.s0_cancel)))

theorem braid3Eq_inv_delta : Braid3Eq ([-1, -2, -1] ++ [1, 2, 1]) [] := by
  have h1 : Braid3Eq ([-1, -2, -1] ++ [1, 2, 1]) ([-1, -2] ++ [-1, 1] ++ [2, 1]) :=
    Braid3Eq.refl _
  have h2 : Braid3Eq ([-1, -2] ++ [-1, 1] ++ [2, 1]) ([-1, -2] ++ [] ++ [2, 1]) :=
    Braid3Eq.append (Braid3Eq.append (Braid3Eq.refl [-1, -2]) Braid3Eq.s0i_cancel)
      (Braid3Eq.refl [2, 1])
  have h3 : Braid3Eq ([-1, -2] ++ [] ++ [2, 1]) ([-1] ++ [-2, 2] ++ [1]) :=
    Braid3Eq.refl _
  have h4 : Braid3Eq ([-1] ++ [-2, 2] ++ [1]) ([-1] ++ [] ++ [1]) :=
    Braid3Eq.append (Braid3Eq.append (Braid3Eq.refl [-1]) Braid3Eq.s1i_cancel)
      (Braid3Eq.refl [1])
  exact Braid3Eq.trans h1
    (Braid3Eq.trans h2 (Braid3Eq.trans h3 (Braid3Eq.trans h4 Braid3Eq.s0i_cancel)))

theorem braid3Eq_wInv_mul_w : Braid3Eq ([-1, -1, -2, -1] ++ [1, 2, 1, 1]) [] := by
  have h1 : Braid3Eq ([-1, -1, -2, -1] ++ [1, 2, 1, 1])
      ([-1] ++ ([-1, -2, -1] ++ [1, 2, 1]) ++ [1]) := Braid3Eq.refl _
  have h2 : Braid3Eq ([-1] ++ ([-1, -2, -1] ++ [1, 2, 1]) ++ [1]) ([-1] ++ [] ++ [1]) :=
    Braid3Eq.append (Braid3Eq.append (Braid3Eq.refl [-1]) braid3Eq_inv_delta)
      (Braid3Eq.refl [1])
  exact Braid3Eq.trans h1 (Braid3Eq.trans h2 Braid3Eq.s0i_cancel)

theorem braid3Eq_w_mul_wInv : Braid3Eq ([1, 2, 1, 1] ++ [-1, -1, -2, -1]) [] := by
  have h1 : Braid3Eq ([1, 2, 1, 1] ++ [-1, -1, -2, -1])
      ([1, 2, 1] ++ [1, -1] ++ [-1, -2, -1]) := Braid3Eq.refl _
  have h2 : Braid3Eq ([1, 2, 1] ++ [1, -1] ++ [-1, -2, -1])
      ([1, 2, 1] ++ [] ++ [-1, -2, -1]) :=
    Braid3Eq.append (Braid3Eq.append (Braid3Eq.refl [1, 2, 1]) Braid3Eq.s0_cancel)
      (Braid3Eq.refl [-1, -2, -1])
  exact Braid3Eq.trans h1 (Braid3Eq.trans h2 braid3Eq_delta_cancel)

theorem braid3Eq_conj_repWord {x y : List Int}
    (hxy : Braid3Eq ([1, 2, 1, 1] ++ x ++ [-1, -1, -2, -1]) y) :
    ∀ n : Nat, Braid3Eq ([1, 2, 1, 1] ++ repWord x n ++ [-1, -1, -2, -1]) (repWord y n)
  | 0 => braid3Eq_w_mul_wInv
  | n + 1 => by
    simp only [repWord]
    have hsplit :
        ([1, 2, 1, 1] ++ (repWord x n ++ x) ++ [-1, -1, -2, -1]) =
          ([1, 2, 1, 1] ++ repWord x n) ++ [] ++ (x ++ [-1, -1, -2, -1]) := by
      simp [List.append_assoc]
    have hins :
        Braid3Eq (([1, 2, 1, 1] ++ repWord x n) ++ [] ++ (x ++ [-1, -1, -2, -1]))
          (([1, 2, 1, 1] ++ repWord x n) ++
            ([-1, -1, -2, -1] ++ [1, 2, 1, 1]) ++
            (x ++ [-1, -1, -2, -1])) :=
      Braid3Eq.append
        (Braid3Eq.append (Braid3Eq.refl _) (Braid3Eq.symm braid3Eq_wInv_mul_w))
        (Braid3Eq.refl _)
    have hassoc :
        (([1, 2, 1, 1] ++ repWord x n) ++
            ([-1, -1, -2, -1] ++ [1, 2, 1, 1]) ++
            (x ++ [-1, -1, -2, -1])) =
          ([1, 2, 1, 1] ++ repWord x n ++ [-1, -1, -2, -1]) ++
            ([1, 2, 1, 1] ++ x ++ [-1, -1, -2, -1]) := by
      simp [List.append_assoc]
    rw [hsplit]
    refine Braid3Eq.trans hins ?_
    rw [hassoc]
    exact Braid3Eq.append (braid3Eq_conj_repWord hxy n) hxy

/-- Exact literal Artin braid group `B_3` word equivalence `W · mirror(g^k) · W⁻¹ ≡_{B_3} g^k`
for **all `k ∈ ℤ`** (`W = [1, 2, 1, 1]`, `g = [1, -2]`, without passing through any finite Hecke
quotient). -/
theorem braid3Eq_amphichiral_gluonWordZPow (k : Int) :
    Braid3Eq ([1, 2, 1, 1] ++ wordMirror (gluonWordZPow k) ++ [-1, -1, -2, -1])
      (gluonWordZPow k) := by
  have hpos : Braid3Eq ([1, 2, 1, 1] ++ [-1, 2] ++ [-1, -1, -2, -1]) [1, -2] := by
    have s1 : Braid3Eq ([1, 2, 1] ++ [1, -1] ++ [2, -1, -1, -2, -1])
        ([1, 2, 1] ++ [] ++ [2, -1, -1, -2, -1]) :=
      Braid3Eq.append (Braid3Eq.append (Braid3Eq.refl _) Braid3Eq.s0_cancel) (Braid3Eq.refl _)
    have s2 : Braid3Eq ([1] ++ [2, 1, 2] ++ [-1, -1, -2, -1])
        ([1] ++ [1, 2, 1] ++ [-1, -1, -2, -1]) :=
      Braid3Eq.append (Braid3Eq.append (Braid3Eq.refl _) (Braid3Eq.symm Braid3Eq.artin))
        (Braid3Eq.refl _)
    have s3 : Braid3Eq ([1, 1, 2] ++ [1, -1] ++ [-1, -2, -1])
        ([1, 1, 2] ++ [] ++ [-1, -2, -1]) :=
      Braid3Eq.append (Braid3Eq.append (Braid3Eq.refl _) Braid3Eq.s0_cancel) (Braid3Eq.refl _)
    have s4 : Braid3Eq ([1] ++ [] ++ [1, 2] ++ [-1, -2, -1])
        ([1] ++ [-2, 2] ++ [1, 2] ++ [-1, -2, -1]) :=
      Braid3Eq.append
        (Braid3Eq.append
          (Braid3Eq.append (Braid3Eq.refl [1]) (Braid3Eq.symm Braid3Eq.s1i_cancel))
          (Braid3Eq.refl [1, 2]))
        (Braid3Eq.refl [-1, -2, -1])
    have s5 : Braid3Eq ([1, -2] ++ [2, 1, 2] ++ [-1, -2, -1])
        ([1, -2] ++ [1, 2, 1] ++ [-1, -2, -1]) :=
      Braid3Eq.append (Braid3Eq.append (Braid3Eq.refl _) (Braid3Eq.symm Braid3Eq.artin))
        (Braid3Eq.refl _)
    have s6 : Braid3Eq ([1, -2] ++ ([1, 2, 1] ++ [-1, -2, -1])) ([1, -2] ++ []) :=
      Braid3Eq.append (Braid3Eq.refl [1, -2]) braid3Eq_delta_cancel
    exact Braid3Eq.trans s1
      (Braid3Eq.trans s2 (Braid3Eq.trans s3 (Braid3Eq.trans s4 (Braid3Eq.trans s5 s6))))
  have hneg : Braid3Eq ([1, 2, 1, 1] ++ [-2, 1] ++ [-1, -1, -2, -1]) [2, -1] := by
    have s1 : Braid3Eq ([1, 2, 1, 1, -2] ++ [1, -1] ++ [-1, -2, -1])
        ([1, 2, 1, 1, -2] ++ [] ++ [-1, -2, -1]) :=
      Braid3Eq.append (Braid3Eq.append (Braid3Eq.refl _) Braid3Eq.s0_cancel) (Braid3Eq.refl _)
    have s2 : Braid3Eq ([1, 2, 1] ++ [1, -2, -1, -2, -1])
        ([2, 1, 2] ++ [1, -2, -1, -2, -1]) :=
      Braid3Eq.append Braid3Eq.artin (Braid3Eq.refl _)
    have s3 : Braid3Eq ([2] ++ [1, 2, 1] ++ [-2, -1, -2, -1])
        ([2] ++ [2, 1, 2] ++ [-2, -1, -2, -1]) :=
      Braid3Eq.append (Braid3Eq.append (Braid3Eq.refl _) Braid3Eq.artin) (Braid3Eq.refl _)
    have s4 : Braid3Eq ([2, 2, 1] ++ [2, -2] ++ [-1, -2, -1])
        ([2, 2, 1] ++ [] ++ [-1, -2, -1]) :=
      Braid3Eq.append (Braid3Eq.append (Braid3Eq.refl _) Braid3Eq.s1_cancel) (Braid3Eq.refl _)
    have s5 : Braid3Eq ([2] ++ [] ++ [2, 1] ++ [-1, -2, -1])
        ([2] ++ [-1, 1] ++ [2, 1] ++ [-1, -2, -1]) :=
      Braid3Eq.append
        (Braid3Eq.append
          (Braid3Eq.append (Braid3Eq.refl [2]) (Braid3Eq.symm Braid3Eq.s0i_cancel))
          (Braid3Eq.refl [2, 1]))
        (Braid3Eq.refl [-1, -2, -1])
    have s6 : Braid3Eq ([2, -1] ++ ([1, 2, 1] ++ [-1, -2, -1])) ([2, -1] ++ []) :=
      Braid3Eq.append (Braid3Eq.refl [2, -1]) braid3Eq_delta_cancel
    exact Braid3Eq.trans s1
      (Braid3Eq.trans s2 (Braid3Eq.trans s3 (Braid3Eq.trans s4 (Braid3Eq.trans s5 s6))))
  cases k with
  | ofNat n =>
    simp only [gluonWordZPow]
    rw [wordMirror_repWord]
    exact braid3Eq_conj_repWord hpos n
  | negSucc n =>
    simp only [gluonWordZPow]
    rw [wordMirror_repWord]
    exact braid3Eq_conj_repWord hneg (n + 1)

/-! ## Section 2: 6D Free `R`-Algebra `H_3(R, q)`, Universal Level-`N` Ocneanu Bar-Equivariance, & Chebyshev Closed Forms -/

/-- Explicit `6`-dimensional free `R`-module basis `{1, T₀, T₁, T₀ T₁, T₁ T₀, T₀ T₁ T₀}` for the
`3`-strand Iwahori–Hecke algebra `H_3(R, q)` with skein step `h = q - q⁻¹` (`T_i² = 1 + h T_i`). -/
@[ext]
structure H3Elem (R : Type*) where
  c1 : R
  c0 : R
  c1p : R
  c01 : R
  c10 : R
  c010 : R
  deriving DecidableEq, Repr

namespace H3Elem

variable {R : Type*} [CommRing R]

def zero : H3Elem R := ⟨0, 0, 0, 0, 0, 0⟩

def one : H3Elem R := ⟨1, 0, 0, 0, 0, 0⟩

def genT0 : H3Elem R := ⟨0, 1, 0, 0, 0, 0⟩

def genT1 : H3Elem R := ⟨0, 0, 1, 0, 0, 0⟩

def genT0Inv (h : R) : H3Elem R := ⟨-h, 1, 0, 0, 0, 0⟩

def genT1Inv (h : R) : H3Elem R := ⟨-h, 0, 1, 0, 0, 0⟩

def add (x y : H3Elem R) : H3Elem R :=
  ⟨x.c1 + y.c1, x.c0 + y.c0, x.c1p + y.c1p, x.c01 + y.c01, x.c10 + y.c10, x.c010 + y.c010⟩

def sub (x y : H3Elem R) : H3Elem R :=
  ⟨x.c1 - y.c1, x.c0 - y.c0, x.c1p - y.c1p, x.c01 - y.c01, x.c10 - y.c10, x.c010 - y.c010⟩

def smul (r : R) (x : H3Elem R) : H3Elem R :=
  ⟨r * x.c1, r * x.c0, r * x.c1p, r * x.c01, r * x.c10, r * x.c010⟩

def mapCoeffs (f : R → R) (x : H3Elem R) : H3Elem R :=
  ⟨f x.c1, f x.c0, f x.c1p, f x.c01, f x.c10, f x.c010⟩

/-- Left multiplication by `T₀` in the reduced Coxeter basis (`T₀² = 1 + h T₀`, `T₀ T₁ T₀` top word). -/
def mulT0 (h : R) (y : H3Elem R) : H3Elem R :=
  ⟨y.c0, y.c1 + h * y.c0, y.c01, y.c1p + h * y.c01, y.c010, y.c10 + h * y.c010⟩

/-- Left multiplication by `T₁` in the reduced Coxeter basis (`T₁² = 1 + h T₁`, `T₁ T₀ T₁ = T₀ T₁ T₀`). -/
def mulT1 (h : R) (y : H3Elem R) : H3Elem R :=
  ⟨y.c1p, y.c10, y.c1 + h * y.c1p, y.c010, y.c0 + h * y.c10, y.c01 + h * y.c010⟩

/-- Full associative `R`-bilinear multiplication on `H3Elem R` at skein parameter `h = q - q⁻¹`. -/
def mul (h : R) (x y : H3Elem R) : H3Elem R :=
  let y0 := mulT0 h y
  let y1 := mulT1 h y
  let y01 := mulT0 h y1
  let y10 := mulT1 h y0
  let y010 := mulT0 h y10
  add (smul x.c1 y)
    (add (smul x.c0 y0)
      (add (smul x.c1p y1)
        (add (smul x.c01 y01)
          (add (smul x.c10 y10) (smul x.c010 y010)))))

theorem one_mul (h : R) (x : H3Elem R) : mul h one x = x := by
  ext <;> dsimp [mul, one, mulT0, mulT1, add, smul] <;> ring

theorem mul_one (h : R) (x : H3Elem R) : mul h x one = x := by
  ext <;> dsimp [mul, one, mulT0, mulT1, add, smul] <;> ring

theorem mul_assoc (h : R) (x y z : H3Elem R) :
    mul h (mul h x y) z = mul h x (mul h y z) := by
  ext <;> dsimp [mul, mulT0, mulT1, add, smul] <;> ring

/-- Exact `R`-linear mirror algebra isomorphism `Phi h : H_3(R, -h) → H_3(R, h)` sending the
`(-h)`-skein generators `T_i^{(-h)}` (`(T_i^{(-h)})² = 1 - h T_i^{(-h)}`) to `(T_i^{(h)})⁻¹ = T_i^{(h)} - h`. -/
def mirrorIso (h : R) (x : H3Elem R) : H3Elem R :=
  ⟨x.c1 - h * (x.c0 + x.c1p) + h ^ 2 * (x.c01 + x.c10) - (h ^ 3 + h) * x.c010,
   x.c0 - h * (x.c01 + x.c10) + h ^ 2 * x.c010,
   x.c1p - h * (x.c01 + x.c10) + h ^ 2 * x.c010,
   x.c01 - h * x.c010,
   x.c10 - h * x.c010,
   x.c010⟩

theorem mirrorIso_one (h : R) : mirrorIso h (one : H3Elem R) = one := by
  ext <;> dsimp [mirrorIso, one] <;> ring

theorem mirrorIso_involution (h : R) (x : H3Elem R) :
    mirrorIso (-h) (mirrorIso h x) = x := by
  ext <;> dsimp [mirrorIso] <;> ring

theorem mirrorIso_involution_neg (h : R) (x : H3Elem R) :
    mirrorIso h (mirrorIso (-h) x) = x := by
  ext <;> dsimp [mirrorIso] <;> ring

theorem mirrorIso_mul (h : R) (x y : H3Elem R) :
    mirrorIso h (mul (-h) x y) = mul h (mirrorIso h x) (mirrorIso h y) := by
  ext <;> dsimp [mirrorIso, mul, mulT0, mulT1, add, smul] <;> ring

@[simp] theorem mirrorIso_genT0 (h : R) :
    mirrorIso h (genT0 : H3Elem R) = genT0Inv h := by
  ext <;> dsimp [mirrorIso, genT0, genT0Inv] <;> ring

@[simp] theorem mirrorIso_genT1 (h : R) :
    mirrorIso h (genT1 : H3Elem R) = genT1Inv h := by
  ext <;> dsimp [mirrorIso, genT1, genT1Inv] <;> ring

theorem mirrorIso_genT0Inv_neg (h : R) :
    mirrorIso h (genT0Inv (-h)) = genT0 := by
  ext <;> dsimp [mirrorIso, genT0Inv, genT0] <;> ring

theorem mirrorIso_genT1Inv_neg (h : R) :
    mirrorIso h (genT1Inv (-h)) = genT1 := by
  ext <;> dsimp [mirrorIso, genT1Inv, genT1] <;> ring

/-- Semilinear Kazhdan–Lusztig bar-involution `klBar bar h : H_3(R, h) → H_3(R, h)` associated to a
ring involution `bar : R → R` satisfying `bar h = -h` (`bar q = q⁻¹`). -/
def klBar (bar : R → R) (h : R) (x : H3Elem R) : H3Elem R :=
  mirrorIso h (mapCoeffs bar x)

end H3Elem

/-- Wrapper equipping `H3Elem R` at skein parameter `h` with a `[Monoid (H3Monoid R h)]` instance
so `ArtinBraid3Presentation` instantiates directly on `H_3(R, q)`. -/
@[ext]
structure H3Monoid (R : Type*) (h : R) where
  val : H3Elem R
  deriving DecidableEq, Repr

instance instMonoidH3Monoid {R : Type*} [CommRing R] (h : R) : Monoid (H3Monoid R h) where
  one := ⟨H3Elem.one⟩
  mul x y := ⟨H3Elem.mul h x.val y.val⟩
  one_mul x := H3Monoid.ext (H3Elem.one_mul h x.val)
  mul_one x := H3Monoid.ext (H3Elem.mul_one h x.val)
  mul_assoc x y z := H3Monoid.ext (H3Elem.mul_assoc h x.val y.val z.val)

@[simp] theorem H3Monoid.one_val {R : Type*} [CommRing R] (h : R) :
    (1 : H3Monoid R h).val = H3Elem.one := rfl

@[simp] theorem H3Monoid.mul_val {R : Type*} [CommRing R] (h : R) (x y : H3Monoid R h) :
    (x * y).val = H3Elem.mul h x.val y.val := rfl

@[simp] theorem H3Monoid.pow_zero_val {R : Type*} [CommRing R] (h : R) (x : H3Monoid R h) :
    (x ^ 0).val = H3Elem.one := rfl

@[simp] theorem H3Monoid.pow_one_val {R : Type*} [CommRing R] (h : R) (x : H3Monoid R h) :
    (x ^ 1).val = x.val := by rw [pow_one]

@[simp] theorem H3Monoid.pow_two_val {R : Type*} [CommRing R] (h : R) (x : H3Monoid R h) :
    (x ^ 2).val = H3Elem.mul h x.val x.val := by
  rw [pow_succ, pow_one]
  rfl

@[simp] theorem H3Monoid.pow_three_val {R : Type*} [CommRing R] (h : R) (x : H3Monoid R h) :
    (x ^ 3).val = H3Elem.mul h (H3Elem.mul h x.val x.val) x.val := by
  rw [pow_succ, pow_succ, pow_one]
  rfl

/-- Canonical `ArtinBraid3Presentation` on `H_3(R, h)` over any `[CommRing R]`. -/
def h3BraidPresentation {R : Type*} [CommRing R] (h : R) :
    ArtinBraid3Presentation (H3Monoid R h) where
  s0 := ⟨H3Elem.genT0⟩
  s0i := ⟨H3Elem.genT0Inv h⟩
  s1 := ⟨H3Elem.genT1⟩
  s1i := ⟨H3Elem.genT1Inv h⟩
  s0_mul_inv := by
    apply H3Monoid.ext
    change H3Elem.mul h H3Elem.genT0 (H3Elem.genT0Inv h) = H3Elem.one
    ext <;> dsimp [H3Elem.mul, H3Elem.genT0, H3Elem.genT0Inv, H3Elem.one,
      H3Elem.mulT0, H3Elem.mulT1, H3Elem.add, H3Elem.smul] <;> ring
  inv_mul_s0 := by
    apply H3Monoid.ext
    change H3Elem.mul h (H3Elem.genT0Inv h) H3Elem.genT0 = H3Elem.one
    ext <;> dsimp [H3Elem.mul, H3Elem.genT0, H3Elem.genT0Inv, H3Elem.one,
      H3Elem.mulT0, H3Elem.mulT1, H3Elem.add, H3Elem.smul] <;> ring
  s1_mul_inv := by
    apply H3Monoid.ext
    change H3Elem.mul h H3Elem.genT1 (H3Elem.genT1Inv h) = H3Elem.one
    ext <;> dsimp [H3Elem.mul, H3Elem.genT1, H3Elem.genT1Inv, H3Elem.one,
      H3Elem.mulT0, H3Elem.mulT1, H3Elem.add, H3Elem.smul] <;> ring
  inv_mul_s1 := by
    apply H3Monoid.ext
    change H3Elem.mul h (H3Elem.genT1Inv h) H3Elem.genT1 = H3Elem.one
    ext <;> dsimp [H3Elem.mul, H3Elem.genT1, H3Elem.genT1Inv, H3Elem.one,
      H3Elem.mulT0, H3Elem.mulT1, H3Elem.add, H3Elem.smul] <;> ring
  braid_rel := by
    apply H3Monoid.ext
    change H3Elem.mul h (H3Elem.mul h H3Elem.genT0 H3Elem.genT1) H3Elem.genT0 =
      H3Elem.mul h (H3Elem.mul h H3Elem.genT1 H3Elem.genT0) H3Elem.genT1
    ext <;> dsimp [H3Elem.mul, H3Elem.genT0, H3Elem.genT1,
      H3Elem.mulT0, H3Elem.mulT1, H3Elem.add, H3Elem.smul] <;> ring

/-- Integer powers `g^k = (T₀ T₁⁻¹)^k` (`k ∈ ℤ`) inside `H3Elem R` at skein parameter `h = q - q⁻¹`. -/
def h3GluonZPow {R : Type*} [CommRing R] (h : R) (k : Int) : H3Elem R :=
  (zpowPair (h3BraidPresentation h).gluonUnit (h3BraidPresentation h).gluonUnitInv k).val

/-- Integer powers `mirror(g^k) = (T₀⁻¹ T₁)^k` (`k ∈ ℤ`) inside `H3Elem R` at skein parameter `h`. -/
def h3GluonMirrorHomZPow {R : Type*} [CommRing R] (h : R) (k : Int) : H3Elem R :=
  (zpowPair (h3BraidPresentation h).gluonUnitMirrorHom
    (h3BraidPresentation h).gluonUnitMirrorHomInv k).val

theorem mirrorIso_pow {R : Type*} [CommRing R] (h : R) (x : H3Monoid R (-h)) :
    ∀ n : Nat, H3Elem.mirrorIso h (x ^ n).val = ((⟨H3Elem.mirrorIso h x.val⟩ : H3Monoid R h) ^ n).val
  | 0 => H3Elem.mirrorIso_one h
  | n + 1 => by
    rw [pow_succ, pow_succ]
    change H3Elem.mirrorIso h (H3Elem.mul (-h) (x ^ n).val x.val) =
      H3Elem.mul h ((⟨H3Elem.mirrorIso h x.val⟩ : H3Monoid R h) ^ n).val (H3Elem.mirrorIso h x.val)
    rw [H3Elem.mirrorIso_mul, mirrorIso_pow h x n]

/-- Under `mirrorIso h : H_3(R, -h) → H_3(R, h)`, the `(-h)`-parameter gluon power `g(-h)^k` maps
identically to `mirror_hom(g(h))^k` for every `k ∈ ℤ`. -/
theorem mirrorIso_h3GluonZPow {R : Type*} [CommRing R] (h : R) (k : Int) :
    H3Elem.mirrorIso h (h3GluonZPow (-h) k) = h3GluonMirrorHomZPow h k := by
  have hg : H3Elem.mirrorIso h (h3BraidPresentation (-h)).gluonUnit.val =
      (h3BraidPresentation h).gluonUnitMirrorHom.val := by
    change H3Elem.mirrorIso h (H3Elem.mul (-h) H3Elem.genT0 (H3Elem.genT1Inv (-h))) =
      H3Elem.mul h (H3Elem.genT0Inv h) H3Elem.genT1
    ext <;> dsimp [H3Elem.mirrorIso, H3Elem.mul, H3Elem.genT0, H3Elem.genT1,
      H3Elem.genT0Inv, H3Elem.genT1Inv, H3Elem.mulT0, H3Elem.mulT1,
      H3Elem.add, H3Elem.smul] <;> ring
  have hgi : H3Elem.mirrorIso h (h3BraidPresentation (-h)).gluonUnitInv.val =
      (h3BraidPresentation h).gluonUnitMirrorHomInv.val := by
    change H3Elem.mirrorIso h (H3Elem.mul (-h) H3Elem.genT1 (H3Elem.genT0Inv (-h))) =
      H3Elem.mul h (H3Elem.genT1Inv h) H3Elem.genT0
    ext <;> dsimp [H3Elem.mirrorIso, H3Elem.mul, H3Elem.genT0, H3Elem.genT1,
      H3Elem.genT0Inv, H3Elem.genT1Inv, H3Elem.mulT0, H3Elem.mulT1,
      H3Elem.add, H3Elem.smul] <;> ring
  cases k with
  | ofNat n =>
    unfold h3GluonZPow h3GluonMirrorHomZPow
    simp only [zpowPair_ofNat]
    rw [mirrorIso_pow h (h3BraidPresentation (-h)).gluonUnit n, hg]
  | negSucc n =>
    unfold h3GluonZPow h3GluonMirrorHomZPow
    simp only [zpowPair_negSucc]
    rw [mirrorIso_pow h (h3BraidPresentation (-h)).gluonUnitInv (n + 1), hgi]

/-- In `H_3(R, h)`, `W = Δ₃ T₀` conjugates `mirror_hom(g(h))^k` to `g(h)^k` for every `k ∈ ℤ`. -/
theorem h3_amphichiralConjW_gluonMirrorHomZPow {R : Type*} [CommRing R] (h : R) (k : Int) :
    H3Elem.mul h
      (H3Elem.mul h (h3BraidPresentation h).amphichiralConjW.val (h3GluonMirrorHomZPow h k))
      (h3BraidPresentation h).amphichiralConjWInv.val =
    h3GluonZPow h k := by
  have hm := (h3BraidPresentation h).amphichiralConjW_mirrorHom_and_anti_zpow k
  exact congrArg H3Monoid.val hm.1

/-- **Universal Semilinear Kazhdan–Lusztig Bar-Equivariant Trace Vanishing Theorem (`k ∈ ℤ`).**
Over any `[CommRing R]` equipped with a ring homomorphism `bar : R →+* R` sending `bar h = -h`
(e.g. `bar q = q⁻¹`, `bar q⁻¹ = q`), let `τ : H3Elem R → R` be any trace functional that is:
1. Conjugation-invariant (`τ (u y u⁻¹) = τ y` whenever `u · u⁻¹ = 1` and `u⁻¹ · u = 1`);
2. Kazhdan–Lusztig bar-equivariant (`bar (τ y) = τ (klBar bar h y)`).
Then for **every integer power `k ∈ ℤ`** of the gluon unit `g = T₀ T₁⁻¹`, `bar (τ (g^k)) = τ (g^k)`
and the bar-odd / tree-level CP-violating part `τ (g^k) - bar (τ (g^k))` vanishes identically. -/
theorem bar_equivariant_trace_gluonZPow_cp_even
    {R : Type*} [CommRing R] (bar : R →+* R) (h : R) (hbar_h : bar h = -h)
    (τ : H3Elem R → R)
    (hconj : ∀ u ui y : H3Elem R,
      H3Elem.mul h u ui = H3Elem.one →
      H3Elem.mul h ui u = H3Elem.one →
      τ (H3Elem.mul h (H3Elem.mul h u y) ui) = τ y)
    (hbar_eq : ∀ y : H3Elem R, bar (τ y) = τ (H3Elem.klBar bar h y))
    (k : Int) :
    bar (τ (h3GluonZPow h k)) = τ (h3GluonZPow h k) ∧
      τ (h3GluonZPow h k) - bar (τ (h3GluonZPow h k)) = 0 := by
  have hmap_mul : ∀ x y : H3Elem R,
      H3Elem.mapCoeffs bar (H3Elem.mul h x y) =
        H3Elem.mul (-h) (H3Elem.mapCoeffs bar x) (H3Elem.mapCoeffs bar y) := by
    intro x y
    ext <;> dsimp [H3Elem.mapCoeffs, H3Elem.mul, H3Elem.mulT0, H3Elem.mulT1,
      H3Elem.add, H3Elem.smul] <;>
      simp only [map_add, map_mul, hbar_h, neg_mul]
  have hmap_pow : ∀ (x : H3Monoid R h) (n : Nat),
      H3Elem.mapCoeffs bar (x ^ n).val =
        ((⟨H3Elem.mapCoeffs bar x.val⟩ : H3Monoid R (-h)) ^ n).val := by
    intro x n
    induction n with
    | zero =>
      change H3Elem.mapCoeffs bar H3Elem.one = H3Elem.one
      ext <;> dsimp [H3Elem.mapCoeffs, H3Elem.one] <;> simp
    | succ m ih =>
      rw [pow_succ, pow_succ]
      change H3Elem.mapCoeffs bar (H3Elem.mul h (x ^ m).val x.val) =
        H3Elem.mul (-h) ((⟨H3Elem.mapCoeffs bar x.val⟩ : H3Monoid R (-h)) ^ m).val
          (H3Elem.mapCoeffs bar x.val)
      rw [hmap_mul, ih]
  have hmap_g : H3Elem.mapCoeffs bar (h3BraidPresentation h).gluonUnit.val =
      (h3BraidPresentation (-h)).gluonUnit.val := by
    change H3Elem.mapCoeffs bar (H3Elem.mul h H3Elem.genT0 (H3Elem.genT1Inv h)) =
      H3Elem.mul (-h) H3Elem.genT0 (H3Elem.genT1Inv (-h))
    ext <;> dsimp [H3Elem.mapCoeffs, H3Elem.mul, H3Elem.genT0, H3Elem.genT1Inv,
      H3Elem.mulT0, H3Elem.mulT1, H3Elem.add, H3Elem.smul] <;>
      simp [hbar_h]
  have hmap_gi : H3Elem.mapCoeffs bar (h3BraidPresentation h).gluonUnitInv.val =
      (h3BraidPresentation (-h)).gluonUnitInv.val := by
    change H3Elem.mapCoeffs bar (H3Elem.mul h H3Elem.genT1 (H3Elem.genT0Inv h)) =
      H3Elem.mul (-h) H3Elem.genT1 (H3Elem.genT0Inv (-h))
    ext <;> dsimp [H3Elem.mapCoeffs, H3Elem.mul, H3Elem.genT1, H3Elem.genT0Inv,
      H3Elem.mulT0, H3Elem.mulT1, H3Elem.add, H3Elem.smul] <;>
      simp [hbar_h]
  have hmap_zpow : H3Elem.mapCoeffs bar (h3GluonZPow h k) = h3GluonZPow (-h) k := by
    cases k with
    | ofNat n =>
      unfold h3GluonZPow
      simp only [zpowPair_ofNat]
      rw [hmap_pow (h3BraidPresentation h).gluonUnit n, hmap_g]
    | negSucc n =>
      unfold h3GluonZPow
      simp only [zpowPair_negSucc]
      rw [hmap_pow (h3BraidPresentation h).gluonUnitInv (n + 1), hmap_gi]
  have hkl : H3Elem.klBar bar h (h3GluonZPow h k) = h3GluonMirrorHomZPow h k := by
    unfold H3Elem.klBar
    rw [hmap_zpow, mirrorIso_h3GluonZPow]
  have hwR : H3Elem.mul h (h3BraidPresentation h).amphichiralConjW.val
      (h3BraidPresentation h).amphichiralConjWInv.val = H3Elem.one :=
    congrArg H3Monoid.val (h3BraidPresentation h).amphichiralConjW_mul_inv
  have hwL : H3Elem.mul h (h3BraidPresentation h).amphichiralConjWInv.val
      (h3BraidPresentation h).amphichiralConjW.val = H3Elem.one :=
    congrArg H3Monoid.val (h3BraidPresentation h).inv_mul_amphichiralConjW
  have heven : bar (τ (h3GluonZPow h k)) = τ (h3GluonZPow h k) := by
    rw [hbar_eq, hkl, ← h3_amphichiralConjW_gluonMirrorHomZPow h k]
    exact (hconj _ _ _ hwR hwL).symm
  exact ⟨heven, sub_eq_zero.mpr heven.symm⟩

/-- Denominator-cleared Ocneanu Markov trace `d² · tr_M(x; z = nz / d)` on `H_3(R, h)`:
`d² c₁ + (d · nz)(c₀ + c₁') + nz²(c₀₁ + c₁₀) + (d · nz + h · nz²) c₀₁₀`.
Note that `tr_M(T₀ T₁ T₀) = tr_M(T₀(1 + h T₁))`? In `H_3(h)`, `tr_M(T₀ T₁ T₀) = z · tr_M(T₀²)`
by trace cyclic symmetry `tr_M(T₀ T₁ T₀) = tr_M(T₁ T₀²) = z · (1 + h z) = z + h z²`, whose `d²`-cleared
coefficient is `d · nz + h · nz²`. -/
def ocneanuTraceCleared {R : Type*} [CommRing R] (d h nz : R) (x : H3Elem R) : R :=
  d ^ 2 * x.c1 + (d * nz) * (x.c0 + x.c1p) + nz ^ 2 * (x.c01 + x.c10) +
    (d * nz + h * nz ^ 2) * x.c010

/-- `ocneanuTraceCleared` is an exact symmetric trace functional `tr(x · y) = tr(y · x)` over
every `[CommRing R]`. -/
theorem ocneanuTraceCleared_mul_comm {R : Type*} [CommRing R]
    (d h nz : R) (x y : H3Elem R) :
    ocneanuTraceCleared d h nz (H3Elem.mul h x y) =
      ocneanuTraceCleared d h nz (H3Elem.mul h y x) := by
  dsimp [ocneanuTraceCleared, H3Elem.mul, H3Elem.mulT0, H3Elem.mulT1,
    H3Elem.add, H3Elem.smul]
  ring

/-- `ocneanuTraceCleared` is invariant under conjugation by any left-invertible pair `ui · u = 1`. -/
theorem ocneanuTraceCleared_conj {R : Type*} [CommRing R]
    (d h nz : R) {u ui : H3Elem R} (hui : H3Elem.mul h ui u = H3Elem.one) (y : H3Elem R) :
    ocneanuTraceCleared d h nz (H3Elem.mul h (H3Elem.mul h u y) ui) =
      ocneanuTraceCleared d h nz y := by
  rw [ocneanuTraceCleared_mul_comm d h nz (H3Elem.mul h u y) ui,
    ← H3Elem.mul_assoc h ui u y, hui, H3Elem.one_mul]

/-- **Universal Ocneanu Bar-Equivariance Criterion (`nz - nzBar = d * h`).**
Whenever `nz - nzBar = d * h` (i.e. `z(q) - z(q⁻¹) = q - q⁻¹`), the cleared Ocneanu Markov trace
at `(-h, nzBar)` equals the cleared Ocneanu Markov trace at `(h, nz)` after `mirrorIso h`. -/
theorem ocneanuTraceCleared_mirrorIso {R : Type*} [CommRing R]
    {d h nz nzBar : R} (hnz : nz - nzBar = d * h) (x : H3Elem R) :
    ocneanuTraceCleared d (-h) nzBar x =
      ocneanuTraceCleared d h nz (H3Elem.mirrorIso h x) := by
  have hbar_eq : nzBar = nz - d * h := by linear_combination -hnz
  rw [hbar_eq]
  dsimp [ocneanuTraceCleared, H3Elem.mirrorIso]
  ring

/-- Symmetric Laurent quantum integer `[N]_q = (q^N - q⁻^N) / (q - q⁻¹)` defined over any
`[CommRing R]` via the two-term Chebyshev recurrence `[0]_q = 0`, `[1]_q = 1`,
`[n + 2]_q = (q + q⁻¹) [n + 1]_q - [n]_q`. -/
def qIntLaurent {R : Type*} [CommRing R] (q qi : R) : Nat → R
  | 0 => 0
  | 1 => 1
  | n + 2 => (q + qi) * qIntLaurent q qi (n + 1) - qIntLaurent q qi n

theorem qIntLaurent_symm {R : Type*} [CommRing R] (q qi : R) :
    ∀ n : Nat, qIntLaurent qi q n = qIntLaurent q qi n
  | 0 => rfl
  | 1 => rfl
  | n + 2 => by
    simp only [qIntLaurent, qIntLaurent_symm q qi (n + 1), qIntLaurent_symm q qi n]
    ring

theorem qIntLaurent_mul_step {R : Type*} [CommRing R] {q qi : R} (hq : q * qi = 1) :
    ∀ n : Nat,
      q ^ n - qi ^ n = qIntLaurent q qi n * (q - qi) ∧
        q ^ (n + 1) - qi ^ (n + 1) = qIntLaurent q qi (n + 1) * (q - qi)
  | 0 => ⟨by simp [qIntLaurent], by simp [qIntLaurent]⟩
  | n + 1 => by
    rcases qIntLaurent_mul_step hq n with ⟨ih0, ih1⟩
    refine ⟨ih1, ?_⟩
    simp only [qIntLaurent]
    calc q ^ (n + 2) - qi ^ (n + 2)
        = (q + qi) * (q ^ (n + 1) - qi ^ (n + 1)) - (q * qi) * (q ^ n - qi ^ n) := by ring
      _ = (q + qi) * (qIntLaurent q qi (n + 1) * (q - qi)) -
            1 * (qIntLaurent q qi n * (q - qi)) := by rw [ih1, ih0, hq]
      _ = ((q + qi) * qIntLaurent q qi (n + 1) - qIntLaurent q qi n) * (q - qi) := by ring

/-- `[N]_q²`-cleared level-`N` Schur–Weyl / Ocneanu Markov trace (`z_N(q) = q^N / [N]_q`) on `H_3(R, q)`. -/
def ocneanuTraceLevelNCleared {R : Type*} [CommRing R] (N : Nat) (q qi : R) (x : H3Elem R) : R :=
  ocneanuTraceCleared (qIntLaurent q qi N) (q - qi) (q ^ N) x

/-- Explicit `[2]_q²`-cleared level-`2` (`z_D = q² / [2]_q`) Ocneanu Markov trace on `H_3(R, q)`. -/
def ocneanuTrace2Cleared {R : Type*} [CommRing R] (q qi : R) (x : H3Elem R) : R :=
  ocneanuTraceCleared (q + qi) (q - qi) (q ^ 2) x

/-- Explicit `[3]_q²`-cleared level-`3` (`z_3 = q³ / [3]_q`) Ocneanu Markov trace on `H_3(R, q)`. -/
def ocneanuTrace3Cleared {R : Type*} [CommRing R] (q qi : R) (x : H3Elem R) : R :=
  ocneanuTraceCleared (q ^ 2 + 1 + qi ^ 2) (q - qi) (q ^ 3) x

/-- **Universal Level-`N` (`N ∈ ℕ`) Strong-CP Tree-Level Trace Symmetry Theorem (`k ∈ ℤ`).**
Over **every** `[CommRing R]` with `q · q⁻¹ = 1`, for **every** Schur–Weyl level `N ∈ ℕ`
(`z_N = q^N / [N]_q`) and **every** integer power `k ∈ ℤ` of the gluon unit `g = T₀ T₁⁻¹`,
`tr_M^{(N),cleared}(q⁻¹, q; g(q⁻¹)^k) = tr_M^{(N),cleared}(q, q⁻¹; g(q)^k)` and the bar-odd
CP-violating difference vanishes identically. -/
theorem ocneanuTraceLevelNCleared_gluonZPow_bar_even
    {R : Type*} [CommRing R] {q qi : R} (hq : q * qi = 1) (N : Nat) (k : Int) :
    ocneanuTraceLevelNCleared N qi q (h3GluonZPow (qi - q) k) =
      ocneanuTraceLevelNCleared N q qi (h3GluonZPow (q - qi) k) ∧
    ocneanuTraceLevelNCleared N q qi (h3GluonZPow (q - qi) k) -
      ocneanuTraceLevelNCleared N qi q (h3GluonZPow (qi - q) k) = 0 := by
  unfold ocneanuTraceLevelNCleared
  have hneg : qi - q = -(q - qi) := by ring
  have hnz : q ^ N - qi ^ N = qIntLaurent q qi N * (q - qi) :=
    (qIntLaurent_mul_step hq N).1
  have hwL : H3Elem.mul (q - qi)
      (h3BraidPresentation (q - qi)).amphichiralConjWInv.val
      (h3BraidPresentation (q - qi)).amphichiralConjW.val = H3Elem.one :=
    congrArg H3Monoid.val (h3BraidPresentation (q - qi)).inv_mul_amphichiralConjW
  have heq :
      ocneanuTraceCleared (qIntLaurent qi q N) (qi - q) (qi ^ N) (h3GluonZPow (qi - q) k) =
        ocneanuTraceCleared (qIntLaurent q qi N) (q - qi) (q ^ N) (h3GluonZPow (q - qi) k) := by
    rw [qIntLaurent_symm q qi N, hneg,
      ocneanuTraceCleared_mirrorIso hnz (h3GluonZPow (-(q - qi)) k),
      mirrorIso_h3GluonZPow (q - qi) k,
      ← h3_amphichiralConjW_gluonMirrorHomZPow (q - qi) k,
      ocneanuTraceCleared_conj _ _ _ hwL]
  exact ⟨heq, sub_eq_zero.mpr heq.symm⟩

/-- Explicit Level-`2` (`z_D = q² / [2]_q`) and Level-`3` (`z_3 = q³ / [3]_q`) Bar-Odd Vanishing
for All Gluon-Unit Powers `g^k` (`k ∈ ℤ`) over Every `[CommRing R]`. -/
theorem level2_and_level3_gluonZPow_bar_odd_zero
    {R : Type*} [CommRing R] {q qi : R} (hq : q * qi = 1) (k : Int) :
    ocneanuTrace2Cleared q qi (h3GluonZPow (q - qi) k) -
      ocneanuTrace2Cleared qi q (h3GluonZPow (qi - q) k) = 0 ∧
    ocneanuTrace3Cleared q qi (h3GluonZPow (q - qi) k) -
      ocneanuTrace3Cleared qi q (h3GluonZPow (qi - q) k) = 0 := by
  have hwL : H3Elem.mul (q - qi)
      (h3BraidPresentation (q - qi)).amphichiralConjWInv.val
      (h3BraidPresentation (q - qi)).amphichiralConjW.val = H3Elem.one :=
    congrArg H3Monoid.val (h3BraidPresentation (q - qi)).inv_mul_amphichiralConjW
  have hneg : qi - q = -(q - qi) := by ring
  have h2 : ocneanuTrace2Cleared qi q (h3GluonZPow (qi - q) k) =
      ocneanuTrace2Cleared q qi (h3GluonZPow (q - qi) k) := by
    unfold ocneanuTrace2Cleared
    have hd2 : qi + q = q + qi := by ring
    have hnz2 : q ^ 2 - qi ^ 2 = (q + qi) * (q - qi) := by ring
    rw [hd2, hneg, ocneanuTraceCleared_mirrorIso hnz2,
      mirrorIso_h3GluonZPow (q - qi) k,
      ← h3_amphichiralConjW_gluonMirrorHomZPow (q - qi) k,
      ocneanuTraceCleared_conj _ _ _ hwL]
  have h3 : ocneanuTrace3Cleared qi q (h3GluonZPow (qi - q) k) =
      ocneanuTrace3Cleared q qi (h3GluonZPow (q - qi) k) := by
    unfold ocneanuTrace3Cleared
    have hd3 : qi ^ 2 + 1 + q ^ 2 = q ^ 2 + 1 + qi ^ 2 := by ring
    have hnz3 : q ^ 3 - qi ^ 3 = (q ^ 2 + 1 + qi ^ 2) * (q - qi) := by
      linear_combination (q - qi) * hq
    rw [hd3, hneg, ocneanuTraceCleared_mirrorIso hnz3,
      mirrorIso_h3GluonZPow (q - qi) k,
      ← h3_amphichiralConjW_gluonMirrorHomZPow (q - qi) k,
      ocneanuTraceCleared_conj _ _ _ hwL]
  exact ⟨sub_eq_zero.mpr h2.symm, sub_eq_zero.mpr h3.symm⟩

/-- `2D` hook-Specht `(2, 1)` Chebyshev trace polynomials `c_n(u)` (`c_0 = 2`, `c_1 = u`,
`c_{n+2} = u · c_{n+1} - c_n`, where `u = χ_{(2,1)}(g) = 1 - q² - q⁻²`). -/
def hookCheb {R : Type*} [CommRing R] (u : R) : Nat → R
  | 0 => 2
  | 1 => u
  | n + 2 => u * hookCheb u (n + 1) - hookCheb u n

/-- Reduced Chebyshev quotient `d_n(u) = (2 - c_n(u)) / (2 - u)` (`d_0 = 0`, `d_1 = 1`,
`d_{n+2} = u · d_{n+1} - d_n + 2`). -/
def hookChebQuot {R : Type*} [CommRing R] (u : R) : Nat → R
  | 0 => 0
  | 1 => 1
  | n + 2 => u * hookChebQuot u (n + 1) - hookChebQuot u n + 2

theorem hookCheb_three_step {R : Type*} [CommRing R] (u : R) (n : Nat) :
    hookCheb u (n + 3) = (u + 1) * hookCheb u (n + 2) - (u + 1) * hookCheb u (n + 1) + hookCheb u n := by
  have h2 : hookCheb u (n + 2) = u * hookCheb u (n + 1) - hookCheb u n := rfl
  have h3 : hookCheb u (n + 3) = u * hookCheb u (n + 2) - hookCheb u (n + 1) := rfl
  linear_combination h3 - h2

theorem hookChebQuot_three_step {R : Type*} [CommRing R] (u : R) (n : Nat) :
    hookChebQuot u (n + 3) =
      (u + 1) * hookChebQuot u (n + 2) - (u + 1) * hookChebQuot u (n + 1) + hookChebQuot u n := by
  have h2 : hookChebQuot u (n + 2) = u * hookChebQuot u (n + 1) - hookChebQuot u n + 2 := rfl
  have h3 : hookChebQuot u (n + 3) = u * hookChebQuot u (n + 2) - hookChebQuot u (n + 1) + 2 := rfl
  linear_combination h3 - h2

theorem hookCheb_sub_two_eq {R : Type*} [CommRing R] (u : R) :
    ∀ n : Nat,
      2 - hookCheb u n = (2 - u) * hookChebQuot u n ∧
        2 - hookCheb u (n + 1) = (2 - u) * hookChebQuot u (n + 1)
  | 0 => ⟨by simp [hookCheb, hookChebQuot], by simp [hookCheb, hookChebQuot]⟩
  | n + 1 => by
    rcases hookCheb_sub_two_eq u n with ⟨ih0, ih1⟩
    refine ⟨ih1, ?_⟩
    simp only [hookCheb, hookChebQuot]
    linear_combination u * ih1 - ih0

/-- **Exact Cubic Annihilator of `g = T₀ T₁⁻¹` and `g⁻¹ = T₁ T₀⁻¹` in `H_3(R, q)`.**
Over any `[CommRing R]` with `q · q⁻¹ = 1`, let `u = 1 - q² - q⁻²`. Both `g` and `g⁻¹` satisfy
`x³ - (u + 1) x² + (u + 1) x - 1 = (x - 1)(x² - u x + 1) = 0` in `H3Elem R`. -/
theorem gluonUnit_and_inv_cubic_annihilator
    {R : Type*} [CommRing R] {q qi : R} (hq : q * qi = 1) :
    let h := q - qi
    let u := 1 - q ^ 2 - qi ^ 2
    let g := (h3BraidPresentation h).gluonUnit
    let gi := (h3BraidPresentation h).gluonUnitInv
    H3Elem.add
        (H3Elem.sub (g ^ 3).val (H3Elem.smul (u + 1) (g ^ 2).val))
        (H3Elem.sub (H3Elem.smul (u + 1) g.val) H3Elem.one) = H3Elem.zero ∧
      H3Elem.add
        (H3Elem.sub (gi ^ 3).val (H3Elem.smul (u + 1) (gi ^ 2).val))
        (H3Elem.sub (H3Elem.smul (u + 1) gi.val) H3Elem.one) = H3Elem.zero := by
  dsimp only
  have hu1 : (1 - q ^ 2 - qi ^ 2) + 1 = -((q - qi) ^ 2) := by
    linear_combination -2 * hq
  rw [hu1]
  let h := q - qi
  have hg1 : (h3BraidPresentation h).gluonUnit.val = ⟨0, -h, 0, 1, 0, 0⟩ := by
    change H3Elem.mul h H3Elem.genT0 (H3Elem.genT1Inv h) = _
    ext <;> dsimp [H3Elem.mul, H3Elem.mulT0, H3Elem.mulT1, H3Elem.genT0,
      H3Elem.genT1Inv, H3Elem.add, H3Elem.smul] <;> ring
  have hg2 : ((h3BraidPresentation h).gluonUnit ^ 2).val =
      ⟨h ^ 2, h ^ 3, -h, -(h ^ 2), 1, 0⟩ := by
    rw [H3Monoid.pow_two_val, hg1]
    ext <;> dsimp [H3Elem.mul, H3Elem.mulT0, H3Elem.mulT1, H3Elem.add, H3Elem.smul] <;> ring
  have hg3 : ((h3BraidPresentation h).gluonUnit ^ 3).val =
      ⟨1 - h ^ 4, -(h ^ 5) - h ^ 3, h ^ 3, h ^ 4 + h ^ 2, -(h ^ 2), 0⟩ := by
    rw [pow_succ, H3Monoid.mul_val, hg2, hg1]
    ext <;> dsimp [H3Elem.mul, H3Elem.mulT0, H3Elem.mulT1, H3Elem.add, H3Elem.smul] <;> ring
  have hgi1 : (h3BraidPresentation h).gluonUnitInv.val = ⟨0, 0, -h, 0, 1, 0⟩ := by
    change H3Elem.mul h H3Elem.genT1 (H3Elem.genT0Inv h) = _
    ext <;> dsimp [H3Elem.mul, H3Elem.mulT0, H3Elem.mulT1, H3Elem.genT1,
      H3Elem.genT0Inv, H3Elem.add, H3Elem.smul] <;> ring
  have hgi2 : ((h3BraidPresentation h).gluonUnitInv ^ 2).val =
      ⟨h ^ 2, -h, h ^ 3, 1, -(h ^ 2), 0⟩ := by
    rw [H3Monoid.pow_two_val, hgi1]
    ext <;> dsimp [H3Elem.mul, H3Elem.mulT0, H3Elem.mulT1, H3Elem.add, H3Elem.smul] <;> ring
  have hgi3 : ((h3BraidPresentation h).gluonUnitInv ^ 3).val =
      ⟨1 - h ^ 4, h ^ 3, -(h ^ 5) - h ^ 3, -(h ^ 2), h ^ 4 + h ^ 2, 0⟩ := by
    rw [pow_succ, H3Monoid.mul_val, hgi2, hgi1]
    ext <;> dsimp [H3Elem.mul, H3Elem.mulT0, H3Elem.mulT1, H3Elem.add, H3Elem.smul] <;> ring
  constructor
  · change H3Elem.add
      (H3Elem.sub ((h3BraidPresentation h).gluonUnit ^ 3).val
        (H3Elem.smul (-(h ^ 2)) ((h3BraidPresentation h).gluonUnit ^ 2).val))
      (H3Elem.sub (H3Elem.smul (-(h ^ 2)) (h3BraidPresentation h).gluonUnit.val) H3Elem.one) =
      H3Elem.zero
    rw [hg3, hg2, hg1]
    ext <;> dsimp [H3Elem.one, H3Elem.zero, H3Elem.add, H3Elem.sub, H3Elem.smul] <;> ring
  · change H3Elem.add
      (H3Elem.sub ((h3BraidPresentation h).gluonUnitInv ^ 3).val
        (H3Elem.smul (-(h ^ 2)) ((h3BraidPresentation h).gluonUnitInv ^ 2).val))
      (H3Elem.sub (H3Elem.smul (-(h ^ 2)) (h3BraidPresentation h).gluonUnitInv.val) H3Elem.one) =
      H3Elem.zero
    rw [hgi3, hgi2, hgi1]
    ext <;> dsimp [H3Elem.one, H3Elem.zero, H3Elem.add, H3Elem.sub, H3Elem.smul] <;> ring

private theorem ocneanuTraceCleared_three_step_of_cubic
    {R : Type*} [CommRing R] (d h nz u : R) (x : H3Monoid R h)
    (hcub : H3Elem.add
      (H3Elem.sub (x ^ 3).val (H3Elem.smul (u + 1) (x ^ 2).val))
      (H3Elem.sub (H3Elem.smul (u + 1) x.val) H3Elem.one) = H3Elem.zero)
    (n : Nat) :
    ocneanuTraceCleared d h nz (x ^ (n + 3)).val =
      (u + 1) * ocneanuTraceCleared d h nz (x ^ (n + 2)).val -
        (u + 1) * ocneanuTraceCleared d h nz (x ^ (n + 1)).val +
        ocneanuTraceCleared d h nz (x ^ n).val := by
  have hpow : ∀ a b : Nat, (x ^ (a + b)).val = H3Elem.mul h (x ^ a).val (x ^ b).val := by
    intro a b
    rw [pow_add]
    rfl
  have hmul0 :
      H3Elem.mul h (x ^ n).val
        (H3Elem.add
          (H3Elem.sub (x ^ 3).val (H3Elem.smul (u + 1) (x ^ 2).val))
          (H3Elem.sub (H3Elem.smul (u + 1) x.val) H3Elem.one)) =
      H3Elem.zero := by
    rw [hcub]
    ext <;> dsimp [H3Elem.mul, H3Elem.zero, H3Elem.mulT0, H3Elem.mulT1,
      H3Elem.add, H3Elem.smul] <;> ring
  have htr :
      ocneanuTraceCleared d h nz
        (H3Elem.mul h (x ^ n).val
          (H3Elem.add
            (H3Elem.sub (x ^ 3).val (H3Elem.smul (u + 1) (x ^ 2).val))
            (H3Elem.sub (H3Elem.smul (u + 1) x.val) H3Elem.one))) = 0 := by
    rw [hmul0]
    dsimp [ocneanuTraceCleared, H3Elem.zero]
    ring
  have hexpand :
      ocneanuTraceCleared d h nz
        (H3Elem.mul h (x ^ n).val
          (H3Elem.add
            (H3Elem.sub (x ^ 3).val (H3Elem.smul (u + 1) (x ^ 2).val))
            (H3Elem.sub (H3Elem.smul (u + 1) x.val) H3Elem.one))) =
      ocneanuTraceCleared d h nz (H3Elem.mul h (x ^ n).val (x ^ 3).val) -
        (u + 1) * ocneanuTraceCleared d h nz (H3Elem.mul h (x ^ n).val (x ^ 2).val) +
        (u + 1) * ocneanuTraceCleared d h nz (H3Elem.mul h (x ^ n).val (x ^ 1).val) -
        ocneanuTraceCleared d h nz (H3Elem.mul h (x ^ n).val (x ^ 0).val) := by
    have hx1 : (x ^ 1).val = x.val := by rw [pow_one]
    have hx0 : (x ^ 0).val = H3Elem.one := rfl
    rw [hx1, hx0]
    dsimp [ocneanuTraceCleared, H3Elem.mul, H3Elem.mulT0, H3Elem.mulT1,
      H3Elem.add, H3Elem.sub, H3Elem.smul]
    ring
  rw [← hpow n 3, ← hpow n 2, ← hpow n 1, ← hpow n 0] at hexpand
  simp only [Nat.add_zero] at hexpand
  linear_combination htr - hexpand

private theorem three_step_seq_eq {R : Type*} [CommRing R] (a : R) (f g : Nat → R)
    (h0 : f 0 = g 0) (h1 : f 1 = g 1) (h2 : f 2 = g 2)
    (hf : ∀ n : Nat, f (n + 3) = a * f (n + 2) - a * f (n + 1) + f n)
    (hg : ∀ n : Nat, g (n + 3) = a * g (n + 2) - a * g (n + 1) + g n) :
    ∀ n : Nat, f n = g n ∧ f (n + 1) = g (n + 1) ∧ f (n + 2) = g (n + 2)
  | 0 => ⟨h0, h1, h2⟩
  | n + 1 => by
    rcases three_step_seq_eq a f g h0 h1 h2 hf hg n with ⟨ih0, ih1, ih2⟩
    refine ⟨ih1, ih2, ?_⟩
    rw [hf n, hg n, ih0, ih1, ih2]

/-- **Closed-Form Manifestly Bar-Symmetric Chebyshev Formulas for Level-`2` and Level-`3`
Ocneanu Markov Traces of All Gluon-Unit Powers `g^k` (`k ∈ ℤ`).**
Over any `[CommRing R]` with `q · q⁻¹ = 1`, let `u = 1 - q² - q⁻²`:
1. `[2]_q² · tr_M^{(2)}(g^k) = (q² + q⁻²) + c_{|k|}(1 - q² - q⁻²)`;
2. `[3]_q² · tr_M^{(3)}(g^k) = [3]_q² - [2]_q [4]_q · d_{|k|}(1 - q² - q⁻²)`;
3. `[3]_q³ · tr_M^{(3)}(g^k) = (q² + q⁻²) [5]_q + [2]_q [4]_q · c_{|k|}(1 - q² - q⁻²) + 1`
   (recovering `#15273`'s `level3_ocneanu_z3_and_borromean_trace_exact` at `k = 3`).
Every term on the right-hand side is manifestly symmetric under `(q, q⁻¹) ↔ (q⁻¹, q)` and
even under `k ↔ -k`. -/
theorem level2_and_level3_gluonZPow_chebyshev_closed_form
    {R : Type*} [CommRing R] {q qi : R} (hq : q * qi = 1) (k : Int) :
    let u := 1 - q ^ 2 - qi ^ 2
    let q2 := q + qi
    let q3 := q ^ 2 + 1 + qi ^ 2
    let q4 := q ^ 3 + q + qi + qi ^ 3
    let q5 := q ^ 4 + q ^ 2 + 1 + qi ^ 2 + qi ^ 4
    ocneanuTrace2Cleared q qi (h3GluonZPow (q - qi) k) =
      (q ^ 2 + qi ^ 2) + hookCheb u k.natAbs ∧
    ocneanuTrace3Cleared q qi (h3GluonZPow (q - qi) k) =
      q3 ^ 2 - q2 * q4 * hookChebQuot u k.natAbs ∧
    q3 * ocneanuTrace3Cleared q qi (h3GluonZPow (q - qi) k) =
      (q ^ 2 + qi ^ 2) * q5 + q2 * q4 * hookCheb u k.natAbs + 1 := by
  dsimp only
  have hg1 : (h3BraidPresentation (q - qi)).gluonUnit.val = ⟨0, -(q - qi), 0, 1, 0, 0⟩ := by
    change H3Elem.mul (q - qi) H3Elem.genT0 (H3Elem.genT1Inv (q - qi)) = _
    ext <;> dsimp [H3Elem.mul, H3Elem.mulT0, H3Elem.mulT1, H3Elem.genT0,
      H3Elem.genT1Inv, H3Elem.add, H3Elem.smul] <;> ring
  have hg2 : ((h3BraidPresentation (q - qi)).gluonUnit ^ 2).val =
      ⟨(q - qi) ^ 2, (q - qi) ^ 3, -(q - qi), -((q - qi) ^ 2), 1, 0⟩ := by
    rw [H3Monoid.pow_two_val, hg1]
    ext <;> dsimp [H3Elem.mul, H3Elem.mulT0, H3Elem.mulT1, H3Elem.add, H3Elem.smul] <;> ring
  have hgi1 : (h3BraidPresentation (q - qi)).gluonUnitInv.val = ⟨0, 0, -(q - qi), 0, 1, 0⟩ := by
    change H3Elem.mul (q - qi) H3Elem.genT1 (H3Elem.genT0Inv (q - qi)) = _
    ext <;> dsimp [H3Elem.mul, H3Elem.mulT0, H3Elem.mulT1, H3Elem.genT1,
      H3Elem.genT0Inv, H3Elem.add, H3Elem.smul] <;> ring
  have hgi2 : ((h3BraidPresentation (q - qi)).gluonUnitInv ^ 2).val =
      ⟨(q - qi) ^ 2, -(q - qi), (q - qi) ^ 3, 1, -((q - qi) ^ 2), 0⟩ := by
    rw [H3Monoid.pow_two_val, hgi1]
    ext <;> dsimp [H3Elem.mul, H3Elem.mulT0, H3Elem.mulT1, H3Elem.add, H3Elem.smul] <;> ring
  rcases gluonUnit_and_inv_cubic_annihilator hq with ⟨hcubG, hcubGi⟩
  have htr2_pos : ∀ n : Nat,
      ocneanuTrace2Cleared q qi ((h3BraidPresentation (q - qi)).gluonUnit ^ n).val =
        (q ^ 2 + qi ^ 2) + hookCheb (1 - q ^ 2 - qi ^ 2) n := by
    intro n
    refine (three_step_seq_eq ((1 - q ^ 2 - qi ^ 2) + 1)
      (fun m => ocneanuTrace2Cleared q qi ((h3BraidPresentation (q - qi)).gluonUnit ^ m).val)
      (fun m => (q ^ 2 + qi ^ 2) + hookCheb (1 - q ^ 2 - qi ^ 2) m)
      ?_ ?_ ?_ ?_ ?_ n).1
    · try dsimp only
      rw [H3Monoid.pow_zero_val]
      dsimp [ocneanuTrace2Cleared, ocneanuTraceCleared, hookCheb, H3Elem.one]
      linear_combination 2 * hq
    · try dsimp only
      rw [H3Monoid.pow_one_val, hg1]
      dsimp [ocneanuTrace2Cleared, ocneanuTraceCleared, hookCheb]
      linear_combination (q * qi + 1) * hq
    · try dsimp only
      rw [hg2]
      dsimp [ocneanuTrace2Cleared, ocneanuTraceCleared, hookCheb]
      linear_combination
        (-q ^ 3 * qi + 2 * q ^ 2 * qi ^ 2 - q ^ 2 - q * qi ^ 3 - q * qi - qi ^ 2 - 1) * hq
    · intro m
      exact ocneanuTraceCleared_three_step_of_cubic (q + qi) (q - qi) (q ^ 2)
        (1 - q ^ 2 - qi ^ 2) (h3BraidPresentation (q - qi)).gluonUnit hcubG m
    · intro m
      have hs := hookCheb_three_step (1 - q ^ 2 - qi ^ 2) m
      linear_combination hs
  have htr2_neg : ∀ n : Nat,
      ocneanuTrace2Cleared q qi ((h3BraidPresentation (q - qi)).gluonUnitInv ^ n).val =
        (q ^ 2 + qi ^ 2) + hookCheb (1 - q ^ 2 - qi ^ 2) n := by
    intro n
    refine (three_step_seq_eq ((1 - q ^ 2 - qi ^ 2) + 1)
      (fun m => ocneanuTrace2Cleared q qi ((h3BraidPresentation (q - qi)).gluonUnitInv ^ m).val)
      (fun m => (q ^ 2 + qi ^ 2) + hookCheb (1 - q ^ 2 - qi ^ 2) m)
      ?_ ?_ ?_ ?_ ?_ n).1
    · try dsimp only
      rw [H3Monoid.pow_zero_val]
      dsimp [ocneanuTrace2Cleared, ocneanuTraceCleared, hookCheb, H3Elem.one]
      linear_combination 2 * hq
    · try dsimp only
      rw [H3Monoid.pow_one_val, hgi1]
      dsimp [ocneanuTrace2Cleared, ocneanuTraceCleared, hookCheb]
      linear_combination (q * qi + 1) * hq
    · try dsimp only
      rw [hgi2]
      dsimp [ocneanuTrace2Cleared, ocneanuTraceCleared, hookCheb]
      linear_combination
        (-q ^ 3 * qi + 2 * q ^ 2 * qi ^ 2 - q ^ 2 - q * qi ^ 3 - q * qi - qi ^ 2 - 1) * hq
    · intro m
      exact ocneanuTraceCleared_three_step_of_cubic (q + qi) (q - qi) (q ^ 2)
        (1 - q ^ 2 - qi ^ 2) (h3BraidPresentation (q - qi)).gluonUnitInv hcubGi m
    · intro m
      have hs := hookCheb_three_step (1 - q ^ 2 - qi ^ 2) m
      linear_combination hs
  have htr3_pos : ∀ n : Nat,
      ocneanuTrace3Cleared q qi ((h3BraidPresentation (q - qi)).gluonUnit ^ n).val =
        (q ^ 2 + 1 + qi ^ 2) ^ 2 -
          (q + qi) * (q ^ 3 + q + qi + qi ^ 3) * hookChebQuot (1 - q ^ 2 - qi ^ 2) n := by
    intro n
    refine (three_step_seq_eq ((1 - q ^ 2 - qi ^ 2) + 1)
      (fun m => ocneanuTrace3Cleared q qi ((h3BraidPresentation (q - qi)).gluonUnit ^ m).val)
      (fun m => (q ^ 2 + 1 + qi ^ 2) ^ 2 -
        (q + qi) * (q ^ 3 + q + qi + qi ^ 3) * hookChebQuot (1 - q ^ 2 - qi ^ 2) m)
      ?_ ?_ ?_ ?_ ?_ n).1
    · try dsimp only
      rw [H3Monoid.pow_zero_val]
      dsimp [ocneanuTrace3Cleared, ocneanuTraceCleared, hookChebQuot, H3Elem.one]
      ring
    · try dsimp only
      rw [H3Monoid.pow_one_val, hg1]
      dsimp [ocneanuTrace3Cleared, ocneanuTraceCleared, hookChebQuot]
      linear_combination
        (q ^ 4 - q ^ 3 * qi + q ^ 2 * qi ^ 2 + q ^ 2 - q * qi + qi ^ 2 + 1) * hq
    · try dsimp only
      rw [hg2]
      dsimp [ocneanuTrace3Cleared, ocneanuTraceCleared, hookChebQuot]
      linear_combination
        (-q ^ 6 + 3 * q ^ 5 * qi - 4 * q ^ 4 * qi ^ 2 - 2 * q ^ 4 + 3 * q ^ 3 * qi ^ 3 -
          q ^ 2 * qi ^ 4 - 3 * q ^ 2 * qi ^ 2 - 2 * q ^ 2 + q * qi ^ 3 - 3 * q * qi -
          3 * qi ^ 4 - 2 * qi ^ 2 + 1) * hq
    · intro m
      exact ocneanuTraceCleared_three_step_of_cubic (q ^ 2 + 1 + qi ^ 2) (q - qi) (q ^ 3)
        (1 - q ^ 2 - qi ^ 2) (h3BraidPresentation (q - qi)).gluonUnit hcubG m
    · intro m
      have hs := hookChebQuot_three_step (1 - q ^ 2 - qi ^ 2) m
      linear_combination -(q + qi) * (q ^ 3 + q + qi + qi ^ 3) * hs
  have htr3_neg : ∀ n : Nat,
      ocneanuTrace3Cleared q qi ((h3BraidPresentation (q - qi)).gluonUnitInv ^ n).val =
        (q ^ 2 + 1 + qi ^ 2) ^ 2 -
          (q + qi) * (q ^ 3 + q + qi + qi ^ 3) * hookChebQuot (1 - q ^ 2 - qi ^ 2) n := by
    intro n
    refine (three_step_seq_eq ((1 - q ^ 2 - qi ^ 2) + 1)
      (fun m => ocneanuTrace3Cleared q qi ((h3BraidPresentation (q - qi)).gluonUnitInv ^ m).val)
      (fun m => (q ^ 2 + 1 + qi ^ 2) ^ 2 -
        (q + qi) * (q ^ 3 + q + qi + qi ^ 3) * hookChebQuot (1 - q ^ 2 - qi ^ 2) m)
      ?_ ?_ ?_ ?_ ?_ n).1
    · try dsimp only
      rw [H3Monoid.pow_zero_val]
      dsimp [ocneanuTrace3Cleared, ocneanuTraceCleared, hookChebQuot, H3Elem.one]
      ring
    · try dsimp only
      rw [H3Monoid.pow_one_val, hgi1]
      dsimp [ocneanuTrace3Cleared, ocneanuTraceCleared, hookChebQuot]
      linear_combination
        (q ^ 4 - q ^ 3 * qi + q ^ 2 * qi ^ 2 + q ^ 2 - q * qi + qi ^ 2 + 1) * hq
    · try dsimp only
      rw [hgi2]
      dsimp [ocneanuTrace3Cleared, ocneanuTraceCleared, hookChebQuot]
      linear_combination
        (-q ^ 6 + 3 * q ^ 5 * qi - 4 * q ^ 4 * qi ^ 2 - 2 * q ^ 4 + 3 * q ^ 3 * qi ^ 3 -
          q ^ 2 * qi ^ 4 - 3 * q ^ 2 * qi ^ 2 - 2 * q ^ 2 + q * qi ^ 3 - 3 * q * qi -
          3 * qi ^ 4 - 2 * qi ^ 2 + 1) * hq
    · intro m
      exact ocneanuTraceCleared_three_step_of_cubic (q ^ 2 + 1 + qi ^ 2) (q - qi) (q ^ 3)
        (1 - q ^ 2 - qi ^ 2) (h3BraidPresentation (q - qi)).gluonUnitInv hcubGi m
    · intro m
      have hs := hookChebQuot_three_step (1 - q ^ 2 - qi ^ 2) m
      linear_combination -(q + qi) * (q ^ 3 + q + qi + qi ^ 3) * hs
  have heq2 : ocneanuTrace2Cleared q qi (h3GluonZPow (q - qi) k) =
      (q ^ 2 + qi ^ 2) + hookCheb (1 - q ^ 2 - qi ^ 2) k.natAbs := by
    cases k with
    | ofNat n => exact htr2_pos n
    | negSucc n => exact htr2_neg (n + 1)
  have heq3 : ocneanuTrace3Cleared q qi (h3GluonZPow (q - qi) k) =
      (q ^ 2 + 1 + qi ^ 2) ^ 2 -
        (q + qi) * (q ^ 3 + q + qi + qi ^ 3) * hookChebQuot (1 - q ^ 2 - qi ^ 2) k.natAbs := by
    cases k with
    | ofNat n => exact htr3_pos n
    | negSucc n => exact htr3_neg (n + 1)
  have hrel :
      2 - hookCheb (1 - q ^ 2 - qi ^ 2) k.natAbs =
        (2 - (1 - q ^ 2 - qi ^ 2)) * hookChebQuot (1 - q ^ 2 - qi ^ 2) k.natAbs :=
    (hookCheb_sub_two_eq (1 - q ^ 2 - qi ^ 2) k.natAbs).1
  have hcube :
      (q ^ 2 + 1 + qi ^ 2) * ocneanuTrace3Cleared q qi (h3GluonZPow (q - qi) k) =
        (q ^ 2 + qi ^ 2) * (q ^ 4 + q ^ 2 + 1 + qi ^ 2 + qi ^ 4) +
          (q + qi) * (q ^ 3 + q + qi + qi ^ 3) * hookCheb (1 - q ^ 2 - qi ^ 2) k.natAbs + 1 := by
    rw [heq3]
    linear_combination
      (q + qi) * (q ^ 3 + q + qi + qi ^ 3) * hrel +
        (2 * q ^ 3 * qi + 2 * q * qi ^ 3 + 4 * q * qi) * hq
  exact ⟨heq2, heq3, hcube⟩

/-! ## Section 3: Chiral `T(2, 9)` Asymmetry vs Balanced Singlet Cancellation & Narrowed Wall-5 Premise -/

/-- `n`-th power `T₀^n` of the single `2`-strand chiral generator inside `H3Elem R`. -/
def h3PowT0 {R : Type*} [CommRing R] (h : R) : Nat → H3Elem R
  | 0 => H3Elem.one
  | n + 1 => H3Elem.mulT0 h (h3PowT0 h n)

/-- Balanced `3 × 3` colour-tube / anti-tube singlet configuration pairing signed tube writhes
`(w1, w2, w3)` against conjugate anti-tubes `(-w1, -w2, -w3)` (matching `#15273`). -/
structure BalancedSingletTubeConfig where
  w1 : Int
  w2 : Int
  w3 : Int
  deriving DecidableEq, Repr

def BalancedSingletTubeConfig.totalWrithe (cfg : BalancedSingletTubeConfig) : Int :=
  (cfg.w1 + cfg.w2 + cfg.w3) + ((-cfg.w1) + (-cfg.w2) + (-cfg.w3))

/-- Closed form of the cleared level-`2` trace of the chiral torus word `T₀⁹` in `H_3(R, q)`:
`tr^{(2),cl}(q, q⁻¹; T₀⁹) = q¹¹ + q⁹ + q⁷ - q⁻⁹`. -/
theorem ocneanuTrace2Cleared_h3PowT0_nine
    {R : Type*} [CommRing R] {q qi : R} (hq : q * qi = 1) :
    ocneanuTrace2Cleared q qi (h3PowT0 (q - qi) 9) = q ^ 11 + q ^ 9 + q ^ 7 - qi ^ 9 := by
  dsimp [ocneanuTrace2Cleared, ocneanuTraceCleared, h3PowT0, H3Elem.one, H3Elem.mulT0]
  linear_combination
    (-7 * q ^ 9 + 20 * q ^ 8 * qi - 28 * q ^ 7 * qi ^ 2 - 20 * q ^ 7 +
      14 * q ^ 6 * qi ^ 3 + 43 * q ^ 6 * qi + 14 * q ^ 5 * qi ^ 4 -
      21 * q ^ 5 * qi ^ 2 - 20 * q ^ 5 - 28 * q ^ 4 * qi ^ 5 -
      35 * q ^ 4 * qi ^ 3 + 15 * q ^ 4 * qi + 20 * q ^ 3 * qi ^ 6 +
      49 * q ^ 3 * qi ^ 4 + 25 * q ^ 3 * qi ^ 2 - 5 * q ^ 3 -
      7 * q ^ 2 * qi ^ 7 - 15 * q ^ 2 * qi ^ 5 - 26 * q ^ 2 * qi ^ 3 -
      5 * q ^ 2 * qi + q * qi ^ 8 - 8 * q * qi ^ 6 - 6 * q * qi ^ 4 +
      4 * q * qi ^ 2 + 6 * qi ^ 7 + 10 * qi ^ 5 + 4 * qi ^ 3) * hq

/-- Closed form of the cleared level-`3` trace of the chiral torus word `T₀⁹` in `H_3(R, q)`:
`tr^{(3),cl}(q, q⁻¹; T₀⁹) = q¹³ + q¹¹ + 2q⁹ + q⁷ + q⁵ - q⁻⁷ - q⁻⁹ - q⁻¹¹`. -/
theorem ocneanuTrace3Cleared_h3PowT0_nine
    {R : Type*} [CommRing R] {q qi : R} (hq : q * qi = 1) :
    ocneanuTrace3Cleared q qi (h3PowT0 (q - qi) 9) =
      q ^ 13 + q ^ 11 + 2 * q ^ 9 + q ^ 7 + q ^ 5 - qi ^ 7 - qi ^ 9 - qi ^ 11 := by
  dsimp [ocneanuTrace3Cleared, ocneanuTraceCleared, h3PowT0, H3Elem.one, H3Elem.mulT0]
  linear_combination
    (-8 * q ^ 11 + 29 * q ^ 10 * qi - 64 * q ^ 9 * qi ^ 2 - 28 * q ^ 9 +
      98 * q ^ 8 * qi ^ 3 + 99 * q ^ 8 * qi - 112 * q ^ 7 * qi ^ 4 -
      189 * q ^ 7 * qi ^ 2 - 47 * q ^ 7 + 98 * q ^ 6 * qi ^ 5 +
      246 * q ^ 6 * qi ^ 3 + 137 * q ^ 6 * qi - 64 * q ^ 5 * qi ^ 6 -
      238 * q ^ 5 * qi ^ 4 - 218 * q ^ 5 * qi ^ 2 - 40 * q ^ 5 +
      29 * q ^ 4 * qi ^ 7 + 174 * q ^ 4 * qi ^ 5 + 240 * q ^ 4 * qi ^ 3 +
      95 * q ^ 4 * qi - 8 * q ^ 3 * qi ^ 8 - 99 * q ^ 3 * qi ^ 6 -
      196 * q ^ 3 * qi ^ 4 - 125 * q ^ 3 * qi ^ 2 - 19 * q ^ 3 +
      q ^ 2 * qi ^ 9 + 49 * q ^ 2 * qi ^ 7 + 127 * q ^ 2 * qi ^ 5 +
      114 * q ^ 2 * qi ^ 3 + 34 * q ^ 2 * qi - 22 * q * qi ^ 8 -
      67 * q * qi ^ 6 - 76 * q * qi ^ 4 - 34 * q * qi ^ 2 - 4 * q +
      7 * qi ^ 9 + 22 * qi ^ 7 + 30 * qi ^ 5 + 18 * qi ^ 3 + 4 * qi) * hq

/-- **Single Chiral `T(2, 9) = T₀⁹` Bar-Odd Asymmetry vs Balanced `T(2, 9) ⊕ mirror(T(2, 9))`
Singlet Cancellation (`1 < q`).**
Over any strict ordered commutative ring `R` (`[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`)
with `q · q⁻¹ = 1` and `1 < q`:
1. The single chiral `2`-strand torus braid `T(2, 9) = T₀⁹` has **strictly positive** bar-odd
   Ocneanu Markov asymmetry at both level `2` (`z_D = q² / [2]_q`) and level `3` (`z_3 = q³ / [3]_q`);
2. By contrast, the balanced chiral/anti-chiral singlet combination
   `T₀⁹ + mirror(T₀⁹)` in `H_3(R, q)` (whose `q ↔ q⁻¹` swap image in `H_3(R, q⁻¹)` is
   `T₀(q⁻¹)⁹ + mirror_{q⁻¹}(T₀(q)⁹)`) has **identically zero** bar-odd Markov asymmetry at
   **every** Schur–Weyl level `N ∈ ℕ` (in particular `N = 2` and `N = 3`), and every
   `BalancedSingletTubeConfig` cancels total writhe and framing asymmetry identically to `0`. -/
theorem single_chiral_t29_bar_odd_positive_vs_balanced_singlet_zero
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q qi : R} (hq : q * qi = 1) (hq_gt1 : 1 < q) :
    0 < ocneanuTrace2Cleared q qi (h3PowT0 (q - qi) 9) -
          ocneanuTrace2Cleared qi q (h3PowT0 (qi - q) 9) ∧
    0 < ocneanuTrace3Cleared q qi (h3PowT0 (q - qi) 9) -
          ocneanuTrace3Cleared qi q (h3PowT0 (qi - q) 9) ∧
    (∀ N : Nat,
      ocneanuTraceLevelNCleared N q qi
        (H3Elem.add (h3PowT0 (q - qi) 9) (H3Elem.mirrorIso (q - qi) (h3PowT0 (qi - q) 9))) -
      ocneanuTraceLevelNCleared N qi q
        (H3Elem.add (h3PowT0 (qi - q) 9) (H3Elem.mirrorIso (qi - q) (h3PowT0 (q - qi) 9))) = 0) ∧
    (∀ cfg : BalancedSingletTubeConfig,
      cfg.totalWrithe = 0 ∧
        q ^ cfg.totalWrithe.natAbs - qi ^ cfg.totalWrithe.natAbs = 0) := by
  have hq_sym : qi * q = 1 := by rw [mul_comm]; exact hq
  have htr2_q := ocneanuTrace2Cleared_h3PowT0_nine hq
  have htr2_qi := ocneanuTrace2Cleared_h3PowT0_nine hq_sym
  have htr3_q := ocneanuTrace3Cleared_h3PowT0_nine hq
  have htr3_qi := ocneanuTrace3Cleared_h3PowT0_nine hq_sym
  have h1 : (0 : R) < 1 := zero_lt_one
  have hpow_gt1 : ∀ m : Nat, 1 < q ^ (m + 1) := by
    intro m
    induction m with
    | zero => simpa using hq_gt1
    | succ k ih =>
      rw [pow_succ]
      have hm : 1 * 1 < q ^ (k + 1) * q :=
        mul_lt_mul ih (le_of_lt hq_gt1) h1 (le_of_lt (lt_trans h1 ih))
      simpa only [mul_one] using hm
  have hpow_diff_pos : ∀ m : Nat, 0 < q ^ (m + 1) - qi ^ (m + 1) := by
    intro m
    have hqm : 1 < q ^ (m + 1) := hpow_gt1 m
    have hprod : q ^ (m + 1) * qi ^ (m + 1) = 1 := by
      calc q ^ (m + 1) * qi ^ (m + 1) = (q * qi) ^ (m + 1) := by ring
        _ = 1 ^ (m + 1) := by rw [hq]
        _ = 1 := one_pow (m + 1)
    have hsub : q ^ (m + 1) * (1 - qi ^ (m + 1)) = q ^ (m + 1) - 1 := by
      linear_combination -hprod
    have hqi_lt1 : qi ^ (m + 1) < 1 := by
      have hp : 0 < 1 - qi ^ (m + 1) :=
        pos_of_mul_pos_right (by rw [hsub]; linarith) (le_of_lt (lt_trans h1 hqm))
      exact sub_pos.mp hp
    linarith
  have hp5 : 0 < q ^ 5 - qi ^ 5 := hpow_diff_pos 4
  have hp7 : 0 < q ^ 7 - qi ^ 7 := hpow_diff_pos 6
  have hp9 : 0 < q ^ 9 - qi ^ 9 := hpow_diff_pos 8
  have hp11 : 0 < q ^ 11 - qi ^ 11 := hpow_diff_pos 10
  have hp13 : 0 < q ^ 13 - qi ^ 13 := hpow_diff_pos 12
  refine ⟨?_, ?_, ?_, ?_⟩
  · rw [htr2_q, htr2_qi]
    linarith
  · rw [htr3_q, htr3_qi]
    linarith
  · intro N
    unfold ocneanuTraceLevelNCleared
    have hneg : qi - q = -(q - qi) := by ring
    have hnz : q ^ N - qi ^ N = qIntLaurent q qi N * (q - qi) :=
      (qIntLaurent_mul_step hq N).1
    have hlin : ∀ (d hv nzv : R) (a b : H3Elem R),
        ocneanuTraceCleared d hv nzv (H3Elem.add a b) =
          ocneanuTraceCleared d hv nzv a + ocneanuTraceCleared d hv nzv b := by
      intro d hv nzv a b
      dsimp [ocneanuTraceCleared, H3Elem.add]
      ring
    rw [hlin, hlin, qIntLaurent_symm q qi N]
    have ha :
        ocneanuTraceCleared (qIntLaurent q qi N) (qi - q) (qi ^ N) (h3PowT0 (qi - q) 9) =
          ocneanuTraceCleared (qIntLaurent q qi N) (q - qi) (q ^ N)
            (H3Elem.mirrorIso (q - qi) (h3PowT0 (qi - q) 9)) := by
      rw [hneg]
      exact ocneanuTraceCleared_mirrorIso hnz (h3PowT0 (-(q - qi)) 9)
    have hb :
        ocneanuTraceCleared (qIntLaurent q qi N) (qi - q) (qi ^ N)
            (H3Elem.mirrorIso (qi - q) (h3PowT0 (q - qi) 9)) =
          ocneanuTraceCleared (qIntLaurent q qi N) (q - qi) (q ^ N) (h3PowT0 (q - qi) 9) := by
      rw [hneg, ocneanuTraceCleared_mirrorIso hnz, H3Elem.mirrorIso_involution_neg]
    rw [ha, hb]
    ring
  · intro cfg
    have htw : cfg.totalWrithe = 0 := by
      unfold BalancedSingletTubeConfig.totalWrithe
      omega
    refine ⟨htw, ?_⟩
    rw [htw]
    simp

/-- **Explicit bar-odd asymmetry of the chiral torus word `T₀⁹` at levels `2` and `3`.**
Over every `[CommRing R]` with `q · q⁻¹ = 1`, the cleared bar-odd differences of `T₀⁹` are the
odd-power sums
`Δ_bar tr^{(2),cl}(T₀⁹) = (q¹¹ - q⁻¹¹) + 2(q⁹ - q⁻⁹) + (q⁷ - q⁻⁷)` and
`Δ_bar tr^{(3),cl}(T₀⁹) = (q¹³ - q⁻¹³) + 2(q¹¹ - q⁻¹¹) + 3(q⁹ - q⁻⁹) + 2(q⁷ - q⁻⁷) + (q⁵ - q⁻⁵)`. -/
theorem single_chiral_t29_bar_odd_closed_forms
    {R : Type*} [CommRing R] {q qi : R} (hq : q * qi = 1) :
    ocneanuTrace2Cleared q qi (h3PowT0 (q - qi) 9) -
        ocneanuTrace2Cleared qi q (h3PowT0 (qi - q) 9) =
      (q ^ 11 - qi ^ 11) + 2 * (q ^ 9 - qi ^ 9) + (q ^ 7 - qi ^ 7) ∧
    ocneanuTrace3Cleared q qi (h3PowT0 (q - qi) 9) -
        ocneanuTrace3Cleared qi q (h3PowT0 (qi - q) 9) =
      (q ^ 13 - qi ^ 13) + 2 * (q ^ 11 - qi ^ 11) + 3 * (q ^ 9 - qi ^ 9) +
        2 * (q ^ 7 - qi ^ 7) + (q ^ 5 - qi ^ 5) := by
  have hq_sym : qi * q = 1 := by rw [mul_comm]; exact hq
  rw [ocneanuTrace2Cleared_h3PowT0_nine hq, ocneanuTrace2Cleared_h3PowT0_nine hq_sym,
    ocneanuTrace3Cleared_h3PowT0_nine hq, ocneanuTrace3Cleared_h3PowT0_nine hq_sym]
  constructor <;> ring

/-- **Balanced mirror pairs have zero bar-odd trace at every level.**
Over every `[CommRing R]` with `q · q⁻¹ = 1`, let `x ∈ H_3(R, q)` (skein step `h = q - q⁻¹`) and
`y ∈ H_3(R, q⁻¹)` (skein step `-h`) be arbitrary. The balanced pair `x + Φ_h(y)` in `H_3(R, q)`
and its `q ↔ q⁻¹` swap image `y + Φ_{-h}(x)` in `H_3(R, q⁻¹)` have the same cleared level-`N`
Ocneanu trace for every `N ∈ ℕ`, so the bar-odd difference vanishes. The mirror pair
`T₀⁹ + mirror(T₀⁹)` is the case `x = T₀(q)⁹`, `y = T₀(q⁻¹)⁹`. -/
theorem balanced_mirror_pair_bar_odd_zero
    {R : Type*} [CommRing R] {q qi : R} (hq : q * qi = 1) (N : Nat) (x y : H3Elem R) :
    ocneanuTraceLevelNCleared N q qi (H3Elem.add x (H3Elem.mirrorIso (q - qi) y)) -
      ocneanuTraceLevelNCleared N qi q (H3Elem.add y (H3Elem.mirrorIso (qi - q) x)) = 0 := by
  unfold ocneanuTraceLevelNCleared
  have hneg : qi - q = -(q - qi) := by ring
  have hnz : q ^ N - qi ^ N = qIntLaurent q qi N * (q - qi) :=
    (qIntLaurent_mul_step hq N).1
  have hlin : ∀ (d hv nzv : R) (a b : H3Elem R),
      ocneanuTraceCleared d hv nzv (H3Elem.add a b) =
        ocneanuTraceCleared d hv nzv a + ocneanuTraceCleared d hv nzv b := by
    intro d hv nzv a b
    dsimp [ocneanuTraceCleared, H3Elem.add]
    ring
  rw [hlin, hlin, qIntLaurent_symm q qi N]
  have ha :
      ocneanuTraceCleared (qIntLaurent q qi N) (qi - q) (qi ^ N) y =
        ocneanuTraceCleared (qIntLaurent q qi N) (q - qi) (q ^ N)
          (H3Elem.mirrorIso (q - qi) y) := by
    rw [hneg]
    exact ocneanuTraceCleared_mirrorIso hnz y
  have hb :
      ocneanuTraceCleared (qIntLaurent q qi N) (qi - q) (qi ^ N)
          (H3Elem.mirrorIso (qi - q) x) =
        ocneanuTraceCleared (qIntLaurent q qi N) (q - qi) (q ^ N) x := by
    rw [hneg, ocneanuTraceCleared_mirrorIso hnz, H3Elem.mirrorIso_involution_neg]
  rw [ha, hb]
  ring

/-- **Narrowed Zero-Instance Tree-Level Strong-CP Subspace Premise (`selected = "none"`).**
Having proved unconditionally over `[CommRing R]` that `W = Δ₃ σ₀` conjugates `mirror(g^k)` to `g^k`
for all `k ∈ ℤ` (fixing `tr_M^{(N)}(g^k)` to be identically bar-even at every level `N ∈ ℕ`) and
that balanced `3 × 3` singlet flux tubes cancel framing writhe identically to `0`, the ONLY remaining
tree-level strong-CP premise is that physical colour-singlet QCD vacuum/hadron states belong to this
`W`-amphichiral / balanced-singlet subspace (`vacuumFramingFactor = 1`, `vacuumFramingFactorBar = 1`).
ZERO instances are supplied (`selected = "none"`). -/
class AmphichiralGluonSingletVacuumPremise (R : Type*) [CommRing R] where
  vacuumFramingFactor : R
  vacuumFramingFactorBar : R
  amphichiral_unit_framing : vacuumFramingFactor = 1
  amphichiral_unit_framing_bar : vacuumFramingFactorBar = 1

/-- Conditional discharge of tree-level strong-CP parity (`Θ · Θ_bar = 1`, `Θ_bar = Θ`,
`Θ - Θ_bar = 0`, selecting the `Θ = +1` / `θ_QCD^tree = 0` branch rather than `Θ = -1` / `θ = π`)
from `[AmphichiralGluonSingletVacuumPremise R]`. -/
theorem tree_level_strong_cp_zero_of_amphichiral_singlet_vacuum
    (R : Type*) [CommRing R] [inst : AmphichiralGluonSingletVacuumPremise R] :
    inst.vacuumFramingFactor * inst.vacuumFramingFactorBar = 1 ∧
      inst.vacuumFramingFactorBar = inst.vacuumFramingFactor ∧
      inst.vacuumFramingFactor - inst.vacuumFramingFactorBar = 0 ∧
      inst.vacuumFramingFactor - 1 = 0 := by
  rw [inst.amphichiral_unit_framing, inst.amphichiral_unit_framing_bar]
  refine ⟨mul_one 1, rfl, sub_self 1, sub_self 1⟩

/-- Explicit zero-instance carrier for the radiative electroweak quark-mass determinant phase
`arg det M_q` / CKM Ellis–Gaillard loop residual (`|θ̄_QCD| = |θ_QCD^tree + arg det M_q| < 10⁻¹⁰`),
kept strictly distinct from tree-level colour-sector `W`-amphichirality (`selected = "none"`). -/
class ElectroweakLoopThetaBarResidualPremise (R : Type*) [CommRing R] where
  tenPowTenMulAbsArgDetMq : R
  bounded_below_nedm_ceiling : tenPowTenMulAbsArgDetMq = 0

/-- The mirror map is additive, `R`-linear and unital. -/
theorem mirrorIso_linear {R : Type*} [CommRing R] (h : R) :
    (∀ x y : H3Elem R, H3Elem.mirrorIso h (H3Elem.add x y) = H3Elem.add (H3Elem.mirrorIso h x) (H3Elem.mirrorIso h y)) ∧
    (∀ (r : R) (x : H3Elem R), H3Elem.mirrorIso h (H3Elem.smul r x) = H3Elem.smul r (H3Elem.mirrorIso h x)) ∧
    H3Elem.mirrorIso h (H3Elem.one : H3Elem R) = H3Elem.one := by
  refine ⟨fun x y => ?_, fun r x => ?_, H3Elem.mirrorIso_one h⟩ <;>
    ext <;> dsimp [H3Elem.mirrorIso, H3Elem.add, H3Elem.smul] <;> ring

/-- The two explicit traces are the traces of level two and three. -/
theorem trace_level_two_three {R : Type*} [CommRing R] {q qi : R} (hq : q * qi = 1) (x : H3Elem R) :
    ocneanuTraceLevelNCleared 2 q qi x = ocneanuTrace2Cleared q qi x ∧
      ocneanuTraceLevelNCleared 3 q qi x = ocneanuTrace3Cleared q qi x := by
  have h2 : qIntLaurent q qi 2 = q + qi := by simp [qIntLaurent]
  have h3 : qIntLaurent q qi 3 = q ^ 2 + 1 + qi ^ 2 := by
    simp only [qIntLaurent]; linear_combination 2 * hq
  exact ⟨by rw [ocneanuTraceLevelNCleared, h2, ocneanuTrace2Cleared],
    by rw [ocneanuTraceLevelNCleared, h3, ocneanuTrace3Cleared]⟩

/-- **Garside amphichirality and the vanishing bar-odd trace**, every item of
`prop:garside-amphichirality-and-strong-cp-vanishing`, for `q qi = 1` in a commutative ring and `h = q - qi`. (1) In every monoid
with the braid relation, and for words in the braid group, `g^k` is conjugate to its two mirrors. (2) The quantum integer is
symmetric, the mirror map is an `R`-linear algebra isomorphism that takes each generator to its inverse, the cleared trace is a class
function, it is carried to its bar by the mirror map, and it is bar-even on `g^k`, at every level. (3) The cubic relation of
`g` and `g⁻¹`, that the two explicit traces are those of level two and three,
and the two closed forms. (4) The two bar-odd formulas for `T₀⁹`, their positivity for `q > 1` in an ordered
ring, and the vanishing on mirror pairs. -/
theorem garside_amphichirality_and_bar_odd_trace {R : Type*} [CommRing R] {q qi : R} (hq : q * qi = 1) :
    ((∀ {A : Type*} [Monoid A] (P : ArtinBraid3Presentation A) (k : Int),
        P.amphichiralConjW * zpowPair P.gluonUnitMirrorHom P.gluonUnitMirrorHomInv k * P.amphichiralConjWInv =
          zpowPair P.gluonUnit P.gluonUnitInv k ∧
        P.garsideDelta * zpowPair P.gluonUnitMirrorAnti P.gluonUnitMirrorAntiInv k * P.garsideDeltaInv =
          zpowPair P.gluonUnit P.gluonUnitInv k) ∧
      ∀ k : Int, Braid3Eq ([1, 2, 1, 1] ++ wordMirror (gluonWordZPow k) ++ [-1, -1, -2, -1]) (gluonWordZPow k)) ∧
    ((∀ N : Nat, qIntLaurent qi q N = qIntLaurent q qi N ∧ q ^ N - qi ^ N = (q - qi) * qIntLaurent q qi N) ∧
      (∀ x y : H3Elem R, H3Elem.mirrorIso (q - qi) (H3Elem.mul (qi - q) x y) =
        H3Elem.mul (q - qi) (H3Elem.mirrorIso (q - qi) x) (H3Elem.mirrorIso (q - qi) y)) ∧
      ((∀ x y : H3Elem R, H3Elem.mirrorIso (q - qi) (H3Elem.add x y) =
          H3Elem.add (H3Elem.mirrorIso (q - qi) x) (H3Elem.mirrorIso (q - qi) y)) ∧
        (∀ (r : R) (x : H3Elem R), H3Elem.mirrorIso (q - qi) (H3Elem.smul r x) = H3Elem.smul r (H3Elem.mirrorIso (q - qi) x)) ∧
        H3Elem.mirrorIso (q - qi) (H3Elem.one : H3Elem R) = H3Elem.one) ∧
      (∀ x : H3Elem R, H3Elem.mirrorIso (qi - q) (H3Elem.mirrorIso (q - qi) x) = x ∧
        H3Elem.mirrorIso (q - qi) (H3Elem.mirrorIso (qi - q) x) = x) ∧
      (H3Elem.mirrorIso (q - qi) (H3Elem.genT0 : H3Elem R) = H3Elem.genT0Inv (q - qi) ∧
        H3Elem.mirrorIso (q - qi) (H3Elem.genT1 : H3Elem R) = H3Elem.genT1Inv (q - qi)) ∧
      ∀ N : Nat,
        (∀ u ui y : H3Elem R, H3Elem.mul (q - qi) ui u = H3Elem.one →
          ocneanuTraceLevelNCleared N q qi (H3Elem.mul (q - qi) (H3Elem.mul (q - qi) u y) ui) =
            ocneanuTraceLevelNCleared N q qi y) ∧
        (∀ y : H3Elem R, ocneanuTraceLevelNCleared N qi q y =
          ocneanuTraceLevelNCleared N q qi (H3Elem.mirrorIso (q - qi) y)) ∧
        ∀ k : Int, ocneanuTraceLevelNCleared N q qi (h3GluonZPow (q - qi) k) -
          ocneanuTraceLevelNCleared N qi q (h3GluonZPow (qi - q) k) = 0) ∧
    ((let u := 1 - q ^ 2 - qi ^ 2
      let g := (h3BraidPresentation (q - qi)).gluonUnit
      let gi := (h3BraidPresentation (q - qi)).gluonUnitInv
      H3Elem.add (H3Elem.sub (g ^ 3).val (H3Elem.smul (u + 1) (g ^ 2).val))
          (H3Elem.sub (H3Elem.smul (u + 1) g.val) H3Elem.one) = H3Elem.zero ∧
        H3Elem.add (H3Elem.sub (gi ^ 3).val (H3Elem.smul (u + 1) (gi ^ 2).val))
          (H3Elem.sub (H3Elem.smul (u + 1) gi.val) H3Elem.one) = H3Elem.zero) ∧
      (∀ x : H3Elem R, ocneanuTraceLevelNCleared 2 q qi x = ocneanuTrace2Cleared q qi x ∧
        ocneanuTraceLevelNCleared 3 q qi x = ocneanuTrace3Cleared q qi x) ∧
      ∀ k : Int, ocneanuTrace2Cleared q qi (h3GluonZPow (q - qi) k) =
          (q ^ 2 + qi ^ 2) + hookCheb (1 - q ^ 2 - qi ^ 2) k.natAbs ∧
        (q ^ 2 + 1 + qi ^ 2) * ocneanuTrace3Cleared q qi (h3GluonZPow (q - qi) k) =
          (q ^ 2 + qi ^ 2) * (q ^ 4 + q ^ 2 + 1 + qi ^ 2 + qi ^ 4) +
            (q + qi) * (q ^ 3 + q + qi + qi ^ 3) * hookCheb (1 - q ^ 2 - qi ^ 2) k.natAbs + 1) ∧
    ((ocneanuTrace2Cleared q qi (h3PowT0 (q - qi) 9) - ocneanuTrace2Cleared qi q (h3PowT0 (qi - q) 9) =
          (q ^ 11 - qi ^ 11) + 2 * (q ^ 9 - qi ^ 9) + (q ^ 7 - qi ^ 7) ∧
        ocneanuTrace3Cleared q qi (h3PowT0 (q - qi) 9) - ocneanuTrace3Cleared qi q (h3PowT0 (qi - q) 9) =
          (q ^ 13 - qi ^ 13) + 2 * (q ^ 11 - qi ^ 11) + 3 * (q ^ 9 - qi ^ 9) + 2 * (q ^ 7 - qi ^ 7) + (q ^ 5 - qi ^ 5)) ∧
      (∀ {S : Type*} [CommRing S] [LinearOrder S] [IsStrictOrderedRing S] {s si : S}, s * si = 1 → 1 < s →
        0 < ocneanuTrace2Cleared s si (h3PowT0 (s - si) 9) - ocneanuTrace2Cleared si s (h3PowT0 (si - s) 9) ∧
        0 < ocneanuTrace3Cleared s si (h3PowT0 (s - si) 9) - ocneanuTrace3Cleared si s (h3PowT0 (si - s) 9)) ∧
      ∀ (N : Nat) (x y : H3Elem R),
        ocneanuTraceLevelNCleared N q qi (H3Elem.add x (H3Elem.mirrorIso (q - qi) y)) -
          ocneanuTraceLevelNCleared N qi q (H3Elem.add y (H3Elem.mirrorIso (qi - q) x)) = 0) := by
  have hneg : qi - q = -(q - qi) := by ring
  refine ⟨⟨fun P k => P.amphichiralConjW_mirrorHom_and_anti_zpow k, braid3Eq_amphichiral_gluonWordZPow⟩,
    ⟨fun N => ⟨qIntLaurent_symm q qi N, (qIntLaurent_mul_step hq N).1.trans (mul_comm _ _)⟩, fun x y => ?_, mirrorIso_linear _, fun x => ?_,
      ⟨H3Elem.mirrorIso_genT0 _, H3Elem.mirrorIso_genT1 _⟩, fun N => ⟨fun u ui y h => ocneanuTraceCleared_conj _ _ _ h y,
        fun y => ?_, fun k => (ocneanuTraceLevelNCleared_gluonZPow_bar_even hq N k).2⟩⟩,
    ⟨gluonUnit_and_inv_cubic_annihilator hq, trace_level_two_three hq, fun k => ?_⟩,
    single_chiral_t29_bar_odd_closed_forms hq, fun h h1 => ?_, fun N x y => balanced_mirror_pair_bar_odd_zero hq N x y⟩
  · rw [hneg]; exact H3Elem.mirrorIso_mul _ x y
  · rw [hneg]; exact ⟨H3Elem.mirrorIso_involution _ x, H3Elem.mirrorIso_involution_neg _ x⟩
  · unfold ocneanuTraceLevelNCleared
    rw [qIntLaurent_symm q qi N, hneg]
    exact ocneanuTraceCleared_mirrorIso (qIntLaurent_mul_step hq N).1 y
  · obtain ⟨h1, -, h3⟩ := level2_and_level3_gluonZPow_chebyshev_closed_form hq k
    exact ⟨h1, h3⟩
  · obtain ⟨p1, p2, -⟩ := single_chiral_t29_bar_odd_positive_vs_balanced_singlet_zero h h1
    exact ⟨p1, p2⟩

end QOU.EightfoldWay.GarsideAmphichiralityAndTreeLevelStrongCpVanishing
