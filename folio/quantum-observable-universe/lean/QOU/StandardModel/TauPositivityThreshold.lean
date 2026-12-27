import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith

/-!
# Transfer-matrix positivity and the orientation of the τ word

Follow-up to the one-ordering sign-bits audit (bean `qou-pm7s`,
`docs/audits/2026-12-04-one-ordering-sign-bits.md`). Owner (Carl), 2026-12-11:
"dlex plus stability / quantum pressure → choices on lepton / sqrt?"; card answer
"Record in sign-bits audit + Lean". Nothing here adopts a convention.

The 2-dimensional irreducible representation of the Hecke algebra `H₃` (Temperley–Lieb
quotient) is written with explicit 2×2 entries over a commutative ring `R` with a unit `q`,
`q * qi = 1`:

  `σ₀ ↦ [[-qi, q], [0, q]]`,  `σ₁ ↦ [[q, 0], [qi, -qi]]`,

each with eigenvalues `q` and `-q⁻¹` (`q · Burau(t = q⁻²)`). The lepton word
`τ = σ₀⁶ σ₁⁻¹` and its mirror `σ₀⁻⁶ σ₁` then have

* determinant `-1` (`tau_det`, `mirror_det`);
* trace `∓(q⁷ − q⁵ + q³ − q + q⁻¹ − q⁻³ + q⁻⁵ − q⁻⁷)` (`tau_tr`, `mirror_tr`): mirroring is the
  bar involution `q ↔ q⁻¹` of the trace;
* **threshold** (`tau_threshold`): `−q⁵` is an eigenvalue of `τ`, i.e. `χ_τ(−q⁵) = 0`, exactly
  where `(q² − 1)(q¹² − q¹⁰ − q⁶ − q² + 1) = 0`. On the trivial irrep `τ ↦ q⁵`, so this is
  where the negative 2-dimensional eigenvalue overtakes the trivial one in size;
* **a witness at `q = 2`** (`tau_Z3_neg_at_two`, `mirror_Z3_pos_at_two`): the third
  partition function `Z₃ = [4]·(q^{±5})³ + [2]·(t³ + 3t)` (with `t` the trace and `det = −1`,
  so `tr(M³) = t³ + 3t`) is negative for `τ` and positive for its mirror.

Lean proves the threshold identity and the `n = 3` witness at `q = 2` only. Numerically (audit),
for `q > q*` the negative eigenvalue dominates and `Zₙ(τ) < 0` for large odd `n`, while `Z₃`
itself turns negative only for `q ≳ 1.4172`; the electron and the even words are blind. The pin
`q₀ ≈ 1.11` of the paper lies below `q*`. Recorded, not adopted.
-/

namespace QOU.StandardModel.TauPositivityThreshold

/-- A 2×2 array of ring elements, row-major. -/
structure M2 (R : Type*) where
  a : R
  b : R
  c : R
  d : R

variable {R : Type*} [CommRing R]

/-- Product of 2×2 arrays. -/
def mul (X Y : M2 R) : M2 R :=
  ⟨X.a * Y.a + X.b * Y.c, X.a * Y.b + X.b * Y.d, X.c * Y.a + X.d * Y.c, X.c * Y.b + X.d * Y.d⟩

/-- Trace. -/
def tr (X : M2 R) : R := X.a + X.d

/-- Determinant. -/
def det (X : M2 R) : R := X.a * X.d - X.b * X.c

variable (q qi : R)

/-- `σ₀` on the 2-dimensional irrep. -/
def s0 : M2 R := ⟨-qi, q, 0, q⟩
/-- `σ₀⁻¹`. -/
def s0inv : M2 R := ⟨-q, q, 0, qi⟩
/-- `σ₁`. -/
def s1 : M2 R := ⟨q, 0, qi, -qi⟩
/-- `σ₁⁻¹`. -/
def s1inv : M2 R := ⟨qi, 0, qi, -q⟩

/-- The τ word `σ₀⁶ σ₁⁻¹`. -/
def tau : M2 R :=
  let a := s0 q qi
  mul (mul (mul (mul (mul (mul a a) a) a) a) a) (s1inv q qi)
/-- Its mirror `σ₀⁻⁶ σ₁`. -/
def mirror : M2 R :=
  let a := s0inv q qi
  mul (mul (mul (mul (mul (mul a a) a) a) a) a) (s1 q qi)

