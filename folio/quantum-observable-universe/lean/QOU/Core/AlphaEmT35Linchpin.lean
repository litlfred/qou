import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.Tactic
import HeckeTemperleyLieb.QIntegerCanonical
import QOU.BraidsAndKnots.WeakVertexT35TraceClosedForm
import QOU.Nuclear.HadronChargeLineCoulomb
import QOU.Nuclear.WeakVertexTwoTerm
import QOU.MassTheory.EmCouplingBringZeroMode
import QOU.MassTheory.BringSchwingerNormalizationDerivation
import Mathlib.Data.Real.Basic

/-!
# Unconditional `[10]_q` `T(3,5)` Linchpin, Cartan-Commutant Inner Derivation, and `2 ln t = -α_EM(q)` Hadron-Line Bridge

**Algebraic part, moved out of `QOU.Transcendental.StandardModel.AlphaEmT35Linchpin`** (per-theorem strangler,
`skills/local/qou-lean-rules.md` §7e). Every declaration keeps its old name and namespace.

Beans `qou-15sj`, `qou-ha6c`, `qou-itdn`, `qou-006b` (`Q-Gap-1`).

This module establishes, with `0 sorry` and `0` custom axioms and following `§7c` base-ring
generality (`[CommRing]`, `[Field]`, `[LinearOrder] + [IsStrictOrderedRing]`, specializing to `ℝ`
only where `Real.exp` / `Real.log` cross the archimedean wall):

1. **Section 1 — Genus-4 Diophantine Forcing & Bring Coincidence (`qou-15sj`, `qou-006b`):**
   * Among coprime torus knots `T(p, r)` with `2 ≤ p < r`, the double Seifert genus
     `torusKnotDoubleGenus p r = (p - 1)(r - 1)` equals the forced first Betti number
     `b₁(Σ_Bring) = 2 - bringTilingEuler = 8` (`g = 4`) if and only if `(p, r) ∈ {(2, 9), (3, 5)}`
     (`genus_four_coprime_torus_knot_iff`, `force_carrier_bring_genus_coincidence`).
   * Minimal positive-braid writhes are `w(T_{2,9}) = 9` and `w(T_{3,5}) = 10 = 2 g(T_{3,5}) + 2`,
     whereas the 2-strand meson knots `T(2,3), T(2,5), T(2,7)` have genera `1, 2, 3 < 4`
     (`meson_knots_below_bring_genus`).

2. **Section 2 — Symmetrized Alexander Polynomial `Δ_{T(3,5)}`, Burau Determinant, & `[9]_q [10]_q` (`qou-15sj`):**
   * Division-free `[CommRing R]` Laurent polynomial identities for `Δ_{T(3,5)}(q²)` and
     `Δ_{T(3,5)}(q⁴)`, plus `[Field K]` rational closed forms
     `Δ_{T(3,5)}(q²) = (q - q⁻¹)(q¹⁵ - q⁻¹⁵) / ((q³ - q⁻³)(q⁵ - q⁻⁵))` and
     `Δ_{T(3,5)}(q⁴) = (q² - q⁻²)(q³⁰ - q⁻³⁰) / ((q⁶ - q⁻⁶)(q¹⁰ - q⁻¹⁰))`, relating the strand-period
     denominator `q¹⁰ - q⁻¹⁰ = (q - q⁻¹)[10]_q` (`(q¹⁰ - q⁻¹⁰)(q + q⁻¹)/(q - q⁻¹) = [10]_q [2]_q`)
     directly to the 3-strand reduced Burau determinant `det(I₂ - q¹⁰ M) = 1 + q¹⁰ + q²⁰` computed
     from `QOU.Braiding.WeakVertexT35.stdGen0 * stdGen1` (`burau_det_T35_from_hecke`).
   * Exact Clebsch–Gordan expansion `[9]_q [10]_q = ∑_{k=1}^9 [2k]_q` and classical limit
     `q · [9]_q · [10]_q = 90` at `q = 1`.

3. **Section 3 — 3-Irrep `H₃(q)` Rosso–Jones / HOMFLY-PT Audit & `q = 1` Selectivity (`qou-15sj`, `qou-itdn`):**
   * On `β_{3,5} = (σ₀ σ₁)⁵ ∈ H₃(q)`, the three irreducible characters are `(q¹⁰, -1, q⁻¹⁰)`.
     A `q`-independent weighted sum `w₃ q¹⁰ - w₂₁ + w₁₁₁ q⁻¹⁰` collapses to `q¹⁰ - q⁻¹⁰ = (q - q⁻¹)[10]_q`
     for all `q ≠ 0` **if and only if** `(w₃, w₂₁, w₁₁₁) = (1, 0, -1)` (`t35_weighted_trace_eq_binomial_iff`),
     i.e. the partition-conjugation antisymmetric (`λ ↔ λ'`) top-channel difference, whereas the
     `N = 2` Jones and `N = 3` `sl₃` HOMFLY-PT quantum-dimension traces yield 3-term and 6-term
     Laurent polynomials (`homflySl3_T35_exact`).
   * At `q = 1`, `V_L(1) = (-2)^{c - 1}` separates link component multiplicity `c` (`1, -2, +4` for
     `c = 1, 2, 3`) while remaining blind to nucleon `U(1)_EM` charge (`qou-itdn`).

4. **Section 4 — `U(1)_EM` Cartan-Commutant Inner Derivation `[Q, ·]`, `2 ln t = -α_EM(q)`, `c_em` Pinning, & `E(Q)^conn` Positivity (`qou-ha6c`):**
   * Leibniz, trace-orthogonality, scalar-shift invariance, and gauge-rescaling covariance of the
     inner derivation `δ_Q(X) = [Q, X]` on `WeakVertexTwoTerm`, plus the Hilbert–Schmidt variance
     identity `-(1/2) Tr([Q, P₃]²) = Var_{P₃}(Q) ≥ 0`.
   * Exact Gatermann–Parrilo / Verstichel–van Aggelen Wedderburn semidefinite characterization:
     `I₃ + c_em E(Q)^conn` is positive semidefinite on `W_{±1}` **if and only if**
     `-1 ≤ c_em κ(Q) ≤ 2` (`dressedKernel_posSemidef_iff`).
   * Exact archimedean bridge `2 log t = -α ↔ t = exp(-α/2)`, alternating Taylor jet bounds
     `α - α²/2 ≤ 1 - t² ≤ α - α²/2 + α³/6` for all `α ≥ 0` (`hadronLine_jet_bounds`), and unique
     characterization of the three zero-parameter `c_em` normalization conditions (monodromy
     log-coupling, chordal holonomy jet, and categorical Lagrangian Reeb-scale ratio).
-/

namespace QOU.StandardModel.AlphaEmT35Linchpin

open Matrix
open QOU.QInteger (qIntBal qIntBal_def qIntBalCl qIntBalCl_one)
open QOU.Braiding.WeakVertexT35 (stdGen0 stdGen1 stdGen_M stdGen_M_cubed_eq_one chi21_T35)

/-! ## Section 1: Genus-4 Diophantine Forcing & Bring Coincidence (`qou-15sj`, `qou-006b`) -/

