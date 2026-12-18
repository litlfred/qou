import Mathlib.Algebra.Group.Units.Basic
import Mathlib.Algebra.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# Bar parity of the electromagnetic coupling object

The EM coupling object is `α_EM⁻¹ = q·[9]_q·[10]_q` (bare; CS-tower dressed
downstream). This file proves, over any field and sorry-free, the exact bar
(`q ↦ q⁻¹`) decomposition that fills the coupling-level cell of the
interaction-sector taxonomy (`def:interaction-sector-taxonomy`):

* the quantum integer `[n]_q` is **bar-even** (invariant), with no
  nondegeneracy hypotheses — numerator and denominator flip sign together,
  and the degenerate cases agree on both sides under the `x/0 = 0`
  convention;
* therefore the bare coupling `C(q) = q·[9]_q·[10]_q` satisfies
  `C(q) ± C(q⁻¹) = (q ± q⁻¹)·[9]_q·[10]_q` — its bar-even part is the
  **cosh channel** (strong side) and its bar-odd part the **sinh channel**
  (weak side) of the same invariant factor `B = [9]_q·[10]_q`. The EM
  coupling is the full exponential mix `e^λ·B`, not a pure channel.

Observable level (added same day, bean qou-z2xz): `α = C⁻¹` carries the
conjugate exponential `e^{−λ}` and the Hartree scale `α²` the doubled
`e^{−2λ}`; and under nondegeneracy (`q² ≠ ±1`, `B ≠ 0` — true at the real
anchor) the coupling is provably NEITHER bar-even NOR bar-odd. So the
electromagnetic taxonomy cell is not merely unassigned — no pure-parity
assignment exists. Numeric twin (proton pin, 60 dps):
`computations/probes/alpha_em_bar_parity_probe.py`.
-/

namespace QOU.Interactions

variable {K : Type*} [CommRing K]

/-- The quantum integer `[n]_q = (qⁿ − q⁻ⁿ) · h⁻¹` for unit `q : Kˣ` and unit step `h : Kˣ`
(`h = q − q⁻¹`). -/
def qint (n : ℕ) (q h : Kˣ) : K := ((q : K) ^ n - (↑q⁻¹ : K) ^ n) * (↑h⁻¹ : K)

private theorem inv_neg_unit (h : Kˣ) : (↑((-h)⁻¹ : Kˣ) : K) = -(↑h⁻¹ : K) := by
  symm
  apply Units.eq_inv_of_mul_eq_one_left
  calc (↑(-h : Kˣ) : K) * -(↑h⁻¹ : K) = (-(h : K)) * -(↑h⁻¹ : K) := rfl
    _ = (h : K) * (↑h⁻¹ : K) := by ring
    _ = 1 := h.mul_inv

/-- `[n]_q` is bar-even: invariant under `q ↦ q⁻¹`, `h ↦ −h`. -/
theorem qint_bar_even (n : ℕ) (q h : Kˣ) : qint n q⁻¹ (-h) = qint n q h := by
  unfold qint
  rw [inv_inv, inv_neg_unit]
  ring

/-- The bare electromagnetic coupling object `C(q) = q·[9]_q·[10]_q`. -/
def emCouplingBare (q h : Kˣ) : K := (q : K) * (qint 9 q h * qint 10 q h)

/-- Bar image of the coupling: only the exponential prefactor moves. -/
theorem emCouplingBare_bar (q h : Kˣ) :
    emCouplingBare q⁻¹ (-h) = (↑q⁻¹ : K) * (qint 9 q h * qint 10 q h) := by
  unfold emCouplingBare
  rw [qint_bar_even 9 q h, qint_bar_even 10 q h]

/-- **Exact bar decomposition of the EM coupling**. -/
theorem emCouplingBare_even_odd (q h : Kˣ) :
    emCouplingBare q h + emCouplingBare q⁻¹ (-h)
        = ((q : K) + (↑q⁻¹ : K)) * (qint 9 q h * qint 10 q h) ∧
    emCouplingBare q h - emCouplingBare q⁻¹ (-h)
        = ((q : K) - (↑q⁻¹ : K)) * (qint 9 q h * qint 10 q h) := by
  constructor <;> · rw [emCouplingBare_bar]; unfold emCouplingBare; ring

