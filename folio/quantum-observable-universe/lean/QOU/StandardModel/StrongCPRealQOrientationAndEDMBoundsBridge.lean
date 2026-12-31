import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.Order.GroupWithZero.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.NormNum

/-!
# Strong-CP Real-`q` Orientation Lock (`θ̄_tree = 0`), Complex-`q` Phase Obstruction, & Standard-Model EDM Bounds Bridge

Pure Stage-T2 `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]` algebraic certification uniting
QOU's Garside amphichirality (`garside-amphichirality-and-strong-cp-vanishing.md`), nearest-neighbor
Hermitian/skew-Cayley quark Yukawa textures (`sm-params-theta-qcd.md`), unimodular-cup CKM Jarlskog
invariant (`#21750`, `#21823`), and six-quark mass spectrum (`#21770`) with neutron, electron, and
`¹⁹⁹Hg` electric dipole moment (EDM) bounds and complex-`q` BSM CP-phase ceilings:

1. **Tier-1 Real-Orientation & `θ̄_tree = 0` Algebraic Obstruction (`Theorems 1–4`):**
   - Over ANY `[CommRing R]`, ring-generic complex pairs `(x, y) ∈ R × R` (`x + i y`) with
     conjugation `cConj (x, y) = (x, -y)` satisfy:
     - Every `3 × 3` Hermitian Yukawa/Koszul matrix `M` with real diagonal `(a, b, c)` and arbitrary
       complex off-diagonals `(z₁, z₂, z₃)` has **identically vanishing determinant imaginary part**
       (`Im det M = 0`, even while full CKM CP violation `J_CKM ≠ 0` survives!).
     - For real-oriented `q` (`q.2 = 0`, `qInv.2 = 0`, `q.1 * qInv.1 = 1`), EVERY balanced quantum
       integer `[n]_q` (`∀ n : ℕ`) has strictly vanishing imaginary part (`Im [n]_q = 0`) and is
       bar-even (`[n]_q = [n]_{q⁻¹}`), locking zero tree-level topological phase without an axion.
   - Under a complex-`q` phase perturbation `q = q₀ (c_φ + i s_φ)`, `q⁻¹ = q₀⁻¹ (c_φ - i s_φ)`
     (`c_φ² + s_φ² = 1`, `q₀ q₀⁻¹ = 1`), the exact closed-form imaginary shifts are:
     - `Im([2]_q) = h₀ s_φ` (strictly nonzero iff `s_φ ≠ 0` when `q₀ > 1`),
     - `Im(h_q) = d₀ s_φ`, `Im([3]_q) = 2 d₀ h₀ c_φ s_φ`,
     - `Im([4]_q) = h₀ s_φ (3 d₀² c_φ² - h₀² s_φ² - 2)`,
     - `Im(q³) = q₀³ s_φ (3 c_φ² - s_φ²)` (Borromean 3-strand core),
     - and for EVERY `n : ℕ`, `s_φ` divides `Im([n]_q)` (general induction: `s_φ = 0 → Im([n]_q) = 0`).
   - Separates the two exact conjugation fixed loci: the unit circle `|q| = 1` (`cConj q = q⁻¹`)
     versus QOU's hyperbolic real axis `q₀ > 1` (`cConj q = q ↔ s_φ = 0`).
2. **Chiral Rephasing Invariance, Reduced Quark Mass `m_*`, & Jarlskog Discriminant (`Theorems 5–7`):**
   - Exact invariance of `θ̄ = θ_QCD + argDetM` under axial `U(1)_A` chiral rephasing.
   - Cleared 3-flavor reduced quark mass `m_* (m_d m_s + m_u m_s + m_u m_d) = m_u m_d m_s`:
     chiral decoupling at `m_u = 0`, strict positivity `0 < m_* < m_u` for `0 < m_u < m_d < m_s`,
     and exact strange-quark shift `m_* < m_*^{(2f)}`.
   - Exact Jarlskog commutant mass discriminant `Δ_u Δ_d > 0` for strictly ordered 3-generation
     quark masses, vanishing identically if any two same-charge quarks are degenerate.
3. **Cleared EDM Sensitivity Transfer, `¹⁹⁹Hg` Schiff Moment, & Complex-`q` Phase Ceilings (`Theorems 8–12`):**
   - Exact cleared two-sided nEDM bound transfer to `θ̄` and `φ_q`, and the `> 90×` squared
     sensitivity hierarchy between Hecke skein phase (`κ_Hecke = d₀/h₀ > 19/2`) and quantum-doublet
     phase (`h₀/d₀ < 2/19`) on QOU's window `1 < q₀`, `17 q₀² < 21`.
   - Zero-SM-background BSM discovery window `(d_CKM, d_bound)`, `¹⁹⁹Hg` Schiff-moment isoscalar/
     isovector factorization, and radiative `δθ̄_CKM` safety margin when `θ̄_tree = 0`.
4. **Conditional `§3b-cond` Bridge Class, Constructive Non-Vacuity & Master Capstone (`Theorems 13–14`):**
   - Zero global instances, constructive rational witness (`q = 11/10`), standard axioms only.
-/

namespace QOU.StandardModel.StrongCPRealQOrientationAndEDMBoundsBridge

/-! ## Section 1: Ring-Generic Complex Pairs, Hermitian `3 × 3` Determinant, & Complex-`q` Perturbation -/

/-- Ring-generic complex multiplication `(x₁ + i y₁)(x₂ + i y₂)` on `R × R`. -/
def cMul {R : Type*} [CommRing R] (z w : R × R) : R × R :=
  (z.1 * w.1 - z.2 * w.2, z.1 * w.2 + z.2 * w.1)

/-- Ring-generic complex addition on `R × R`. -/
def cAdd {R : Type*} [CommRing R] (z w : R × R) : R × R :=
  (z.1 + w.1, z.2 + w.2)

/-- Ring-generic complex subtraction on `R × R`. -/
def cSub {R : Type*} [CommRing R] (z w : R × R) : R × R :=
  (z.1 - w.1, z.2 - w.2)

/-- Ring-generic complex conjugation `(x, y) ↦ (x, -y)` on `R × R`. -/
def cConj {R : Type*} [CommRing R] (z : R × R) : R × R :=
  (z.1, -z.2)

/-- Squared modulus `x² + y²` of a complex pair `(x, y) ∈ R × R`. -/
def cNormSq {R : Type*} [CommRing R] (z : R × R) : R :=
  z.1 ^ 2 + z.2 ^ 2