/-- The trace of `τ` as a Laurent polynomial in `q`. -/
def tauTr : R := -(q ^ 7 - q ^ 5 + q ^ 3 - q + qi - qi ^ 3 + qi ^ 5 - qi ^ 7)

/-- The inverses are inverses. -/
theorem s0_mul_inv (hq : q * qi = 1) : mul (s0 q qi) (s0inv q qi) = ⟨1, 0, 0, 1⟩ := by
  simp only [mul, s0, s0inv, M2.mk.injEq]
  refine ⟨?_, ?_, ?_, ?_⟩ <;> first | ring1 | linear_combination hq

theorem s1_mul_inv (hq : q * qi = 1) : mul (s1 q qi) (s1inv q qi) = ⟨1, 0, 0, 1⟩ := by
  simp only [mul, s1, s1inv, M2.mk.injEq]
  refine ⟨?_, ?_, ?_, ?_⟩ <;> first | ring1 | linear_combination hq

theorem tau_det (hq : q * qi = 1) : det (tau q qi) = -1 := by
  simp only [det, tau, mul, s0, s1inv]
  linear_combination (-q ^ 6 * qi ^ 6 - q ^ 5 * qi ^ 5 - q ^ 4 * qi ^ 4 - q ^ 3 * qi ^ 3
    - q ^ 2 * qi ^ 2 - q * qi - 1) * hq

theorem tau_tr (hq : q * qi = 1) : tr (tau q qi) = tauTr q qi := by
  simp only [tr, tau, tauTr, mul, s0, s1inv]
  linear_combination (q ^ 5 - q ^ 4 * qi + q ^ 3 * qi ^ 2 - q ^ 3 - q ^ 2 * qi ^ 3 + q ^ 2 * qi
    + q * qi ^ 4 - q * qi ^ 2 + q - qi ^ 5 + qi ^ 3 - qi) * hq

/-- **Threshold**: `q² · χ_τ(−q⁵) = −(q² − 1)(q¹² − q¹⁰ − q⁶ − q² + 1)`, where
`χ_τ(λ) = λ² − tr(τ) λ + det(τ)`. -/
theorem tau_threshold (hq : q * qi = 1) :
    q ^ 2 * ((-q ^ 5) ^ 2 - tr (tau q qi) * (-q ^ 5) + det (tau q qi)) =
      -((q ^ 2 - 1) * (q ^ 12 - q ^ 10 - q ^ 6 - q ^ 2 + 1)) := by
  rw [tau_tr q qi hq, tau_det q qi hq, tauTr]
  linear_combination (q ^ 6 * qi ^ 6 - q ^ 6 * qi ^ 4 + q ^ 6 * qi ^ 2 - q ^ 6
    + q ^ 5 * qi ^ 5 - q ^ 5 * qi ^ 3 + q ^ 5 * qi + q ^ 4 * qi ^ 4 - q ^ 4 * qi ^ 2 + q ^ 4
    + q ^ 3 * qi ^ 3 - q ^ 3 * qi + q ^ 2 * qi ^ 2 - q ^ 2 + q * qi + 1) * hq

/-- The palindromic threshold polynomial in `y = q² + q⁻²`:
`q¹² − q¹⁰ − q⁶ − q² + 1 = q⁶ (y³ − y² − 3y + 1)`. -/
theorem threshold_palindromic (hq : q * qi = 1) :
    q ^ 12 - q ^ 10 - q ^ 6 - q ^ 2 + 1 =
      q ^ 6 * ((q ^ 2 + qi ^ 2) ^ 3 - (q ^ 2 + qi ^ 2) ^ 2 - 3 * (q ^ 2 + qi ^ 2) + 1) := by
  have h2 : q ^ 2 * qi ^ 2 = 1 := by rw [← mul_pow, hq, one_pow]
  linear_combination (-3 * q ^ 8 - 3 * q ^ 6 * qi ^ 2 + 2 * q ^ 6 - q ^ 4 * qi ^ 4
    + q ^ 4 * qi ^ 2 - q ^ 2 * qi ^ 2 + q ^ 2 - 1) * h2

theorem mirror_det (hq : q * qi = 1) : det (mirror q qi) = -1 := by
  simp only [det, mirror, mul, s0inv, s1]
  linear_combination (-q ^ 6 * qi ^ 6 - q ^ 5 * qi ^ 5 - q ^ 4 * qi ^ 4 - q ^ 3 * qi ^ 3
    - q ^ 2 * qi ^ 2 - q * qi - 1) * hq