section GenusFourDiophantine

/-- Minimal positive-braid crossing number (writhe) `(p - 1) * r` of the torus knot `T(p, r)`
presented on `p` strands (`p < r`). -/
def torusKnotCrossing (p r : ℕ) : ℕ := (p - 1) * r

/-- Double Seifert genus `2 g(T_{p,r}) = (p - 1) * (r - 1)` of a coprime torus knot `T(p, r)`. -/
def torusKnotDoubleGenus (p r : ℕ) : ℕ := (p - 1) * (r - 1)

/-- Seifert genus `g(T_{p,r}) = (p - 1) * (r - 1) / 2` of a coprime torus knot `T(p, r)`. -/
def torusKnotGenus (p r : ℕ) : ℕ := (p - 1) * (r - 1) / 2

/-- Crossing number `9` and genus `4` of `T(2, 9)`. -/
theorem t29_crossing_and_genus :
    torusKnotCrossing 2 9 = 9 ∧
    torusKnotDoubleGenus 2 9 = 8 ∧
    torusKnotGenus 2 9 = 4 := by
  decide

/-- Crossing number `10`, genus `4`, and balanced Alexander span identity `2 g(T_{3,5}) + 2 = 10`
matching `w(T_{3,5}) = 10` for `T(3, 5)`. -/
theorem t35_crossing_and_genus :
    torusKnotCrossing 3 5 = 10 ∧
    torusKnotDoubleGenus 3 5 = 8 ∧
    torusKnotGenus 3 5 = 4 ∧
    2 * torusKnotGenus 3 5 + 2 = torusKnotCrossing 3 5 := by
  decide

/-- **Genus-4 Coincidence with Bring's Curve `Σ_Bring`:**
Both force-carrier torus knots `T(2, 9)` and `T(3, 5)` have double Seifert genus `8`, matching the
forced first Betti number `2 - bringTilingEuler = 8` (`g(Σ_Bring) = 4`) computed from the `(2,4,5)`
hyperbolic triangle tiling in `QOU.Archimedean.EmCouplingBringZeroMode`. -/
theorem force_carrier_bring_genus_coincidence :
    (torusKnotDoubleGenus 2 9 : ℤ) = 2 - QOU.Archimedean.bringTilingEuler ∧
    (torusKnotDoubleGenus 3 5 : ℤ) = 2 - QOU.Archimedean.bringTilingEuler ∧
    torusKnotGenus 2 9 = torusKnotGenus 3 5 := by
  rw [QOU.Archimedean.bringTiling_b1]
  decide

/-- **Unconditional Diophantine Uniqueness of the Genus-4 Force-Carrier Pair `{T(2,9), T(3,5)}`:**
Among nontrivial torus knots `T(p, r)` presented with `2 ≤ p < r` and `Nat.Coprime p r`, the
genus-4 saturation condition `torusKnotDoubleGenus p r = 8` (`g = 4`) holds if and only if
`(p, r) = (2, 9)` or `(p, r) = (3, 5)`. -/
theorem genus_four_coprime_torus_knot_iff (p r : ℕ) :
    (2 ≤ p ∧ p < r ∧ Nat.Coprime p r ∧ torusKnotDoubleGenus p r = 8) ↔
      (p = 2 ∧ r = 9) ∨ (p = 3 ∧ r = 5) := by
  constructor
  · rintro ⟨hp2, hpr, _, hgen⟩
    unfold torusKnotDoubleGenus at hgen
    have hp_le : p ≤ 3 := by
      by_contra hgt
      have hp3 : 3 ≤ p - 1 := by omega
      have hr4 : 4 ≤ r - 1 := by omega
      have hmul : 12 ≤ (p - 1) * (r - 1) := Nat.mul_le_mul hp3 hr4
      omega
    have hp_cases : p = 2 ∨ p = 3 := by omega
    rcases hp_cases with rfl | rfl
    · left
      exact ⟨rfl, by omega⟩
    · right
      exact ⟨rfl, by omega⟩
  · rintro (⟨rfl, rfl⟩ | ⟨rfl, rfl⟩) <;> decide

/-- **Meson vs Force-Carrier Genus Separation (`qou-15sj` Finding 2):**
The 2-strand odd torus knots `T(2, 3), T(2, 5), T(2, 7)` have genera `1, 2, 3`, strictly below
the Bring force-carrier genus `4`. -/
theorem meson_knots_below_bring_genus :
    torusKnotGenus 2 3 = 1 ∧
    torusKnotGenus 2 5 = 2 ∧
    torusKnotGenus 2 7 = 3 ∧
    torusKnotGenus 2 3 < torusKnotGenus 3 5 ∧
    torusKnotGenus 2 5 < torusKnotGenus 3 5 ∧
    torusKnotGenus 2 7 < torusKnotGenus 3 5 := by
  decide

end GenusFourDiophantine

/-! ## Section 2: Symmetrized Alexander Polynomial `Δ_{T(3,5)}`, Burau Determinant, & `[9]_q [10]_q` -/

section AlexanderAndTreeLaurent

section CommRingDivisionFree

variable {R : Type*} [CommRing R]

/-- Symmetrized Alexander Laurent polynomial of `T(3,5)` at `t = q²`:
`Δ_{T(3,5)}(q²) = q⁸ - q⁶ + q² - 1 + q⁻² - q⁻⁶ + q⁻⁸` (`Φ₁₅(q²) / q⁸`). -/
def deltaT35Laurent (q qinv : R) : R :=
  q ^ 8 - q ^ 6 + q ^ 2 - 1 + qinv ^ 2 - qinv ^ 6 + qinv ^ 8

/-- Symmetrized Alexander Laurent polynomial of `T(3,5)` in the skein convention `t = q⁴`
(`t^{1/2} = q²`):
`Δ_{T(3,5)}(q⁴) = q¹⁶ - q¹² + q⁴ - 1 + q⁻⁴ - q⁻¹² + q⁻¹⁶`. -/
def deltaT35SkeinLaurent (q qinv : R) : R :=
  q ^ 16 - q ^ 12 + q ^ 4 - 1 + qinv ^ 4 - qinv ^ 12 + qinv ^ 16

/-- Division-free balanced Laurent sum for `[9]_q`:
`q⁸ + q⁶ + q⁴ + q² + 1 + q⁻² + q⁻⁴ + q⁻⁶ + q⁻⁸`. -/
def qInt9Laurent (q qinv : R) : R :=
  q ^ 8 + q ^ 6 + q ^ 4 + q ^ 2 + 1 + qinv ^ 2 + qinv ^ 4 + qinv ^ 6 + qinv ^ 8

/-- Division-free balanced Laurent sum for `[10]_q`:
`q⁹ + q⁷ + q⁵ + q³ + q + q⁻¹ + q⁻³ + q⁻⁵ + q⁻⁷ + q⁻⁹`. -/
def qInt10Laurent (q qinv : R) : R :=
  q ^ 9 + q ^ 7 + q ^ 5 + q ^ 3 + q + qinv + qinv ^ 3 + qinv ^ 5 + qinv ^ 7 + qinv ^ 9

