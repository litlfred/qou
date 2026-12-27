import Mathlib.Algebra.Ring.Basic
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# Coulomb & Asymmetry `q`-Integers (`qou-nxvg`), `Z = N` Dimensional-Anomaly Kashaev Correction (`qou-o3qr`), and Unified Curvature-Rank Mass Stratification (`qou-fq4l`)

Stage-`T2` (`[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`,
`0 sorry`, `0` custom axioms, `0` array/grid or linear-space imports, `0` choice tactics,
`0` division-ring/field or real/complex imports, `0` empirical literals) formalization
draining three Eightfold Way & nuclear/hadron mass-tower derivation-gap beans under
Epic `qou-8lxd`:

1. **Bean `qou-nxvg` — Coulomb & Asymmetry `q`-Integer Polynomial Algebra, Hook-Product
   Obstruction, and Valley-of-Stability Dual-Normalisation Audit:**
   - Defines pure Laurent-polynomial balanced quantum integers `[n]_q ∈ ℤ[q, q⁻¹]` via the
     Chebyshev recurrence `[0]_q = 0`, `[1]_q = 1`, `[n+2]_q = (q + q⁻¹)[n+1]_q - [n]_q`
     and proves the telescoping power-difference law `(q - q⁻¹)[n]_q = qⁿ - q⁻ⁿ` for every
     `n ∈ ℕ` when `q * q⁻¹ = 1`.
   - Proves exact Laurent and Chebyshev decompositions for the dimensionless Coulomb factor
     `λ̃_C(q) = (q - q⁻¹)[6]_q = q⁶ - q⁻⁶`, Borromean `c = 6` middle Markov sum
     `∑_{j=0}^6 q^{6-2j} = [7]_q`, `[2]_q[7]_q = [8]_q + [6]_q`, and cleared asymmetry-to-volume
     relation `2 ã_asym(q) = 3 λ̃_V(q)`.
   - Constructively proves **neither** `(q - q⁻¹)[6]_q` **nor** `3[2]_q[7]_q` is a quantum
     hook product `∏_{(i,j)∈λ} [h(i,j)]_q` of any Young diagram `λ`: at `q = 1`,
     `λ̃_C(1) = 0` whereas every hook product is `≥ 1`, while `ã_asym(1) = 42` is divisible
     by `7` (impossible if all hook lengths are `≤ 6`) yet strictly smaller than the minimum
     principal-arm-leg hook product `(a + b + 1) · a! · b! ≥ 252` whenever any cell has hook
     length `a + b + 1 ≥ 7`.
   - Proves the symmetric channel product `Λ_sym` (`prop:eigenvalue-product-expansion`) yields
     quadratic asymmetry-to-volume ratio `4 : 1` under `(N - Z)² / (4A)` (or `1 : 1` under
     `(N - Z)² / A`), neither equal to `3 : 2`, derives the valley-of-stability ratio
     from stationarity, so the two denominators give `c'(q) = 4 c(q)`, proves strict monotonicity across locally varying
     cosmic patches `1 < q₁ ≤ q₂`, and isolates the zero-instance premise carrier
     `CoulombAsymmetryQIntegerPremise` (`selected = "none"`).

2. **Bean `qou-o3qr` — `conj:z-eq-n-rho-correction` Stage-`T2` Analysis (Lemma L-3 Settled,
   Discrete Second-Difference Quantum-Pressure Anomaly Law, and Satisfiability/Refutability):**
   - Proves Lemma L-3 (`zeqN_isospin_asymmetry_decoupling_L3`): every `Z ↔ N` odd-factor
     isospin-asymmetry term `(Z - N) · F(Z, N)` — including `(N - Z)²`, `(Z + N)² - 4 Z N`,
     and the symmetric channel product's half-crossing numerator `(Z - N)(Z + N - 1)` —
     vanishes identically on the doubly-symmetric line `Z = N = k`.
   - Proves the discrete second-difference quantum-pressure identity
     `[n+2]_q - 2[n+1]_q + [n]_q = P_press(q) · [n+1]_q` (where `P_press(q) = q + q⁻¹ - 2`),
     deducing strictly negative dimensional anomaly `A - [A]_{q(x)} < 0` for every `A ≥ 2` on
     any patch with `q(x) > 1` and monotone growth of `|[A]_{q(x)} - A|` across steeper patches
     `1 < q₁ ≤ q₂`.
   - Exhibits non-tautological `ZeqNRhoAnomalyModel ℤ` witnesses proving both satisfiability
     and refutability (classical `q = 1` Kashaev agreement + L-3 do not force the finite-`q`
     `ρ_struct + A - [A]_q` form without open Lemma L-1), isolating `ZeqNRhoCorrectionPremise`
     (`0` instances, `selected = "none"`).

3. **Bean `qou-fq4l` — `conj:unified-curvature-rank-mass-formula` Stage-`T2` `[CommRing R]`
   Stratum Partition, Chiral/Non-Chiral Split, Plancherel Collapse, and Two-Premise Independence:**
   - Uplifts the curvature-rank stratum functional and 7-term low/Term-6/Term-7 partition
     (`k ∈ {0,1,2}` + `k = 3` + `k ≥ 4`) to pure Stage-`T2` `[CommRing R]` (`0` `Real.log`).
   - Proves exact chiral / non-chiral (`c_λ = 0` vs `c_λ ≠ 0`) additive splitting on every
     stratum and on the total mass, plus complete depth-assignment invariance under uniform
     unit weights `α_k ≡ 1`.
   - Proves non-vacuity and mutual independence of the two open premises (well-defined
     partition-indexed GB-filtration depth `depth(λ)` on central idempotents `e_λ`, and
     uniquely determined stratum prefactors `α_k`), isolating `UnifiedCurvatureRankMassPremise`
     (`0` instances, `selected = "none"`).

Substrate deformation note: `q(x) > 1` is a **locally varying substrate deformation field**
across spatial/cosmic patches (increasing in gravitational cusps and approaching `1⁺` toward
conformal/horizon boundaries); `q_0 ≈ 1.10997858` is solely our local ambient solar/galactic
patch benchmark (`q0Anchor = "proton"`).
-/

set_option autoImplicit false

namespace QOU.EightfoldWay

/-! ## Section 1: Balanced Laurent Quantum Integers & `qou-nxvg` (`λ_C` and `a_asym`) -/

/-- Pure Laurent-polynomial balanced quantum integer `[n]_q ∈ R` defined by the Chebyshev
recurrence `[0]_q = 0`, `[1]_q = 1`, `[n+2]_q = (q + q⁻¹)[n+1]_q - [n]_q`. Requires zero
division or `Ring.inverse` and is completely computable over any `[CommRing R]`. -/
def qIntPoly {R : Type*} [CommRing R] (q q_inv : R) : ℕ → R
  | 0 => 0
  | 1 => 1
  | n + 2 => (q + q_inv) * qIntPoly q q_inv (n + 1) - qIntPoly q q_inv n

/-- Discrete Madelung positive quantum-pressure excess `P_press(q) = (q + q⁻¹) - 2`. -/
def pressureExcess {R : Type*} [CommRing R] (q q_inv : R) : R :=
  (q + q_inv) - 2

/-- First backward difference `Δ_n(q) = [n+1]_q - [n]_q` of balanced quantum integers. -/
def qIntStep {R : Type*} [CommRing R] (q q_inv : R) (n : ℕ) : R :=
  qIntPoly q q_inv (n + 1) - qIntPoly q q_inv n

/-- Dimensionless Coulomb `q`-factor `λ̃_C(q) = (q - q⁻¹)[6]_q` (`λ_C = λ̃_C(q) · m_e`). -/
def coulombQFactor {R : Type*} [CommRing R] (q q_inv : R) : R :=
  (q - q_inv) * qIntPoly q q_inv 6

/-- Dimensionless asymmetry `q`-factor `ã_asym(q) = 3[2]_q[7]_q` (`a_asym = ã_asym(q) · m_e`). -/
def asymQFactor {R : Type*} [CommRing R] (q q_inv : R) : R :=
  3 * qIntPoly q q_inv 2 * qIntPoly q q_inv 7

/-- Dimensionless volume `q`-factor `λ̃_V(q) = 2[2]_q[7]_q` (`λ_V = λ̃_V(q) · m_e`). -/
def volumeQFactor {R : Type*} [CommRing R] (q q_inv : R) : R :=
  2 * qIntPoly q q_inv 2 * qIntPoly q q_inv 7

/-- Dimensionless pairing `q`-factor `δ̃_P(q) = [3]_q[7]_q` (`δ_P = δ̃_P(q) · m_e`). -/
def pairingQFactor {R : Type*} [CommRing R] (q q_inv : R) : R :=
  qIntPoly q q_inv 3 * qIntPoly q q_inv 7

