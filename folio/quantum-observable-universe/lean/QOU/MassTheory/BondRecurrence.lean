import Mathlib.Algebra.Algebra.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Tactic

/-!
# The bond recurrence for bonded nucleon pairs `(3,3,m)`

Audit `docs/audits/2026-11-28-nucleon-threshold-and-pair-window.md` §4c. The bond word `B`
(two vertices across the strand boundary) satisfies the cubic

    (B − 1)(B² + (2 + x)B + 1) = 0,     x = h²,

on every irreducible representation of `H₅`. That was checked to 300 digits at four values of
`q` (probe `nucleon_pair_edge_exact_probe.py`) and is **not** proved here: it enters as the named
hypothesis `BondCubic`.

From it, in any `ℝ`-algebra:

* `bond_trace_recurrence`: every linear functional `φ` (a character, for instance) satisfies
  `φ(P·B^{m+3}) = −(1+x)·φ(P·B^{m+2}) + (1+x)·φ(P·B^{m+1}) + φ(P·B^m)` for all `m`.
* `bond_roots`: the two non-unit roots `μ, ν` of `t² + (2+x)t + 1` satisfy `μν = 1`, and for
  `x > 0` they are real with `μ < −1 < ν < 0`. So `μ^m` alternates in sign and grows, which is
  the odd/even split of the pair edges.
* `even_limit_root`: the cubic `6x³ + 8x² − x − 4`, whose root is the large-`m` even-pair edge,
  has a root in `(0.627, 0.628)`, below the `m = 2` edge `(√19 − 3)/2`.
-/

namespace QOU.Mass.BondRecurrence

/-- The bond cubic, `(B − 1)(B² + (2+x)B + 1) = 0`, in expanded form. A hypothesis, not a theorem. -/
def BondCubic {A : Type*} [Ring A] [Algebra ℝ A] (x : ℝ) (B : A) : Prop :=
  B ^ 3 = -(1 + x) • B ^ 2 + (1 + x) • B + 1

theorem bond_pow_recurrence {A : Type*} [Ring A] [Algebra ℝ A] {x : ℝ} {B : A}
    (hB : BondCubic x B) (m : ℕ) :
    B ^ (m + 3) = -(1 + x) • B ^ (m + 2) + (1 + x) • B ^ (m + 1) + B ^ m := by
  have : B ^ (m + 3) = B ^ m * B ^ 3 := by rw [pow_add]
  rw [this, hB, mul_add, mul_add, mul_smul_comm, mul_smul_comm, mul_one, ← pow_add,
    ← pow_succ]

/-- The recurrence for any linear functional of `P·B^m` (a character of the pair word). -/
theorem bond_trace_recurrence {A : Type*} [Ring A] [Algebra ℝ A] {x : ℝ} {B : A}
    (hB : BondCubic x B) (φ : A →ₗ[ℝ] ℝ) (P : A) (m : ℕ) :
    φ (P * B ^ (m + 3)) = -(1 + x) * φ (P * B ^ (m + 2)) + (1 + x) * φ (P * B ^ (m + 1)) +
      φ (P * B ^ m) := by
  rw [bond_pow_recurrence hB m, mul_add, mul_add, mul_smul_comm, mul_smul_comm, map_add,
    map_add, map_smul, map_smul, smul_eq_mul, smul_eq_mul]

/-- The non-unit roots: `μ = (−(2+x) − √(x(x+4)))/2`, `ν = (−(2+x) + √(x(x+4)))/2`. -/
theorem bond_roots {x : ℝ} (hx : 0 < x) :
    let r := Real.sqrt (x * (x + 4))
    let μ := (-(2 + x) - r) / 2
    let ν := (-(2 + x) + r) / 2
    μ ^ 2 + (2 + x) * μ + 1 = 0 ∧ ν ^ 2 + (2 + x) * ν + 1 = 0 ∧ μ * ν = 1 ∧
      μ < -1 ∧ -1 < ν ∧ ν < 0 := by
  intro r μ ν
  have hr0 : 0 ≤ x * (x + 4) := by positivity
  have hr2 : r ^ 2 = x * (x + 4) := Real.sq_sqrt hr0
  have hr : 0 ≤ r := Real.sqrt_nonneg _
  have hrx : x < r := by nlinarith
  have hr2x : r < 2 + x := by nlinarith
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp only [μ, ν] <;> nlinarith

/-- The large-`m` even edge: `6x³ + 8x² − x − 4` changes sign on `(0.627, 0.628)`. -/
theorem even_limit_root :
    6 * (0.627 : ℝ) ^ 3 + 8 * 0.627 ^ 2 - 0.627 - 4 < 0 ∧
      0 < 6 * (0.628 : ℝ) ^ 3 + 8 * 0.628 ^ 2 - 0.628 - 4 := by
  norm_num

/-- ... and that interval lies below the `m = 2` edge `(√19 − 3)/2 ≈ 0.6794`. -/
theorem even_limit_below_pair_edge : (0.628 : ℝ) < (Real.sqrt 19 - 3) / 2 := by
  have h := Real.sq_sqrt (show (0 : ℝ) ≤ 19 by norm_num)
  have hs := Real.sqrt_nonneg 19
  nlinarith [sq_nonneg (Real.sqrt 19 - 4.256)]

end QOU.Mass.BondRecurrence
