import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Linarith

/-!
# One- and two-loop strong beta coefficients from the colour group data

For `SU(N)` with `n_f` Dirac fermions in the fundamental, the Casimirs are
`C_A = N`, `C_F = (N² − 1)/(2N)`, `T_F = 1/2`, and the first two coefficients of
`d(1/α)/d ln μ` (in units of `1/(2π)` and `1/(8π²)`) are

  `b₀ = (11/3) C_A − (4/3) T_F n_f`,
  `b₁ = (34/3) C_A² − 4 C_F T_F n_f − (20/3) C_A T_F n_f`.

Ring-first (§7c): we clear denominators and state everything over a commutative ring
with the Casimirs as hypotheses `CA = N`, `2N·CF = N² − 1`, `2·TF = 1`. The general formulas
are cited, not derived from braid relations here.

-- Ref: [grosswilczek1973] https://doi.org/10.1103/PhysRevLett.30.1343
-- Ref: [caswell1974] https://doi.org/10.1103/PhysRevLett.33.244

What is new is the evaluation on the corpus data:

* colour `N = 3` is the complex-type colour triple (prop. `color-su3-from-g2`);
* `n_f = 6` is two quark flavours per generation times three generations; the generation count
  is conditional on H1–H4 (`annulus-index-generation-count`, an identification).

On that data `b₀ = 7` and `b₁ = 26`. Both are positive, so the flow has no two-loop
infrared fixed point. The Banks–Zaks window `b₀ > 0 > b₁` at `N = 3` is `9 ≤ n_f ≤ 16`, and
`n_f = 6` lies below it. No measured value enters.
-/

namespace QOU.StandardModel.StrongBetaCoefficients

/-- `3·b₀` for `SU(N)` with `n_f` fundamental Dirac fermions. -/
def b0x3 {R : Type*} [CommRing R] (N nf : R) : R := 11 * N - 2 * nf

/-- `3N·b₁` for `SU(N)` with `n_f` fundamental Dirac fermions. -/
def b1x3N {R : Type*} [CommRing R] (N nf : R) : R :=
  34 * N ^ 3 - 3 * (N ^ 2 - 1) * nf - 10 * N ^ 2 * nf

/-- `b0x3` is `3·((11/3)C_A − (4/3)T_F n_f)`, written without fractions. -/
theorem b0x3_casimir {R : Type*} [CommRing R] (N nf CA TF : R)
    (hCA : CA = N) (hTF : 2 * TF = 1) :
    b0x3 N nf = 11 * CA - 4 * TF * nf := by
  unfold b0x3
  have : 4 * TF * nf = 2 * nf * (2 * TF) := by ring
  rw [this, hTF, hCA]; ring

/-- `b1x3N` is `3N·b₁` with the Casimirs `CA = N`, `2N·CF = N² − 1`, `2·TF = 1`. -/
theorem b1x3N_casimir {R : Type*} [CommRing R] (N nf CA CF TF : R)
    (hCA : CA = N) (hCF : 2 * N * CF = N ^ 2 - 1) (hTF : 2 * TF = 1) :
    b1x3N N nf = 34 * N * CA ^ 2 - 12 * N * CF * TF * nf - 20 * N * CA * TF * nf := by
  unfold b1x3N
  have e1 : 12 * N * CF * TF * nf = 3 * nf * (2 * N * CF) * (2 * TF) := by ring
  have e2 : 20 * N * CA * TF * nf = 10 * N * CA * nf * (2 * TF) := by ring
  rw [e1, e2, hCF, hTF, hCA]; ring

/-- On the corpus data `N = 3`, `n_f = 6`: `b₀ = 7` (`3b₀ = 21`). -/
theorem b0_corpus : b0x3 (3 : ℤ) 6 = 3 * 7 := by norm_num [b0x3]

/-- On the corpus data `N = 3`, `n_f = 6`: `b₁ = 26` (`9b₁ = 234`). -/
theorem b1_corpus : b1x3N (3 : ℤ) 6 = 9 * 26 := by norm_num [b1x3N]

/-- Asymptotic freedom at `N = 3`: `b₀ > 0` iff `n_f ≤ 16`. -/
theorem af_iff (nf : ℤ) (h0 : 0 ≤ nf) : 0 < b0x3 (3 : ℤ) nf ↔ nf ≤ 16 := by
  unfold b0x3; constructor <;> intro h <;> omega

/-- The two-loop coefficient at `N = 3` is negative iff `n_f ≥ 9`. -/
theorem b1_neg_iff (nf : ℤ) : b1x3N (3 : ℤ) nf < 0 ↔ 9 ≤ nf := by
  unfold b1x3N; constructor <;> intro h <;> norm_num at h ⊢ <;> omega

/-- Three generations (`n_f = 6`) lie below the Banks–Zaks window: both coefficients are
positive, so there is no two-loop infrared fixed point. -/
theorem corpus_below_conformal_window :
    0 < b0x3 (3 : ℤ) 6 ∧ 0 < b1x3N (3 : ℤ) 6 := by
  norm_num [b0x3, b1x3N]

end QOU.StandardModel.StrongBetaCoefficients