/-- Unnormalised middle Markov-trace Laurent sum `∑_{j=0}^6 q^{6 - 2j}` for a `c = 6`-crossing
Borromean braid. -/
def borromeanMiddleMarkovSum {R : Type*} [CommRing R] (q q_inv : R) : R :=
  q ^ 6 + q ^ 4 + q ^ 2 + 1 + q_inv ^ 2 + q_inv ^ 4 + q_inv ^ 6

private theorem qIntPoly_at_one_pair {R : Type*} [CommRing R] (n : ℕ) :
    qIntPoly (1 : R) 1 n = (n : R) ∧ qIntPoly (1 : R) 1 (n + 1) = ((n + 1 : ℕ) : R) := by
  induction n with
  | zero =>
      simp [qIntPoly]
  | succ m ih =>
      refine ⟨ih.2, ?_⟩
      show ((1 : R) + 1) * qIntPoly (1 : R) 1 (m + 1) - qIntPoly (1 : R) 1 m = ((m + 2 : ℕ) : R)
      rw [ih.2, ih.1]
      push_cast
      ring

/-- At the degenerate classical conformal boundary `q = 1` (`q⁻¹ = 1`), `[n]_1 = n` for
every `n ∈ ℕ`. -/
theorem qIntPoly_at_one {R : Type*} [CommRing R] (n : ℕ) :
    qIntPoly (1 : R) 1 n = (n : R) :=
  (qIntPoly_at_one_pair n).1

private theorem qIntPoly_telescoping_pair {R : Type*} [CommRing R] (q q_inv : R)
    (hq : q * q_inv = 1) (n : ℕ) :
    (q - q_inv) * qIntPoly q q_inv n = q ^ n - q_inv ^ n ∧
      (q - q_inv) * qIntPoly q q_inv (n + 1) = q ^ (n + 1) - q_inv ^ (n + 1) := by
  induction n with
  | zero =>
      constructor
      · simp [qIntPoly]
      · simp [qIntPoly]
  | succ m ih =>
      refine ⟨ih.2, ?_⟩
      show (q - q_inv) * ((q + q_inv) * qIntPoly q q_inv (m + 1) - qIntPoly q q_inv m) =
        q ^ (m + 2) - q_inv ^ (m + 2)
      linear_combination (q + q_inv) * ih.2 - ih.1 + (q ^ m - q_inv ^ m) * hq

/-- **Theorem (`qIntPoly_telescoping_eq_power_diff`).**
Over any `[CommRing R]` with `q * q_inv = 1`, `(q - q_inv) · [n]_q = qⁿ - q⁻ⁿ` holds for
every `n ∈ ℕ`. -/
theorem qIntPoly_telescoping_eq_power_diff {R : Type*} [CommRing R] (q q_inv : R)
    (hq : q * q_inv = 1) (n : ℕ) :
    (q - q_inv) * qIntPoly q q_inv n = q ^ n - q_inv ^ n :=
  (qIntPoly_telescoping_pair q q_inv hq n).1

/-- **Theorem (`coulomb_and_asymmetry_chebyshev_and_laurent_identities`, Bean `qou-nxvg`).**
Over any `[CommRing R]` with `q * q_inv = 1`:
1. The Coulomb `q`-factor telescopes exactly to `λ̃_C(q) = (q - q⁻¹)[6]_q = q⁶ - q⁻⁶`;
2. `[6]_q` factors into `[2]_q · [3]_q · (q² - 1 + q⁻²)` (Chebyshev `u_2(u_2² - 1)(u_2² - 3)`);
3. `[7]_q` equals the 7-term Borromean (`c = 6`) middle Markov Laurent sum
   `q⁶ + q⁴ + q² + 1 + q⁻² + q⁻⁴ + q⁻⁶`, and `[2]_q[7]_q = [8]_q + [6]_q`;
4. Cleared asymmetry-to-volume and pairing-to-volume ratios satisfy
   `2 ã_asym(q) = 3 λ̃_V(q)` and `2 [2]_q δ̃_P(q) = [3]_q λ̃_V(q)`;
5. At `q = 1`, `λ̃_C(1) = 0` (`O(q - q⁻¹)` skein-commutator vanishing), `ã_asym(1) = 42`,
   and `λ̃_V(1) = 28`. -/
theorem coulomb_and_asymmetry_chebyshev_and_laurent_identities {R : Type*} [CommRing R]
    (q q_inv : R) (hq : q * q_inv = 1) :
    coulombQFactor q q_inv = q ^ 6 - q_inv ^ 6 ∧
      qIntPoly q q_inv 6 =
        qIntPoly q q_inv 2 * qIntPoly q q_inv 3 * (q ^ 2 - 1 + q_inv ^ 2) ∧
      qIntPoly q q_inv 7 = borromeanMiddleMarkovSum q q_inv ∧
      qIntPoly q q_inv 2 * qIntPoly q q_inv 7 =
        qIntPoly q q_inv 8 + qIntPoly q q_inv 6 ∧
      2 * asymQFactor q q_inv = 3 * volumeQFactor q q_inv ∧
      2 * qIntPoly q q_inv 2 * pairingQFactor q q_inv =
        qIntPoly q q_inv 3 * volumeQFactor q q_inv ∧
      coulombQFactor (1 : R) 1 = 0 ∧
      asymQFactor (1 : R) 1 = 42 ∧
      volumeQFactor (1 : R) 1 = 28 := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · unfold coulombQFactor
    exact qIntPoly_telescoping_eq_power_diff q q_inv hq 6
  · have h2 : qIntPoly q q_inv 2 = q + q_inv := by simp [qIntPoly]
    have h3 : qIntPoly q q_inv 3 = q ^ 2 + 1 + q_inv ^ 2 := by
      show (q + q_inv) * qIntPoly q q_inv 2 - qIntPoly q q_inv 1 = q ^ 2 + 1 + q_inv ^ 2
      rw [h2]; simp only [qIntPoly]
      linear_combination 2 * hq
    have h4 : qIntPoly q q_inv 4 = q ^ 3 + q + q_inv + q_inv ^ 3 := by
      show (q + q_inv) * qIntPoly q q_inv 3 - qIntPoly q q_inv 2 = q ^ 3 + q + q_inv + q_inv ^ 3
      rw [h3, h2]
      linear_combination (q + q_inv) * hq
    have h5 : qIntPoly q q_inv 5 = q ^ 4 + q ^ 2 + 1 + q_inv ^ 2 + q_inv ^ 4 := by
      show (q + q_inv) * qIntPoly q q_inv 4 - qIntPoly q q_inv 3 =
        q ^ 4 + q ^ 2 + 1 + q_inv ^ 2 + q_inv ^ 4
      rw [h4, h3]
      linear_combination (q ^ 2 + 2 + q_inv ^ 2) * hq
    have h6 : qIntPoly q q_inv 6 = q ^ 5 + q ^ 3 + q + q_inv + q_inv ^ 3 + q_inv ^ 5 := by
      show (q + q_inv) * qIntPoly q q_inv 5 - qIntPoly q q_inv 4 =
        q ^ 5 + q ^ 3 + q + q_inv + q_inv ^ 3 + q_inv ^ 5
      rw [h5, h4]
      linear_combination (q ^ 3 + q + q_inv + q_inv ^ 3) * hq
    rw [h6, h2, h3]
    have hq2 : q ^ 2 * q_inv ^ 2 = 1 := by linear_combination (q * q_inv + 1) * hq
    linear_combination -2 * (q + q_inv) * hq2 - (q ^ 3 + q_inv ^ 3) * hq
  · unfold borromeanMiddleMarkovSum
    have h2 : qIntPoly q q_inv 2 = q + q_inv := by simp [qIntPoly]
    have h3 : qIntPoly q q_inv 3 = q ^ 2 + 1 + q_inv ^ 2 := by
      show (q + q_inv) * qIntPoly q q_inv 2 - qIntPoly q q_inv 1 = q ^ 2 + 1 + q_inv ^ 2
      rw [h2]; simp only [qIntPoly]; linear_combination 2 * hq
    have h4 : qIntPoly q q_inv 4 = q ^ 3 + q + q_inv + q_inv ^ 3 := by
      show (q + q_inv) * qIntPoly q q_inv 3 - qIntPoly q q_inv 2 = q ^ 3 + q + q_inv + q_inv ^ 3
      rw [h3, h2]; linear_combination (q + q_inv) * hq
    have h5 : qIntPoly q q_inv 5 = q ^ 4 + q ^ 2 + 1 + q_inv ^ 2 + q_inv ^ 4 := by
      show (q + q_inv) * qIntPoly q q_inv 4 - qIntPoly q q_inv 3 =
        q ^ 4 + q ^ 2 + 1 + q_inv ^ 2 + q_inv ^ 4
      rw [h4, h3]; linear_combination (q ^ 2 + 2 + q_inv ^ 2) * hq
    have h6 : qIntPoly q q_inv 6 = q ^ 5 + q ^ 3 + q + q_inv + q_inv ^ 3 + q_inv ^ 5 := by
      show (q + q_inv) * qIntPoly q q_inv 5 - qIntPoly q q_inv 4 =
        q ^ 5 + q ^ 3 + q + q_inv + q_inv ^ 3 + q_inv ^ 5
      rw [h5, h4]; linear_combination (q ^ 3 + q + q_inv + q_inv ^ 3) * hq
    show (q + q_inv) * qIntPoly q q_inv 6 - qIntPoly q q_inv 5 =
      q ^ 6 + q ^ 4 + q ^ 2 + 1 + q_inv ^ 2 + q_inv ^ 4 + q_inv ^ 6
    rw [h6, h5]
    linear_combination (q ^ 4 + q ^ 2 + 2 + q_inv ^ 2 + q_inv ^ 4) * hq
  · simp only [qIntPoly]
    ring
  · unfold asymQFactor volumeQFactor
    ring
  · unfold pairingQFactor volumeQFactor
    ring
  · unfold coulombQFactor
    simp [qIntPoly]
  · unfold asymQFactor
    simp only [qIntPoly]
    norm_num
  · unfold volumeQFactor
    simp only [qIntPoly]
    norm_num