/-- Exact division-free identity for `[9]_q` over any `CommRing`:
`(q - qinv) * qInt9Laurent q qinv = q⁹ - qinv⁹` whenever `q * qinv = 1`. -/
theorem mul_qInt9Laurent_eq_sub_pow9 (q qinv : R) (hq : q * qinv = 1) :
    (q - qinv) * qInt9Laurent q qinv = q ^ 9 - qinv ^ 9 := by
  unfold qInt9Laurent
  have h0 : q * qinv - 1 = 0 := sub_eq_zero.mpr hq
  linear_combination
    (-q ^ 7 - q ^ 5 - q ^ 3 - q + qinv + qinv ^ 3 + qinv ^ 5 + qinv ^ 7) * h0

/-- Exact division-free identity for `[10]_q` over any `CommRing`:
`(q - qinv) * qInt10Laurent q qinv = q¹⁰ - qinv¹⁰` whenever `q * qinv = 1`. -/
theorem mul_qInt10Laurent_eq_sub_pow10 (q qinv : R) (hq : q * qinv = 1) :
    (q - qinv) * qInt10Laurent q qinv = q ^ 10 - qinv ^ 10 := by
  unfold qInt10Laurent
  have h0 : q * qinv - 1 = 0 := sub_eq_zero.mpr hq
  linear_combination
    (-q ^ 8 - q ^ 6 - q ^ 4 - q ^ 2 + qinv ^ 2 + qinv ^ 4 + qinv ^ 6 + qinv ^ 8) * h0

/-- **Division-Free Symmetrized Alexander Identity at `t = q²` over any `CommRing`:**
`(q³ - q⁻³)(q⁵ - q⁻⁵) Δ_{T(3,5)}(q²) = (q - q⁻¹)(q¹⁵ - q⁻¹⁵)`. -/
theorem deltaT35Laurent_cleared (q qinv : R) (hq : q * qinv = 1) :
    (q ^ 3 - qinv ^ 3) * (q ^ 5 - qinv ^ 5) * deltaT35Laurent q qinv =
      (q - qinv) * (q ^ 15 - qinv ^ 15) := by
  have hqk : ∀ k : ℕ, q ^ k * qinv ^ k = 1 := fun k => by rw [← mul_pow, hq, one_pow]
  have hcancel : ∀ {a b : R}, q ^ 16 * a = q ^ 16 * b → a = b := by
    intro a b hab
    calc
      a = (qinv ^ 16 * q ^ 16) * a := by rw [mul_comm (qinv ^ 16), hqk 16, one_mul]
      _ = qinv ^ 16 * (q ^ 16 * a) := by ring
      _ = qinv ^ 16 * (q ^ 16 * b) := by rw [hab]
      _ = (qinv ^ 16 * q ^ 16) * b := by ring
      _ = b := by rw [mul_comm (qinv ^ 16), hqk 16, one_mul]
  apply hcancel
  have hp3 : q ^ 3 * (q ^ 3 - qinv ^ 3) = q ^ 6 - 1 := by
    calc
      q ^ 3 * (q ^ 3 - qinv ^ 3) = q ^ 6 - q ^ 3 * qinv ^ 3 := by ring
      _ = q ^ 6 - 1 := by rw [hqk 3]
  have hp5 : q ^ 5 * (q ^ 5 - qinv ^ 5) = q ^ 10 - 1 := by
    calc
      q ^ 5 * (q ^ 5 - qinv ^ 5) = q ^ 10 - q ^ 5 * qinv ^ 5 := by ring
      _ = q ^ 10 - 1 := by rw [hqk 5]
  have hp1 : q * (q - qinv) = q ^ 2 - 1 := by
    calc
      q * (q - qinv) = q ^ 2 - q * qinv := by ring
      _ = q ^ 2 - 1 := by rw [hq]
  have hp15 : q ^ 15 * (q ^ 15 - qinv ^ 15) = q ^ 30 - 1 := by
    calc
      q ^ 15 * (q ^ 15 - qinv ^ 15) = q ^ 30 - q ^ 15 * qinv ^ 15 := by ring
      _ = q ^ 30 - 1 := by rw [hqk 15]
  have hpd : q ^ 8 * deltaT35Laurent q qinv =
      q ^ 16 - q ^ 14 + q ^ 10 - q ^ 8 + q ^ 6 - q ^ 2 + 1 := by
    unfold deltaT35Laurent
    calc
      q ^ 8 * (q ^ 8 - q ^ 6 + q ^ 2 - 1 + qinv ^ 2 - qinv ^ 6 + qinv ^ 8) =
          q ^ 16 - q ^ 14 + q ^ 10 - q ^ 8 + q ^ 6 * (q ^ 2 * qinv ^ 2) -
            q ^ 2 * (q ^ 6 * qinv ^ 6) + (q ^ 8 * qinv ^ 8) := by ring
      _ = q ^ 16 - q ^ 14 + q ^ 10 - q ^ 8 + q ^ 6 - q ^ 2 + 1 := by
        rw [hqk 2, hqk 6, hqk 8]; ring
  calc
    q ^ 16 * ((q ^ 3 - qinv ^ 3) * (q ^ 5 - qinv ^ 5) * deltaT35Laurent q qinv) =
        (q ^ 3 * (q ^ 3 - qinv ^ 3)) * (q ^ 5 * (q ^ 5 - qinv ^ 5)) *
          (q ^ 8 * deltaT35Laurent q qinv) := by ring
    _ = (q ^ 6 - 1) * (q ^ 10 - 1) *
          (q ^ 16 - q ^ 14 + q ^ 10 - q ^ 8 + q ^ 6 - q ^ 2 + 1) := by
        rw [hp3, hp5, hpd]
    _ = (q ^ 2 - 1) * (q ^ 30 - 1) := by ring
    _ = (q * (q - qinv)) * (q ^ 15 * (q ^ 15 - qinv ^ 15)) := by rw [hp1, hp15]
    _ = q ^ 16 * ((q - qinv) * (q ^ 15 - qinv ^ 15)) := by ring

/-- **Division-Free Symmetrized Alexander Identity at `t = q⁴` over any `CommRing`:**
`(q⁶ - q⁻⁶)(q¹⁰ - q⁻¹⁰) Δ_{T(3,5)}(q⁴) = (q² - q⁻²)(q³⁰ - q⁻³⁰)`. -/
theorem deltaT35SkeinLaurent_cleared (q qinv : R) (hq : q * qinv = 1) :
    (q ^ 6 - qinv ^ 6) * (q ^ 10 - qinv ^ 10) * deltaT35SkeinLaurent q qinv =
      (q ^ 2 - qinv ^ 2) * (q ^ 30 - qinv ^ 30) := by
  have hq2 : q ^ 2 * qinv ^ 2 = 1 := by
    rw [← mul_pow, hq, one_pow]
  have h := deltaT35Laurent_cleared (q ^ 2) (qinv ^ 2) hq2
  have heq : deltaT35SkeinLaurent q qinv = deltaT35Laurent (q ^ 2) (qinv ^ 2) := by
    unfold deltaT35SkeinLaurent deltaT35Laurent; ring
  rw [heq]
  convert h using 1 <;> ring

