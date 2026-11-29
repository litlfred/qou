/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Core.QBesselAndQJacobiPerturbationJets
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# 1D `q`-CLT, Radial `q`-Bessel, Compact `SU_q(2)` Little `q`-Jacobi Spherical CLT, & Inönü–Wigner Contraction Bridge (`qou-qjbj`)

Answers the owner architectural & physics question (`Bean qou-qjbj`):
> *"1D Q-CLT --> related to q-bessel? do we also need q-jaboi anaolgue to enter?"*

Working **exclusively over generic commutative rings `[CommRing R]`** (**zero `sorry`**, **zero
custom axioms**, **zero `[Field]` / `field_simp`**, **zero `Real.*` / transcendental tokens**),
this module unifies the 1D noncommutative $q$-CLT (`QClt`), radial Jackson / Hahn–Exton $q$-Bessel
kernels (`QBesselContiguityRecurrence`, `QHankelGreenIdentity`), and compact $\mathrm{SU}_q(2)$ /
Podleś $S^2_q$ Little $q$-Jacobi spherical harmonics (`OqSU2LittleQJacobiBasis`,
`QBesselAndQJacobiPerturbationJets`):

1. **§1 1D $q$-CLT $\leftrightarrow$ Radial $q$-Bessel Moment, Kurtosis, & Base-Inversion Bridge (`[CommRing R]`):**
   *Scope note (2026-11-29).* On the CLT side this section proves only
   second-moment additivity (`centred_sum_second_moment_commRing`) and the
   algebraic identity `(2 + q) v² − 3 v² = (q − 1) v²`, i.e. `(2 + q) v² > 3 v²`
   for `q > 1` and `v ≠ 0`. It does not prove a central limit theorem; under `tr_M` the
   limit is classical and the q-Gaussian reading is refuted for `q ≠ 1`
   (`QCltCut.not_qCltCut_of_classical_fourth`).
   - `centred_sum_second_moment_commRing`: proves `ω((∑_{i<n} X_i)²) = n · v` over **any `[CommRing R]`**
     (`0 [Field]`, lifting `QCltMarkovSecondMoment.tau_S_sq`).
   - `qGaussian_fourth_moment_kurtosis_and_disk_inversion`: proves `(2 + q) v² - 3 v² = (q - 1) v²`,
     so at QOU's $1 < q$ the 1D Bożejko–Speicher bound $q \le 1$ is strictly violated while the
     bar-inverted base $p = q^{-1}$ lies strictly inside $(0, 1)$ (`0 < p ∧ p < 1`, $Q = p^2 \in (0, 1)$).
   - `radial_projection_centralBinom_bridge`: proves `(2k)! = C(2k, k) · k! · k!`, showing how
     isotropic circular/spherical projection ($\binom{2k}{k} / 4^k$) converts the 1D plane-wave
     factorial $(2k)!$ into the radial Bessel double-factorial $4^k (k!)^2$, whose $q$-analogue is
     `qBesselDen a Q k = (Q; Q)_k (a Q; Q)_k`.
   - `hahnExton_and_jackson_cleared_contiguity` & `jackson_first_second_base_inversion_duality`:
     proves the denominator-cleared `[CommRing R]` $q$-holonomic recurrences and proves that for
     units `Q, a : Rˣ`, Jackson's First-Kind $q$-Bessel on the convergent disk $Q^{-1} = q_0^{-2} < 1$
     is **identically equal** term-by-term to Jackson's Second-Kind $q$-Bessel on $Q = q_0^2 > 1$.

2. **§2 Compact $\mathrm{SU}_q(2)$ Little $q$-Jacobi Spherical CLT, Spin–Orbit Magic Numbers, &
   Pauli `(N - Z)²` Fermi-Shell Symmetry Convexity (`[CommRing R]`):**
   - Proves **for ALL $n \in \mathbb{N}$** (`littleQJacobi_sturm_liouville_all_n`, plus explicit
     polynomial witnesses `littleQJacobiClear0`, `littleQJacobiClear1`) over
     **every `[CommRing R]`** that any degree-$\le n$ polynomial satisfying the cleared Little $q$-Jacobi
     two-term coefficient recurrence satisfies the exact Sturm–Liouville $q$-difference eigenvalue law
     $$\mathcal{L}_{a, b, Q}(P) = (1 - Q^{-n})(1 - a b Q^{n+1})\,X\,P.$$
   - Proves (`littleQJacobi_casimir_eq_lambdaJet`) the all-$n$ identity in `PowerSeries ℚ`
     connecting $(1 - Q^{-n})(1 - Q^{n+1})$ at $a = b = 1, Q = (1 + \varepsilon)^2$ to `#10046`'s
     `littleQJacobiLambdaJet n`, and proves (`hopf_spinor_vs_scalar_casimir_shift`) the exact
     Casimir splitting between the scalar zonal sphere (`a = 1, b = 1`) and the charge-$\pm 1$
     Dąbrowski–Sitarz Hopf spinor bundle (`a = Q, b = 1`).
   - Proves (`spherical_convolution_multiplicative`) $A$-step spherical CLT multiplicativity on
     Peter–Weyl spin-$\ell$ sectors, (`peter_weyl_and_spin_orbit_magic_numbers`) cumulative $2L^2$
     (`2, 8, 18, 32, 50, 72`), 3D harmonic (`2, 8, 20, 40, 70, 112`), and Mayer–Jensen spin–orbit
     magic numbers (`28, 50, 82, 126`), plus (`pauli_fermi_shell_isobaric_convexity`) strict `(N - Z)²`
     isobaric convexity resolving 1D chain $d$-blindness (`ChainBindingNoSaturationPeak`).

3. **§3 Exact `[CommRing R]` Inönü–Wigner Contraction (`Little q-Jacobi -> Hahn–Exton / Jackson q-Bessel`):**
   - Proves (`littleQJacobi_rescaled_eq_raw_summand`, `littleQJacobi_inonu_wigner_to_qBessel`,
     `littleQJacobi_rescaled_casimir_contraction`) over **every `[CommRing R]`** that under the
     large-radius / large-spin rescaling $\zeta = Q^\ell x^2$ (`y := Q^\ell = p^{2\ell}`), setting
     `y = 0` in $R$ sends the $k$-th cleared Little $q$-Jacobi summand **identically** to the $k$-th
     cleared Hahn–Exton $q$-Bessel summand $(-1)^k Q^{k(k+1)/2} x^{2k}$ (for **all** $a, b \in R$)
     and contracts the rescaled Casimir polynomial `(1 - y)(1 - a b Q y)` to `1`.

-- Ref: [koornwinder1989] Koornwinder, Representations of the twisted SU(2) quantum group and some q-hypergeometric orthogonal polynomials, Indag. Math. 51 (1989) 97-117
-- Ref: [koelink-swarttouw-1994] Koelink & Swarttouw, On the zeros of the Hahn-Exton q-Bessel function and associated q-Lommel polynomials, J. Math. Anal. Appl. 186 (1994) 690-710
-- Ref: [koekoek-lesky-swarttouw2010] Koekoek, Lesky & Swarttouw, Hypergeometric Orthogonal Polynomials and Their q-Analogues, Springer (2010) §14.12
-- Ref: [dabrowski-sitarz2003] Dąbrowski & Sitarz, Dirac operator on the standard Podleś quantum sphere, Banach Center Publ. 61 (2003) 49-58
-/