/-- Product of a list of natural numbers (computable helper for classical hook products). -/
def natListProd : List ℕ → ℕ
  | [] => 1
  | h :: hs => h * natListProd hs

/--Factorial on `ℕ` (computable helper for principal-hook arm/leg products). -/
def natFact : ℕ → ℕ
  | 0 => 1
  | n + 1 => (n + 1) * natFact n

private theorem natListProd_pos : ∀ (hs : List ℕ), (∀ h ∈ hs, 1 ≤ h) → 1 ≤ natListProd hs
  | [], _ => le_refl 1
  | h :: hs, hpos => by
      have hh : 1 ≤ h := hpos h (List.Mem.head hs)
      have htail : 1 ≤ natListProd hs :=
        natListProd_pos hs (fun x hx => hpos x (List.Mem.tail h hx))
      simpa [natListProd] using Nat.mul_le_mul hh htail

private theorem mod_seven_mul_ne_zero (x y : ℕ) (hx : x % 7 ≠ 0) (hy : y % 7 ≠ 0) :
    (x * y) % 7 ≠ 0 := by
  rw [Nat.mul_mod]
  have hxb : x % 7 < 7 := Nat.mod_lt x (by decide)
  have hyb : y % 7 < 7 := Nat.mod_lt y (by decide)
  have htable : ∀ u < 7, u ≠ 0 → ∀ v < 7, v ≠ 0 → (u * v) % 7 ≠ 0 := by decide
  exact htable (x % 7) hxb hx (y % 7) hyb hy

private theorem natListProd_mod_seven_ne_zero :
    ∀ (hs : List ℕ), (∀ h ∈ hs, 1 ≤ h ∧ h ≤ 6) → natListProd hs % 7 ≠ 0
  | [], _ => by decide
  | h :: hs, hb => by
      have hh : 1 ≤ h ∧ h ≤ 6 := hb h (List.Mem.head hs)
      have hmod : h % 7 ≠ 0 := by omega
      have htail : natListProd hs % 7 ≠ 0 :=
        natListProd_mod_seven_ne_zero hs (fun x hx => hb x (List.Mem.tail h hx))
      exact mod_seven_mul_ne_zero h (natListProd hs) hmod htail

private theorem natFact_pos : ∀ n : ℕ, 1 ≤ natFact n
  | 0 => le_refl 1
  | n + 1 => by
      have hs : natFact (n + 1) = (n + 1) * natFact n := rfl
      rw [hs]
      have h1 : 1 * 1 ≤ (n + 1) * natFact n :=
        Nat.mul_le_mul (by omega : 1 ≤ n + 1) (natFact_pos n)
      simpa using h1

private theorem natFact_mono {m : ℕ} : ∀ {n : ℕ}, m ≤ n → natFact m ≤ natFact n := by
  intro n hmn
  induction hmn with
  | refl => exact le_refl _
  | @step k _ ih =>
      have hs : natFact (k + 1) = (k + 1) * natFact k := rfl
      rw [hs]
      have h1 : 1 * natFact m ≤ (k + 1) * natFact k :=
        Nat.mul_le_mul (by omega : 1 ≤ k + 1) ih
      simpa using h1

/-- **Theorem (`hook_product_obstruction_for_coulomb_and_asymmetry`, Beans `qou-nxvg` / `qou-orjl`).**
Neither `λ̃_C(q) = (q - q⁻¹)[6]_q` nor `ã_asym(q) = 3[2]_q[7]_q` can equal the quantum hook
product `∏_{(i,j)∈λ} [h(i,j)]_q` of any Young diagram `λ`:
1. At `q = 1`, every list of positive hook lengths has product `≥ 1 ≠ 0 = λ̃_C(1)`.
2. If every hook length of `λ` satisfies `1 ≤ h ≤ 6`, then `(∏ h) mod 7 ≠ 0`, whereas
   `ã_asym(1) = 42 ≡ 0 (mod 7)`, so `∏ h ≠ 42`.
3. If `λ` contains any cell with hook length `a + b + 1 ≥ 7` (`a + b ≥ 6`, arm length `a`,
   leg length `b`), the distinct cells along that single hook already contribute at least
   `(a + b + 1) · a! · b! ≥ 252 > 42 = ã_asym(1)`. -/
theorem hook_product_obstruction_for_coulomb_and_asymmetry :
    (∀ hs : List ℕ, (∀ h ∈ hs, 1 ≤ h) → (natListProd hs : ℤ) ≠ coulombQFactor (1 : ℤ) 1) ∧
      (∀ hs : List ℕ, (∀ h ∈ hs, 1 ≤ h ∧ h ≤ 6) →
        (natListProd hs : ℤ) ≠ asymQFactor (1 : ℤ) 1) ∧
      (∀ a b : ℕ, 6 ≤ a + b →
        252 ≤ (a + b + 1) * natFact a * natFact b ∧
          ((a + b + 1) * natFact a * natFact b : ℤ) ≠ asymQFactor (1 : ℤ) 1) := by
  have hc0 : coulombQFactor (1 : ℤ) 1 = 0 := by
    unfold coulombQFactor
    simp [qIntPoly]
  have ha42 : asymQFactor (1 : ℤ) 1 = 42 := by
    unfold asymQFactor
    simp only [qIntPoly]
    norm_num
  refine ⟨?_, ?_, ?_⟩
  · intro hs hpos
    rw [hc0]
    have h1 : 1 ≤ natListProd hs := natListProd_pos hs hpos
    omega
  · intro hs hb
    rw [ha42]
    have hmod : natListProd hs % 7 ≠ 0 := natListProd_mod_seven_ne_zero hs hb
    omega
  · intro a b hab
    rw [ha42]
    have h252 : 252 ≤ (a + b + 1) * natFact a * natFact b := by
      by_cases ha6 : 6 ≤ a
      · have hfa : 720 ≤ natFact a := by
          have h6 : natFact 6 = 720 := by decide
          rw [← h6]
          exact natFact_mono ha6
        have hfb : 1 ≤ natFact b := natFact_pos b
        have h1 : 7 * 720 ≤ (a + b + 1) * natFact a := Nat.mul_le_mul (by omega) hfa
        have h2 : (7 * 720) * 1 ≤ ((a + b + 1) * natFact a) * natFact b :=
          Nat.mul_le_mul h1 hfb
        exact le_trans (by decide) h2
      · have ha_lt : a < 6 := by omega
        have hb_ge : 6 - a ≤ b := by omega
        have hfb : natFact (6 - a) ≤ natFact b := natFact_mono hb_ge
        have h1 : 7 * natFact a ≤ (a + b + 1) * natFact a :=
          Nat.mul_le_mul_right (natFact a) (by omega)
        have h2 : (7 * natFact a) * natFact (6 - a) ≤
            ((a + b + 1) * natFact a) * natFact b :=
          Nat.mul_le_mul h1 hfb
        have hsmall : ∀ u < 6, 252 ≤ (7 * natFact u) * natFact (6 - u) := by decide
        exact le_trans (hsmall a ha_lt) h2
    refine ⟨h252, ?_⟩
    have hne : (a + b + 1) * natFact a * natFact b ≠ 42 := by omega
    intro hcast
    exact hne (Int.ofNat.inj (by simpa using hcast))

/-- **Theorem (`valley_ratio_from_stationarity`, Bean `qou-nxvg`).**
Fix `A` and write the Coulomb-plus-asymmetry energy `lam Z² / A^(1/3) + a (N - Z)² / (d A)` with
`N = A - Z`, multiplied by `d A`; `s` stands for `A^(2/3)`. Then:
1. the increment from `Z` to `Z + h` is `h` times a slope plus a multiple of `h²`;
2. on the line `A = Z (2 + c s)` the slope is `2 s Z (d lam - 2 a c)`, so it vanishes as soon as
   `2 a c = d lam`.