/-- Explicit `3 × 3` determinant of a Hermitian matrix
`[[a, z₁, z₃], [z̄₁, b, z₂], [z̄₃, z̄₂, c]]` over `R × R`, returning `(Re det M, Im det M)`. -/
def hermitianDet3 {R : Type*} [CommRing R] (a b c : R) (z1 z2 z3 : R × R) : R × R :=
  let t1 : R × R := (a * b * c, 0)
  let t2 := cMul z1 (cMul z2 (cConj z3))
  let t3 := cMul (cConj z1) (cMul (cConj z2) z3)
  let s1 : R × R := (a * cNormSq z2, 0)
  let s2 : R × R := (b * cNormSq z3, 0)
  let s3 : R × R := (c * cNormSq z1, 0)
  cSub (cAdd t1 (cAdd t2 t3)) (cAdd s1 (cAdd s2 s3))

/-- Theorem 1 (Real-Oriented Conjugation & Hermitian `3 × 3` Yukawa Determinant Reality):
1. Conjugation `cConj` is an involutive multiplicative homomorphism on `R × R`.
2. For ANY `3 × 3` Hermitian quark mass / Koszul Yukawa matrix `M` with real diagonal `(a, b, c)`
   and arbitrary complex off-diagonals `(z₁, z₂, z₃)` (including full CP-violating phases that keep
   `J_CKM ≠ 0`!), the imaginary part of `det M` vanishes identically:
   `(hermitianDet3 a b c z1 z2 z3).2 = 0`, while its real part equals
   `a b c + 2 Re(z₁ z₂ z̄₃) - a|z₂|² - b|z₃|² - c|z₁|²`.
3. In particular, for a nearest-neighbor Hermitian / skew-Cayley texture (`z₃ = (0, 0)`),
   `det M = (a b c - a|z₂|² - c|z₁|², 0)` is purely real! -/
theorem hermitian_yukawa_det3_real_and_zero_tree_phase {R : Type*} [CommRing R]
    (a b c : R) (z1 z2 z3 : R × R) :
    cConj (cConj z1) = z1 ∧
    cConj (cMul z1 z2) = cMul (cConj z1) (cConj z2) ∧
    (hermitianDet3 a b c z1 z2 z3).2 = 0 ∧
    (hermitianDet3 a b c z1 z2 z3).1 =
      a * b * c + 2 * (cMul z1 (cMul z2 (cConj z3))).1
      - a * cNormSq z2 - b * cNormSq z3 - c * cNormSq z1 ∧
    hermitianDet3 a b c z1 z2 (0, 0) =
      (a * b * c - a * cNormSq z2 - c * cNormSq z1, 0) := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · rcases z1 with ⟨x1, y1⟩
    simp [cConj]
  · rcases z1 with ⟨x1, y1⟩
    rcases z2 with ⟨x2, y2⟩
    simp only [cConj, cMul, Prod.mk.injEq]
    exact ⟨by ring, by ring⟩
  · rcases z1 with ⟨x1, y1⟩
    rcases z2 with ⟨x2, y2⟩
    rcases z3 with ⟨x3, y3⟩
    simp only [hermitianDet3, cMul, cAdd, cSub, cConj, cNormSq]
    ring
  · rcases z1 with ⟨x1, y1⟩
    rcases z2 with ⟨x2, y2⟩
    rcases z3 with ⟨x3, y3⟩
    simp only [hermitianDet3, cMul, cAdd, cSub, cConj, cNormSq]
    ring
  · rcases z1 with ⟨x1, y1⟩
    rcases z2 with ⟨x2, y2⟩
    simp only [hermitianDet3, cMul, cAdd, cSub, cConj, cNormSq, Prod.mk.injEq]
    exact ⟨by ring, by ring⟩

/-- Balanced quantum integer sequence `[n]_q` over `R × R` via the exact Chebyshev recurrence
`[0]_q = 0`, `[1]_q = 1`, `[n+2]_q = (q + q⁻¹) * [n+1]_q - [n]_q`. -/
def qIntC {R : Type*} [CommRing R] (q qInv : R × R) : ℕ → R × R
  | 0 => (0, 0)
  | 1 => (1, 0)
  | n + 2 => cSub (cMul (cAdd q qInv) (qIntC q qInv (n + 1))) (qIntC q qInv n)

/-- Auxiliary lemma: `qIntC` is symmetric in `(q, qInv)` (exact bar-evenness `[n]_q = [n]_{q⁻¹}`). -/
theorem qIntC_bar_even {R : Type*} [CommRing R] (q qInv : R × R) :
    ∀ n : ℕ, qIntC q qInv n = qIntC qInv q n := by
  intro n
  induction n using Nat.strong_induction_on with
  | h n ih =>
    match n with
    | 0 => rfl
    | 1 => rfl
    | m + 2 =>
      simp only [qIntC]
      have hcomm : cAdd q qInv = cAdd qInv q := by
        rcases q with ⟨x1, y1⟩
        rcases qInv with ⟨x2, y2⟩
        simp only [cAdd, Prod.mk.injEq]
        exact ⟨by ring, by ring⟩
      rw [hcomm, ih (m + 1) (by omega), ih m (by omega)]

/-- Theorem 2 (Real-`q` Orientation Lock — Every Balanced Quantum Integer `[n]_q` Has Zero Imaginary Part):
Whenever `q` and `qInv` are real-oriented (`q.2 = 0` and `qInv.2 = 0`), EVERY balanced quantum
integer `[n]_q` (`∀ n : ℕ`) has strictly vanishing imaginary part `(qIntC q qInv n).2 = 0` AND
is bar-even (`[n]_q = [n]_{q⁻¹}`), guaranteeing zero tree-level topological imaginary phase in the
Hecke/Koszul skein trace without introducing an axion. -/
theorem real_q_balanced_quantum_integers_zero_imag_and_bar_even {R : Type*} [CommRing R]
    (q qInv : R × R) (hq : q.2 = 0) (hqInv : qInv.2 = 0) :
    ∀ n : ℕ, (qIntC q qInv n).2 = 0 ∧ qIntC q qInv n = qIntC qInv q n := by
  intro n
  refine ⟨?_, qIntC_bar_even q qInv n⟩
  induction n using Nat.strong_induction_on with
  | h n ih =>
    match n with
    | 0 => rfl
    | 1 => rfl
    | m + 2 =>
      simp only [qIntC, cSub, cMul, cAdd]
      have h1 := ih (m + 1) (by omega)
      have h0 := ih m (by omega)
      rw [hq, hqInv, h1, h0]
      ring