/-- The mirror's trace is the bar image `q ↔ qi` of `tr τ`. -/
theorem mirror_tr (hq : q * qi = 1) : tr (mirror q qi) = tauTr qi q := by
  simp only [tr, mirror, tauTr, mul, s0inv, s1]
  linear_combination (qi ^ 5 - qi ^ 4 * q + qi ^ 3 * q ^ 2 - qi ^ 3 - qi ^ 2 * q ^ 3 + qi ^ 2 * q
    + qi * q ^ 4 - qi * q ^ 2 + qi - q ^ 5 + q ^ 3 - q) * hq

/-- `Z₃` for a word with trivial-irrep value `e`, 2-dimensional trace `t` and determinant `−1`,
weights `[4]` and `[2]`. -/
def Z3 (q4 q2 e t : ℚ) : ℚ := q4 * e ^ 3 + q2 * (t ^ 3 + 3 * t)

/-- **Witness at `q = 2`**: `τ` violates positivity at `n = 3`. Here `[4] = 85/8`, `[2] = 5/2`,
`τ ↦ 2⁵` on the trivial irrep and `tr τ = −13107/128`. -/
theorem tau_Z3_neg_at_two :
    tr (tau (2 : ℚ) (1 / 2)) = -13107 / 128 ∧
      Z3 (85 / 8) (5 / 2) (2 ^ 5) (-13107 / 128) < 0 := by
  refine ⟨?_, ?_⟩
  · simp only [tr, tau, mul, s0, s1inv]; norm_num
  · norm_num [Z3]

/-- …and its mirror does not (`σ₀⁻⁶σ₁ ↦ 2⁻⁵` on the trivial irrep, `tr = 13107/128`). -/
theorem mirror_Z3_pos_at_two :
    tr (mirror (2 : ℚ) (1 / 2)) = 13107 / 128 ∧
      0 < Z3 (85 / 8) (5 / 2) ((1 / 2) ^ 5) (13107 / 128) := by
  refine ⟨?_, ?_⟩
  · simp only [tr, mirror, mul, s0inv, s1]; norm_num
  · norm_num [Z3]


/-! ## β decay as a binary observation (owner card 2026-12-11)

The neutron–proton Markov trace difference of the Habiro ladder bridge
(`docs/audits/2026-06-01-habiro-ladder-bridge.md`) is `Δtr_M = tr_n − tr_p` with
`4q²(q+1)·Δtr_M = N(√q)`, `N(s) = −2s⁹ + 4s⁵ − 2s − s¹⁰ − s⁸ − 2s⁶ + 2s⁴ + s² + 1`.
`N(s) = −(s² − 1)·P(s)` with `P > 0` for `s > 0`, so the sign of `Δtr_M` is `sign(1 − q)`.

The trace-to-mass map `f` is open; only its direction matters here, carried as `ε = ±1`
(`ε = 1`: mass increases with the trace). The observation "the free neutron β-decays" needs
`m_n − m_p > m_e > 0`. **Model assumption:** the nucleon masses depend on the trace alone through a
strictly monotone `f` (no separate electromagnetic term), so `sign(m_n − m_p) = ε · sign(Δtr_M)`;
under it, decay implies `0 < ε · N(√q)`. That yes/no fact then fixes the side of `1` on which `q`
lies (`side_of_one_of_decay`). No measured value enters. -/

section BetaDecay

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- The numerator `N(s)` of `4q²(q+1)·Δtr_M`, `s = √q`. -/
def deltaNum (s : K) : K :=
  -2 * s ^ 9 + 4 * s ^ 5 - 2 * s - s ^ 10 - s ^ 8 - 2 * s ^ 6 + 2 * s ^ 4 + s ^ 2 + 1

/-- The octic cofactor. -/
def octic (s : K) : K :=
  s ^ 8 + 2 * s ^ 7 + 2 * s ^ 6 + 2 * s ^ 5 + 4 * s ^ 4 - 2 * s ^ 3 + 2 * s ^ 2 - 2 * s + 1

omit [LinearOrder K] [IsStrictOrderedRing K] in
theorem deltaNum_factor (s : K) : deltaNum s = -((s ^ 2 - 1) * octic s) := by
  unfold deltaNum octic; ring

