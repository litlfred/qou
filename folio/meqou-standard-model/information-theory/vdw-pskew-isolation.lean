import Mathlib.Algebra.Ring.Basic
import Mathlib.Tactic.Ring
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.Complex.Trigonometric
import Mathlib.Tactic.Module
import Mathlib.Tactic.LinearCombination


/-!
# QOU.VdwPskew — van der Waals is the bar-odd (sinh / P_skew) channel

The Hopf link `σ₁² = q²·e₊ + q⁻²·e₋`
([`prop:hopf-link-symmetric-decomposition`](hopf-link-symmetric-decomposition.md))
splits under the **bar involution** `q ↦ q⁻¹` (the swap `q ↔ qi` of the formal
inverse `qi`) into a bar-even and a bar-odd part. Writing the (un-normalised)
bar coefficients `Ce = q² + qi²` (`= 2cosh 2λ`, `λ = ln q`) and
`Co = q² − qi²` (`= 2sinh 2λ`):

  `2·(q²·a + qi²·b) = Ce·(a+b) + Co·(a−b)`.

For the Wedderburn idempotents `a = e₊`, `b = e₋` (so `a+b = 1`,
[`van-der-waals-hopf-channel`](van-der-waals-hopf-channel.md)), this is

  `2·σ₁² = (2cosh 2λ)·𝟙 + (2sinh 2λ)·(e₊ − e₋)`.

The **bar-even** part `cosh(2λ)·𝟙` is the retained `P_avg` carrier (the trivial
identity piece); the **bar-odd** part `sinh(2λ)·(e₊ − e₋)` is the `P_skew` /
Coulomb–EM channel ([`crossing-energy-decomposition`](../../meqou-empirics/observations/crossing-energy-decomposition.md):
`sinh = antisymmetric/EM`), which the canonical `P_avg` projection **discards**.
That bar-odd residual is **van der Waals** — small because discarded, sinh /
h-power suppressed, and (per [`rem-im-q-vs-p-skew`](../mass-archimedean-realisation/rem-im-q-vs-p-skew.md))
**real** at real `q`, not imaginary.

LaTeX label: `prop:vdw-pskew-isolation`.
**Ground ring**: any commutative ring; `q`, `qi` are independent formal
variables (the bar involution is the swap; fibre-level, no reality imposed —
matching the `alpha-em-habiro-bar-involution` convention). The identity is
pure `ring`.
-/

namespace QOU.VdwPskew

variable {R : Type*} [CommRing R]

/-- Bar-even coefficient `q² + qi²` (`= 2cosh 2λ`, `λ = ln q`, `qi = q⁻¹`). -/
def barEven (q qi : R) : R := q ^ 2 + qi ^ 2

/-- Bar-odd coefficient `q² − qi²` (`= 2sinh 2λ`). -/
def barOdd (q qi : R) : R := q ^ 2 - qi ^ 2

/-- **van der Waals = the bar-odd channel.** The Hopf weighting `q²·a + qi²·b`
    splits into a bar-even part on `a+b` and a bar-odd part on `a−b`:

      `2·(q²·a + qi²·b) = (q²+qi²)·(a+b) + (q²−qi²)·(a−b)`.

    For the idempotents (`a = e₊`, `b = e₋`, `a+b = 1`) the bar-even part is the
    retained `cosh(2λ)·𝟙` carrier and the bar-odd part is `sinh(2λ)·(e₊−e₋)` —
    the discarded P_skew / van der Waals channel. Pure-`ring`, sorry-free. -/
-- Ref: [leitner2026] information-theory/vdw-pskew-isolation
theorem hopf_bar_even_odd_decomposition (q qi a b : R) :
    2 * (q ^ 2 * a + qi ^ 2 * b)
      = barEven q qi * (a + b) + barOdd q qi * (a - b) := by
  unfold barEven barOdd
  ring

/-- The bar-odd (van der Waals) part isolated: on the idempotents with
    `a + b = 1`, the whole bar-even contribution is `barEven q qi · 1` and the
    remainder is exactly `barOdd q qi · (a − b)`. -/
-- Ref: [leitner2026] information-theory/vdw-pskew-isolation
theorem vdw_is_bar_odd_residual (q qi a b : R) (hpart : a + b = 1) :
    2 * (q ^ 2 * a + qi ^ 2 * b) - barEven q qi
      = barOdd q qi * (a - b) := by
  have h := hopf_bar_even_odd_decomposition q qi a b
  rw [h, hpart, mul_one]
  ring