/-- Theorem 3 (Complex-`q` Phase Perturbation — Exact Linear `sin(φ_q)` Sensitivity of `[2]_q`, `h_q`,
`[3]_q`, `[4]_q`, Borromean `q³`, and General `[n]_q`):
For a complex-`q` perturbation `q = (q₀ c_φ, q₀ s_φ)` and `q⁻¹ = (q₀⁻¹ c_φ, -q₀⁻¹ s_φ)` with
`h₀ = q₀ - q₀⁻¹` and `d₀ = q₀ + q₀⁻¹`:
1. `q + q⁻¹ = [2]_q = (d₀ c_φ, h₀ s_φ)` and `q - q⁻¹ = h_q = (h₀ c_φ, d₀ s_φ)`,
2. `Im([3]_q) = 2 d₀ h₀ c_φ s_φ`,
3. `Im([4]_q) = h₀ s_φ (3 d₀² c_φ² - h₀² s_φ² - 2)`,
4. Borromean 3-strand core `Im(q³) = q₀³ s_φ (3 c_φ² - s_φ²)`,
5. General divisibility: `∀ n : ℕ, ∃ r : R, (qIntC q qInv n).2 = r * s_φ` (exact linear vanishing
   at `s_φ = 0`), and when `1 < q₀` with `q₀ q₀⁻¹ = 1`, `Im([2]_q) = 0 ↔ s_φ = 0`! -/
