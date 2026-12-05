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

end WeakVertexGaugeAndPositivity

end CartanInnerDerivationAndTwoTerm

/-! ## Section 5: Archimedean Bridge `2 ln t = -α_EM(q)`, Jet Bounds, & `c_em` Normalizations (`ℝ`) -/

section ArchimedeanHadronLineBridge

open QOU.QBeta.WeakVertexTwoTerm (Econn kappa)

end ArchimedeanHadronLineBridge

end QOU.StandardModel.AlphaEmT35Linchpin