set_option autoImplicit false

namespace QOU.Core.QCltQBesselAndLittleQJacobiBridge

open scoped BigOperators
open QOU.Core.QBesselAndQJacobiPerturbationJets

/-! ## §1 1D $q$-CLT $\leftrightarrow$ Radial $q$-Bessel Moment, Kurtosis, & Base-Inversion Bridge -/

section OneDimQCltToRadialQBessel

/-- **Exact `[CommRing R]` $n$-Step Second Moment Additivity (`0 [Field]`):**
Generalises `QCltMarkovSecondMoment.tau_S_sq` from `[Field K]` to any `[CommRing R]`, ring `A`,
`[Algebra R A]`, and `R`-linear functional `ω : A →ₗ[R] R`: if `ω(X_i X_j) = 0` for `i ≠ j` and
`ω(X_i²) = v`, then `ω((∑_{i : Fin n} X_i)²) = n · v`. -/
theorem centred_sum_second_moment_commRing
    {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    (ω : A →ₗ[R] R) (n : ℕ) (X : Fin n → A) (v : R)
    (horth : ∀ i j : Fin n, i ≠ j → ω (X i * X j) = 0)
    (hvar : ∀ i : Fin n, ω (X i * X i) = v) :
    ω ((∑ i : Fin n, X i) ^ 2) = (n : R) * v := by
  rw [sq, Finset.sum_mul]
  simp only [Finset.mul_sum, map_sum]
  have hrow : ∀ i : Fin n, (∑ j : Fin n, ω (X i * X j)) = v := by
    intro i
    rw [Finset.sum_eq_single i]
    · exact hvar i
    · intro j _ hji
      exact horth i j hji.symm
    · intro hi
      exact absurd (Finset.mem_univ i) hi
  simp [hrow]

/-- **1D Bożejko–Speicher Kurtosis Obstruction at $q > 1$ & Unit-Disk Bar Inversion (`p = q⁻¹ ∈ (0, 1)`):**
Over any strict ordered commutative ring `R`, the $q$-Gaussian fourth moment `(2 + q) v²` exceeds
the classical Gaussian value `3 v²` by `(q - 1) v² > 0` whenever `1 < q` and `v ≠ 0` (violating
Bożejko–Speicher positivity $q \le 1$), while `p = q⁻¹` satisfies `0 < p ∧ p < 1` and `0 < p² ∧ p² < 1`. -/
theorem qGaussian_fourth_moment_kurtosis_and_disk_inversion
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q : Rˣ) (v : R) (hq : (1 : R) < (q : R)) (hv : v ≠ 0) :
    v ^ 2 * (2 + (q : R)) - 3 * v ^ 2 = ((q : R) - 1) * v ^ 2 ∧
      3 * v ^ 2 < v ^ 2 * (2 + (q : R)) ∧
      0 < ((q⁻¹ : Rˣ) : R) ∧
      ((q⁻¹ : Rˣ) : R) < 1 ∧
      0 < (((q⁻¹ : Rˣ) : R)) ^ 2 ∧
      (((q⁻¹ : Rˣ) : R)) ^ 2 < 1 := by
  have hq0 : (0 : R) < (q : R) := lt_trans zero_lt_one hq
  have hqi : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := Units.mul_inv q
  have hv2_pos : 0 < v ^ 2 := pow_two_pos_of_ne_zero hv
  have hqi_pos : 0 < ((q⁻¹ : Rˣ) : R) := by
    by_contra hle
    push_neg at hle
    have hnp : (q : R) * ((q⁻¹ : Rˣ) : R) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hq0.le hle
    rw [hqi] at hnp
    linarith
  have hqi_lt1 : ((q⁻¹ : Rˣ) : R) < 1 := by
    by_contra hge
    push_neg at hge
    have hm : (1 : R) * 1 < (q : R) * ((q⁻¹ : Rˣ) : R) :=
      mul_lt_mul hq hge zero_lt_one hq0.le
    rw [hqi] at hm
    linarith
  have hqi2_lt1 : (((q⁻¹ : Rˣ) : R)) ^ 2 < 1 := by
    rw [sq]
    have hm : ((q⁻¹ : Rˣ) : R) * ((q⁻¹ : Rˣ) : R) < 1 * 1 :=
      mul_lt_mul'' hqi_lt1 hqi_lt1 hqi_pos.le hqi_pos.le
    linarith
  refine ⟨by ring, ?_, hqi_pos, hqi_lt1, pow_pos hqi_pos 2, hqi2_lt1⟩
  have hprod : 0 < ((q : R) - 1) * v ^ 2 := mul_pos (sub_pos.mpr hq) hv2_pos
  linarith

/-- **Isotropic Radial Projection Factorial Factorization (`(2k)! = C(2k, k) · k! · k!`):**
Dividing the 1D plane-wave denominator `(2k)!` by the angular cosine moment `C(2k, k) / 4^k` leaves
the radial Bessel double-factorial `4^k (k!)²`. -/
theorem radial_projection_centralBinom_bridge (k : ℕ) :
    (2 * k).factorial = Nat.centralBinom k * k.factorial * k.factorial := by
  unfold Nat.centralBinom
  have hle : k ≤ 2 * k := by omega
  have hsub : 2 * k - k = k := by omega
  have h := Nat.choose_mul_factorial_mul_factorial hle
  rw [hsub] at h
  exact h.symm

/-- Finite $q$-Pochhammer product `(u; Q)_k = ∏_{j < k} (1 - u Q^j)` over any `[CommRing R]`. -/
def qPochR {R : Type*} [CommRing R] (u Q : R) (k : ℕ) : R :=
  ∏ j ∈ Finset.range k, (1 - u * Q ^ j)

@[simp] theorem qPochR_zero {R : Type*} [CommRing R] (u Q : R) : qPochR u Q 0 = 1 := by
  simp [qPochR]

theorem qPochR_succ {R : Type*} [CommRing R] (u Q : R) (k : ℕ) :
    qPochR u Q (k + 1) = qPochR u Q k * (1 - u * Q ^ k) := by
  simp [qPochR, Finset.prod_range_succ]

/-- Common radial $q$-Bessel / Little $q$-Jacobi $k$-th denominator `(Q; Q)_k (a Q; Q)_k ∈ R`. -/
def qBesselDen {R : Type*} [CommRing R] (a Q : R) (k : ℕ) : R :=
  qPochR Q Q k * qPochR (a * Q) Q k

/-- Cleared $k$-th Hahn–Exton ${}_1\phi_1$ $q$-Bessel numerator `(-1)^k Q^{k(k+1)/2} ∈ R`. -/
def hahnExtonNum {R : Type*} [CommRing R] (Q : R) (k : ℕ) : R :=
  (-1 : R) ^ k * Q ^ (k * (k + 1) / 2)

/-- Cleared $k$-th Jackson First-Kind $J_\nu^{(1)}$ numerator `(-1)^k ∈ R`. -/
def jacksonFirstNum (R : Type*) [CommRing R] (k : ℕ) : R :=
  (-1 : R) ^ k

/-- Cleared $k$-th Jackson Second-Kind $J_\nu^{(2)}$ numerator `(-1)^k a^k Q^{k²} ∈ R`. -/
def jacksonSecondNum {R : Type*} [CommRing R] (a Q : R) (k : ℕ) : R :=
  (-1 : R) ^ k * a ^ k * Q ^ (k * k)