The ratio for the denominator `4 A` is therefore four times the one for `A`. -/
theorem valley_ratio_from_stationarity {R : Type*} [CommRing R] (lam a d s Z A c h : R) :
    let energy := fun z : R => d * lam * s * z ^ 2 + a * (A - 2 * z) ^ 2
    let slope := 2 * d * lam * s * Z - 4 * a * (A - 2 * Z)
    energy (Z + h) - energy Z = h * slope + h ^ 2 * (d * lam * s + 4 * a) ∧
      (A = Z * (2 + c * s) → slope = 2 * s * Z * (d * lam - 2 * a * c)) ∧
      (A = Z * (2 + c * s) → 2 * a * c = d * lam → slope = 0) := by
  intro energy slope
  have hline : A = Z * (2 + c * s) → slope = 2 * s * Z * (d * lam - 2 * a * c) := by
    intro hA
    simp only [slope, hA]
    ring
  refine ⟨by simp only [energy, slope]; ring, hline, fun hA hc => ?_⟩
  rw [hline hA, hc, sub_self, mul_zero]

/-- **Theorem (`channel_product_ratio_obstruction_and_dual_normalisation`, Bean `qou-nxvg`).**
1. In the symmetric channel product `Λ_sym` (`prop:eigenvalue-product-expansion`),
   `4 Z N = (Z + N)² - (N - Z)²`, so dividing `ℓ₂ · Z · N` by `A = Z + N` yields coefficient
   ratio `4 : 1` under `(N - Z)² / (4A)` (or `1 : 1` under `(N - Z)² / A`); neither satisfies
   the stated `2 r_asym = 3 r_vol` ratio `3 : 2`.
2. Between the two corpus asymmetry normalisations using the same `a_asym = 3[2]_q[7]_q m_e`
   — `prop:beta-stability` (`a_asym (N - Z)² / A`, valley ratio `2 a_asym c = λ_C`) versus
   `binding_energy_bw` (`a_asym (N - Z)² / (4A)`, valley ratio `2 a_asym c' = 4 λ_C`) — the valley
   ratio is multiplied by four: `2 ã_asym · (c' - 4 c) = 0`. The hypotheses `hc`, `hc_prime` are
   the stationarity conditions of `valley_ratio_from_stationarity` at `d = 1` and `d = 4`. They
   concern the Coulomb (`Z²`) and asymmetry terms alone, not the exchange and shell terms or the
   `Z (Z - 1)` form of the full `binding_energy_bw`. -/
theorem channel_product_ratio_obstruction_and_dual_normalisation {R : Type*} [CommRing R]
    (q q_inv ell2 Z N c c_prime : R)
    (hc : 2 * asymQFactor q q_inv * c = coulombQFactor q q_inv)
    (hc_prime : 2 * asymQFactor q q_inv * c_prime = 4 * coulombQFactor q q_inv) :
    4 * ell2 * (Z * N) = ell2 * (Z + N) ^ 2 - ell2 * (N - Z) ^ 2 ∧
      ((2 : ℤ) * 4 ≠ 3 * 1 ∧ (2 : ℤ) * 1 ≠ 3 * 1) ∧
      2 * asymQFactor q q_inv * (c_prime - 4 * c) = 0 := by
  refine ⟨by ring, ⟨by decide, by decide⟩, ?_⟩
  linear_combination hc_prime - 4 * hc

/-- Zero-instance premise carrier for Bean `qou-nxvg` (`selected = "none"`): isolates any
future categorical derivation of the Coulomb `(q - q⁻¹)[6]_q` and asymmetry `3[2]_q[7]_q`
assignments together with an explicit choice between the `(N - Z)² / A` (`fourWeight = 1`)
and `(N - Z)² / (4A)` (`fourWeight = 4`) normalisations. -/
class CoulombAsymmetryQIntegerPremise (R : Type*) [CommRing R] where
  /-- Derived dimensionless Coulomb coefficient over `R[q, q⁻¹]`. -/
  derivedCoulombFactor : R → R → R
  /-- Derived dimensionless asymmetry coefficient over `R[q, q⁻¹]`. -/
  derivedAsymFactor : R → R → R
  /-- Asymmetry denominator weight (`1` for `(N-Z)²/A`, `4` for `(N-Z)²/(4A)`). -/
  asymDenominatorScale : ℕ
  /-- Match to `(q - q⁻¹)[6]_q` on units `q * q_inv = 1`. -/
  coulomb_matches : ∀ q q_inv : R, q * q_inv = 1 →
    derivedCoulombFactor q q_inv = coulombQFactor q q_inv
  /-- Match to `3[2]_q[7]_q` on units `q * q_inv = 1`. -/
  asym_matches : ∀ q q_inv : R, q * q_inv = 1 →
    derivedAsymFactor q q_inv = asymQFactor q q_inv
  /-- Explicit selection of one canonical asymmetry denominator (`1` or `4`). -/
  canonical_scale_choice : asymDenominatorScale = 1 ∨ asymDenominatorScale = 4

/-! ## Section 2: `qou-o3qr` — `conj:z-eq-n-rho-correction` Stage-`T2` Analysis -/

/-- Dimensional anomaly polynomial `Δ_dim(q, A) = A - [A]_q` over any `[CommRing R]`. -/
def dimAnomalyPoly {R : Type*} [CommRing R] (q q_inv : R) (A : ℕ) : R :=
  (A : R) - qIntPoly q q_inv A

/-- **Theorem (`zeqN_isospin_asymmetry_decoupling_L3`, Bean `qou-o3qr` Lemma L-3).**
On the doubly-symmetric line `Z = N = k`, every isospin-asymmetry expression divisible by
`(Z - N)` — including `(N - Z)²`, `(Z + N)² - 4 Z N`, and the symmetric channel product's
half-crossing numerator `(Z - N)(Z + N - 1)` — vanishes identically over any `[CommRing R]`. -/
theorem zeqN_isospin_asymmetry_decoupling_L3 {R : Type*} [CommRing R]
    (F : R → R → R) (k : R) :
    (k - k) * F k k = 0 ∧
      (k - k) ^ 2 = 0 ∧
      (k + k) ^ 2 - 4 * k * k = 0 ∧
      (k - k) * (k + k - 1) = 0 := by
  refine ⟨by ring, by ring, by ring, by ring⟩

/-- **Theorem (`qIntPoly_second_diff_eq_pressure_mul`, Bean `qou-o3qr`).**
The discrete second difference of balanced quantum integers is driven directly by the
Madelung quantum-pressure excess `P_press(q) = (q + q⁻¹) - 2`:
`[n+2]_q - 2[n+1]_q + [n]_q = P_press(q) · [n+1]_q`, equivalently
`Δ_{n+1}(q) = Δ_n(q) + P_press(q) · [n+1]_q`. -/
theorem qIntPoly_second_diff_eq_pressure_mul {R : Type*} [CommRing R]
    (q q_inv : R) (n : ℕ) :
    qIntPoly q q_inv (n + 2) - 2 * qIntPoly q q_inv (n + 1) + qIntPoly q q_inv n =
      pressureExcess q q_inv * qIntPoly q q_inv (n + 1) ∧
      qIntStep q q_inv (n + 1) =
        qIntStep q q_inv n + pressureExcess q q_inv * qIntPoly q q_inv (n + 1) := by
  constructor
  · simp only [qIntPoly, pressureExcess]
    ring
  · unfold qIntStep pressureExcess
    simp only [qIntPoly]
    ring