/-- The odd and even parts differ by the sinh/cosh factor pair. -/
theorem emCoupling_channel_ratio (q h : Kˣ) :
    ((q : K) - (↑q⁻¹ : K)) * (emCouplingBare q h + emCouplingBare q⁻¹ (-h))
      = ((q : K) + (↑q⁻¹ : K)) * (emCouplingBare q h - emCouplingBare q⁻¹ (-h)) := by
  obtain ⟨he, ho⟩ := emCouplingBare_even_odd q h
  rw [he, ho]; ring

/-! ## Observable level: `α` and the Hartree scale `α²` -/

/-- The fine-structure object itself, `α = q⁻¹ · B⁻¹`, for invertible invariant factor
`B : Kˣ` (`B = [9]_q · [10]_q`). -/
def emAlpha (q B : Kˣ) : K := (↑q⁻¹ : K) * (↑B⁻¹ : K)

theorem emAlpha_bar (q B : Kˣ) :
    emAlpha q⁻¹ B = (q : K) * (↑B⁻¹ : K) := by
  unfold emAlpha
  rw [inv_inv]

/-- `α` carries the **conjugate** exponential `e^{−λ}`. -/
theorem emAlpha_even_odd (q B : Kˣ) :
    emAlpha q B + emAlpha q⁻¹ B = ((q : K) + (↑q⁻¹ : K)) * (↑B⁻¹ : K) ∧
    emAlpha q B - emAlpha q⁻¹ B = ((↑q⁻¹ : K) - (q : K)) * (↑B⁻¹ : K) := by
  constructor <;> · unfold emAlpha; rw [inv_inv]; ring

/-- The observable scale `α²` decomposes with the doubled conjugate exponential `e^{−2λ}`. -/
theorem emAlphaSq_even_odd (q B : Kˣ) :
    emAlpha q B ^ 2 + emAlpha q⁻¹ B ^ 2
        = ((q : K) ^ 2 + (↑q⁻¹ : K) ^ 2) * (↑B⁻¹ : K) ^ 2 ∧
    emAlpha q B ^ 2 - emAlpha q⁻¹ B ^ 2
        = ((↑q⁻¹ : K) ^ 2 - (q : K) ^ 2) * (↑B⁻¹ : K) ^ 2 := by
  constructor <;> · unfold emAlpha; rw [inv_inv]; ring

/-! ## The electromagnetic objects are provably NOT pure-parity -/

theorem emCouplingBare_not_bar_even [NoZeroDivisors K] (q h : Kˣ)
    (h2 : (q : K) ^ 2 ≠ 1) (hB : qint 9 q h * qint 10 q h ≠ 0) :
    emCouplingBare q⁻¹ (-h) ≠ emCouplingBare q h := by
  rw [emCouplingBare_bar]
  unfold emCouplingBare
  intro heq
  have hqq : (↑q⁻¹ : K) = (q : K) := mul_right_cancel₀ hB heq
  have h1 : (q : K) * (↑q⁻¹ : K) = 1 := q.mul_inv
  rw [hqq] at h1
  exact h2 (by rw [sq]; exact h1)

theorem emCouplingBare_not_bar_odd [NoZeroDivisors K] (q h : Kˣ)
    (h2 : (q : K) ^ 2 ≠ -1) (hB : qint 9 q h * qint 10 q h ≠ 0) :
    emCouplingBare q⁻¹ (-h) ≠ -emCouplingBare q h := by
  rw [emCouplingBare_bar]
  unfold emCouplingBare
  intro heq
  have h' : (↑q⁻¹ : K) * (qint 9 q h * qint 10 q h) = -(q : K) * (qint 9 q h * qint 10 q h) := by
    rw [neg_mul]; exact heq
  have hqq : (↑q⁻¹ : K) = -(q : K) := mul_right_cancel₀ hB h'
  have h1 : (q : K) * (↑q⁻¹ : K) = 1 := q.mul_inv
  rw [hqq] at h1
  exact h2 (by rw [sq]; linear_combination -h1)

end QOU.Interactions