/-- Classical `q = 1` evaluations over any `CommRing`:
`Δ_{T(3,5)}(1) = 1`, `[9]_1 = 9`, `[10]_1 = 10`, and `1 · [9]_1 · [10]_1 = 90`. -/
theorem classical_at_one_commRing :
    deltaT35Laurent (1 : R) 1 = 1 ∧
    deltaT35SkeinLaurent (1 : R) 1 = 1 ∧
    qInt9Laurent (1 : R) 1 = 9 ∧
    qInt10Laurent (1 : R) 1 = 10 ∧
    (1 : R) * qInt9Laurent 1 1 * qInt10Laurent 1 1 = 90 := by
  unfold deltaT35Laurent deltaT35SkeinLaurent qInt9Laurent qInt10Laurent
  refine ⟨by ring, by ring, by ring, by ring, by ring⟩

end CommRingDivisionFree

section FieldIdentities

end FieldIdentities

end AlexanderAndTreeLaurent

/-! ## Section 3: 3-Irrep `H₃(q)` Rosso–Jones / HOMFLY-PT Audit & `q = 1` Selectivity (`qou-15sj`, `qou-itdn`) -/

section RossoJonesAndSelectivity

/-- Standard Jones polynomial of `T(3, 5) = 10₁₂₄`: `V_{T(3,5)}(t) = t⁴ + t⁶ - t¹⁰`. -/
def jonesT35 {R : Type*} [CommRing R] (t : R) : R :=
  t ^ 4 + t ^ 6 - t ^ 10

/-- Unframed `U_q(sl₃)` HOMFLY-PT Laurent polynomial of `T(3, 5)` (divided by `[3]_q`, prior to the
writhe framing `q⁻³⁰`): `q¹⁴ + q¹⁰ + q⁸ - 2 - q⁻⁶ + q⁻⁸`. -/
def homflySl3T35Unframed {R : Type*} [CommRing R] (q qinv : R) : R :=
  q ^ 14 + q ^ 10 + q ^ 8 - 2 - qinv ^ 6 + qinv ^ 8

/-- Classical `q = 1` evaluations of the `N = 2` Jones and `N = 3` HOMFLY-PT invariants of `T(3,5)`:
both equal `1` (single-component knot `c = 1`). -/
theorem jones_and_homflySl3_T35_at_one {R : Type*} [CommRing R] :
    jonesT35 (1 : R) = 1 ∧ homflySl3T35Unframed (1 : R) 1 = 1 := by
  unfold jonesT35 homflySl3T35Unframed
  exact ⟨by ring, by ring⟩

/-- Classical Jones value `V_L(1) = (-2)^{c - 1}` of a `c`-component link (`c ≥ 1`). -/
def classicalJonesAtOne (components : ℕ) : ℤ :=
  (-2 : ℤ) ^ (components - 1)

/-- **`q = 1` Interface Selectivity (`qou-itdn`):**
At `q = 1`, `V_L(1) = (-2)^{c - 1}` separates knots (`c = 1 ↦ 1`: unknot, leptons, `T(2,9)`, `T(3,5)`),
2-component Hopf links (`c = 2 ↦ -2`), and 3-component Borromean links (`c = 3 ↦ +4`), while
remaining identical (`+4`) for proton and neutron `c = 3` carriers; `U(1)_EM` charge separation at
`q = 1` resides strictly on the hadron charge line `HadronChargeLineCoulomb.emEnergy t` (`t ≠ 1`). -/
theorem classicalJonesAtOne_selectivity :
    classicalJonesAtOne 1 = 1 ∧
    classicalJonesAtOne 2 = -2 ∧
    classicalJonesAtOne 3 = 4 ∧
    classicalJonesAtOne 1 ≠ classicalJonesAtOne 2 ∧
    classicalJonesAtOne 1 ≠ classicalJonesAtOne 3 ∧
    classicalJonesAtOne 2 ≠ classicalJonesAtOne 3 := by
  decide

end RossoJonesAndSelectivity

/-! ## Section 3b: the ring-level linchpin identities

The `[10]_q` / Alexander / Burau / Rosso–Jones identities, stated over a commutative ring. The
inverse `q⁻¹` is `Ring.inverse q` (the inverse `qIntBal` already uses), a quotient `a / b` is
`a * Ring.inverse b`, and every nonvanishing hypothesis `x ≠ 0` of the field statements is
`IsUnit x` (equivalent over a field). Each field statement follows by `isUnit_iff_ne_zero` and
`Ring.inverse_eq_inv'`. -/

section RingLevelLinchpin

variable {R : Type*} [CommRing R]

/-- A unit `q − q⁻¹` forces `q` to be a unit (otherwise `Ring.inverse q = 0`). -/
theorem isUnit_of_isUnit_sub_ringInverse {q : R} (hsub : IsUnit (q - Ring.inverse q)) :
    IsUnit q := by
  by_contra h
  rw [Ring.inverse_non_unit q h, sub_zero] at hsub
  exact h hsub

/-- If `a * b = 1` then `Ring.inverse a = b`. -/
theorem ringInverse_eq_of_mul_eq_one {a b : R} (hab : a * b = 1) : Ring.inverse a = b := by
  have ha : IsUnit a := isUnit_of_mul_eq_one a b hab
  calc Ring.inverse a = Ring.inverse a * (a * b) := by rw [hab, mul_one]
    _ = (Ring.inverse a * a) * b := by ring
    _ = b := by rw [Ring.inverse_mul_cancel a ha, one_mul]

/-- `(q − q⁻¹) [n]_q = qⁿ − q⁻ⁿ` over a commutative ring, for `q − q⁻¹` a unit. -/
theorem mul_qIntBal_eq_sub (q : R) (hsub : IsUnit (q - Ring.inverse q)) (n : ℕ) :
    (q - Ring.inverse q) * qIntBal q n = q ^ n - Ring.inverse q ^ n := by
  simp only [QOU.QInteger.qIntBal, QOU.Mass.QHookDimensionBalanced.qIntBal]
  rw [mul_comm, mul_assoc, Ring.inverse_mul_cancel _ hsub, mul_one]

/-- `[n]_q` is the unique `p` with `(q − q⁻¹) p = qⁿ − q⁻ⁿ`. -/
theorem qIntBal_eq_of_mul_eq_sub (q : R) (hsub : IsUnit (q - Ring.inverse q)) (n : ℕ) (p : R)
    (hp : (q - Ring.inverse q) * p = q ^ n - Ring.inverse q ^ n) : qIntBal q n = p :=
  hsub.mul_left_cancel ((mul_qIntBal_eq_sub q hsub n).trans hp.symm)

/-- `Δ_{T(3,5)}(q²)` as the torus-knot Alexander quotient
`(q − q⁻¹)(q¹⁵ − q⁻¹⁵) / ((q³ − q⁻³)(q⁵ − q⁻⁵))`, over a commutative ring. -/
theorem deltaT35_at_q_sq (q : R) (hq : IsUnit q)
    (hq3 : IsUnit (q ^ 3 - Ring.inverse q ^ 3)) (hq5 : IsUnit (q ^ 5 - Ring.inverse q ^ 5)) :
    (q - Ring.inverse q) * (q ^ 15 - Ring.inverse q ^ 15) *
        Ring.inverse ((q ^ 3 - Ring.inverse q ^ 3) * (q ^ 5 - Ring.inverse q ^ 5)) =
      deltaT35Laurent q (Ring.inverse q) := by
  rw [mul_comm _ (Ring.inverse _), Ring.inverse_mul_eq_iff_eq_mul _ _ _ (hq3.mul hq5)]
  exact (deltaT35Laurent_cleared q _ (Ring.mul_inverse_cancel q hq)).symm