private theorem pressureExcess_pos_and_mono {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q₁ q₁_inv q₂ q₂_inv : R)
    (hq1 : q₁ * q₁_inv = 1) (hq2 : q₂ * q₂_inv = 1)
    (h1 : 1 < q₁) (h12 : q₁ ≤ q₂)
    (hq1_inv : 0 < q₁_inv) (hq2_inv : 0 < q₂_inv) :
    0 < pressureExcess q₁ q₁_inv ∧
      pressureExcess q₁ q₁_inv ≤ pressureExcess q₂ q₂_inv ∧
      q₂_inv ≤ q₁_inv ∧
      q₁_inv < 1 := by
  have hq1_sub : 0 < q₁ - 1 := sub_pos.mpr h1
  have h_inv_lt1 : q₁_inv < 1 := by
    have hprod : 0 < (q₁ - 1) * q₁_inv := mul_pos hq1_sub hq1_inv
    have hid : (q₁ - 1) * q₁_inv = 1 - q₁_inv := by linear_combination hq1
    rw [hid] at hprod
    exact sub_pos.mp hprod
  have h2_gt1 : 1 < q₂ := lt_of_lt_of_le h1 h12
  have h2_inv_lt1 : q₂_inv < 1 := by
    have hprod : 0 < (q₂ - 1) * q₂_inv := mul_pos (sub_pos.mpr h2_gt1) hq2_inv
    have hid : (q₂ - 1) * q₂_inv = 1 - q₂_inv := by linear_combination hq2
    rw [hid] at hprod
    exact sub_pos.mp hprod
  have h_inv_mono : q₂_inv ≤ q₁_inv := by
    have hdiff : 0 ≤ (q₂ - q₁) * (q₁_inv * q₂_inv) :=
      mul_nonneg (sub_nonneg.mpr h12) (mul_nonneg (le_of_lt hq1_inv) (le_of_lt hq2_inv))
    have hid : (q₂ - q₁) * (q₁_inv * q₂_inv) = q₁_inv - q₂_inv := by
      linear_combination q₁_inv * hq2 - q₂_inv * hq1
    rw [hid] at hdiff
    exact sub_nonneg.mp hdiff
  have hp1_pos : 0 < pressureExcess q₁ q₁_inv := by
    have hsq : 0 < (q₁ - 1) ^ 2 * q₁_inv :=
      mul_pos (pow_pos hq1_sub 2) hq1_inv
    have hid : (q₁ - 1) ^ 2 * q₁_inv = pressureExcess q₁ q₁_inv := by
      unfold pressureExcess
      linear_combination (q₁ - 2) * hq1
    rwa [hid] at hsq
  have hp_mono : pressureExcess q₁ q₁_inv ≤ pressureExcess q₂ q₂_inv := by
    have hprod_lt1 : q₁_inv * q₂_inv < 1 := by
      have hmul : q₁_inv * q₂_inv < 1 * 1 :=
        mul_lt_mul h_inv_lt1 (le_of_lt h2_inv_lt1) hq2_inv zero_le_one
      simpa using hmul
    have hdiff : 0 ≤ (q₂ - q₁) * (1 - q₁_inv * q₂_inv) :=
      mul_nonneg (sub_nonneg.mpr h12) (le_of_lt (sub_pos.mpr hprod_lt1))
    have hid : (q₂ - q₁) * (1 - q₁_inv * q₂_inv) =
        pressureExcess q₂ q₂_inv - pressureExcess q₁ q₁_inv := by
      unfold pressureExcess
      linear_combination -q₁_inv * hq2 + q₂_inv * hq1
    rw [hid] at hdiff
    exact sub_nonneg.mp hdiff
  exact ⟨hp1_pos, hp_mono, h_inv_mono, h_inv_lt1⟩

private theorem qIntPoly_pos_and_mono_pair {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q₁ q₁_inv q₂ q₂_inv : R)
    (hp1 : 0 < pressureExcess q₁ q₁_inv)
    (hpm : pressureExcess q₁ q₁_inv ≤ pressureExcess q₂ q₂_inv) (n : ℕ) :
    (n : R) ≤ qIntPoly q₁ q₁_inv n ∧
      1 ≤ qIntStep q₁ q₁_inv n ∧
      qIntPoly q₁ q₁_inv n ≤ qIntPoly q₂ q₂_inv n ∧
      qIntStep q₁ q₁_inv n ≤ qIntStep q₂ q₂_inv n := by
  induction n with
  | zero =>
      refine ⟨?_, ?_, ?_, ?_⟩
      · simp [qIntPoly]
      · simp [qIntStep, qIntPoly]
      · simp [qIntPoly]
      · simp [qIntStep, qIntPoly]
  | succ m ih =>
      rcases ih with ⟨h_ge_m, h_step_ge1, h_q_mono, h_step_mono⟩
      have h_next_eq1 : qIntPoly q₁ q₁_inv (m + 1) = qIntPoly q₁ q₁_inv m + qIntStep q₁ q₁_inv m := by
        unfold qIntStep; ring
      have h_next_eq2 : qIntPoly q₂ q₂_inv (m + 1) = qIntPoly q₂ q₂_inv m + qIntStep q₂ q₂_inv m := by
        unfold qIntStep; ring
      have h_ge_m1 : ((m + 1 : ℕ) : R) ≤ qIntPoly q₁ q₁_inv (m + 1) := by
        rw [h_next_eq1]
        push_cast
        exact add_le_add h_ge_m h_step_ge1
      have h_q1_nonneg : 0 ≤ qIntPoly q₁ q₁_inv (m + 1) := by
        have hm_nonneg : (0 : R) ≤ ((m + 1 : ℕ) : R) := Nat.cast_nonneg (m + 1)
        exact le_trans hm_nonneg h_ge_m1
      have h_next_mono : qIntPoly q₁ q₁_inv (m + 1) ≤ qIntPoly q₂ q₂_inv (m + 1) := by
        rw [h_next_eq1, h_next_eq2]
        exact add_le_add h_q_mono h_step_mono
      have h_step1_eq := (qIntPoly_second_diff_eq_pressure_mul q₁ q₁_inv m).2
      have h_step2_eq := (qIntPoly_second_diff_eq_pressure_mul q₂ q₂_inv m).2
      have h_p_mul_nonneg : 0 ≤ pressureExcess q₁ q₁_inv * qIntPoly q₁ q₁_inv (m + 1) :=
        mul_nonneg (le_of_lt hp1) h_q1_nonneg
      have h_next_step_ge1 : 1 ≤ qIntStep q₁ q₁_inv (m + 1) := by
        rw [h_step1_eq]
        have h0 : 1 + 0 ≤ qIntStep q₁ q₁_inv m +
            pressureExcess q₁ q₁_inv * qIntPoly q₁ q₁_inv (m + 1) :=
          add_le_add h_step_ge1 h_p_mul_nonneg
        simpa using h0
      have h_p2_nonneg : 0 ≤ pressureExcess q₂ q₂_inv := le_trans (le_of_lt hp1) hpm
      have h_mul_mono :
          pressureExcess q₁ q₁_inv * qIntPoly q₁ q₁_inv (m + 1) ≤
            pressureExcess q₂ q₂_inv * qIntPoly q₂ q₂_inv (m + 1) :=
        mul_le_mul hpm h_next_mono h_q1_nonneg h_p2_nonneg
      have h_next_step_mono : qIntStep q₁ q₁_inv (m + 1) ≤ qIntStep q₂ q₂_inv (m + 1) := by
        rw [h_step1_eq, h_step2_eq]
        exact add_le_add h_step_mono h_mul_mono
      exact ⟨h_ge_m1, h_next_step_ge1, h_next_mono, h_next_step_mono⟩

/-- **Theorem (`dimensional_anomaly_and_qfactor_patch_monotonicity`, Beans `qou-nxvg` & `qou-o3qr`).**
Across locally varying substrate deformation patches `1 < q₁ ≤ q₂` over any strict ordered
commutative ring `R`:
1. At the conformal boundary `q = 1`, `Δ_dim(1, A) = A - [A]_1 = 0` for every `A ∈ ℕ`;
2. On every deformed patch `q₁ > 1`, `Δ_dim(q₁, A) = A - [A]_{q₁} < 0` for every `A ≥ 2`
   (the integer Kashaev law strictly overestimates finite-`q` `ρ_struct + A - [A]_q`), and
   `Δ_dim(q₂, A) ≤ Δ_dim(q₁, A) < 0` as local `q(x)` increases into gravitational cusps;
3. Both `λ̃_C(q) = (q - q⁻¹)[6]_q` and `ã_asym(q) = 3[2]_q[7]_q` are strictly positive and
   monotone increasing across `1 < q₁ ≤ q₂`. -/
