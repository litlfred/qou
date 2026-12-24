import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Algebra.Group.Units.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

set_option autoImplicit false

/-!
# The Ohtsuki sum of `5₂` over an abstract horn unit

**Algebraic part of `FiveTwoHornSplit`, generalised** (archimedean rewrite, owner ruling
2026-12-06, issue #12311). Everything here is over a commutative ring `K` with a square root of
`−1` (`I`), a *unit* `w : Kˣ` standing for `e^{iπ/(2N)}` and a factor sequence `s` standing for
`2 sin(jπ/N)`. There are no inverses of non-units and no field tactic: the relation is stated
multiplied out. The only analytic input is the per-factor identity

    `hfac : 1 − (w⁴)^j = −I · s j · w^(2j)`        (`1 − e^{2iφ} = −i·2 sin φ·e^{iφ}`),

which `FiveTwoHornSplit` supplies once, for `Complex.exp`, and which is a hypothesis here.
Signatures (for restating the `FiveTwoInner*` theorems over the same abstraction):

* `qPochG w n = ∏_{j=1}^n (1 − (w⁴)^j)` (`w : K`), `sp s n = ∏_{j=1}^n s j`;
* `hornPhaseG I w n = (−I)^n · w^(n(n+1))`;
* `ohtsukiNumG N w i j = N² · w⁴ · ((w⁴)⁻¹)^(ij)` (`w : Kˣ`), `ohtsukiPhaseG I w i j`;
* `qPochG_polar`, `ohtsukiTermG_eq`: `Num · (S_i S_j²) = Phase · N² · ((ζ;ζ)_i (ζ;ζ)_j²)`,
  i.e. term `= Num/((ζ;ζ)_i(ζ;ζ)_j²)` equals phase × amplitude `N²/(S_i S_j²)`.
-/

namespace QOU.Core.FiveTwoHornGeneric

open Finset

variable {K : Type*} [CommRing K]

/-- `(ζ;ζ)_n` for `ζ = w⁴`. -/
def qPochG (w : K) (n : ℕ) : K := ∏ j ∈ Icc 1 n, (1 - (w ^ 4) ^ j)

/-- The horn product `∏_{j ≤ n} s j`. -/
def sp (s : ℕ → K) (n : ℕ) : K := ∏ j ∈ Icc 1 n, s j

/-- The unit phase `(−I)^n · w^(n(n+1))`. -/
def hornPhaseG (I w : K) (n : ℕ) : K := (-I) ^ n * w ^ (n * (n + 1))

/-- The phase exponent `Φ(i,j) = 4 − 4ij − i(i+1) − 2j(j+1)`. -/
def ohtsukiExponentG (i j : ℕ) : ℤ :=
  4 - 4 * (i : ℤ) * j - (i : ℤ) * (i + 1) - 2 * (j : ℤ) * (j + 1)

/-- `i^{i+2j} · w^{Φ(i,j)}`. -/
def ohtsukiPhaseG (I : K) (w : Kˣ) (i j : ℕ) : K := I ^ (i + 2 * j) * ((w ^ ohtsukiExponentG i j : Kˣ) : K)

/-- The numerator `N² ζ ζ^{−ij}` of the Ohtsuki term, `ζ = w⁴`. -/
def ohtsukiNumG (N : K) (w : Kˣ) (i j : ℕ) : K :=
  N ^ 2 * (w : K) ^ 4 * (((w ^ 4)⁻¹ : Kˣ) : K) ^ (i * j)

/-- **Polar form of the `q`-Pochhammer symbol**, from the per-factor identity. -/
theorem qPochG_polar (I w : K) (s : ℕ → K)
    (hfac : ∀ j : ℕ, 1 - (w ^ 4) ^ j = -I * s j * w ^ (2 * j)) (n : ℕ) :
    qPochG w n = hornPhaseG I w n * sp s n := by
  induction n with
  | zero => simp [qPochG, hornPhaseG, sp]
  | succ n ih =>
    have hq : qPochG w (n + 1) = qPochG w n * (1 - (w ^ 4) ^ (n + 1)) := by
      unfold qPochG; rw [Finset.prod_Icc_succ_top (by omega)]
    have hs : sp s (n + 1) = sp s n * s (n + 1) := by
      unfold sp; rw [Finset.prod_Icc_succ_top (by omega)]
    have hp : hornPhaseG I w (n + 1) = hornPhaseG I w n * (-I * w ^ (2 * (n + 1))) := by
      unfold hornPhaseG
      rw [show (n + 1) * (n + 1 + 1) = n * (n + 1) + 2 * (n + 1) by ring, pow_add, pow_succ]
      ring
    rw [hq, ih, hfac, hs, hp]; ring

/-- **Term = phase × amplitude, multiplied out.** -/
theorem ohtsukiTermG_eq (N I : K) (w : Kˣ) (s : ℕ → K) (hI : I * I = -1)
    (hfac : ∀ j : ℕ, 1 - ((w : K) ^ 4) ^ j = -I * s j * (w : K) ^ (2 * j)) (i j : ℕ) :
    ohtsukiNumG N w i j * (sp s i * sp s j ^ 2)
      = ohtsukiPhaseG I w i j * N ^ 2 * (qPochG (w : K) i * qPochG (w : K) j ^ 2) := by
  have key : w ^ ohtsukiExponentG i j * w ^ (i * (i + 1)) * (w ^ (j * (j + 1))) ^ 2
      = w ^ 4 * ((w ^ 4)⁻¹) ^ (i * j) := by
    simp only [← zpow_natCast, ← zpow_mul, inv_zpow, ← zpow_neg, ← zpow_add]
    congr 1; unfold ohtsukiExponentG; push_cast; ring
  have key' := congrArg Units.val key
  simp only [Units.val_mul, Units.val_pow_eq_pow_val] at key'
  have hI' : I ^ (i + 2 * j) * ((-I) ^ i * ((-I) ^ j) ^ 2) = 1 := by
    have h1 : -I * I = 1 := by rw [neg_mul, hI]; ring
    calc I ^ (i + 2 * j) * ((-I) ^ i * ((-I) ^ j) ^ 2)
        = (-I * I) ^ i * (-I * I) ^ (2 * j) := by
          rw [mul_pow, mul_pow, pow_add]; ring
      _ = 1 := by rw [h1]; simp
  rw [qPochG_polar I (w : K) s hfac, qPochG_polar I (w : K) s hfac]
  unfold ohtsukiNumG ohtsukiPhaseG hornPhaseG
  linear_combination (-(N ^ 2 * sp s i * sp s j ^ 2)) * key'
    + (-(N ^ 2 * sp s i * sp s j ^ 2 * ((w ^ ohtsukiExponentG i j : Kˣ) : K)
        * (w : K) ^ (i * (i + 1)) * ((w : K) ^ (j * (j + 1))) ^ 2)) * hI'

end QOU.Core.FiveTwoHornGeneric