theorem complex_q_phase_perturbation_exact_imag_shifts {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    (q0 q0Inv cPhi sPhi : R) (hq1 : 1 < q0) (hInv : q0 * q0Inv = 1) :
    let q : R × R := (q0 * cPhi, q0 * sPhi)
    let qInv : R × R := (q0Inv * cPhi, -(q0Inv * sPhi))
    let h0 := q0 - q0Inv
    let d0 := q0 + q0Inv
    (qIntC q qInv 2 = (d0 * cPhi, h0 * sPhi)) ∧
    (cSub q qInv = (h0 * cPhi, d0 * sPhi)) ∧
    ((qIntC q qInv 3).2 = 2 * d0 * h0 * cPhi * sPhi) ∧
    ((qIntC q qInv 4).2 = h0 * sPhi * (3 * d0 ^ 2 * cPhi ^ 2 - h0 ^ 2 * sPhi ^ 2 - 2)) ∧
    ((cMul q (cMul q q)).2 = q0 ^ 3 * sPhi * (3 * cPhi ^ 2 - sPhi ^ 2)) ∧
    (∀ n : ℕ, ∃ r : R, (qIntC q qInv n).2 = r * sPhi) ∧
    ((qIntC q qInv 2).2 = 0 ↔ sPhi = 0) := by
  dsimp only
  have h2 : qIntC (q0 * cPhi, q0 * sPhi) (q0Inv * cPhi, -(q0Inv * sPhi)) 2 =
      ((q0 + q0Inv) * cPhi, (q0 - q0Inv) * sPhi) := by
    simp only [qIntC, cSub, cMul, cAdd, Prod.mk.injEq]
    exact ⟨by ring, by ring⟩
  have hDiv : ∀ n : ℕ, ∃ r : R,
      (qIntC (q0 * cPhi, q0 * sPhi) (q0Inv * cPhi, -(q0Inv * sPhi)) n).2 = r * sPhi := by
    intro n
    induction n using Nat.strong_induction_on with
    | h n ih =>
      match n with
      | 0 => exact ⟨0, by simp [qIntC]⟩
      | 1 => exact ⟨0, by simp [qIntC]⟩
      | m + 2 =>
        rcases ih (m + 1) (by omega) with ⟨r1, hr1⟩
        rcases ih m (by omega) with ⟨r0, hr0⟩
        refine ⟨(q0 + q0Inv) * cPhi * r1 +
          (q0 - q0Inv) * (qIntC (q0 * cPhi, q0 * sPhi) (q0Inv * cPhi, -(q0Inv * sPhi)) (m + 1)).1 - r0, ?_⟩
        simp only [qIntC, cSub, cMul, cAdd]
        rw [hr1, hr0]
        ring
  have hq0pos : 0 < q0 := by linarith
  have h0pos : 0 < q0 - q0Inv := by
    have hmul : q0 * (q0 - q0Inv) = q0 ^ 2 - 1 := by linear_combination -hInv
    have hsq : 1 < q0 ^ 2 := by nlinarith
    have hp : 0 < q0 * (q0 - q0Inv) := by linarith
    exact pos_of_mul_pos_right hp (le_of_lt hq0pos)
  refine ⟨h2, ?_, ?_, ?_, ?_, hDiv, ?_⟩
  · simp only [cSub, Prod.mk.injEq]
    exact ⟨by ring, by ring⟩
  · simp only [qIntC, cSub, cMul, cAdd]
    ring
  · simp only [qIntC, cSub, cMul, cAdd]
    ring
  · simp only [cMul]
    ring
  · rw [h2]
    constructor
    · intro hz
      exact (mul_eq_zero.mp hz).resolve_left (ne_of_gt h0pos)
    · intro hs
      rw [hs]; ring

/-- Theorem 4 (Separation of Complex-Conjugation Fixed Loci — Unit Circle `|q| = 1` vs QOU Hyperbolic
Real Axis `q₀ > 1`):
For `q = (q₀ c_φ, q₀ s_φ)`, `q⁻¹ = (q₀⁻¹ c_φ, -q₀⁻¹ s_φ)` with `c_φ² + s_φ² = 1`, `q₀ q₀⁻¹ = 1`,
and `1 < q₀`:
1. `q * q⁻¹ = (1, 0)` holds identically,
2. The unit-circle bar-conjugation locus `cConj q = q⁻¹` is **impossible** on the hyperbolic ray
   `q₀ > 1` (since `cNormSq q = q₀² > 1`),
3. The real-axis conjugation fixed locus `cConj q = q` holds iff `s_φ = 0`! -/
theorem hyperbolic_real_q_separates_from_unit_circle_locus {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    (q0 q0Inv cPhi sPhi : R) (hq1 : 1 < q0) (hInv : q0 * q0Inv = 1)
    (hTrig : cPhi ^ 2 + sPhi ^ 2 = 1) :
    let q : R × R := (q0 * cPhi, q0 * sPhi)
    let qInv : R × R := (q0Inv * cPhi, -(q0Inv * sPhi))
    cMul q qInv = (1, 0) ∧
    cNormSq q = q0 ^ 2 ∧
    cConj q ≠ qInv ∧
    (cConj q = q ↔ sPhi = 0) := by
  dsimp only
  have hProd : cMul (q0 * cPhi, q0 * sPhi) (q0Inv * cPhi, -(q0Inv * sPhi)) = (1, 0) := by
    simp only [cMul, Prod.mk.injEq]
    refine ⟨?_, by ring⟩
    have hid : q0 * cPhi * (q0Inv * cPhi) - q0 * sPhi * -(q0Inv * sPhi) =
        (q0 * q0Inv) * (cPhi ^ 2 + sPhi ^ 2) := by ring
    rw [hid, hInv, hTrig]; ring
  have hNorm : cNormSq (q0 * cPhi, q0 * sPhi) = q0 ^ 2 := by
    simp only [cNormSq]
    have hid : (q0 * cPhi) ^ 2 + (q0 * sPhi) ^ 2 = q0 ^ 2 * (cPhi ^ 2 + sPhi ^ 2) := by ring
    rw [hid, hTrig]; ring
  have hNeq : cConj (q0 * cPhi, q0 * sPhi) ≠ (q0Inv * cPhi, -(q0Inv * sPhi)) := by
    intro heq
    have hns : cNormSq (cConj (q0 * cPhi, q0 * sPhi)) =
        cNormSq (q0Inv * cPhi, -(q0Inv * sPhi)) := congrArg cNormSq heq
    have hl : cNormSq (cConj (q0 * cPhi, q0 * sPhi)) = q0 ^ 2 := by
      simp only [cConj, cNormSq]
      have hid : (q0 * cPhi) ^ 2 + (-(q0 * sPhi)) ^ 2 = q0 ^ 2 * (cPhi ^ 2 + sPhi ^ 2) := by ring
      rw [hid, hTrig]; ring
    have hr : cNormSq (q0Inv * cPhi, -(q0Inv * sPhi)) = q0Inv ^ 2 := by
      simp only [cNormSq]
      have hid : (q0Inv * cPhi) ^ 2 + (-(q0Inv * sPhi)) ^ 2 =
          q0Inv ^ 2 * (cPhi ^ 2 + sPhi ^ 2) := by ring
      rw [hid, hTrig]; ring
    rw [hl, hr] at hns
    have hq4 : q0 ^ 4 = 1 := by
      have hid : q0 ^ 4 - 1 = q0 ^ 2 * (q0 ^ 2 - q0Inv ^ 2) + (q0 * q0Inv) ^ 2 - 1 := by ring
      have hsub : q0 ^ 2 - q0Inv ^ 2 = 0 := sub_eq_zero.mpr hns
      rw [hsub, hInv] at hid
      linarith
    have hq2gt : 1 < q0 ^ 2 := by nlinarith
    have hq4gt : 1 < q0 ^ 4 := by nlinarith
    linarith
  have hFix : cConj (q0 * cPhi, q0 * sPhi) = (q0 * cPhi, q0 * sPhi) ↔ sPhi = 0 := by
    simp only [cConj, Prod.mk.injEq, true_and]
    constructor
    · intro h
      have h2 : (2 * q0) * sPhi = 0 := by linear_combination -h
      have hpos : 0 < 2 * q0 := by linarith
      exact (mul_eq_zero.mp h2).resolve_left (ne_of_gt hpos)
    · intro hs
      rw [hs]; ring
  exact ⟨hProd, hNorm, hNeq, hFix⟩

/-! ## Section 2: Chiral Rephasing Invariance, Reduced Quark Mass `m_*`, & Jarlskog Discriminant -/

/-- Theorem 5 (Exact Axial `U(1)_A` Rephasing Invariance of `θ̄_QCD`):
Shifting the bare QCD angle by `-(α_u + α_d)` and `arg det(M_u M_d)` by `+(α_u + α_d)` leaves
`θ̄ = θ_QCD + argDetM` strictly invariant, and when both tree-level terms vanish (`θ_QCD = 0` and
`argDetM = 0`), `θ̄_tree = 0` identically. -/
theorem theta_bar_axial_rephasing_invariance {R : Type*} [CommRing R]
    (thetaQCD argDetM alphaU alphaD : R) :
    (thetaQCD - (alphaU + alphaD)) + (argDetM + (alphaU + alphaD)) = thetaQCD + argDetM ∧
    (thetaQCD = 0 → argDetM = 0 → thetaQCD + argDetM = 0) := by
  refine ⟨by ring, ?_⟩
  intro h1 h2
  rw [h1, h2]; ring

/-- Theorem 6 (Cleared 3-Flavor Reduced Quark Mass `m_*`, Chiral Decoupling, & Strange-Quark Shift):
For `m_* (m_d m_s + m_u m_s + m_u m_d) = m_u m_d m_s` and 2-flavor `m_*2 (m_u + m_d) = m_u m_d`:
1. Massless up-quark decoupling: if `m_u = 0` and `0 < m_d, m_s`, then `m_* = 0` identically.
2. Strict hierarchy: if `0 < m_u < m_d < m_s`, then `0 < m_* < m_u` AND `m_* < m_*2` strictly,
   with exact cleared strange-quark shift
   `(m_d m_s + m_u m_s + m_u m_d) (m_*2 - m_*) = m_*2 m_u m_d`.
3. CDVW chiral EDM vanishing equivalence: for `0 < c_CDVW` and `0 < m_*`,
   `c_CDVW * m_* * θ̄ = 0 ↔ θ̄ = 0`. -/
theorem reduced_quark_mass_mstar_chiral_decoupling_and_bounds {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    (mu md ms mStar mStar2 cCDVW thetaBar : R)
    (hmd : 0 < md) (hms : 0 < ms)
    (hStar : mStar * (md * ms + mu * ms + mu * md) = mu * md * ms)
    (hStar2 : mStar2 * (mu + md) = mu * md) :
    (mu = 0 → mStar = 0) ∧
    (0 < mu →
      0 < mStar ∧ mStar < mu ∧ mStar < mStar2 ∧
      (md * ms + mu * ms + mu * md) * (mStar2 - mStar) = mStar2 * mu * md) ∧
    (0 < mu → 0 < cCDVW → (cCDVW * mStar * thetaBar = 0 ↔ thetaBar = 0)) := by
  have hZero : mu = 0 → mStar = 0 := by
    intro hmu0
    rw [hmu0] at hStar
    have hmul : mStar * (md * ms) = 0 := by linear_combination hStar
    have hdsp : 0 < md * ms := mul_pos hmd hms
    exact (mul_eq_zero.mp hmul).resolve_right (ne_of_gt hdsp)
  have hPos : 0 < mu →
      0 < mStar ∧ mStar < mu ∧ mStar < mStar2 ∧
      (md * ms + mu * ms + mu * md) * (mStar2 - mStar) = mStar2 * mu * md := by
    intro hmu
    have hDen : 0 < md * ms + mu * ms + mu * md := by positivity
    have hNum : 0 < mu * md * ms := by positivity
    have hmPos : 0 < mStar := pos_of_mul_pos_left (by rw [hStar]; exact hNum) (le_of_lt hDen)
    have hmLtMu : mStar < mu := by
      have hid : (mu - mStar) * (md * ms + mu * ms + mu * md) = mu * (mu * ms + mu * md) := by
        linear_combination -hStar
      have hr : 0 < mu * (mu * ms + mu * md) := by positivity
      have hdiff : 0 < mu - mStar := pos_of_mul_pos_left (by rw [hid]; exact hr) (le_of_lt hDen)
      linarith
    have hm2Pos : 0 < mStar2 := by
      have hsum : 0 < mu + md := by linarith
      have hnum2 : 0 < mu * md := mul_pos hmu hmd
      exact pos_of_mul_pos_left (by rw [hStar2]; exact hnum2) (le_of_lt hsum)
    have hShift : (md * ms + mu * ms + mu * md) * (mStar2 - mStar) = mStar2 * mu * md := by
      linear_combination ms * hStar2 - hStar
    have hmLt2 : mStar < mStar2 := by
      have hr : 0 < mStar2 * mu * md := by positivity
      have hdiff : 0 < mStar2 - mStar :=
        pos_of_mul_pos_right (by rw [hShift]; exact hr) (le_of_lt hDen)
      linarith
    exact ⟨hmPos, hmLtMu, hmLt2, hShift⟩
  refine ⟨hZero, hPos, ?_⟩
  intro hmu hc
  have hmPos : 0 < mStar := (hPos hmu).1
  have hfac : 0 < cCDVW * mStar := mul_pos hc hmPos
  constructor
  · intro hz
    exact (mul_eq_zero.mp hz).resolve_left (ne_of_gt hfac)
  · intro ht
    rw [ht]; ring

/-- Jarlskog 6-quark commutant mass-squared discriminant `Δ_u * Δ_d`. -/
def jarlskogMassDiscriminant {R : Type*} [CommRing R] (mu mc mt md ms mb : R) : R :=
  (mt ^ 2 - mc ^ 2) * (mt ^ 2 - mu ^ 2) * (mc ^ 2 - mu ^ 2) *
  (mb ^ 2 - ms ^ 2) * (mb ^ 2 - md ^ 2) * (ms ^ 2 - md ^ 2)

/-- Theorem 7 (Jarlskog 6-Quark Commutant Discriminant Positivity & Degeneracy Vanishing):
For a strictly ordered 3-generation quark spectrum `0 < m_u < m_c < m_t` and `0 < m_d < m_s < m_b`,
the Jarlskog commutant discriminant `Δ_u Δ_d` is **strictly positive** (permitting `J_CKM ≠ 0`
even while `θ̄_tree = 0`), whereas degenerating any pair (`m_u = m_c` or `m_d = m_s`) forces
`Δ_u Δ_d = 0` identically (algebraic GIM CP-suppression law). -/
theorem jarlskog_mass_discriminant_positivity_and_degeneracy {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    (mu mc mt md ms mb : R) :
    (0 < mu → mu < mc → mc < mt → 0 < md → md < ms → ms < mb →
      0 < jarlskogMassDiscriminant mu mc mt md ms mb) ∧
    (mu = mc → jarlskogMassDiscriminant mu mc mt md ms mb = 0) ∧
    (md = ms → jarlskogMassDiscriminant mu mc mt md ms mb = 0) := by
  refine ⟨?_, ?_, ?_⟩
  · intro hmu huc hct hmd hds hsb
    unfold jarlskogMassDiscriminant
    have h1 : 0 < mt ^ 2 - mc ^ 2 := by nlinarith
    have h2 : 0 < mt ^ 2 - mu ^ 2 := by nlinarith
    have h3 : 0 < mc ^ 2 - mu ^ 2 := by nlinarith
    have h4 : 0 < mb ^ 2 - ms ^ 2 := by nlinarith
    have h5 : 0 < mb ^ 2 - md ^ 2 := by nlinarith
    have h6 : 0 < ms ^ 2 - md ^ 2 := by nlinarith
    positivity
  · intro heq; unfold jarlskogMassDiscriminant; rw [heq]; ring
  · intro heq; unfold jarlskogMassDiscriminant; rw [heq]; ring

/-! ## Section 3: Cleared EDM Sensitivity Transfer, `¹⁹⁹Hg` Schiff Moment, & Complex-`q` Ceilings -/

/-- Theorem 8 (Exact Cleared nEDM Bound Transfer to `θ̄` and Complex-`q` Phase `φ_q`):
Under `d_n = c_n * θ̄` (`0 < c_n`) and `θ̄ = k_φ * φ_q` (`0 < k_φ`), the two-sided nEDM ceiling
`-d_max ≤ d_n ≤ d_max` transfers identically to `-d_max ≤ c_n * k_φ * φ_q ≤ d_max`, and any
complex-`q` phase `φ_test` with `d_max < c_n * k_φ * φ_test` strictly violates the nEDM bound. -/
theorem nedm_bound_transfers_to_theta_bar_and_complex_q_phase {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    (cn kPhi phiQ dMax : R) :
    let thetaBar := kPhi * phiQ
    let dn := cn * thetaBar
    dn = cn * kPhi * phiQ ∧
    ((-dMax ≤ dn ∧ dn ≤ dMax) ↔ (-dMax ≤ cn * kPhi * phiQ ∧ cn * kPhi * phiQ ≤ dMax)) ∧
    (dMax < cn * kPhi * phiQ → ¬(dn ≤ dMax)) := by
  dsimp only
  have hid : cn * (kPhi * phiQ) = cn * kPhi * phiQ := by ring
  refine ⟨hid, ?_, ?_⟩
  · rw [hid]
  · intro hgt hle
    rw [hid] at hle
    linarith

/-- Theorem 9 (Zero-SM-Background EDM Discovery Window & Real-`q` Consistency Margin):
Whenever `0 < d_CKM < d_bound`, QOU's real-`q` prediction (`θ̄_tree = 0`, pure CKM) automatically
satisfies the bound with strictly positive margin `0 < d_bound - d_CKM`, and any future detection
`d_obs > d_CKM` in `(d_CKM, d_bound)` cleanly signals BSM / complex-`q` CP violation (`d_obs - d_CKM > 0`). -/
theorem ckm_edm_safety_margin_and_bsm_discovery_window {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    (dCKM dObs dBound : R) (hPos : 0 < dCKM) (hBelow : dCKM < dBound) :
    0 < dBound - dCKM ∧
    0 < dBound ∧
    (dCKM < dObs → 0 < dObs - dCKM) := by
  refine ⟨by linarith, by linarith, ?_⟩
  intro hgt
  linarith

/-- Theorem 10 (`¹⁹⁹Hg` Nuclear Schiff-Moment Decomposition & Zero Tree-Level Atomic EDM):
For `S_Hg = a₀ g₀ + a₁ g₁ + a₂ g₂` and `d_Hg = κ_S * S_Hg`:
1. At `θ̄ = 0` (`g₀ = g₁ = g₂ = 0`), `S_Hg = 0` and `d_Hg = 0` identically.
2. Under leading `θ̄`-induced isoscalar/isovector pion-nucleon couplings
   `g₀ = c₀ m_* θ̄`, `g₁ = c₁ (m_d - m_u) θ̄`, `g₂ = 0`, the atomic EDM factors linearly as
   `d_Hg = κ_S * (a₀ c₀ m_* + a₁ c₁ (m_d - m_u)) * θ̄`. -/
theorem hg199_schiff_moment_isoscalar_isovector_factorization {R : Type*} [CommRing R]
    (kapS a0 a1 a2 c0 c1 mStar md mu thetaBar : R) :
    kapS * (a0 * 0 + a1 * 0 + a2 * 0) = 0 ∧
    kapS * (a0 * (c0 * mStar * thetaBar) + a1 * (c1 * (md - mu) * thetaBar) + a2 * 0) =
      kapS * (a0 * c0 * mStar + a1 * c1 * (md - mu)) * thetaBar := by
  exact ⟨by ring, by ring⟩

/-- Theorem 11 (Complex-`q` Phase Transfer Hierarchy — Hecke Skein `d₀/h₀ > 19/2` vs Doublet `h₀/d₀ < 2/19`):
On QOU's hyperbolic proton-pin window `1 < q₀`, `q₀ q₀⁻¹ = 1`, `17 q₀² < 21` (`h₀ = q₀ - q₀⁻¹`,
`d₀ = q₀ + q₀⁻¹`), the Hecke-skein phase transfer slope `d₀/h₀` exceeds `19/2` while the
quantum-doublet phase slope `h₀/d₀` is strictly below `2/19`, giving a cleared **`> 90×`**
squared leverage hierarchy `361 h₀² < 4 d₀²` (exact factor `(19/2)² = 361/4 = 90.25`)! -/
theorem complex_q_hecke_vs_doublet_phase_leverage_hierarchy {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    (q0 q0Inv : R) (hq1 : 1 < q0) (hInv : q0 * q0Inv = 1) (hWin : 17 * q0 ^ 2 < 21) :
    let h0 := q0 - q0Inv
    let d0 := q0 + q0Inv
    0 < h0 ∧ 0 < d0 ∧ d0 ^ 2 - h0 ^ 2 = 4 ∧
    19 * h0 < 2 * d0 ∧ 361 * h0 ^ 2 < 4 * d0 ^ 2 := by
  dsimp only
  have hq0 : 0 < q0 := by linarith
  have hq0Inv : 0 < q0Inv := pos_of_mul_pos_right (by rw [hInv]; norm_num) (le_of_lt hq0)
  have hh0 : 0 < q0 - q0Inv := by
    have hid : q0 * (q0 - q0Inv) = q0 ^ 2 - 1 := by linear_combination -hInv
    have hsq : 1 < q0 ^ 2 := by nlinarith
    exact pos_of_mul_pos_right (by linarith) (le_of_lt hq0)
  have hd0 : 0 < q0 + q0Inv := by linarith
  have hSkein : (q0 + q0Inv) ^ 2 - (q0 - q0Inv) ^ 2 = 4 := by linear_combination 4 * hInv
  have hLever : 19 * (q0 - q0Inv) < 2 * (q0 + q0Inv) := by
    have hid : q0 * (2 * (q0 + q0Inv) - 19 * (q0 - q0Inv)) = 21 - 17 * q0 ^ 2 := by
      linear_combination 21 * hInv
    have hp : 0 < q0 * (2 * (q0 + q0Inv) - 19 * (q0 - q0Inv)) := by linarith
    have hd : 0 < 2 * (q0 + q0Inv) - 19 * (q0 - q0Inv) := pos_of_mul_pos_right hp (le_of_lt hq0)
    linarith
  have hSq : 361 * (q0 - q0Inv) ^ 2 < 4 * (q0 + q0Inv) ^ 2 := by
    have h1 : 0 < 19 * (q0 - q0Inv) := by linarith
    have h2 : 0 < 2 * (q0 + q0Inv) := by linarith
    nlinarith
  exact ⟨hh0, hd0, hSkein, hLever, hSq⟩

/-- Theorem 12 (Radiative `δθ̄_CKM` Safety Margin Under Tree-Level Lock `θ̄_tree = 0`):
If `θ̄_tree = 0` and radiative CKM loop corrections obey `-ε_rad ≤ δθ̄_CKM ≤ ε_rad` with
`0 < ε_rad < θ_bound`, then the total strong-CP angle `θ̄_tot = θ̄_tree + δθ̄_CKM` lies strictly
inside `(-θ_bound, +θ_bound)` with exact margin `0 < θ_bound - ε_rad`. -/
theorem radiative_ckm_theta_bar_safety_margin {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    (thetaTree dThetaCKM epsRad thetaBound : R)
    (hTree : thetaTree = 0)
    (hLo : -epsRad ≤ dThetaCKM) (hHi : dThetaCKM ≤ epsRad)
    (hGap : epsRad < thetaBound) :
    -thetaBound < thetaTree + dThetaCKM ∧
    thetaTree + dThetaCKM < thetaBound ∧
    0 < thetaBound - epsRad := by
  rw [hTree]
  exact ⟨by linarith, by linarith, by linarith⟩

/-! ## Section 4: Conditional `§3b-cond` Bridge Class, Constructive Non-Vacuity & Master Capstone -/

/-- Conditional `§3b-cond` Stage-T2 bridge class (zero global instances — passed explicitly as a
hypothesis in downstream theorems). -/
class StrongCPRealQEDMPremise (R : Type*) [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R] where
  q0 : R
  q0Inv : R
  mu : R
  mc : R
  mt : R
  md : R
  ms : R
  mb : R
  mStar : R
  mStar2 : R
  dCKM : R
  dBound : R
  epsRad : R
  thetaBound : R
  hq1 : 1 < q0
  hInv : q0 * q0Inv = 1
  hWin : 17 * q0 ^ 2 < 21
  hmu : 0 < mu
  huc : mu < mc
  hct : mc < mt
  hmd : 0 < md
  hds : md < ms
  hsb : ms < mb
  hStar : mStar * (md * ms + mu * ms + mu * md) = mu * md * ms
  hStar2 : mStar2 * (mu + md) = mu * md
  hdCKM : 0 < dCKM
  hdGap : dCKM < dBound
  hepsPos : 0 < epsRad
  hepsGap : epsRad < thetaBound

/-- Theorem 13 (Constructive Non-Vacuity of `StrongCPRealQEDMPremise`):
In ANY commutative strictly ordered ring `R` containing `1/3`, `1/10`, and `1/11` (e.g. `ℚ`, `ℝ`),
every hypothesis of `StrongCPRealQEDMPremise R` is simultaneously satisfiable by an explicit rational
witness (`q₀ = 11/10`, `(m_u, m_c, m_t) = (1, 10, 100)`, `(m_d, m_s, m_b) = (2, 3, 50)`,
`m_* = 6/11`, `m_*2 = 2/3`). -/
theorem strong_cp_real_q_edm_premise_nonvacuous {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    (inv3 inv10 inv11 : R)
    (h3 : 3 * inv3 = 1) (h10 : 10 * inv10 = 1) (h11 : 11 * inv11 = 1) :
    Nonempty (StrongCPRealQEDMPremise R) := by
  have hi10 : 0 < inv10 := pos_of_mul_pos_right (by linarith : 0 < (10 : R) * inv10) (by norm_num)
  have h100 : (100 : R) * inv10 ^ 2 = 1 := by
    have hsq : (10 * inv10) ^ 2 = 1 := by rw [h10]; ring
    linear_combination hsq
  exact ⟨{
    q0 := 11 * inv10
    q0Inv := 10 * inv11
    mu := 1
    mc := 10
    mt := 100
    md := 2
    ms := 3
    mb := 50
    mStar := 6 * inv11
    mStar2 := 2 * inv3
    dCKM := 1
    dBound := 1000
    epsRad := 1
    thetaBound := 1000
    hq1 := by
      have h10eq : (10 : R) * inv10 = 1 := h10
      linarith
    hInv := by
      have hid : (11 * inv10) * (10 * inv11) = (10 * inv10) * (11 * inv11) := by ring
      rw [hid, h10, h11]; ring
    hWin := by
      have hid : 17 * (11 * inv10) ^ 2 = 2057 * inv10 ^ 2 := by ring
      rw [hid]
      have h21 : (21 : R) = 2100 * inv10 ^ 2 := by linear_combination -21 * h100
      rw [h21]
      have hp : 0 < inv10 ^ 2 := by positivity
      linarith
    hmu := by norm_num
    huc := by norm_num
    hct := by norm_num
    hmd := by norm_num
    hds := by norm_num
    hsb := by norm_num
    hStar := by
      have hid : 6 * inv11 * (2 * 3 + 1 * 3 + 1 * 2) = 6 * (11 * inv11) := by ring
      rw [hid, h11]; ring
    hStar2 := by
      have hid : 2 * inv3 * (1 + 2) = 2 * (3 * inv3) := by ring
      rw [hid, h3]; ring
    hdCKM := by norm_num
    hdGap := by norm_num
    hepsPos := by norm_num
    hepsGap := by norm_num
  }⟩

/-- Theorem 14 (Master Capstone — Strong-CP Real-`q` Orientation Lock & SM EDM Safety Bridge):
Unifies over ANY `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` with
`[P : StrongCPRealQEDMPremise R]`:
1. Every Hermitian `3 × 3` Yukawa texture has `Im det M = 0` (tree-level `arg det M_q = 0`),
2. Every balanced quantum integer `[n]_{q₀}` at real `q₀` has `Im [n]_{q₀} = 0` (`∀ n : ℕ`),
3. Strict 3-flavor reduced mass bounds `0 < m_* < m_u` and `m_* < m_*^{(2f)}`,
4. Strict Jarlskog commutant positivity `Δ_u Δ_d > 0` (preserving `J_CKM ≠ 0`),
5. Cleared Hecke-vs-doublet complex-`q` phase leverage hierarchy `361 h₀² < 4 d₀²`,
6. Zero tree-level `¹⁹⁹Hg` atomic EDM at `θ̄ = 0`, and
7. Strictly positive CKM-vs-bound safety margin `0 < d_bound - d_CKM` and radiative margin
   `0 < θ_bound - ε_rad`! -/
theorem strong_cp_real_q_orientation_and_edm_master_capstone {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    [P : StrongCPRealQEDMPremise R]
    (a b c kapS a0 a1 a2 : R) (z1 z2 z3 : R × R) :
    (hermitianDet3 a b c z1 z2 z3).2 = 0 ∧
    (∀ n : ℕ, (qIntC (P.q0, 0) (P.q0Inv, 0) n).2 = 0) ∧
    (0 < P.mStar ∧ P.mStar < P.mu ∧ P.mStar < P.mStar2) ∧
    0 < jarlskogMassDiscriminant P.mu P.mc P.mt P.md P.ms P.mb ∧
    361 * (P.q0 - P.q0Inv) ^ 2 < 4 * (P.q0 + P.q0Inv) ^ 2 ∧
    kapS * (a0 * 0 + a1 * 0 + a2 * 0) = 0 ∧
    0 < P.dBound - P.dCKM ∧
    0 < P.thetaBound - P.epsRad := by
  have hDet := (hermitian_yukawa_det3_real_and_zero_tree_phase a b c z1 z2 z3).2.2.1
  have hReal : ∀ n : ℕ, (qIntC (P.q0, 0) (P.q0Inv, 0) n).2 = 0 := fun n =>
    (real_q_balanced_quantum_integers_zero_imag_and_bar_even (P.q0, 0) (P.q0Inv, 0) rfl rfl n).1
  have hStar := (reduced_quark_mass_mstar_chiral_decoupling_and_bounds
    P.mu P.md P.ms P.mStar P.mStar2 1 0 P.hmd (lt_trans P.hmd P.hds) P.hStar P.hStar2).2.1 P.hmu
  have hJ := (jarlskog_mass_discriminant_positivity_and_degeneracy
    P.mu P.mc P.mt P.md P.ms P.mb).1 P.hmu P.huc P.hct P.hmd P.hds P.hsb
  have hLev := (complex_q_hecke_vs_doublet_phase_leverage_hierarchy
    P.q0 P.q0Inv P.hq1 P.hInv P.hWin).2.2.2.2
  have hHg := (hg199_schiff_moment_isoscalar_isovector_factorization
    kapS a0 a1 a2 0 0 P.mStar P.md P.mu 0).1
  have hWin := (ckm_edm_safety_margin_and_bsm_discovery_window
    P.dCKM P.dBound P.dBound P.hdCKM P.hdGap).1
  have hRad := (radiative_ckm_theta_bar_safety_margin
    0 P.epsRad P.epsRad P.thetaBound rfl (by linarith [P.hepsPos] : -P.epsRad ≤ P.epsRad)
    (le_refl P.epsRad) P.hepsGap).2.2
  exact ⟨hDet, hReal, ⟨hStar.1, hStar.2.1, hStar.2.2.1⟩, hJ, hLev, hHg, hWin, hRad⟩

/-- Bundled Stage-T2 monograph package unifying `strong_cp_real_q_orientation_and_edm_master_capstone`
with complex-`q` phase perturbation (`complex_q_phase_perturbation_exact_imag_shifts`),
hyperbolic vs unit-circle locus separation (`hyperbolic_real_q_separates_from_unit_circle_locus`),
axial `U(1)_A` rephasing invariance (`theta_bar_axial_rephasing_invariance`),
`¹⁹⁹Hg` Schiff-moment linear factorization (`hg199_schiff_moment_isoscalar_isovector_factorization`),
and cleared two-sided nEDM bound transfer (`nedm_bound_transfers_to_theta_bar_and_complex_q_phase`). -/
theorem strong_cp_real_q_orientation_and_edm_package {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    [P : StrongCPRealQEDMPremise R]
    (a b c kapS a0 a1 a2 c0 c1 thetaQCD argDetM alphaU alphaD cPhi sPhi cn kPhi phiQ dMax : R)
    (z1 z2 z3 : R × R)
    (hTrig : cPhi ^ 2 + sPhi ^ 2 = 1) :
    let q : R × R := (P.q0 * cPhi, P.q0 * sPhi)
    let qInv : R × R := (P.q0Inv * cPhi, -(P.q0Inv * sPhi))
    let h0 := P.q0 - P.q0Inv
    let d0 := P.q0 + P.q0Inv
    (hermitianDet3 a b c z1 z2 z3).2 = 0 ∧
    (∀ n : ℕ, (qIntC (P.q0, 0) (P.q0Inv, 0) n).2 = 0) ∧
    (0 < P.mStar ∧ P.mStar < P.mu ∧ P.mStar < P.mStar2) ∧
    0 < jarlskogMassDiscriminant P.mu P.mc P.mt P.md P.ms P.mb ∧
    361 * h0 ^ 2 < 4 * d0 ^ 2 ∧
    kapS * (a0 * 0 + a1 * 0 + a2 * 0) = 0 ∧
    0 < P.dBound - P.dCKM ∧
    0 < P.thetaBound - P.epsRad ∧
    (qIntC q qInv 2 = (d0 * cPhi, h0 * sPhi) ∧
      cSub q qInv = (h0 * cPhi, d0 * sPhi) ∧
      (qIntC q qInv 3).2 = 2 * d0 * h0 * cPhi * sPhi ∧
      (qIntC q qInv 4).2 = h0 * sPhi * (3 * d0 ^ 2 * cPhi ^ 2 - h0 ^ 2 * sPhi ^ 2 - 2) ∧
      (cMul q (cMul q q)).2 = P.q0 ^ 3 * sPhi * (3 * cPhi ^ 2 - sPhi ^ 2) ∧
      (∀ n : ℕ, ∃ r : R, (qIntC q qInv n).2 = r * sPhi) ∧
      ((qIntC q qInv 2).2 = 0 ↔ sPhi = 0)) ∧
    (cMul q qInv = (1, 0) ∧ cNormSq q = P.q0 ^ 2 ∧ cConj q ≠ qInv ∧ (cConj q = q ↔ sPhi = 0)) ∧
    ((thetaQCD - (alphaU + alphaD)) + (argDetM + (alphaU + alphaD)) = thetaQCD + argDetM) ∧
    (kapS * (a0 * (c0 * P.mStar * (thetaQCD + argDetM)) +
        a1 * (c1 * (P.md - P.mu) * (thetaQCD + argDetM)) + a2 * 0) =
      kapS * (a0 * c0 * P.mStar + a1 * c1 * (P.md - P.mu)) * (thetaQCD + argDetM)) ∧
    ((-dMax ≤ cn * (kPhi * phiQ) ∧ cn * (kPhi * phiQ) ≤ dMax) ↔
      (-dMax ≤ cn * kPhi * phiQ ∧ cn * kPhi * phiQ ≤ dMax)) := by
  have hCap := strong_cp_real_q_orientation_and_edm_master_capstone a b c kapS a0 a1 a2 z1 z2 z3
  have hPert := complex_q_phase_perturbation_exact_imag_shifts P.q0 P.q0Inv cPhi sPhi P.hq1 P.hInv
  have hLoc := hyperbolic_real_q_separates_from_unit_circle_locus
    P.q0 P.q0Inv cPhi sPhi P.hq1 P.hInv hTrig
  have hAx := (theta_bar_axial_rephasing_invariance thetaQCD argDetM alphaU alphaD).1
  have hHg := (hg199_schiff_moment_isoscalar_isovector_factorization
    kapS a0 a1 a2 c0 c1 P.mStar P.md P.mu (thetaQCD + argDetM)).2
  have hEdm := (nedm_bound_transfers_to_theta_bar_and_complex_q_phase cn kPhi phiQ dMax).2.1
  exact ⟨hCap.1, hCap.2.1, hCap.2.2.1, hCap.2.2.2.1, hCap.2.2.2.2.1, hCap.2.2.2.2.2.1,
    hCap.2.2.2.2.2.2.1, hCap.2.2.2.2.2.2.2, hPert, hLoc, hAx, hHg, hEdm⟩

end QOU.StandardModel.StrongCPRealQOrientationAndEDMBoundsBridge