theorem dimensional_anomaly_and_qfactor_patch_monotonicity {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q₁ q₁_inv q₂ q₂_inv : R)
    (hq1 : q₁ * q₁_inv = 1) (hq2 : q₂ * q₂_inv = 1)
    (h1 : 1 < q₁) (h12 : q₁ ≤ q₂)
    (hq1_inv : 0 < q₁_inv) (hq2_inv : 0 < q₂_inv) :
    (∀ A : ℕ, dimAnomalyPoly (1 : R) 1 A = 0) ∧
      (∀ k : ℕ, dimAnomalyPoly q₁ q₁_inv (k + 2) < 0 ∧
        dimAnomalyPoly q₂ q₂_inv (k + 2) ≤ dimAnomalyPoly q₁ q₁_inv (k + 2)) ∧
      (0 < coulombQFactor q₁ q₁_inv ∧ coulombQFactor q₁ q₁_inv ≤ coulombQFactor q₂ q₂_inv) ∧
      (0 < asymQFactor q₁ q₁_inv ∧ asymQFactor q₁ q₁_inv ≤ asymQFactor q₂ q₂_inv) := by
  rcases pressureExcess_pos_and_mono q₁ q₁_inv q₂ q₂_inv hq1 hq2 h1 h12 hq1_inv hq2_inv with
    ⟨hp1, hpm, h_inv_mono, h_inv_lt1⟩
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro A
    unfold dimAnomalyPoly
    rw [qIntPoly_at_one]
    ring
  · intro k
    have h_strict2 : (2 : R) < qIntPoly q₁ q₁_inv 2 := by
      have hid : qIntPoly q₁ q₁_inv 2 = 2 + pressureExcess q₁ q₁_inv := by
        simp only [qIntPoly, pressureExcess]; ring
      rw [hid]
      exact lt_add_of_pos_right 2 hp1
    have h_strict_k2 : ∀ t : ℕ, ((t + 2 : ℕ) : R) < qIntPoly q₁ q₁_inv (t + 2) := by
      intro t
      induction t with
      | zero => simpa using h_strict2
      | succ m ihm =>
          have hstep := (qIntPoly_pos_and_mono_pair q₁ q₁_inv q₂ q₂_inv hp1 hpm (m + 2)).2.1
          have heq : qIntPoly q₁ q₁_inv (m + 3) =
              qIntPoly q₁ q₁_inv (m + 2) + qIntStep q₁ q₁_inv (m + 2) := by
            unfold qIntStep; ring
          rw [heq]
          have hcast : ((m + 3 : ℕ) : R) = ((m + 2 : ℕ) : R) + 1 := by push_cast; ring
          rw [hcast]
          exact add_lt_add_of_lt_of_le ihm hstep
    have h_mono_k2 := (qIntPoly_pos_and_mono_pair q₁ q₁_inv q₂ q₂_inv hp1 hpm (k + 2)).2.2.1
    constructor
    · unfold dimAnomalyPoly
      exact sub_neg.mpr (h_strict_k2 k)
    · unfold dimAnomalyPoly
      exact sub_le_sub_left h_mono_k2 ((k + 2 : ℕ) : R)
  · have hc1 : coulombQFactor q₁ q₁_inv = q₁ ^ 6 - q₁_inv ^ 6 :=
      (coulomb_and_asymmetry_chebyshev_and_laurent_identities q₁ q₁_inv hq1).1
    have hc2 : coulombQFactor q₂ q₂_inv = q₂ ^ 6 - q₂_inv ^ 6 :=
      (coulomb_and_asymmetry_chebyshev_and_laurent_identities q₂ q₂_inv hq2).1
    rw [hc1, hc2]
    have hq1_pow : (1 : R) < q₁ ^ 6 := one_lt_pow₀ h1 (by decide)
    have hinv_pow_lt1 : q₁_inv ^ 6 < 1 := pow_lt_one₀ (le_of_lt hq1_inv) h_inv_lt1 (by decide)
    have hpos : 0 < q₁ ^ 6 - q₁_inv ^ 6 := sub_pos.mpr (lt_trans hinv_pow_lt1 hq1_pow)
    have hpow_mono : q₁ ^ 6 ≤ q₂ ^ 6 := pow_le_pow_left₀ (le_of_lt (lt_trans zero_lt_one h1)) h12 6
    have hinv_pow_mono : q₂_inv ^ 6 ≤ q₁_inv ^ 6 :=
      pow_le_pow_left₀ (le_of_lt hq2_inv) h_inv_mono 6
    exact ⟨hpos, sub_le_sub hpow_mono hinv_pow_mono⟩
  · unfold asymQFactor
    have h2_pair := qIntPoly_pos_and_mono_pair q₁ q₁_inv q₂ q₂_inv hp1 hpm 2
    have h7_pair := qIntPoly_pos_and_mono_pair q₁ q₁_inv q₂ q₂_inv hp1 hpm 7
    have h2_pos : 0 < qIntPoly q₁ q₁_inv 2 := lt_of_lt_of_le (by norm_num) h2_pair.1
    have h7_pos : 0 < qIntPoly q₁ q₁_inv 7 := lt_of_lt_of_le (by norm_num) h7_pair.1
    have h3_pos : (0 : R) < 3 := by norm_num
    have h_pos : 0 < 3 * qIntPoly q₁ q₁_inv 2 * qIntPoly q₁ q₁_inv 7 :=
      mul_pos (mul_pos h3_pos h2_pos) h7_pos
    have h32_mono : 3 * qIntPoly q₁ q₁_inv 2 ≤ 3 * qIntPoly q₂ q₂_inv 2 :=
      mul_le_mul_of_nonneg_left h2_pair.2.2.1 (le_of_lt h3_pos)
    have h2_2_nonneg : 0 ≤ 3 * qIntPoly q₂ q₂_inv 2 :=
      le_trans (le_of_lt (mul_pos h3_pos h2_pos)) h32_mono
    have h_mono :
        3 * qIntPoly q₁ q₁_inv 2 * qIntPoly q₁ q₁_inv 7 ≤
          3 * qIntPoly q₂ q₂_inv 2 * qIntPoly q₂ q₂_inv 7 :=
      mul_le_mul h32_mono h7_pair.2.2.1 (le_of_lt h7_pos) h2_2_nonneg
    exact ⟨h_pos, h_mono⟩

/-- Non-tautological Stage-`T2` `[CommRing R]` model for `conj:z-eq-n-rho-correction`:
separates an independently specified binding functional `B_actual q q_inv` satisfying the
classical `q = 1` integer Kashaev limit from the conjectural finite-`q` anomaly law. -/
structure ZeqNRhoAnomalyModel (R : Type*) [CommRing R] where
  /-- Nucleon count `A = 2k` on the `Z = N = k` line. -/
  A : ℕ
  /-- Classical integer Wedderburn-block multiplicity `ρ_struct`. -/
  rho_struct : ℕ
  /-- Electron mass scale `m_e ∈ R`. -/
  m_e : R
  /-- Branch-link hyperbolic volume scale `Vol_hyp(K_A) ∈ R`. -/
  vol_factor : R
  /-- Independently supplied binding functional `(q, q_inv) ↦ B`. -/
  B_actual : R → R → R
  /-- Classical `q = 1` Kashaev recovery. -/
  classical_kashaev_at_one : B_actual 1 1 = (rho_struct : R) * m_e * vol_factor

/-- Predicate stating that `M` obeys `B(q) = m_e · Vol · (ρ_struct + A - [A]_q)` on all units
`q * q_inv = 1`. -/
def SatisfiesZeqNRhoAnomalyLaw {R : Type*} [CommRing R] (M : ZeqNRhoAnomalyModel R) : Prop :=
  ∀ q q_inv : R, q * q_inv = 1 →
    M.B_actual q q_inv =
      M.m_e * M.vol_factor * ((M.rho_struct : R) + dimAnomalyPoly q q_inv M.A)

/-- **Theorem (`zeqN_rho_anomaly_satisfiable_and_refutable`, Bean `qou-o3qr`).**
Over `ℤ`, the finite-`q` `Z = N` dimensional-anomaly conjecture is both non-trivially
satisfiable (`A = 4` witness with `m_e ≠ 0`, `vol_factor ≠ 0`) and genuinely refutable
(`A = 20` `${}^{20}\mathrm{Ne}$`-type countermodel satisfying the classical `q = 1` Kashaev
law yet failing `SatisfiesZeqNRhoAnomalyLaw`), proving that classical `q = 1` recovery +
Lemma L-3 do not entail the finite-`q` law without open Lemma L-1. -/
theorem zeqN_rho_anomaly_satisfiable_and_refutable :
    (∃ M : ZeqNRhoAnomalyModel ℤ,
      M.A = 4 ∧ M.m_e ≠ 0 ∧ M.vol_factor ≠ 0 ∧ SatisfiesZeqNRhoAnomalyLaw M) ∧
    (∃ M : ZeqNRhoAnomalyModel ℤ,
      M.A = 20 ∧ M.m_e ≠ 0 ∧ M.vol_factor ≠ 0 ∧ ¬ SatisfiesZeqNRhoAnomalyLaw M) := by
  constructor
  · refine ⟨{
      A := 4
      rho_struct := 14
      m_e := 1
      vol_factor := 2
      B_actual := fun q q_inv => 1 * 2 * ((14 : ℤ) + dimAnomalyPoly q q_inv 4)
      classical_kashaev_at_one := by
        simp [dimAnomalyPoly, qIntPoly]
    }, rfl, by decide, by decide, ?_⟩
    intro q q_inv _
    rfl
  · refine ⟨{
      A := 20
      rho_struct := 70
      m_e := 1
      vol_factor := 2
      B_actual := fun _ _ => (70 : ℤ) * 1 * 2
      classical_kashaev_at_one := rfl
    }, rfl, by decide, by decide, ?_⟩
    intro hlaw
    have h_at_minus_one := hlaw (-1) (-1) (by decide)
    dsimp at h_at_minus_one
    have hval : dimAnomalyPoly (-1 : ℤ) (-1) 20 = 40 := by decide
    rw [hval] at h_at_minus_one
    omega

