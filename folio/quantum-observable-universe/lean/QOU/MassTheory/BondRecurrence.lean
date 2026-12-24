import Mathlib.Tactic.LinearCombination
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The bond recurrence for bonded nucleon pairs `(3,3,m)` — `[CommRing R]` & Ordered-Field Layer

Audit `docs/audits/2026-11-28-nucleon-threshold-and-pair-window.md` §4c (`0` `ℝ`/`ℂ` imports,
`0` `Real.sqrt`, `0 sorry`):

* `BondCubic`, `bond_pow_recurrence`, `bond_trace_recurrence`: over **any commutative ring `R`**
  and `R`-algebra `A`, `(B - 1)(B² + (2 + x)B + 1) = 0` drives the three-term trace recurrence
  `φ(P · B^{m+3}) = -(1 + x) φ(P · B^{m+2}) + (1 + x) φ(P · B^{m+1}) + φ(P · B^m)`.
* `bond_roots_of_sq`: over any strict ordered field `K`, for any `r ≥ 0` with `r² = x(x + 4)`
  (`0 < x`), `μ = (-(2+x) - r)/2` and `ν = (-(2+x) + r)/2` satisfy `μ < -1 < ν < 0` and `μ ν = 1`.
* `even_limit_root` & `even_limit_below_pair_edge_of_sq`: rational root enclosure `(0.627, 0.628)`
  of `6x³ + 8x² - x - 4` and comparison `(0.628 : K) < (s - 3) / 2` for `s ≥ 0, s² = 19`.

The `Real.sqrt` specializations live behind `QOU/Transcendental/MassTheory/BondRecurrenceReal.lean`.
-/

namespace QOU.Mass.BondRecurrence

/-- The bond cubic `(B − 1)(B² + (2+x)B + 1) = 0`, in expanded form, over any `[CommRing R]` and
`R`-algebra `A`. -/
def BondCubic {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A] (x : R) (B : A) : Prop :=
  B ^ 3 = -(1 + x) • B ^ 2 + (1 + x) • B + 1

theorem bond_pow_recurrence {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]
    {x : R} {B : A} (hB : BondCubic x B) (m : ℕ) :
    B ^ (m + 3) = -(1 + x) • B ^ (m + 2) + (1 + x) • B ^ (m + 1) + B ^ m := by
  have : B ^ (m + 3) = B ^ m * B ^ 3 := by rw [pow_add]
  rw [this, hB, mul_add, mul_add, mul_smul_comm, mul_smul_comm, mul_one, ← pow_add,
    ← pow_succ]

/-- The recurrence for any `R`-linear functional of `P · B^m` over any `[CommRing R]`. -/
theorem bond_trace_recurrence {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]
    {x : R} {B : A} (hB : BondCubic x B) (φ : A →ₗ[R] R) (P : A) (m : ℕ) :
    φ (P * B ^ (m + 3)) = -(1 + x) * φ (P * B ^ (m + 2)) + (1 + x) * φ (P * B ^ (m + 1)) +
      φ (P * B ^ m) := by
  rw [bond_pow_recurrence hB m, mul_add, mul_add, mul_smul_comm, mul_smul_comm, map_add,
    map_add, map_smul, map_smul, smul_eq_mul, smul_eq_mul]

/-- Over any strict ordered commutative ring `K`, given `r ≥ 0` with `r² = x(x + 4)` (`0 < x`), the
non-unit roots `μ`, `ν` with `2μ = -(2+x) - r` and `2ν = -(2+x) + r` satisfy `μ < -1 < ν < 0` and
`μ ν = 1`. (Over a field, `μ = (-(2+x) - r)/2`, `ν = (-(2+x) + r)/2`.) -/
theorem bond_roots_of_sq {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    {x r μ ν : K} (hx : 0 < x) (hr : 0 ≤ r) (hr2 : r ^ 2 = x * (x + 4))
    (hμ : 2 * μ = -(2 + x) - r) (hν : 2 * ν = -(2 + x) + r) :
    μ ^ 2 + (2 + x) * μ + 1 = 0 ∧ ν ^ 2 + (2 + x) * ν + 1 = 0 ∧ μ * ν = 1 ∧
      μ < -1 ∧ -1 < ν ∧ ν < 0 := by
  have hrx : x < r := by nlinarith
  have hr2x : r < 2 + x := by nlinarith
  have h4 : (4 : K) ≠ 0 := by norm_num
  have cancel4 : ∀ a b : K, 4 * a = 4 * b → a = b := fun a b h => mul_left_cancel₀ h4 h
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · exact cancel4 _ _ (by linear_combination (2 * μ + 2 + x - r) * hμ + hr2)
  · exact cancel4 _ _ (by linear_combination (2 * ν + 2 + x + r) * hν + hr2)
  · exact cancel4 _ _ (by linear_combination (2 * ν) * hμ + (-(2 + x) - r) * hν - hr2)
  · nlinarith
  · nlinarith
  · nlinarith

/-- The large-`m` even edge `6x³ + 8x² − x − 4` changes sign on `(627/1000, 628/1000)`, in the
homogenised form `6a³ + 8a²b − ab² − 4b³` at `(a, b) = (627, 1000)` and `(628, 1000)`, over any
strict ordered commutative ring `K` (over a field, divide by `b³ > 0`). -/
theorem even_limit_root {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] :
    6 * (627 : K) ^ 3 + 8 * (627 : K) ^ 2 * 1000 - (627 : K) * 1000 ^ 2 - 4 * 1000 ^ 3 < 0 ∧
      0 < 6 * (628 : K) ^ 3 + 8 * (628 : K) ^ 2 * 1000 - (628 : K) * 1000 ^ 2 - 4 * 1000 ^ 3 := by
  norm_num

/-- For any `s ≥ 0` with `s² = 19` in a strict ordered commutative ring `K`,
`2 · 628 < 1000 · (s − 3)` (over a field: `628/1000 < (s − 3)/2`). -/
theorem even_limit_below_pair_edge_of_sq {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K] {s : K} (hs : 0 ≤ s) (hs2 : s ^ 2 = 19) :
    2 * 628 < 1000 * (s - 3) := by
  nlinarith [sq_nonneg (1000 * s - 4256)]

end QOU.Mass.BondRecurrence