/-- The octic is positive for `s > 0`: the high-degree terms are positive, and
`4·(4s⁴ − 2s³ + 2s² − 2s + 1) = (4s² − s)² + (7s² − 8s + 4)` with `7(7s² − 8s + 4) = (7s − 4)² + 12`. -/
theorem octic_pos {s : K} (hs : 0 < s) : 0 < octic s := by
  unfold octic
  have h1 : 0 ≤ (4 * s ^ 2 - s) ^ 2 := sq_nonneg _
  have h2 : 0 ≤ (7 * s - 4) ^ 2 := sq_nonneg _
  have h3 : 0 < s ^ 8 + 2 * s ^ 7 + 2 * s ^ 6 + 2 * s ^ 5 := by positivity
  nlinarith [h1, h2, h3]

/-- **The sign of the trace difference is the side of `1`**: for `s = √q > 0`,
`N(s) > 0 ↔ s < 1` and `N(s) < 0 ↔ 1 < s`. -/
theorem deltaNum_pos_iff {s : K} (hs : 0 < s) : 0 < deltaNum s ↔ s < 1 := by
  rw [deltaNum_factor]
  have hP := octic_pos hs
  constructor
  · intro h
    by_contra h'
    have : 0 ≤ s ^ 2 - 1 := by nlinarith
    nlinarith [mul_nonneg this hP.le]
  · intro h
    have : s ^ 2 - 1 < 0 := by nlinarith
    nlinarith [mul_pos_of_neg_of_neg this (neg_neg_of_pos hP)]

theorem deltaNum_neg_iff {s : K} (hs : 0 < s) : deltaNum s < 0 ↔ 1 < s := by
  rw [deltaNum_factor]
  have hP := octic_pos hs
  constructor
  · intro h
    by_contra h'
    have : s ^ 2 - 1 ≤ 0 := by nlinarith
    nlinarith [mul_nonpos_of_nonpos_of_nonneg this hP.le]
  · intro h
    have : 0 < s ^ 2 - 1 := by nlinarith
    nlinarith [mul_pos this hP]

/-- **Named hypothesis: the free neutron β-decays**, read through a trace-to-mass map of
direction `ε = ±1` under the model assumption above (`decays` is `sign(m_n − m_p) > 0`
transported to the trace). A yes/no observation, not a measured value. -/
structure NeutronBetaDecays (s ε : K) : Prop where
  direction : ε = 1 ∨ ε = -1
  decays : 0 < ε * deltaNum s

/-- **Conditional theorem**: if the neutron β-decays, then `q = s²` lies above `1` when mass
decreases with the trace (`ε = −1`), and below `1` when it increases (`ε = 1`). -/
theorem side_of_one_of_decay {s ε : K} (hs : 0 < s) (h : NeutronBetaDecays s ε) :
    (ε = -1 → 1 < s ^ 2) ∧ (ε = 1 → s ^ 2 < 1) := by
  refine ⟨fun he => ?_, fun he => ?_⟩
  · have hneg : deltaNum s < 0 := by
      have := h.decays; rw [he] at this; linarith
    have := (deltaNum_neg_iff hs).1 hneg; nlinarith
  · have hpos : 0 < deltaNum s := by
      have := h.decays; rw [he, one_mul] at this; exact this
    have := (deltaNum_pos_iff hs).1 hpos; nlinarith

/-- **A separate electromagnetic term of known sign does not change the conclusion.** Write
the mass split as `m_n − m_p = c·(ε·N(s)) + e` with a positive scale `c` and an
electromagnetic part `e ≤ 0` (the neutron–proton Coulomb difference is non-positive: the
charge differences of `udd` minus `uud` are all negative). If the split is positive, the
trace part alone is positive, so the named hypothesis holds. -/
theorem neutronBetaDecays_of_split_with_em {s ε c e : K} (hε : ε = 1 ∨ ε = -1)
    (hc : 0 < c) (he : e ≤ 0) (h : 0 < c * (ε * deltaNum s) + e) :
    NeutronBetaDecays s ε := by
  refine ⟨hε, ?_⟩
  by_contra hn
  push_neg at hn
  nlinarith [mul_nonpos_of_nonneg_of_nonpos hc.le hn]

end BetaDecay

end QOU.StandardModel.TauPositivityThreshold