/-- **Denominator-Cleared `[CommRing R]` Contiguity Recurrences for Hahn–Exton & Jackson $q$-Bessel:**
Upgrades `QBesselContiguityRecurrence` to arbitrary `[CommRing R]` (`0 [Field]`). -/
theorem hahnExton_and_jackson_cleared_contiguity {R : Type*} [CommRing R] (a Q : R) (k : ℕ) :
    qBesselDen a Q (k + 1) =
        ((1 - Q ^ (k + 1)) * (1 - a * Q ^ (k + 1))) * qBesselDen a Q k ∧
      hahnExtonNum Q (k + 1) = -(Q ^ (k + 1)) * hahnExtonNum Q k ∧
      jacksonFirstNum R (k + 1) = -jacksonFirstNum R k ∧
      jacksonSecondNum a Q (k + 1) = -(a * Q ^ (2 * k + 1)) * jacksonSecondNum a Q k := by
  have htri : (k + 1) * (k + 2) / 2 = k * (k + 1) / 2 + (k + 1) := by
    rw [show (k + 1) * (k + 2) = k * (k + 1) + 2 * (k + 1) by ring]
    exact Nat.add_mul_div_left (k * (k + 1)) (k + 1) (by decide : 0 < 2)
  refine ⟨?_, ?_, ?_, ?_⟩
  · unfold qBesselDen
    rw [qPochR_succ, qPochR_succ,
      show Q * Q ^ k = Q ^ (k + 1) by rw [← pow_succ'],
      show a * Q * Q ^ k = a * Q ^ (k + 1) by rw [mul_assoc, ← pow_succ']]
    ring
  · unfold hahnExtonNum
    rw [show k + 1 + 1 = k + 2 by rfl, htri, pow_add, pow_succ (-1 : R)]
    ring
  · unfold jacksonFirstNum
    rw [pow_succ]
    ring
  · unfold jacksonSecondNum
    rw [show (k + 1) * (k + 1) = k * k + (2 * k + 1) by ring, pow_add, pow_succ (-1 : R),
      pow_succ a]
    ring

/-- **Exact Base-Inversion Duality (`Jackson First-Kind at Q⁻¹ ≡ Jackson Second-Kind at Q`):**
Over **every `[CommRing R]`** and units `Q, a : Rˣ`, inverting `(Q, a) ↦ (Q⁻¹, a⁻¹)` maps
`jacksonFirstNum` / `qBesselDen` on the unit disk `Q⁻¹` identically onto
`Q^k * jacksonSecondNum a Q k` / `qBesselDen a Q k` on the exterior `Q`. -/
theorem jackson_first_second_base_inversion_duality {R : Type*} [CommRing R]
    (Q a : Rˣ) (k : ℕ) :
    qBesselDen ((a⁻¹ : Rˣ) : R) ((Q⁻¹ : Rˣ) : R) k *
        (jacksonSecondNum (a : R) (Q : R) k * (Q : R) ^ k) =
      jacksonFirstNum R k * qBesselDen (a : R) (Q : R) k := by
  have hQi : (Q : R) * ((Q⁻¹ : Rˣ) : R) = 1 := Units.mul_inv Q
  have hai : (a : R) * ((a⁻¹ : Rˣ) : R) = 1 := Units.mul_inv a
  induction k with
  | zero =>
    simp [qBesselDen, jacksonSecondNum, jacksonFirstNum]
  | succ m ih =>
    rcases hahnExton_and_jackson_cleared_contiguity ((a⁻¹ : Rˣ) : R) ((Q⁻¹ : Rˣ) : R) m with
      ⟨hden_inv, _, _, _⟩
    rcases hahnExton_and_jackson_cleared_contiguity (a : R) (Q : R) m with
      ⟨hden_pos, _, hnum1, hnum2⟩
    rw [hden_inv, hnum2, hden_pos, hnum1]
    have hQm1 : (Q : R) ^ (m + 1) * (((Q⁻¹ : Rˣ) : R) ^ (m + 1)) = 1 := by
      rw [← mul_pow, hQi, one_pow]
    have hstep_fac :
        (1 - ((Q⁻¹ : Rˣ) : R) ^ (m + 1)) * (1 - ((a⁻¹ : Rˣ) : R) * ((Q⁻¹ : Rˣ) : R) ^ (m + 1)) *
          ((a : R) * (Q : R) ^ (2 * m + 1) * (Q : R)) =
        (1 - (Q : R) ^ (m + 1)) * (1 - (a : R) * (Q : R) ^ (m + 1)) := by
      have hsplit : (Q : R) ^ (2 * m + 1) * (Q : R) =
          (Q : R) ^ (m + 1) * (Q : R) ^ (m + 1) := by
        rw [show (Q : R) ^ (2 * m + 1) * (Q : R) = (Q : R) ^ (2 * m + 2) by rw [← pow_succ],
          show 2 * m + 2 = (m + 1) + (m + 1) by omega, pow_add]
      rw [mul_assoc (a : R), hsplit]
      calc (1 - ((Q⁻¹ : Rˣ) : R) ^ (m + 1)) *
              (1 - ((a⁻¹ : Rˣ) : R) * ((Q⁻¹ : Rˣ) : R) ^ (m + 1)) *
              ((a : R) * ((Q : R) ^ (m + 1) * (Q : R) ^ (m + 1)))
          = ((Q : R) ^ (m + 1) - (Q : R) ^ (m + 1) * (((Q⁻¹ : Rˣ) : R) ^ (m + 1))) *
              ((a : R) * (Q : R) ^ (m + 1) -
                ((a : R) * ((a⁻¹ : Rˣ) : R)) *
                  ((Q : R) ^ (m + 1) * (((Q⁻¹ : Rˣ) : R) ^ (m + 1)))) := by ring
        _ = ((Q : R) ^ (m + 1) - 1) * ((a : R) * (Q : R) ^ (m + 1) - 1) := by
              rw [hQm1, hai]; ring
        _ = (1 - (Q : R) ^ (m + 1)) * (1 - (a : R) * (Q : R) ^ (m + 1)) := by ring
    calc ((1 - ((Q⁻¹ : Rˣ) : R) ^ (m + 1)) *
            (1 - ((a⁻¹ : Rˣ) : R) * ((Q⁻¹ : Rˣ) : R) ^ (m + 1)) *
            qBesselDen ((a⁻¹ : Rˣ) : R) ((Q⁻¹ : Rˣ) : R) m) *
          (-((a : R) * (Q : R) ^ (2 * m + 1)) * jacksonSecondNum (a : R) (Q : R) m *
            (Q : R) ^ (m + 1))
        = -(((1 - ((Q⁻¹ : Rˣ) : R) ^ (m + 1)) *
              (1 - ((a⁻¹ : Rˣ) : R) * ((Q⁻¹ : Rˣ) : R) ^ (m + 1)) *
              ((a : R) * (Q : R) ^ (2 * m + 1) * (Q : R))) *
            (qBesselDen ((a⁻¹ : Rˣ) : R) ((Q⁻¹ : Rˣ) : R) m *
              (jacksonSecondNum (a : R) (Q : R) m * (Q : R) ^ m))) := by
          rw [pow_succ (Q : R) m]; ring
      _ = -((1 - (Q : R) ^ (m + 1)) * (1 - (a : R) * (Q : R) ^ (m + 1)) *
            (jacksonFirstNum R m * qBesselDen (a : R) (Q : R) m)) := by
          rw [hstep_fac, ih]
      _ = -jacksonFirstNum R m *
            ((1 - (Q : R) ^ (m + 1)) * (1 - (a : R) * (Q : R) ^ (m + 1)) *
              qBesselDen (a : R) (Q : R) m) := by ring

end OneDimQCltToRadialQBessel

/-! ## §2 Compact $\mathrm{SU}_q(2)$ Little $q$-Jacobi Spherical CLT, Spin–Orbit Magic Numbers, & `(N - Z)²` Convexity -/

section CompactLittleQJacobiAndNuclearShells

/-- Little $q$-Jacobi Sturm–Liouville Casimir eigenvalue
$\mu_n(a, b; Q) = (1 - Q^{-n})(1 - a b Q^{n+1})$ for `Q : Rˣ` over `[CommRing R]`. -/
def littleQJacobiMu {R : Type*} [CommRing R] (Q : Rˣ) (a b : R) (n : ℕ) : R :=
  (1 - (((Q⁻¹ : Rˣ) : R)) ^ n) * (1 - a * b * (Q : R) ^ (n + 1))

/-- Little $q$-Jacobi Sturm–Liouville $q$-difference operator on `Polynomial R` (`[CommRing R]`):
$\mathcal{L}_{a,b,Q}(P)(X) = a(1 - b Q X)(P(Q X) - P(X)) + (1 - X)(P(Q^{-1} X) - P(X))$. -/
noncomputable def littleQJacobiDiffOp {R : Type*} [CommRing R]
    (Q : Rˣ) (a b : R) (P : Polynomial R) : Polynomial R :=
  Polynomial.C a * (1 - Polynomial.C (b * (Q : R)) * Polynomial.X) *
      (P.comp (Polynomial.C (Q : R) * Polynomial.X) - P) +
    (1 - Polynomial.X) * (P.comp (Polynomial.C ((Q⁻¹ : Rˣ) : R) * Polynomial.X) - P)

private theorem coeff_comp_C_mul_X {R : Type*} [CommRing R] (P : Polynomial R) (s : R) (k : ℕ) :
    (P.comp (Polynomial.C s * Polynomial.X)).coeff k = s ^ k * P.coeff k := by
  induction P using Polynomial.induction_on' with
  | add P₁ P₂ ih₁ ih₂ =>
    rw [Polynomial.add_comp, Polynomial.coeff_add, Polynomial.coeff_add, ih₁, ih₂, mul_add]
  | monomial m c =>
    rw [Polynomial.monomial_comp, mul_pow, ← Polynomial.C_pow, ← mul_assoc, ← Polynomial.C_mul,
      Polynomial.C_mul_X_pow_eq_monomial, Polynomial.coeff_monomial, Polynomial.coeff_monomial]
    by_cases hmk : m = k
    · subst hmk; simp [mul_comm]
    · simp [hmk]

private theorem coeff_littleQJacobiDiffOp_zero {R : Type*} [CommRing R]
    (Q : Rˣ) (a b : R) (P : Polynomial R) :
    (littleQJacobiDiffOp Q a b P).coeff 0 = 0 := by
  unfold littleQJacobiDiffOp
  have h1 : Polynomial.C a * (1 - Polynomial.C (b * (Q : R)) * Polynomial.X) =
      Polynomial.C a - Polynomial.C (a * b * (Q : R)) * Polynomial.X := by
    simp only [Polynomial.C_mul]; ring
  rw [h1]
  simp only [sub_mul, one_mul, mul_assoc, Polynomial.coeff_add, Polynomial.coeff_sub,
    Polynomial.coeff_C_mul, Polynomial.coeff_X_mul_zero, coeff_comp_C_mul_X, pow_zero]
  ring

private theorem coeff_littleQJacobiDiffOp_succ {R : Type*} [CommRing R]
    (Q : Rˣ) (a b : R) (P : Polynomial R) (k : ℕ) :
    (littleQJacobiDiffOp Q a b P).coeff (k + 1) =
      (a * ((Q : R) ^ (k + 1) - 1) + (((Q⁻¹ : Rˣ) : R) ^ (k + 1) - 1)) * P.coeff (k + 1) -
        (a * b * (Q : R) * ((Q : R) ^ k - 1) + (((Q⁻¹ : Rˣ) : R) ^ k - 1)) * P.coeff k := by
  unfold littleQJacobiDiffOp
  have h1 : Polynomial.C a * (1 - Polynomial.C (b * (Q : R)) * Polynomial.X) =
      Polynomial.C a - Polynomial.C (a * b * (Q : R)) * Polynomial.X := by
    simp only [Polynomial.C_mul]; ring
  rw [h1]
  simp only [sub_mul, one_mul, mul_assoc, Polynomial.coeff_add, Polynomial.coeff_sub,
    Polynomial.coeff_C_mul, Polynomial.coeff_X_mul, coeff_comp_C_mul_X]
  ring

/-- **All-$n$ `[CommRing R]` Sturm–Liouville Eigenvalue Theorem (`littleQJacobi_sturm_liouville_all_n`):**
For **every** `[CommRing R]`, `Q : Rˣ`, `a, b : R`, and degree $n \in \mathbb{N}$, any polynomial
$P \in R[X]$ satisfying the cleared Little $q$-Jacobi two-term recurrence
$(1 - Q^{k+1})(1 - a Q^{k+1}) P_{k+1} = (1 - Q^{-n} Q^k)(1 - a b Q^{n+1} Q^k) Q P_k$ for all $k \ge 0$
satisfies the exact eigenvalue equation
$$\mathcal{L}_{a, b, Q}(P) = \mu_n(a, b; Q)\,X\,P.$$ -/
theorem littleQJacobi_sturm_liouville_all_n {R : Type*} [CommRing R]
    (Q : Rˣ) (a b : R) (n : ℕ) (P : Polynomial R)
    (hrec : ∀ k : ℕ,
      (1 - (Q : R) ^ (k + 1)) * (1 - a * (Q : R) ^ (k + 1)) * P.coeff (k + 1) =
        (1 - (((Q⁻¹ : Rˣ) : R)) ^ n * (Q : R) ^ k) *
          (1 - a * b * (Q : R) ^ (n + 1) * (Q : R) ^ k) * (Q : R) * P.coeff k) :
    littleQJacobiDiffOp Q a b P =
      Polynomial.C (littleQJacobiMu Q a b n) * Polynomial.X * P := by
  have hQi : (Q : R) * ((Q⁻¹ : Rˣ) : R) = 1 := Units.mul_inv Q
  ext m
  cases m with
  | zero =>
    rw [coeff_littleQJacobiDiffOp_zero, mul_assoc, Polynomial.coeff_C_mul,
      Polynomial.coeff_X_mul_zero, mul_zero]
  | succ k =>
    rw [coeff_littleQJacobiDiffOp_succ,
      show Polynomial.C (littleQJacobiMu Q a b n) * Polynomial.X * P =
        Polynomial.C (littleQJacobiMu Q a b n) * (Polynomial.X * P) by ring,
      Polynomial.coeff_C_mul, Polynomial.coeff_X_mul]
    have hQk : (Q : R) ^ k * (((Q⁻¹ : Rˣ) : R) ^ k) = 1 := by
      rw [← mul_pow, hQi, one_pow]
    have hQk1 : (Q : R) ^ (k + 1) * (((Q⁻¹ : Rˣ) : R) ^ (k + 1)) = 1 := by
      rw [← mul_pow, hQi, one_pow]
    have hQn : (((Q⁻¹ : Rˣ) : R)) ^ n * (Q : R) ^ n = 1 := by
      rw [← mul_pow, mul_comm, hQi, one_pow]
    have hQn1_cancel : (((Q⁻¹ : Rˣ) : R)) ^ n * (Q : R) ^ (n + 1) = (Q : R) := by
      rw [pow_succ (Q : R) n, ← mul_assoc, hQn, one_mul]
    have hdiag :
        a * ((Q : R) ^ (k + 1) - 1) + (((Q⁻¹ : Rˣ) : R) ^ (k + 1) - 1) =
          (((Q⁻¹ : Rˣ) : R) ^ (k + 1)) *
            ((1 - (Q : R) ^ (k + 1)) * (1 - a * (Q : R) ^ (k + 1))) := by
      calc a * ((Q : R) ^ (k + 1) - 1) + (((Q⁻¹ : Rˣ) : R) ^ (k + 1) - 1)
          = (a * (Q : R) ^ (k + 1) - a - 1) * 1 + ((Q⁻¹ : Rˣ) : R) ^ (k + 1) := by ring
        _ = (a * (Q : R) ^ (k + 1) - a - 1) *
              ((Q : R) ^ (k + 1) * (((Q⁻¹ : Rˣ) : R) ^ (k + 1))) +
            ((Q⁻¹ : Rˣ) : R) ^ (k + 1) := by rw [hQk1]
        _ = (((Q⁻¹ : Rˣ) : R) ^ (k + 1)) *
              ((1 - (Q : R) ^ (k + 1)) * (1 - a * (Q : R) ^ (k + 1))) := by ring
    have hfirst :
        (a * ((Q : R) ^ (k + 1) - 1) + (((Q⁻¹ : Rˣ) : R) ^ (k + 1) - 1)) * P.coeff (k + 1) =
          (((Q⁻¹ : Rˣ) : R) ^ (k + 1)) *
            ((1 - (((Q⁻¹ : Rˣ) : R)) ^ n * (Q : R) ^ k) *
              (1 - a * b * (Q : R) ^ (n + 1) * (Q : R) ^ k) * (Q : R) * P.coeff k) := by
      rw [hdiag, mul_assoc, hrec k]
    rw [hfirst]
    have hcancel_Q :
        (((Q⁻¹ : Rˣ) : R) ^ (k + 1)) * (Q : R) = ((Q⁻¹ : Rˣ) : R) ^ k := by
      rw [pow_succ (((Q⁻¹ : Rˣ) : R)) k, mul_assoc, mul_comm (((Q⁻¹ : Rˣ) : R)) (Q : R),
        hQi, mul_one]
    unfold littleQJacobiMu
    have hcoef :
        ((((Q⁻¹ : Rˣ) : R) ^ k) *
            (1 - (((Q⁻¹ : Rˣ) : R)) ^ n * (Q : R) ^ k) *
            (1 - a * b * (Q : R) ^ (n + 1) * (Q : R) ^ k) -
          (a * b * (Q : R) * ((Q : R) ^ k - 1) + (((Q⁻¹ : Rˣ) : R) ^ k - 1))) =
        (1 - (((Q⁻¹ : Rˣ) : R)) ^ n) * (1 - a * b * (Q : R) ^ (n + 1)) := by
      calc ((((Q⁻¹ : Rˣ) : R) ^ k) *
              (1 - (((Q⁻¹ : Rˣ) : R)) ^ n * (Q : R) ^ k) *
              (1 - a * b * (Q : R) ^ (n + 1) * (Q : R) ^ k) -
            (a * b * (Q : R) * ((Q : R) ^ k - 1) + (((Q⁻¹ : Rˣ) : R) ^ k - 1)))
          = 1 - (((Q⁻¹ : Rˣ) : R)) ^ n * ((Q : R) ^ k * (((Q⁻¹ : Rˣ) : R) ^ k)) -
              a * b * (Q : R) ^ (n + 1) * ((Q : R) ^ k * (((Q⁻¹ : Rˣ) : R) ^ k)) +
              a * b * ((((Q⁻¹ : Rˣ) : R)) ^ n * (Q : R) ^ (n + 1)) * (Q : R) ^ k *
                ((Q : R) ^ k * (((Q⁻¹ : Rˣ) : R) ^ k)) -
              a * b * (Q : R) * (Q : R) ^ k + a * b * (Q : R) := by ring
        _ = 1 - (((Q⁻¹ : Rˣ) : R)) ^ n * 1 - a * b * (Q : R) ^ (n + 1) * 1 +
              a * b * (Q : R) * (Q : R) ^ k * 1 -
              a * b * (Q : R) * (Q : R) ^ k + a * b * (Q : R) := by
            rw [hQk, hQn1_cancel]
        _ = 1 - (((Q⁻¹ : Rˣ) : R)) ^ n - a * b * (Q : R) ^ (n + 1) +
              a * b * ((((Q⁻¹ : Rˣ) : R)) ^ n * (Q : R) ^ (n + 1)) := by
            rw [hQn1_cancel]; ring
        _ = (1 - (((Q⁻¹ : Rˣ) : R)) ^ n) * (1 - a * b * (Q : R) ^ (n + 1)) := by ring
    calc (((Q⁻¹ : Rˣ) : R) ^ (k + 1)) *
            ((1 - (((Q⁻¹ : Rˣ) : R)) ^ n * (Q : R) ^ k) *
              (1 - a * b * (Q : R) ^ (n + 1) * (Q : R) ^ k) * (Q : R) * P.coeff k) -
          (a * b * (Q : R) * ((Q : R) ^ k - 1) + (((Q⁻¹ : Rˣ) : R) ^ k - 1)) * P.coeff k
        = (((((Q⁻¹ : Rˣ) : R) ^ (k + 1) * (Q : R)) *
              (1 - (((Q⁻¹ : Rˣ) : R)) ^ n * (Q : R) ^ k) *
              (1 - a * b * (Q : R) ^ (n + 1) * (Q : R) ^ k) -
            (a * b * (Q : R) * ((Q : R) ^ k - 1) + (((Q⁻¹ : Rˣ) : R) ^ k - 1)))) * P.coeff k := by
          ring
      _ = ((1 - (((Q⁻¹ : Rˣ) : R)) ^ n) * (1 - a * b * (Q : R) ^ (n + 1))) * P.coeff k := by
          rw [hcancel_Q, hcoef]

/-- Denominator-cleared Little $q$-Jacobi polynomial $P_0^{\mathrm{clear}}(X) = 1$. -/
noncomputable def littleQJacobiClear0 (R : Type*) [CommRing R] : Polynomial R := 1

/-- Denominator-cleared Little $q$-Jacobi polynomial
$P_1^{\mathrm{clear}}(X; a, b; Q) = (1 - Q)(1 - a Q) + (1 - Q^{-1})(1 - a b Q^2) Q X$. -/
noncomputable def littleQJacobiClear1 {R : Type*} [CommRing R] (Q : Rˣ) (a b : R) :
    Polynomial R :=
  Polynomial.C ((1 - (Q : R)) * (1 - a * (Q : R))) +
    Polynomial.C ((1 - ((Q⁻¹ : Rˣ) : R)) * (1 - a * b * (Q : R) ^ 2) * (Q : R)) * Polynomial.X

/-- Explicit `n = 0, 1` instances of `littleQJacobi_sturm_liouville_all_n`. -/
theorem littleQJacobi_sturm_liouville_clear01 {R : Type*} [CommRing R] (Q : Rˣ) (a b : R) :
    littleQJacobiDiffOp Q a b (littleQJacobiClear0 R) =
        Polynomial.C (littleQJacobiMu Q a b 0) * Polynomial.X * littleQJacobiClear0 R ∧
      littleQJacobiDiffOp Q a b (littleQJacobiClear1 Q a b) =
        Polynomial.C (littleQJacobiMu Q a b 1) * Polynomial.X * littleQJacobiClear1 Q a b := by
  have hQi : (Q : R) * ((Q⁻¹ : Rˣ) : R) = 1 := Units.mul_inv Q
  refine ⟨littleQJacobi_sturm_liouville_all_n Q a b 0 _ fun k => ?_,
    littleQJacobi_sturm_liouville_all_n Q a b 1 _ fun k => ?_⟩
  · cases k <;> simp [littleQJacobiClear0, Polynomial.coeff_one]
  · match k with
    | 0 =>
      simp only [littleQJacobiClear1, pow_zero, pow_one, mul_one,
        Polynomial.coeff_add, Polynomial.coeff_C_mul, Polynomial.coeff_X]
      simp only [Polynomial.coeff_C]
      norm_num
      ring
    | 1 =>
      have h1 : (((Q⁻¹ : Rˣ) : R)) ^ 1 * (Q : R) ^ 1 = 1 := by
        rw [pow_one, pow_one, mul_comm, hQi]
      have hc2 : (littleQJacobiClear1 Q a b).coeff 2 = 0 := by
        simp only [littleQJacobiClear1, Polynomial.coeff_add, Polynomial.coeff_C,
          Polynomial.coeff_C_mul, Polynomial.coeff_X]
        norm_num
      rw [hc2, h1, sub_self]
      ring
    | m + 2 =>
      have hcm2 : (littleQJacobiClear1 Q a b).coeff (m + 2) = 0 := by
        simp only [littleQJacobiClear1, Polynomial.coeff_add, Polynomial.coeff_C,
          Polynomial.coeff_C_mul, Polynomial.coeff_X]
        simp
      have hcm3 : (littleQJacobiClear1 Q a b).coeff (m + 3) = 0 := by
        simp only [littleQJacobiClear1, Polynomial.coeff_add, Polynomial.coeff_C,
          Polynomial.coeff_C_mul, Polynomial.coeff_X]
        simp
      rw [hcm2, hcm3, mul_zero, mul_zero]

/-- **All-$n$ Bridge to `#10046`'s `littleQJacobiLambdaJet` (`a = b = 1, Q = (1 + ε)²`):**
In `PowerSeries ℚ`, for every $n \in \mathbb{N}$, the zonal Little $q$-Jacobi eigenvalue
$\mu_n(1, 1; (1 + \varepsilon)^2)$ equals $(1 - (1 + \varepsilon)^{-2})(1 - (1 + \varepsilon)^2) \cdot \mathtt{littleQJacobiLambdaJet}\;n$. -/
theorem littleQJacobi_casimir_eq_lambdaJet (n : ℕ) :
    let Q : (PowerSeries ℚ)ˣ := oneAddEpsUnit ^ 2
    littleQJacobiMu Q 1 1 n =
      (1 - ((Q⁻¹ : (PowerSeries ℚ)ˣ) : PowerSeries ℚ)) * (1 - (Q : PowerSeries ℚ)) *
        littleQJacobiLambdaJet n := by
  have hgeom : ∀ (p : PowerSeries ℚ) (m : ℕ), (1 - p) * qBracket p m = 1 - p ^ m := by
    intro p m
    induction m with
    | zero => simp [qBracket]
    | succ k ih =>
      unfold qBracket at ih ⊢
      rw [Finset.sum_range_succ, mul_add, ih, pow_succ]
      ring
  dsimp only
  unfold littleQJacobiMu littleQJacobiLambdaJet
  have hQp : (((oneAddEpsUnit ^ 2 : (PowerSeries ℚ)ˣ) : PowerSeries ℚ)) =
      ((oneAddEpsUnit : (PowerSeries ℚ)ˣ) : PowerSeries ℚ) ^ 2 := Units.val_pow_eq_pow_val _ 2
  have hQi : ((((oneAddEpsUnit ^ 2)⁻¹ : (PowerSeries ℚ)ˣ) : PowerSeries ℚ)) =
      (((oneAddEpsUnit⁻¹ : (PowerSeries ℚ)ˣ) : PowerSeries ℚ)) ^ 2 := by
    rw [← inv_pow, Units.val_pow_eq_pow_val]
  rw [hQp, hQi]
  calc (1 - (((oneAddEpsUnit⁻¹ : (PowerSeries ℚ)ˣ) : PowerSeries ℚ) ^ 2) ^ n) *
          (1 - 1 * 1 * (((oneAddEpsUnit : (PowerSeries ℚ)ˣ) : PowerSeries ℚ) ^ 2) ^ (n + 1))
      = ((1 - ((oneAddEpsUnit⁻¹ : (PowerSeries ℚ)ˣ) : PowerSeries ℚ) ^ 2) *
          qBracket (((oneAddEpsUnit⁻¹ : (PowerSeries ℚ)ˣ) : PowerSeries ℚ) ^ 2) n) *
        ((1 - ((oneAddEpsUnit : (PowerSeries ℚ)ˣ) : PowerSeries ℚ) ^ 2) *
          qBracket (((oneAddEpsUnit : (PowerSeries ℚ)ˣ) : PowerSeries ℚ) ^ 2) (n + 1)) := by
        rw [hgeom, hgeom]; ring
    _ = (1 - ((oneAddEpsUnit⁻¹ : (PowerSeries ℚ)ˣ) : PowerSeries ℚ) ^ 2) *
          (1 - ((oneAddEpsUnit : (PowerSeries ℚ)ˣ) : PowerSeries ℚ) ^ 2) *
          (qBracket (((oneAddEpsUnit⁻¹ : (PowerSeries ℚ)ˣ) : PowerSeries ℚ) ^ 2) n *
            qBracket (((oneAddEpsUnit : (PowerSeries ℚ)ˣ) : PowerSeries ℚ) ^ 2) (n + 1)) := by
        ring

/-- **Scalar Zonal (`a = 1, b = 1`) vs Charge-$\pm 1$ Hopf Spinor Bundle (`a = Q, b = 1`) Casimir Shift:**
On the Podleś sphere $S^2_q$, Dąbrowski–Sitarz spinor harmonics (`|m - m'| = 1`, `a = Q, b = 1`)
shift the scalar zonal eigenvalue $\mu_n(1, 1; Q)$ by `(1 - Q^{-n}) * Q^{n+1} * (1 - Q)`. -/
theorem hopf_spinor_vs_scalar_casimir_shift {R : Type*} [CommRing R] (Q : Rˣ) (n : ℕ) :
    littleQJacobiMu Q (Q : R) 1 n - littleQJacobiMu Q 1 1 n =
      (1 - (((Q⁻¹ : Rˣ) : R)) ^ n) * (Q : R) ^ (n + 1) * (1 - (Q : R)) := by
  unfold littleQJacobiMu
  ring

/-- Spherical Peter–Weyl convolution product `(fhat ⋆ ghat)(ℓ) = fhat(ℓ) · ghat(ℓ)` and $A$-step power. -/
def sphericalConvPow {R : Type*} [CommRing R] (fhat : ℕ → R) : ℕ → ℕ → R
  | 0, _ => 1
  | A + 1, ell => sphericalConvPow fhat A ell * fhat ell

/-- **Spherical $A$-Step Convolution Multiplicativity (`spherical_convolution_multiplicative`):** -/
theorem spherical_convolution_multiplicative {R : Type*} [CommRing R]
    (fhat : ℕ → R) (A ell : ℕ) :
    sphericalConvPow fhat A ell = (fhat ell) ^ A := by
  induction A with
  | zero => simp [sphericalConvPow]
  | succ k ih => rw [sphericalConvPow, ih, pow_succ]

/-- Cumulative spin-2 Peter–Weyl shell degeneracy $\sum_{\ell < L} 2(2\ell + 1) = 2 L^2$. -/
def peterWeylCumCount (L : ℕ) : ℕ :=
  ∑ ell ∈ Finset.range L, 2 * (2 * ell + 1)

/-- Cumulative 3D isotropic harmonic-oscillator shell count $\sum_{N < M} (N + 1)(N + 2)$. -/
def oscillatorCumCount (M : ℕ) : ℕ :=
  ∑ N ∈ Finset.range M, (N + 1) * (N + 2)

/-- Mayer–Jensen spin–orbit nuclear magic numbers (`K ≥ 3`): `oscillatorCumCount K + (2K + 2)`
(adding the lowered stretched $j_{\max} = K + 1/2$ Hopf spinor intruder orbital from shell `K`). -/
def spinOrbitMagicCount (K : ℕ) : ℕ :=
  oscillatorCumCount K + (2 * K + 2)

/-- **Exact Scalar (`2, 8, 18, 32, 50, 72` / `2, 8, 20, 40, 70, 112`) vs Spin–Orbit (`28, 50, 82, 126`) Magic Numbers:** -/
theorem peter_weyl_and_spin_orbit_magic_numbers :
    (∀ L : ℕ, peterWeylCumCount L = 2 * L ^ 2) ∧
      (∀ M : ℕ, 3 * oscillatorCumCount M = M * (M + 1) * (M + 2)) ∧
      [peterWeylCumCount 1, peterWeylCumCount 2, peterWeylCumCount 3,
        peterWeylCumCount 4, peterWeylCumCount 5, peterWeylCumCount 6] =
        [2, 8, 18, 32, 50, 72] ∧
      [oscillatorCumCount 1, oscillatorCumCount 2, oscillatorCumCount 3,
        oscillatorCumCount 4, oscillatorCumCount 5, oscillatorCumCount 6] =
        [2, 8, 20, 40, 70, 112] ∧
      [spinOrbitMagicCount 3, spinOrbitMagicCount 4,
        spinOrbitMagicCount 5, spinOrbitMagicCount 6] =
        [28, 50, 82, 126] := by
  refine ⟨?_, ?_, by decide, by decide, by decide⟩
  · intro L
    induction L with
    | zero => simp [peterWeylCumCount]
    | succ k ih =>
      unfold peterWeylCumCount at ih ⊢
      rw [Finset.sum_range_succ, ih]
      ring
  · intro M
    induction M with
    | zero => simp [oscillatorCumCount]
    | succ k ih =>
      unfold oscillatorCumCount at ih ⊢
      rw [Finset.sum_range_succ, mul_add, ih]
      ring

/-- Quadratic Fermi-shell energy functional $E_{\mathrm{shell}}(M) = c_2 M^2 + c_1 M + c_0$ over `[CommRing R]`. -/
def shellQuad {R : Type*} [CommRing R] (c2 c1 c0 M : R) : R :=
  c2 * M ^ 2 + c1 * M + c0

/-- **Pauli Fermi-Shell Isobaric `(N - Z)²` Symmetry Convexity (`[CommRing R]`):**
Summing independent proton (`Z`) and neutron (`Nn`) spherical shell towers yields the exact identity
`2 (E(Z) + E(Nn)) = c₂ (Z + Nn)² + c₂ (Nn - Z)² + 2 c₁ (Z + Nn) + 4 c₀`, strictly penalising
`Nn ≠ Z` whenever `0 < c₂` (whereas a 1D $A$-step chain depends only on `A = Z + Nn`). -/
theorem pauli_fermi_shell_isobaric_convexity
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (c2 c1 c0 Z Nn : R) (hc2 : 0 < c2) (hne : Nn ≠ Z) :
    2 * (shellQuad c2 c1 c0 Z + shellQuad c2 c1 c0 Nn) =
        c2 * (Z + Nn) ^ 2 + c2 * (Nn - Z) ^ 2 + 2 * c1 * (Z + Nn) + 4 * c0 ∧
      c2 * (Z + Nn) ^ 2 + 2 * c1 * (Z + Nn) + 4 * c0 <
        2 * (shellQuad c2 c1 c0 Z + shellQuad c2 c1 c0 Nn) := by
  have hid : 2 * (shellQuad c2 c1 c0 Z + shellQuad c2 c1 c0 Nn) =
      c2 * (Z + Nn) ^ 2 + c2 * (Nn - Z) ^ 2 + 2 * c1 * (Z + Nn) + 4 * c0 := by
    unfold shellQuad
    ring
  have hpos : 0 < c2 * (Nn - Z) ^ 2 :=
    mul_pos hc2 (pow_two_pos_of_ne_zero (sub_ne_zero.mpr hne))
  exact ⟨hid, by linarith⟩

end CompactLittleQJacobiAndNuclearShells

/-! ## §3 Exact `[CommRing R]` Inönü–Wigner Contraction (`Little q-Jacobi -> Hahn–Exton / Jackson q-Bessel`) -/

section InonuWignerContraction

/-- Polynomial numerator in `y` (`y := Q^ℓ = p^{2ℓ}`) of the $k$-th Little $q$-Jacobi summand under
the Koornwinder / Koekoek–Lesky–Swarttouw (§14.12.13) flat radial rescaling $\zeta = y \, x^2$:
$$\mathrm{littleQJacobiRescaledNum}(Q, a, b, x, y, k) = \left(\prod_{j=0}^{k-1} (y - Q^j)(1 - a b \, y \, Q^{j+1})\right) (Q x^2)^k.$$ -/
def littleQJacobiRescaledNum {R : Type*} [CommRing R] (Q a b x y : R) (k : ℕ) : R :=
  (∏ j ∈ Finset.range k, (y - Q ^ j) * (1 - a * b * y * Q ^ (j + 1))) * (Q * x ^ 2) ^ k

/-- **Exact Agreement with the Uncontracted Little $q$-Jacobi Summand at `y = Q^ℓ` (`[CommRing R]`):** -/
theorem littleQJacobi_rescaled_eq_raw_summand {R : Type*} [CommRing R]
    (Q : Rˣ) (a b x : R) (ell k : ℕ) :
    littleQJacobiRescaledNum (Q : R) a b x ((Q : R) ^ ell) k =
      qPochR ((((Q⁻¹ : Rˣ) : R)) ^ ell) (Q : R) k *
        qPochR (a * b * (Q : R) ^ (ell + 1)) (Q : R) k *
        ((Q : R) * ((Q : R) ^ ell * x ^ 2)) ^ k := by
  have hQell : (Q : R) ^ ell * (((Q⁻¹ : Rˣ) : R) ^ ell) = 1 := by
    rw [← mul_pow, Units.mul_inv Q, one_pow]
  unfold littleQJacobiRescaledNum qPochR
  induction k with
  | zero => simp
  | succ m ih =>
    rw [Finset.prod_range_succ, Finset.prod_range_succ, Finset.prod_range_succ,
      pow_succ ((Q : R) * x ^ 2) m]
    have hfac1 : (1 - (((Q⁻¹ : Rˣ) : R) ^ ell) * (Q : R) ^ m) * (Q : R) ^ ell =
        (Q : R) ^ ell - (Q : R) ^ m := by
      linear_combination -(Q : R) ^ m * hQell
    have hfac2 : 1 - a * b * (Q : R) ^ (ell + 1) * (Q : R) ^ m =
        1 - a * b * (Q : R) ^ ell * (Q : R) ^ (m + 1) := by
      rw [pow_succ (Q : R) ell, pow_succ (Q : R) m]
      ring
    calc ((∏ j ∈ Finset.range m,
              ((Q : R) ^ ell - (Q : R) ^ j) * (1 - a * b * (Q : R) ^ ell * (Q : R) ^ (j + 1))) *
            (((Q : R) ^ ell - (Q : R) ^ m) * (1 - a * b * (Q : R) ^ ell * (Q : R) ^ (m + 1)))) *
          (((Q : R) * x ^ 2) ^ m * ((Q : R) * x ^ 2))
        = ((∏ j ∈ Finset.range m,
              ((Q : R) ^ ell - (Q : R) ^ j) * (1 - a * b * (Q : R) ^ ell * (Q : R) ^ (j + 1))) *
            ((Q : R) * x ^ 2) ^ m) *
          (((Q : R) ^ ell - (Q : R) ^ m) *
            (1 - a * b * (Q : R) ^ ell * (Q : R) ^ (m + 1)) * ((Q : R) * x ^ 2)) := by ring
      _ = (∏ j ∈ Finset.range m, (1 - (((Q⁻¹ : Rˣ) : R) ^ ell) * (Q : R) ^ j)) *
            (∏ j ∈ Finset.range m, (1 - a * b * (Q : R) ^ (ell + 1) * (Q : R) ^ j)) *
            ((Q : R) * ((Q : R) ^ ell * x ^ 2)) ^ m *
          (((1 - (((Q⁻¹ : Rˣ) : R) ^ ell) * (Q : R) ^ m) * (Q : R) ^ ell) *
            (1 - a * b * (Q : R) ^ (ell + 1) * (Q : R) ^ m) * ((Q : R) * x ^ 2)) := by
          rw [ih, ← hfac1, ← hfac2]
      _ = ((∏ j ∈ Finset.range m, (1 - (((Q⁻¹ : Rˣ) : R) ^ ell) * (Q : R) ^ j)) *
            (1 - (((Q⁻¹ : Rˣ) : R) ^ ell) * (Q : R) ^ m)) *
          ((∏ j ∈ Finset.range m, (1 - a * b * (Q : R) ^ (ell + 1) * (Q : R) ^ j)) *
            (1 - a * b * (Q : R) ^ (ell + 1) * (Q : R) ^ m)) *
          (((Q : R) * ((Q : R) ^ ell * x ^ 2)) ^ m *
            ((Q : R) * ((Q : R) ^ ell * x ^ 2))) := by ring
      _ = _ := by rw [← pow_succ ((Q : R) * ((Q : R) ^ ell * x ^ 2)) m]

/-- **Exact Term-by-Term `[CommRing R]` Inönü–Wigner Contraction (`Little q-Jacobi -> Hahn–Exton q-Bessel`):**
Setting `y = 0` (`y := Q^ℓ = p^{2ℓ} → 0` in $R$, zero limits or division) sends the $k$-th cleared
Little $q$-Jacobi summand **identically** to the $k$-th cleared Hahn–Exton $q$-Bessel summand
`hahnExtonNum Q k * x^(2k) = (-1)^k Q^{k(k+1)/2} x^{2k}` for **all** `a, b ∈ R`. -/
theorem littleQJacobi_inonu_wigner_to_qBessel {R : Type*} [CommRing R]
    (Q a b x : R) (k : ℕ) :
    littleQJacobiRescaledNum Q a b x 0 k = hahnExtonNum Q k * x ^ (2 * k) := by
  induction k with
  | zero =>
    simp [littleQJacobiRescaledNum, hahnExtonNum]
  | succ m ih =>
    rcases hahnExton_and_jackson_cleared_contiguity a Q m with ⟨_, hhe, _, _⟩
    unfold littleQJacobiRescaledNum at ih ⊢
    have hlast : (0 - Q ^ m) * (1 - a * b * 0 * Q ^ (m + 1)) = -Q ^ m := by ring
    rw [Finset.prod_range_succ, pow_succ (Q * x ^ 2) m, hlast]
    calc ((∏ j ∈ Finset.range m, (0 - Q ^ j) * (1 - a * b * 0 * Q ^ (j + 1))) * -Q ^ m) *
            ((Q * x ^ 2) ^ m * (Q * x ^ 2))
        = -(Q ^ (m + 1)) *
            (((∏ j ∈ Finset.range m, (0 - Q ^ j) * (1 - a * b * 0 * Q ^ (j + 1))) *
              (Q * x ^ 2) ^ m)) * x ^ 2 := by
          rw [pow_succ Q m]; ring
      _ = (-(Q ^ (m + 1)) * hahnExtonNum Q m) * (x ^ (2 * m) * x ^ 2) := by
          rw [ih]; ring
      _ = hahnExtonNum Q (m + 1) * x ^ (2 * (m + 1)) := by
          rw [hhe, show 2 * (m + 1) = 2 * m + 2 by omega, pow_add x (2 * m) 2]

/-- Rescaled Casimir polynomial `(1 - y)(1 - a b Q y) ∈ R` under `y = Q^ℓ = p^{2ℓ}`. -/
def rescaledCasimirPoly {R : Type*} [CommRing R] (Q a b y : R) : R :=
  (1 - y) * (1 - a * b * Q * y)

/-- **Exact Rescaled Casimir Contraction (`-Q^ℓ μ_ℓ(a, b; Q) = (1 - Q^ℓ)(1 - a b Q^{ℓ+1}) → 1` at `y = 0`):** -/
theorem littleQJacobi_rescaled_casimir_contraction {R : Type*} [CommRing R]
    (Q : Rˣ) (a b : R) (ell : ℕ) :
    -(Q : R) ^ ell * littleQJacobiMu Q a b ell =
        rescaledCasimirPoly (Q : R) a b ((Q : R) ^ ell) ∧
      rescaledCasimirPoly (Q : R) a b 0 = 1 := by
  have hQell : (Q : R) ^ ell * (((Q⁻¹ : Rˣ) : R) ^ ell) = 1 := by
    rw [← mul_pow, Units.mul_inv Q, one_pow]
  refine ⟨?_, by simp [rescaledCasimirPoly]⟩
  unfold littleQJacobiMu rescaledCasimirPoly
  rw [pow_succ (Q : R) ell]
  linear_combination (1 - a * b * (Q : R) ^ ell * (Q : R)) * hQell

end InonuWignerContraction

end QOU.Core.QCltQBesselAndLittleQJacobiBridge