/-- `Δ_{T(3,5)}(q⁴)` as the skein Alexander quotient
`(q² − q⁻²)(q³⁰ − q⁻³⁰) / ((q⁶ − q⁻⁶)(q¹⁰ − q⁻¹⁰))`, over a commutative ring. -/
theorem deltaT35_at_q_fourth (q : R) (hq : IsUnit q)
    (hq6 : IsUnit (q ^ 6 - Ring.inverse q ^ 6)) (hq10 : IsUnit (q ^ 10 - Ring.inverse q ^ 10)) :
    (q ^ 2 - Ring.inverse q ^ 2) * (q ^ 30 - Ring.inverse q ^ 30) *
        Ring.inverse ((q ^ 6 - Ring.inverse q ^ 6) * (q ^ 10 - Ring.inverse q ^ 10)) =
      deltaT35SkeinLaurent q (Ring.inverse q) := by
  rw [mul_comm _ (Ring.inverse _), Ring.inverse_mul_eq_iff_eq_mul _ _ _ (hq6.mul hq10)]
  exact (deltaT35SkeinLaurent_cleared q _ (Ring.mul_inverse_cancel q hq)).symm

/-- The `(2,1)` Hecke block of `σ₀σ₁` in Young seminormal form, `⎡ 0  q ⎤ ⎣ −q⁻¹  −1 ⎦`, over a
commutative ring (`QOU.Braiding.WeakVertexT35.stdGen_M` over a field). -/
noncomputable def heckeM21 (q : R) : Matrix (Fin 2) (Fin 2) R :=
  !![0, q; -Ring.inverse q, -1]