/-- **`prop:vdw-pskew-isolation`, every item.** Let `σ` satisfy the Hecke relation with a unit `q`,
let `[2]_q` be a unit with inverse `c`, and let `e₊ = c (σ + q⁻¹)`, `e₋ = c (q - σ)`. Then
`e₊ + e₋ = 1` and `2 σ² = (q² + q⁻²) + (q² - q⁻²)(e₊ - e₋)`. The bar involution exchanges `q` with
`q⁻¹` and `σ` with `σ⁻¹ = σ - (q - q⁻¹)`; it fixes `e₊`, `e₋` and the first coefficient, and changes
the sign of the second. For real `q > 0` the coefficients are `2 cosh 2λ` and `2 sinh 2λ` with
`λ = log q`. -/
theorem vdw_pskew_every_item :
    (∀ {K A : Type*} [CommRing K] [Ring A] [Algebra K A] (q : Kˣ) (c : K) (σ : A),
      c * ((q : K) + (↑q⁻¹ : K)) = 1 → σ * σ = ((q : K) - (↑q⁻¹ : K)) • σ + 1 →
      let ep := c • (σ + (↑q⁻¹ : K) • (1 : A))
      let em := c • ((q : K) • (1 : A) - σ)
      let σ' := σ - ((q : K) - (↑q⁻¹ : K)) • (1 : A)
      ep + em = 1 ∧ σ * σ = (q : K) ^ 2 • ep + (↑q⁻¹ : K) ^ 2 • em ∧
      (2 : K) • (σ * σ) = barEven (q : K) (↑q⁻¹ : K) • (1 : A)
        + barOdd (q : K) (↑q⁻¹ : K) • (ep - em) ∧
      (σ * σ' = 1 ∧ σ' * σ = 1) ∧
      c • (σ' + (q : K) • (1 : A)) = ep ∧ c • ((↑q⁻¹ : K) • (1 : A) - σ') = em ∧
      (2 : K) • (σ' * σ') = barEven (q : K) (↑q⁻¹ : K) • (1 : A)
        - barOdd (q : K) (↑q⁻¹ : K) • (ep - em)) ∧
    (∀ q qi : R, barEven qi q = barEven q qi ∧ barOdd qi q = -barOdd q qi) ∧
    ∀ q : ℝ, 0 < q → barEven q q⁻¹ = 2 * Real.cosh (2 * Real.log q) ∧
      barOdd q q⁻¹ = 2 * Real.sinh (2 * Real.log q) := by
  refine ⟨fun {K A} _ _ _ q c σ hc hσ => ?_, fun q qi => ?_, fun q hq => ?_⟩
  · have hq : (q : K) * (↑q⁻¹ : K) = 1 := q.mul_inv
    generalize (↑q⁻¹ : K) = p at *
    generalize (q : K) = x at *
    intro ep em σ'
    have h1 : ep + em = 1 := by
      show c • (σ + p • (1 : A)) + c • (x • (1 : A) - σ) = 1
      have : c • (σ + p • (1 : A)) + c • (x • (1 : A) - σ) = (c * (x + p)) • (1 : A) := by module
      rw [this, hc, one_smul]
    have hσ1 : σ * σ' = 1 := by
      show σ * (σ - (x - p) • (1 : A)) = 1
      rw [mul_sub, mul_smul_comm, mul_one, hσ, add_sub_cancel_left]
    have hσ2 : σ' * σ = 1 := by
      show (σ - (x - p) • (1 : A)) * σ = 1
      rw [sub_mul, smul_mul_assoc, one_mul, hσ, add_sub_cancel_left]
    -- `σ = x e₊ - p e₋`, `σ' = p e₊ - x e₋`
    have hs : (x ^ 2 : K) • ep + p ^ 2 • em = (x - p) • σ + 1 := by
      show (x ^ 2 : K) • (c • (σ + p • (1 : A))) + p ^ 2 • (c • (x • (1 : A) - σ)) = _
      have e : (x ^ 2 : K) • (c • (σ + p • (1 : A))) + p ^ 2 • (c • (x • (1 : A) - σ))
          = (c * (x + p) * (x - p)) • σ + (c * (x + p) * (x * p)) • (1 : A) := by module
      rw [e, hc, hq, one_mul, one_mul, one_smul]
    have hs' : (p ^ 2 : K) • ep + x ^ 2 • em = σ' * σ' := by
      have e1 : σ' * σ' = 1 - (x - p) • σ' := by
        have : σ' * σ' = σ' * σ - (x - p) • σ' := by
          show σ' * (σ - (x - p) • (1 : A)) = _
          rw [mul_sub, mul_smul_comm, mul_one]
        rw [this, hσ2]
      rw [e1]
      show (p ^ 2 : K) • (c • (σ + p • (1 : A))) + x ^ 2 • (c • (x • (1 : A) - σ))
        = 1 - (x - p) • (σ - (x - p) • (1 : A))
      have e : (p ^ 2 : K) • (c • (σ + p • (1 : A))) + x ^ 2 • (c • (x • (1 : A) - σ))
          = (c * (x + p) * (x ^ 2 - x * p + p ^ 2)) • (1 : A) - (c * (x + p) * (x - p)) • σ := by
        module
      rw [e, hc, one_mul, one_mul]
      have e2 : (x ^ 2 - x * p + p ^ 2 : K) = 1 + (x - p) * (x - p) := by linear_combination hq
      rw [e2]
      module
    refine ⟨h1, by rw [hσ, hs], ?_, ⟨hσ1, hσ2⟩, ?_, ?_, ?_⟩
    · rw [hσ, ← hs, ← h1]
      unfold barEven barOdd
      module
    · show c • (σ - (x - p) • (1 : A) + x • (1 : A)) = c • (σ + p • (1 : A))
      module
    · show c • (p • (1 : A) - (σ - (x - p) • (1 : A))) = c • (x • (1 : A) - σ)
      module
    · rw [← hs', ← h1]
      unfold barEven barOdd
      module
  · unfold barEven barOdd
    constructor <;> ring
  · have h1 : Real.exp (2 * Real.log q) = q ^ 2 := by
      rw [two_mul, Real.exp_add, Real.exp_log hq, sq]
    have h2 : Real.exp (-(2 * Real.log q)) = q⁻¹ ^ 2 := by rw [Real.exp_neg, h1, inv_pow]
    unfold barEven barOdd
    rw [Real.cosh_eq, Real.sinh_eq, h1, h2]
    constructor <;> ring

end QOU.VdwPskew