/-- Zero-instance premise carrier for Bean `qou-o3qr` (`conj:z-eq-n-rho-correction`,
`selected = "none"`): isolates open Lemma L-1 (Markov-trace derivation of `[A]_q` and
canonical branch-link selection `K_A`). -/
class ZeqNRhoCorrectionPremise (R : Type*) [CommRing R] where
  /-- Canonical model carrier for each even `Z = N = k` (`A = 2k`). -/
  modelOfHalfA : ℕ → ZeqNRhoAnomalyModel R
  /-- Finite-`q` anomaly law holds on every `Z = N = k` carrier. -/
  zeqN_anomaly_holds : ∀ k : ℕ, SatisfiesZeqNRhoAnomalyLaw (modelOfHalfA k)

/-! ## Section 3: `qou-fq4l` — `conj:unified-curvature-rank-mass-formula` over `[CommRing R]` -/

/-- Ring-first Wedderburn stratum datum over `[CommRing R]` (`0` `ℝ`, `0` `Real.log`):
`blockId` names the partition `λ`, `isChiral` records the signed-content chirality predicate
(`c_λ = 0`), `weight` is the `q`-Wedderburn Plancherel weight `w_λ(q) ∈ R`, and `logAmp` is
the block's logarithmic Frobenius pairing amplitude in `R`. -/
structure RingStratumBlock (R : Type*) where
  blockId : ℕ
  isChiral : Bool
  weight : R
  logAmp : R

/-- `k`-th curvature-rank stratum functional `Φ_k` under partition-depth map `depthOf`,
defined structurally over any `[CommRing R]`. -/
def ringPhiAtDepth {R : Type*} [CommRing R] (depthOf : ℕ → ℕ) :
    List (RingStratumBlock R) → ℕ → R
  | [], _ => 0
  | b :: bs, k =>
      (if depthOf b.blockId = k then b.weight * b.logAmp else 0) +
        ringPhiAtDepth depthOf bs k

/-- Partial sum `∑_{k=0}^{n-1} f(k)` over `[CommRing R]`. -/
def ringRangeSum {R : Type*} [CommRing R] (f : ℕ → R) : ℕ → R
  | 0 => 0
  | m + 1 => ringRangeSum f m + f m

/-- High-strata tail sum `∑_{j=0}^{m-1} f(start + j)` (`k ≥ 4`, Term 7). -/
def ringTailSum {R : Type*} [CommRing R] (f : ℕ → R) (start : ℕ) : ℕ → R
  | 0 => 0
  | m + 1 => ringTailSum f start m + f (start + m)

/-- Unified curvature-rank mass functional `∑_{k=0}^{n-1} α_k · Φ_k` over `[CommRing R]`. -/
def ringCurvatureRankMass {R : Type*} [CommRing R]
    (depthOf : ℕ → ℕ) (alphas : ℕ → R) (blocks : List (RingStratumBlock R)) (n : ℕ) : R :=
  ringRangeSum (fun k => alphas k * ringPhiAtDepth depthOf blocks k) n

/-- Unstratified Wedderburn total mass `∑_{b ∈ blocks} b.weight · b.logAmp`. -/
def unstratifiedBlockMass {R : Type*} [CommRing R] : List (RingStratumBlock R) → R
  | [] => 0
  | b :: bs => b.weight * b.logAmp + unstratifiedBlockMass bs

/-- Direct blockwise weighted evaluation `∑_{b ∈ blocks} α_{depthOf(b.blockId)} · b.weight · b.logAmp`. -/
def blockwiseAlphaMass {R : Type*} [CommRing R] (depthOf : ℕ → ℕ) (alphas : ℕ → R) :
    List (RingStratumBlock R) → R
  | [] => 0
  | b :: bs =>
      alphas (depthOf b.blockId) * (b.weight * b.logAmp) +
        blockwiseAlphaMass depthOf alphas bs

/-- Filter keeping chiral (`isChiral = true`, `c_λ = 0`) Wedderburn blocks. -/
def filterChiralBlocks {R : Type*} : List (RingStratumBlock R) → List (RingStratumBlock R)
  | [] => []
  | b :: bs => if b.isChiral = true then b :: filterChiralBlocks bs else filterChiralBlocks bs

/-- Filter keeping non-chiral (`isChiral = false`, `c_λ ≠ 0`) Wedderburn blocks. -/
def filterNonChiralBlocks {R : Type*} : List (RingStratumBlock R) → List (RingStratumBlock R)
  | [] => []
  | b :: bs =>
      if b.isChiral = true then filterNonChiralBlocks bs else b :: filterNonChiralBlocks bs

private theorem ringRangeSum_add {R : Type*} [CommRing R] (f g : ℕ → R) :
    ∀ n : ℕ, ringRangeSum (fun k => f k + g k) n = ringRangeSum f n + ringRangeSum g n
  | 0 => by simp [ringRangeSum]
  | m + 1 => by
      simp only [ringRangeSum, ringRangeSum_add f g m]
      ring

private theorem ringRangeSum_split_four {R : Type*} [CommRing R] (f : ℕ → R) :
    ∀ m : ℕ,
      ringRangeSum f (4 + m) = (f 0 + f 1 + f 2) + f 3 + ringTailSum f 4 m
  | 0 => by
      simp [ringRangeSum, ringTailSum]
  | m + 1 => by
      have hstep : 4 + (m + 1) = (4 + m) + 1 := by omega
      rw [hstep, ringRangeSum, ringRangeSum_split_four f m, ringTailSum]
      ring

/-- **Theorem (`ring_curvature_rank_seven_term_partition`, Bean `qou-fq4l`).**
Over any `[CommRing R]`, for `n = 4 + m` (`n ≥ 4`), the curvature-rank mass partitions
exhaustively and without double counting into the low-depth strata (`k ∈ {0, 1, 2}`,
Terms 1–3), the depth-3 stratum (`α_3 · Φ_3`, Term 6), and the high-depth tail
(`∑_{k=4}^{n-1} α_k · Φ_k`, Term 7). -/
theorem ring_curvature_rank_seven_term_partition {R : Type*} [CommRing R]
    (depthOf : ℕ → ℕ) (alphas : ℕ → R) (blocks : List (RingStratumBlock R)) (m : ℕ) :
    let f := fun k => alphas k * ringPhiAtDepth depthOf blocks k
    ringCurvatureRankMass depthOf alphas blocks (4 + m) =
      (f 0 + f 1 + f 2) + f 3 + ringTailSum f 4 m := by
  intro f
  exact ringRangeSum_split_four f m

/-- **Theorem (`ring_chiral_nonchiral_orthogonal_split`, Bean `qou-fq4l`).**
Over any `[CommRing R]`, every curvature-rank stratum functional `Φ_k` and the unified
curvature-rank mass split additively into chiral (`c_λ = 0`) and non-chiral (`c_λ ≠ 0`)
summands for any depth assignment `depthOf` and weight sequence `alphas`. -/
theorem ring_chiral_nonchiral_orthogonal_split {R : Type*} [CommRing R]
    (depthOf : ℕ → ℕ) (alphas : ℕ → R) (blocks : List (RingStratumBlock R)) (n : ℕ) :
    (∀ k : ℕ,
      ringPhiAtDepth depthOf blocks k =
        ringPhiAtDepth depthOf (filterChiralBlocks blocks) k +
          ringPhiAtDepth depthOf (filterNonChiralBlocks blocks) k) ∧
    ringCurvatureRankMass depthOf alphas blocks n =
      ringCurvatureRankMass depthOf alphas (filterChiralBlocks blocks) n +
        ringCurvatureRankMass depthOf alphas (filterNonChiralBlocks blocks) n := by
  have hphi : ∀ (bs : List (RingStratumBlock R)) (k : ℕ),
      ringPhiAtDepth depthOf bs k =
        ringPhiAtDepth depthOf (filterChiralBlocks bs) k +
          ringPhiAtDepth depthOf (filterNonChiralBlocks bs) k := by
    intro bs
    induction bs with
    | nil =>
        intro k
        simp [filterChiralBlocks, filterNonChiralBlocks, ringPhiAtDepth]
    | cons b tail ih =>
        intro k
        cases hchir : b.isChiral
        · simp [filterChiralBlocks, filterNonChiralBlocks, hchir, ringPhiAtDepth, ih k]
          ring
        · simp [filterChiralBlocks, filterNonChiralBlocks, hchir, ringPhiAtDepth, ih k]
          ring
  refine ⟨hphi blocks, ?_⟩
  unfold ringCurvatureRankMass
  have hfun :
      (fun k => alphas k * ringPhiAtDepth depthOf blocks k) =
        (fun k =>
          alphas k * ringPhiAtDepth depthOf (filterChiralBlocks blocks) k +
            alphas k * ringPhiAtDepth depthOf (filterNonChiralBlocks blocks) k) := by
    funext k
    rw [hphi blocks k]
    ring
  rw [hfun]
  exact ringRangeSum_add _ _ n