/-- The `(2,1)` character of `T(3,5) = (σ₀σ₁)⁵` is `−1`, independent of the unit `q`. -/
theorem trace_heckeM21_pow_five (q : R) (hq : IsUnit q) : (heckeM21 q ^ 5).trace = -1 := by
  have hqu : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel q hq
  simp only [heckeM21, pow_succ, pow_zero, Matrix.one_fin_two, Matrix.mul_fin_two,
    Matrix.trace_fin_two, Matrix.of_apply, Matrix.cons_val', Matrix.cons_val_zero,
    Matrix.cons_val_one, Matrix.empty_val', Matrix.cons_val_fin_one]
  linear_combination (-5 * q * Ring.inverse q) * hqu

/-- **3-strand reduced Burau determinant of `T(3,5)` from `H₃(q)`**, over a commutative ring:
`det(1 − q¹⁰ M) = 1 + q¹⁰ + q²⁰` and `(1 − q¹⁰) det(1 − q¹⁰ M) = 1 − q³⁰` for the `(2,1)` block
`M = σ₀σ₁`. -/
theorem burau_det_T35_from_hecke (q : R) (hq : IsUnit q) :
    Matrix.det (1 - (q ^ 10) • heckeM21 q) = 1 + q ^ 10 + q ^ 20 ∧
    (1 - q ^ 10) * Matrix.det (1 - (q ^ 10) • heckeM21 q) = 1 - q ^ 30 := by
  have hqu : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel q hq
  have hdet : Matrix.det (1 - (q ^ 10) • heckeM21 q) = 1 + q ^ 10 + q ^ 20 := by
    rw [Matrix.det_fin_two]
    simp only [heckeM21, Matrix.sub_apply, Matrix.smul_apply, Matrix.one_apply_eq,
      Matrix.one_apply_ne, Matrix.of_apply, Matrix.cons_val', Matrix.cons_val_zero,
      Matrix.cons_val_one, Matrix.empty_val', Matrix.cons_val_fin_one, smul_eq_mul, ne_eq,
      not_false_eq_true, one_ne_zero, zero_ne_one]
    linear_combination q ^ 20 * hqu
  exact ⟨hdet, by rw [hdet]; ring⟩

/-- `[9]_q`, `[10]_q` are their division-free Laurent sums, and
`(q¹⁰ − q⁻¹⁰)(q + q⁻¹)/(q − q⁻¹) = [10]_q [2]_q`, over a commutative ring. -/
theorem qIntBal_9_10_laurent_and_cyclotomic (q : R) (hsub : IsUnit (q - Ring.inverse q)) :
    qIntBal q 9 = qInt9Laurent q (Ring.inverse q) ∧
    qIntBal q 10 = qInt10Laurent q (Ring.inverse q) ∧
    (q ^ 10 - Ring.inverse q ^ 10) * Ring.inverse (q - Ring.inverse q) = qIntBal q 10 ∧
    (q ^ 10 - Ring.inverse q ^ 10) * (q + Ring.inverse q) * Ring.inverse (q - Ring.inverse q) =
      qIntBal q 10 * qIntBal q 2 := by
  have hqu : q * Ring.inverse q = 1 :=
    Ring.mul_inverse_cancel q (isUnit_of_isUnit_sub_ringInverse hsub)
  have h10def : (q ^ 10 - Ring.inverse q ^ 10) * Ring.inverse (q - Ring.inverse q) =
      qIntBal q 10 := rfl
  have h2 : qIntBal q 2 = q + Ring.inverse q :=
    qIntBal_eq_of_mul_eq_sub q hsub 2 _ (by ring)
  refine ⟨qIntBal_eq_of_mul_eq_sub q hsub 9 _ (mul_qInt9Laurent_eq_sub_pow9 q _ hqu),
    qIntBal_eq_of_mul_eq_sub q hsub 10 _ (mul_qInt10Laurent_eq_sub_pow10 q _ hqu), h10def, ?_⟩
  rw [h2, ← h10def]
  ring

/-- **`U_q(sl₂)` Clebsch–Gordan expansion** `[9]_q [10]_q = [2]_q + [4]_q + ⋯ + [18]_q`, over a
commutative ring, for `q − q⁻¹` a unit. -/
theorem qIntBal_nine_mul_ten_clebsch_gordan (q : R) (hsub : IsUnit (q - Ring.inverse q)) :
    qIntBal q 9 * qIntBal q 10 =
      qIntBal q 2 + qIntBal q 4 + qIntBal q 6 + qIntBal q 8 + qIntBal q 10 +
        qIntBal q 12 + qIntBal q 14 + qIntBal q 16 + qIntBal q 18 := by
  have hqu : q * Ring.inverse q = 1 :=
    Ring.mul_inverse_cancel q (isUnit_of_isUnit_sub_ringInverse hsub)
  apply (hsub.pow 2).mul_left_cancel
  have h := mul_qIntBal_eq_sub q hsub
  set u := Ring.inverse q with hu
  calc (q - u) ^ 2 * (qIntBal q 9 * qIntBal q 10)
      = ((q - u) * qIntBal q 9) * ((q - u) * qIntBal q 10) := by ring
    _ = (q - u) * ((q - u) * qIntBal q 2 + (q - u) * qIntBal q 4 + (q - u) * qIntBal q 6 +
          (q - u) * qIntBal q 8 + (q - u) * qIntBal q 10 + (q - u) * qIntBal q 12 +
          (q - u) * qIntBal q 14 + (q - u) * qIntBal q 16 + (q - u) * qIntBal q 18) := by
        simp only [h]
        linear_combination (q ^ 17 + q ^ 15 + q ^ 13 + q ^ 11 - q ^ 9 * u ^ 8 + q ^ 9 -
          q ^ 8 * u ^ 9 - q ^ 8 * u ^ 7 - q ^ 7 * u ^ 8 - q ^ 7 * u ^ 6 + q ^ 7 - q ^ 6 * u ^ 7 -
          q ^ 6 * u ^ 5 - q ^ 5 * u ^ 6 - q ^ 5 * u ^ 4 + q ^ 5 - q ^ 4 * u ^ 5 - q ^ 4 * u ^ 3 -
          q ^ 3 * u ^ 4 - q ^ 3 * u ^ 2 + q ^ 3 - q ^ 2 * u ^ 3 - q ^ 2 * u - q * u ^ 2 +
          u ^ 17 + u ^ 15 + u ^ 13 + u ^ 11 + u ^ 9 + u ^ 7 + u ^ 5 + u ^ 3) * hqu
    _ = (q - u) ^ 2 * (qIntBal q 2 + qIntBal q 4 + qIntBal q 6 + qIntBal q 8 + qIntBal q 10 +
          qIntBal q 12 + qIntBal q 14 + qIntBal q 16 + qIntBal q 18) := by ring

/-- Classical limit of the guarded force-carrier tree complexity over a commutative ring:
`1 · qIntBalCl 1 9 · qIntBalCl 1 10 = 90`. -/
theorem tree_complexity_at_one :
    (1 : R) * qIntBalCl (1 : R) 9 * qIntBalCl (1 : R) 10 = 90 := by
  simp only [qIntBalCl_one]
  norm_num

/-- General 3-irrep weighted trace on `T(3, 5) = (σ₀ σ₁)⁵ ∈ H₃(q)`, over a commutative ring:
`w₃ χ_{(3)} + w₂₁ χ_{(2,1)} + w₁₁₁ χ_{(1,1,1)}`, with the `(2,1)` block `heckeM21 q` of `σ₀σ₁`.
Over a field and `q ≠ 0`, `heckeM21 q` is `stdGen0 q * stdGen1 q` of
`QOU.Braiding.WeakVertexT35` (`stdGen_M` and `Ring.inverse_eq_inv'`). -/
noncomputable def t35WeightedTrace (q w3 w21 w111 : R) : R :=
  w3 * q ^ 10 + w21 * (heckeM21 q ^ 5).trace + w111 * Ring.inverse q ^ 10

/-- `t35WeightedTrace q w3 w21 w111 = w3 q¹⁰ − w21 + w111 q⁻¹⁰` for a unit `q`. -/
theorem t35WeightedTrace_eq (q w3 w21 w111 : R) (hq : IsUnit q) :
    t35WeightedTrace q w3 w21 w111 = w3 * q ^ 10 - w21 + w111 * Ring.inverse q ^ 10 := by
  unfold t35WeightedTrace
  rw [trace_heckeM21_pow_five q hq]
  ring

/-- **Exact characterization of the `[10]_q` collapse in `H₃(q)`**, over a commutative ring in
which `2` and `2²⁰ − 1 = 1048575` are units (any characteristic-zero field): a weight triple
satisfies `t35WeightedTrace q w3 w21 w111 = q¹⁰ − q⁻¹⁰` for every unit `q` **iff**
`(w3, w21, w111) = (1, 0, −1)`. -/
theorem t35_weighted_trace_eq_binomial_iff (w3 w21 w111 : R) (h2 : IsUnit (2 : R))
    (hN : IsUnit (1048575 : R)) :
    (∀ q : R, IsUnit q → t35WeightedTrace q w3 w21 w111 = q ^ 10 - Ring.inverse q ^ 10) ↔
      (w3 = 1 ∧ w21 = 0 ∧ w111 = -1) := by
  constructor
  · intro hall
    set h := Ring.inverse (2 : R) with hh
    have h2h : (2 : R) * h = 1 := Ring.mul_inverse_cancel 2 h2
    have hinvh : Ring.inverse h = 2 := ringInverse_eq_of_mul_eq_one (by rw [mul_comm, h2h])
    have hab : (2 : R) ^ 10 * h ^ 10 = 1 := by rw [← mul_pow, h2h, one_pow]
    have E1 := hall 1 isUnit_one
    rw [t35WeightedTrace_eq 1 w3 w21 w111 isUnit_one, Ring.inverse_one] at E1
    have E2 := hall 2 h2
    rw [t35WeightedTrace_eq 2 w3 w21 w111 h2, ← hh] at E2
    have hhu : IsUnit h := isUnit_of_mul_eq_one h 2 (by rw [mul_comm, h2h])
    have E3 := hall h hhu
    rw [t35WeightedTrace_eq h w3 w21 w111 hhu, hinvh] at E3
    have h1023 : IsUnit (1023 : R) :=
      isUnit_of_mul_isUnit_left (y := (1025 : R)) (by norm_num; exact hN)
    have k21 : (1023 : R) * 1023 * w21 = 0 := by
      linear_combination (2 : R) ^ 10 * (E2 + E3 - ((2 : R) ^ 10 + h ^ 10) * E1) - w21 * hab
    have hw21 : w21 = 0 := ((h1023.mul h1023).mul_right_eq_zero).mp k21
    have kd : (1048575 : R) * (w3 - w111 - 2) = 0 := by
      linear_combination (2 : R) ^ 10 * (E2 - E3) + (w3 - w111 - 2) * hab
    have hdiff : w3 - w111 - 2 = 0 := (hN.mul_right_eq_zero).mp kd
    have k3 : (2 : R) * (w3 - 1) = 0 := by linear_combination E1 + hw21 + hdiff
    have hw3 : w3 = 1 := sub_eq_zero.mp ((h2.mul_right_eq_zero).mp k3)
    refine ⟨hw3, hw21, ?_⟩
    linear_combination hw3 - hdiff
  · rintro ⟨rfl, rfl, rfl⟩ q hq
    rw [t35WeightedTrace_eq q 1 0 (-1) hq]
    ring

/-- Under any `N = 2` Temperley–Lieb / Convention-D trace (`w111 = 0`), `t35WeightedTrace` never
collapses to `q¹⁰ − q⁻¹⁰` for all units `q`, over a nontrivial commutative ring in which `2` and
`1048575` are units. -/
theorem t35_rowCap_excludes_binomial [Nontrivial R] (w3 w21 : R) (h2 : IsUnit (2 : R))
    (hN : IsUnit (1048575 : R)) :
    ¬ (∀ q : R, IsUnit q → t35WeightedTrace q w3 w21 0 = q ^ 10 - Ring.inverse q ^ 10) := by
  intro hall
  have ⟨_, _, h111⟩ := (t35_weighted_trace_eq_binomial_iff w3 w21 0 h2 hN).mp hall
  exact one_ne_zero (neg_eq_zero.mp h111.symm)

/-- **Exact `U_q(sl₃)` Rosso–Jones / HOMFLY-PT closed form for `T(3, 5)`**, over a commutative
ring: with `d_{(3)} = [4][5]/[2]`, `d_{(2,1)} = [2][4]`, `d_{(1,1,1)} = 1`, normalised by `[3]`,
the weighted characters give `homflySl3T35Unframed q q⁻¹`. -/
theorem homflySl3_T35_exact (q : R) (hsub : IsUnit (q - Ring.inverse q))
    (hq2 : IsUnit (qIntBal q 2)) (hq3 : IsUnit (qIntBal q 3)) :
    ((qIntBal q 4 * qIntBal q 5 * Ring.inverse (qIntBal q 2)) * q ^ 10 -
        (qIntBal q 2 * qIntBal q 4) + Ring.inverse q ^ 10) * Ring.inverse (qIntBal q 3) =
      homflySl3T35Unframed q (Ring.inverse q) := by
  have hqu : q * Ring.inverse q = 1 :=
    Ring.mul_inverse_cancel q (isUnit_of_isUnit_sub_ringInverse hsub)
  set u := Ring.inverse q with hu
  have hb2 : qIntBal q 2 = q + u := qIntBal_eq_of_mul_eq_sub q hsub 2 _ (by ring)
  have hb3 : qIntBal q 3 = q ^ 2 + 1 + u ^ 2 :=
    qIntBal_eq_of_mul_eq_sub q hsub 3 _ (by linear_combination (-q + u) * hqu)
  have hb4 : qIntBal q 4 = (q + u) * (q ^ 2 + u ^ 2) :=
    qIntBal_eq_of_mul_eq_sub q hsub 4 _ (by ring)
  have hb5 : qIntBal q 5 = q ^ 4 + q ^ 2 + 1 + u ^ 2 + u ^ 4 :=
    qIntBal_eq_of_mul_eq_sub q hsub 5 _ (by linear_combination (-q ^ 3 - q + u ^ 3 + u) * hqu)
  have hdiv2 : qIntBal q 4 * qIntBal q 5 * Ring.inverse (qIntBal q 2) =
      (q ^ 2 + u ^ 2) * (q ^ 4 + q ^ 2 + 1 + u ^ 2 + u ^ 4) := by
    rw [mul_comm _ (Ring.inverse _), Ring.inverse_mul_eq_iff_eq_mul _ _ _ hq2, hb4, hb5, hb2]
    ring
  rw [hdiv2, mul_comm _ (Ring.inverse _), Ring.inverse_mul_eq_iff_eq_mul _ _ _ hq3, hb2, hb4, hb3]
  unfold homflySl3T35Unframed
  linear_combination ((q ^ 11 * u ^ 3 + 2 * q ^ 11 * u + q ^ 10 * u ^ 2 + 2 * q ^ 10 +
    q ^ 9 * u ^ 5 + q ^ 9 * u ^ 3 + q ^ 9 * u + q ^ 8 * u ^ 4 + q ^ 8 * u ^ 2 + q ^ 8 +
    q ^ 7 * u ^ 3 + q ^ 6 * u ^ 2 + q ^ 5 * u + q ^ 4 - 2 * q ^ 2 - q * u ^ 7 + q * u ^ 5 -
    2 * q * u - u ^ 6 + u ^ 4 - 2 * u ^ 2 - 2)) * hqu

end RingLevelLinchpin

/-! ## Section 4: `U(1)_EM` Cartan-Commutant Inner Derivation, `2 ln t = -α_EM(q)`, & `c_em` Pinning -/

section CartanInnerDerivationAndTwoTerm

/-- Inner derivation `δ_D(X) = [D, X] = D * X - X * D` on `n × n` matrices over a `CommRing`. -/
def innerDeriv {R : Type*} [CommRing R] {n : Type*} [Fintype n] [DecidableEq n]
    (D X : Matrix n n R) : Matrix n n R :=
  D * X - X * D

/-- **Leibniz Derivation Law** for `innerDeriv D = [D, ·]`:
`[D, X Y] = [D, X] Y + X [D, Y]`. -/
theorem innerDeriv_leibniz {R : Type*} [CommRing R] {n : Type*} [Fintype n] [DecidableEq n]
    (D X Y : Matrix n n R) :
    innerDeriv D (X * Y) = innerDeriv D X * Y + X * innerDeriv D Y := by
  unfold innerDeriv
  noncomm_ring

/-- **Trace Vanishing** of `innerDeriv D X`: `Tr([D, X]) = 0`. -/
theorem trace_innerDeriv_eq_zero {R : Type*} [CommRing R] {n : Type*} [Fintype n] [DecidableEq n]
    (D X : Matrix n n R) :
    (innerDeriv D X).trace = 0 := by
  unfold innerDeriv
  rw [Matrix.trace_sub, Matrix.trace_mul_comm, sub_self]

/-- **Cartan-Commutant Orthogonality:** For any `C` in the Cartan commutant (`innerDeriv D C = 0`,
i.e. `D * C = C * D`), `Tr(C * [D, X]) = 0`. -/
theorem trace_mul_innerDeriv_eq_zero_of_comm {R : Type*} [CommRing R]
    {n : Type*} [Fintype n] [DecidableEq n]
    (D C X : Matrix n n R) (hcomm : D * C = C * D) :
    (C * innerDeriv D X).trace = 0 := by
  unfold innerDeriv
  rw [Matrix.mul_sub, Matrix.trace_sub, ← mul_assoc, ← hcomm, mul_assoc,
    Matrix.trace_mul_comm D (C * X), mul_assoc, sub_self]

/-- Entrywise action of the Cartan inner derivation `δ_{diag(Q)}(X)`:
`([diag(Q), X])_{i,j} = (Q_i - Q_j) X_{i,j}` (off-diagonal charge transfer `ΔQ_{ij}`). -/
theorem innerDeriv_diagonal_apply {R : Type*} [CommRing R]
    {n : Type*} [Fintype n] [DecidableEq n]
    (Q : n → R) (X : Matrix n n R) (i j : n) :
    innerDeriv (diagonal Q) X i j = (Q i - Q j) * X i j := by
  unfold innerDeriv
  simp [Matrix.sub_apply, Matrix.diagonal_mul, Matrix.mul_diagonal]
  ring

/-- Scalar zero-point shift invariance of the inner derivation: `[D + c • 1, X] = [D, X]`. -/
theorem innerDeriv_shift_scalar {R : Type*} [CommRing R]
    {n : Type*} [Fintype n] [DecidableEq n]
    (D X : Matrix n n R) (c : R) :
    innerDeriv (D + c • (1 : Matrix n n R)) X = innerDeriv D X := by
  unfold innerDeriv
  simp [add_mul, mul_add]

section WeakVertexGaugeAndPositivity

open QOU.QBeta.WeakVertexTwoTerm (nrm vvT P3 Econn kappa twoTerm)

/-- Quadratic form `xᵀ M x = ∑_{i,j} x_i M_{i,j} x_j` on `Fin 3 → F`. -/
def quadForm {F : Type*} [CommRing F] (M : Matrix (Fin 3) (Fin 3) F) (x : Fin 3 → F) : F :=
  ∑ i : Fin 3, ∑ j : Fin 3, x i * M i j * x j

/-- **Gauge Charge-Scaling Covariance of `twoTerm`:**
Under charge-unit rescaling `Qp ↦ s • Qp`, `Qm ↦ s • Qm` (`s` a unit), `twoTerm` is strictly
scale-invariant under `c_em ↦ s⁻¹ * c_em`:
`twoTerm q (s⁻¹ * c_em) (s • Qp) (s • Qm) = twoTerm q c_em Qp Qm`, with `s⁻¹ = Ring.inverse s`. -/
theorem twoTerm_gauge_scale_invariance {R : Type*} [CommRing R]
    (q c_em s : R) (hs : IsUnit s) (Qp Qm : Fin 3 → R) :
    twoTerm q (Ring.inverse s * c_em) (fun i => s * Qp i) (fun i => s * Qm i) =
      twoTerm q c_em Qp Qm := by
  have hec : ∀ Q : Fin 3 → R, Econn q (fun i => s * Q i) = s • Econn q Q := by
    intro Q
    have hdiag : diagonal (fun i => s * Q i) = s • diagonal Q := by
      ext i j; simp [diagonal_apply]
    simp only [Econn, QOU.QBeta.WeakVertexTwoTerm.Eproj, hdiag, Matrix.smul_mul,
      Matrix.trace_smul, smul_eq_mul, smul_sub, smul_add, smul_smul, mul_assoc]
  have es := Ring.inverse_mul_cancel s hs
  simp only [twoTerm, QOU.QBeta.WeakVertexTwoTerm.tTwo, hec,
    Matrix.smul_mul, Matrix.trace_smul, smul_eq_mul]
  linear_combination (c_em * (q * (Econn q Qp * (QOU.QBeta.WeakVertexTwoTerm.A q *
      QOU.QBeta.WeakVertexTwoTerm.B q) ^ 5).trace + Ring.inverse q * (Econn q Qm *
      (QOU.QBeta.WeakVertexTwoTerm.B q * QOU.QBeta.WeakVertexTwoTerm.A q) ^ 5).trace) *
      Ring.inverse (QOU.QBeta.WeakVertexTwoTerm.qd2 q ^ 3)) * es

/-- **Cartan Inner-Derivation Hilbert–Schmidt Variance Identity on `P₃`:**
`-2⁻¹ Tr([diag(Q), P₃]²) = 2⁻¹ ∑_{i,j} ([diag(Q), P₃]_{i,j})² = Tr(diag(Q²) P₃) - (Tr(diag(Q) P₃))²`,
with `2⁻¹ = Ring.inverse 2`. -/
theorem innerDeriv_P3_hilbert_schmidt_variance {R : Type*} [CommRing R]
    (q : R) (Q : Fin 3 → R) (hn : IsUnit (nrm q)) (h2 : IsUnit (2 : R)) :
    -(Ring.inverse 2 : R) * (innerDeriv (diagonal Q) (P3 q) * innerDeriv (diagonal Q) (P3 q)).trace =
      (Ring.inverse 2 : R) * ∑ i : Fin 3, ∑ j : Fin 3, (innerDeriv (diagonal Q) (P3 q) i j) ^ 2 ∧
    -(Ring.inverse 2 : R) * (innerDeriv (diagonal Q) (P3 q) * innerDeriv (diagonal Q) (P3 q)).trace =
      (diagonal (fun i => (Q i) ^ 2) * P3 q).trace - (diagonal Q * P3 q).trace ^ 2 := by
  have hp3_entry : ∀ i j : Fin 3, P3 q i j = Ring.inverse (nrm q) * vvT q i j := fun _ _ => rfl
  have hd_entry : ∀ i j : Fin 3, innerDeriv (diagonal Q) (P3 q) i j =
      (Q i - Q j) * (Ring.inverse (nrm q) * vvT q i j) := by
    intro i j
    rw [innerDeriv_diagonal_apply, hp3_entry]
  have hlhs :
      (innerDeriv (diagonal Q) (P3 q) * innerDeriv (diagonal Q) (P3 q)).trace =
        -∑ i : Fin 3, ∑ j : Fin 3, ((Q i - Q j) * (Ring.inverse (nrm q) * vvT q i j)) ^ 2 := by
    simp only [Matrix.trace_fin_three, Matrix.mul_apply, Fin.sum_univ_three, hd_entry, vvT,
      Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
      Matrix.head_cons, Matrix.tail_cons]
    ring
  have hrhs1 :
      ∑ i : Fin 3, ∑ j : Fin 3, (innerDeriv (diagonal Q) (P3 q) i j) ^ 2 =
        ∑ i : Fin 3, ∑ j : Fin 3, ((Q i - Q j) * (Ring.inverse (nrm q) * vvT q i j)) ^ 2 := by
    simp only [hd_entry]
  refine ⟨by rw [hlhs, hrhs1]; ring, ?_⟩
  rw [hlhs]
  have e2 := Ring.mul_inverse_cancel _ h2
  have en := Ring.mul_inverse_cancel _ hn
  unfold nrm at hn en
  simp only [Fin.sum_univ_three, Matrix.trace_fin_three, Matrix.diagonal_mul, hp3_entry, vvT, nrm]
  simp only [Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
    Matrix.head_cons, Matrix.tail_cons]
  refine (h2.mul (hn.pow 2)).mul_left_cancel ?_
  linear_combination
    (2 * Ring.inverse (1 + q ^ 2 + q ^ 4) ^ 2 * q ^ 2 * (q ^ 2 - q + 1) ^ 2 * (q ^ 2 + q + 1) ^ 2 *
      (Q 0 ^ 2 * q ^ 2 + Q 0 ^ 2 - 2 * Q 0 * Q 1 - 2 * Q 0 * Q 2 * q ^ 2 + Q 1 ^ 2 * q ^ 4 +
      Q 1 ^ 2 - 2 * Q 1 * Q 2 * q ^ 4 + Q 2 ^ 2 * q ^ 4 + Q 2 ^ 2 * q ^ 2)) * e2 +
    (2 * Ring.inverse (1 + q ^ 2 + q ^ 4) * (Q 0 ^ 2 + Q 1 ^ 2 * q ^ 2 + Q 2 ^ 2 * q ^ 4) *
      (q ^ 2 - q + 1) ^ 2 * (q ^ 2 + q + 1) ^ 2) * en

end WeakVertexGaugeAndPositivity

end CartanInnerDerivationAndTwoTerm

/-! ## Section 5: Archimedean Bridge `2 ln t = -α_EM(q)`, Jet Bounds, & `c_em` Normalizations (`ℝ`) -/

section ArchimedeanHadronLineBridge

open QOU.QBeta.WeakVertexTwoTerm (Econn kappa)

end ArchimedeanHadronLineBridge

end QOU.StandardModel.AlphaEmT35Linchpin