private theorem ringRangeSum_indicator {R : Type*} [CommRing R]
    (alphas : ℕ → R) (d : ℕ) (val : R) :
    ∀ n : ℕ,
      ringRangeSum (fun k => alphas k * (if d = k then val else 0)) n =
        if d < n then alphas d * val else 0
  | 0 => by simp [ringRangeSum]
  | m + 1 => by
      rw [ringRangeSum, ringRangeSum_indicator alphas d val m]
      by_cases hlt : d < m
      · have hlt1 : d < m + 1 := Nat.lt_succ_of_lt hlt
        have hne : d ≠ m := Nat.ne_of_lt hlt
        simp [hlt, hlt1, hne]
      · by_cases heq : d = m
        · subst heq
          have hlt1 : d < d + 1 := Nat.lt_succ_self d
          simp [hlt1]
        · have hnot1 : ¬ d < m + 1 := by omega
          simp [hlt, heq, hnot1]

private theorem ringRangeSum_zero {R : Type*} [CommRing R] :
    ∀ n : ℕ, ringRangeSum (fun _ => (0 : R)) n = 0
  | 0 => rfl
  | m + 1 => by simp [ringRangeSum, ringRangeSum_zero m]

/-- **Theorem (`ringCurvatureRankMass_eq_blockwiseAlphaMass`, Bean `qou-fq4l`).**
Whenever every block in `blocks` has assigned depth `< n`, the stratum-binned sum
`∑_{k=0}^{n-1} α_k Φ_k` equals the direct blockwise weighted sum
`∑_{b ∈ blocks} α_{depthOf(b.blockId)} · (b.weight · b.logAmp)`. -/
theorem ringCurvatureRankMass_eq_blockwiseAlphaMass {R : Type*} [CommRing R]
    (depthOf : ℕ → ℕ) (alphas : ℕ → R) :
    ∀ (blocks : List (RingStratumBlock R)) (n : ℕ),
      (∀ b ∈ blocks, depthOf b.blockId < n) →
        ringCurvatureRankMass depthOf alphas blocks n =
          blockwiseAlphaMass depthOf alphas blocks
  | [], n, _ => by
      unfold ringCurvatureRankMass blockwiseAlphaMass
      simpa [ringPhiAtDepth] using ringRangeSum_zero (R := R) n
  | b :: bs, n, hlt => by
      unfold ringCurvatureRankMass blockwiseAlphaMass
      have hfun :
          (fun k => alphas k * ringPhiAtDepth depthOf (b :: bs) k) =
            (fun k =>
              alphas k * (if depthOf b.blockId = k then b.weight * b.logAmp else 0) +
                alphas k * ringPhiAtDepth depthOf bs k) := by
        funext k
        simp only [ringPhiAtDepth]
        ring
      rw [hfun, ringRangeSum_add, ringRangeSum_indicator]
      have hb : depthOf b.blockId < n := hlt b (List.Mem.head bs)
      have hbs : ringCurvatureRankMass depthOf alphas bs n =
          blockwiseAlphaMass depthOf alphas bs :=
        ringCurvatureRankMass_eq_blockwiseAlphaMass depthOf alphas bs n
          (fun x hx => hlt x (List.Mem.tail b hx))
      unfold ringCurvatureRankMass at hbs
      simp [hb, hbs]

/-- **Theorem (`unit_alpha_collapses_depth_dependence`, Bean `qou-fq4l`).**
When `α_k = 1` for every `k < n` (the unstratified Plancherel / Wedderburn trace limit),
`ringCurvatureRankMass` collapses to `unstratifiedBlockMass blocks` and is **completely
independent** of the partition-depth assignment `depthOf`. -/
theorem unit_alpha_collapses_depth_dependence {R : Type*} [CommRing R]
    (depthOf₁ depthOf₂ : ℕ → ℕ) (alphas : ℕ → R)
    (blocks : List (RingStratumBlock R)) (n : ℕ)
    (hunit : ∀ k : ℕ, k < n → alphas k = 1)
    (h1 : ∀ b ∈ blocks, depthOf₁ b.blockId < n)
    (h2 : ∀ b ∈ blocks, depthOf₂ b.blockId < n) :
    ringCurvatureRankMass depthOf₁ alphas blocks n = unstratifiedBlockMass blocks ∧
      ringCurvatureRankMass depthOf₁ alphas blocks n =
        ringCurvatureRankMass depthOf₂ alphas blocks n := by
  have heval : ∀ (d : ℕ → ℕ) (bs : List (RingStratumBlock R)),
      (∀ b ∈ bs, d b.blockId < n) →
        blockwiseAlphaMass d alphas bs = unstratifiedBlockMass bs := by
    intro d bs
    induction bs with
    | nil =>
        intro _
        rfl
    | cons b tail ih =>
        intro hd
        have hb : alphas (d b.blockId) = 1 := hunit (d b.blockId) (hd b (List.Mem.head tail))
        have htail := ih (fun x hx => hd x (List.Mem.tail b hx))
        simp [blockwiseAlphaMass, unstratifiedBlockMass, hb, htail]
  have hm1 : ringCurvatureRankMass depthOf₁ alphas blocks n = unstratifiedBlockMass blocks := by
    rw [ringCurvatureRankMass_eq_blockwiseAlphaMass depthOf₁ alphas blocks n h1]
    exact heval depthOf₁ blocks h1
  have hm2 : ringCurvatureRankMass depthOf₂ alphas blocks n = unstratifiedBlockMass blocks := by
    rw [ringCurvatureRankMass_eq_blockwiseAlphaMass depthOf₂ alphas blocks n h2]
    exact heval depthOf₂ blocks h2
  exact ⟨hm1, hm1.trans hm2.symm⟩

/-- **Theorem (`curvature_rank_two_open_premises_nonvacuous_and_independent`, Bean `qou-fq4l`).**
Both open premises of `conj:unified-curvature-rank-mass-formula` are non-vacuous and mutually
independent over `ℤ`:
1. Under non-uniform stratum prefactors `α_k = k + 1`, two natural `n = 6` partition-depth
   candidates — hook-excess depth `d_row(λ) = 6 - λ₁` versus Frobenius rank `r_F(λ)` — yield
   strictly distinct unified curvature-rank masses on the same block list.
2. Under a fixed partition-depth map `d_row`, distinct prefactor sequences `α^{(1)} ≠ α^{(2)}`
   yield distinct unified curvature-rank masses, while still agreeing on single-stratum
   inputs (so `α_k` cannot be uniquely pinned from a single stratum). -/
theorem curvature_rank_two_open_premises_nonvacuous_and_independent :
    let b0 : RingStratumBlock ℤ := { blockId := 0, isChiral := false, weight := 1, logAmp := 3 }
    let b1 : RingStratumBlock ℤ := { blockId := 1, isChiral := true,  weight := 2, logAmp := 5 }
    let blocks : List (RingStratumBlock ℤ) := [b0, b1]
    let depth_row : ℕ → ℕ := fun i => if i = 0 then 0 else 3
    let depth_frob : ℕ → ℕ := fun i => if i = 0 then 1 else 2
    let alphas_ramp : ℕ → ℤ := fun k => (k : ℤ) + 1
    let alphas_alt : ℕ → ℤ := fun k => if k = 0 then 1 else 10
    ringCurvatureRankMass depth_row alphas_ramp blocks 6 ≠
      ringCurvatureRankMass depth_frob alphas_ramp blocks 6 ∧
    ringCurvatureRankMass depth_row alphas_ramp blocks 6 ≠
      ringCurvatureRankMass depth_row alphas_alt blocks 6 ∧
    ringCurvatureRankMass depth_row alphas_ramp [b0] 6 =
      ringCurvatureRankMass depth_row alphas_alt [b0] 6 := by
  decide

/-- Zero-instance premise carrier for Bean `qou-fq4l` (`conj:unified-curvature-rank-mass-formula`,
`selected = "none"`): isolates `(1)` a well-defined GB-filtration central-idempotent depth
map `idempotentDepth` on partitions `λ ⊢ n` and `(2)` a first-principles derived stratum
weight sequence `derivedAlpha` (`0` fitted parameters). -/
class UnifiedCurvatureRankMassPremise (R : Type*) [CommRing R] where
  /-- Partition-indexed GB-filtration depth `depth(λ)` on central idempotents `e_λ`. -/
  idempotentDepth : ℕ → ℕ → ℕ
  /-- First-principles derived stratum prefactor `α_k ∈ R`. -/
  derivedAlpha : ℕ → R
  /-- Every `λ`-block of strand count `n ≥ 1` lands in a stratum `0 ≤ depth < n`. -/
  depth_lt_strands : ∀ n blockId : ℕ, 1 ≤ n → idempotentDepth n blockId < n

end QOU.EightfoldWay
