import QOU.Core.FormalPeriods
import Mathlib.RingTheory.Derivation.Basic
import Mathlib.NumberTheory.Bernoulli
import Mathlib.Tactic.LinearCombination

/-!
# QOU.Core.PeriodTwins — the pre-archimedean twins, over the formal periods

Owner card 2026-12-07 ("Formalize the formal period algebra next, with Legendre as
det = 2πi?", option *Yes, period algebra next*). Each result that needs `coev` is restated
here with its transcendental constant replaced by a formal period from
`QOU.Core.FormalPeriods`, and proved algebraically. Only the evaluation of the formal period
(one anchor) is left to the archimedean side.

* **θ (anchor A3).** In any commutative algebra with a derivation `D` and an element `x`
  with `D x = 1`, Legendre's operator `L` satisfies
  `p·L q − q·L p = 4 D(x(1−x)·W)`, `W = p Dq − Dp q` (`legendre_wronskian`). So for two
  solutions, `x(1−x)W` is a constant `c` (`wronskian_const`): the Wronskian is `c/(λ(1−λ))`,
  algebraically. For the pair `F(λ), F(1−λ)` that constant is (up to the normalisation of
  `K = (π/2)F`) the elliptic determinant `det [[K, K′],[K−E, E′]]`, which Legendre's relation
  sets to `ϖ/2` (`FormalPeriods.legendre_iff_det`). This is the twin of
  `ThetaAtlas.ThetaConnection`.
* **Rogers (anchor A1, through `ζ(2)`).** The five-term and reflection symbols vanish
  (`DilogAtlas`); the only constant is `L(1)`, and its twin is `6 L(1) = ϖ²`
  (`rogers_constant_twin`, from the `m = 1` case `zetaTwinDP_one` below).
* **`ζ(2m)` (anchor A1).** `2·(2m)!·ζ_ϖ(2m) = (−1)^{m+1}·2^{2m}·B_{2m}·ϖ^{2m}`
  (`zetaTwinDP`, `IsZetaTwin`), divided-power form: no factorial is inverted. The anchor evaluation
  `ϖ ↦ π` sends it to `riemannZeta (2m)`
  (`QOU.Transcendental.Bridges.Periods.ZetaIntegerFE`).

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Core.PeriodTwins

/-! ### θ: the Wronskian -/

section Wronskian

variable {R A : Type*} [CommRing R] [CommRing A] [Algebra R A]

/-- Legendre's operator times 4, for a derivation `D` with `D x = 1`. -/
def legendreL (D : Derivation R A A) (x p : A) : A :=
  4 * x * (1 - x) * D (D p) + 4 * (1 - 2 * x) * D p - p

/-- The Wronskian `W = p Dq − Dp q`. -/
def wronskian (D : Derivation R A A) (p q : A) : A := p * D q - D p * q

/-- **The Wronskian identity:** `p·L q − q·L p = 4 D(x(1−x) W)`. -/
theorem legendre_wronskian (D : Derivation R A A) (x : A) (hx : D x = 1) (p q : A) :
    p * legendreL D x q - q * legendreL D x p = 4 * D (x * (1 - x) * wronskian D p q) := by
  have h1 : D (1 - x) = -1 := by rw [map_sub, D.map_one_eq_zero, hx]; ring
  have hxx : D (x * (1 - x)) = 1 - 2 * x := by
    rw [D.leibniz, h1, hx]; simp only [smul_eq_mul]; ring
  have hw : D (wronskian D p q) = p * D (D q) - D (D p) * q := by
    simp only [wronskian, map_sub, D.leibniz, smul_eq_mul]; ring
  rw [D.leibniz, hxx, hw]
  simp only [legendreL, wronskian, smul_eq_mul]
  ring

/-- **Two solutions have Wronskian `c/(x(1−x))`:** `x(1−x)W` is a constant (`D`-closed). -/
theorem wronskian_const (D : Derivation R A A) (x : A) (hx : D x = 1) (p q : A)
    (hp : legendreL D x p = 0) (hq : legendreL D x q = 0) (h4 : IsUnit (4 : A)) :
    D (x * (1 - x) * wronskian D p q) = 0 := by
  have := legendre_wronskian D x hx p q
  rw [hp, hq, mul_zero, mul_zero, sub_zero] at this
  exact (h4.mul_right_eq_zero).mp this.symm

end Wronskian

/-! ### `ζ(2m)` and the Rogers constant -/

section Zeta

variable {A : Type*} [CommRing A] [Algebra ℚ A]

/-- The **divided-power twin of `ζ(2m)`**: `Z_ϖ(m) = (−1)^{m+1}·2^{2m}·B_{2m}·ϖ^{2m}`, the
element that stands for `2·(2m)!·ζ(2m)`, with `ϖ` the Tate period (standing for `π`). No
factorial is inverted: `ζ_ϖ(2m)` itself is any `z` with `2·(2m)!·z = Z_ϖ(m)`
(`IsZetaTwin`), the `(2m)!`-multiplied form used throughout the divided-power layer. -/
noncomputable def zetaTwinDP (ϖ : A) (m : ℕ) : A :=
  algebraMap ℚ A ((-1) ^ (m + 1) * 2 ^ (2 * m) * bernoulli (2 * m)) * ϖ ^ (2 * m)

/-- `z` is a formal value of `ζ(2m)` at the period `ϖ`: `2·(2m)!·z = Z_ϖ(m)`. -/
def IsZetaTwin (ϖ : A) (m : ℕ) (z : A) : Prop :=
  2 * ((2 * m).factorial : A) * z = zetaTwinDP ϖ m

/-- **The Rogers constant, divided-power form** (`m = 1`): `3·Z_ϖ(1) = 2·ϖ²`, i.e.
`3·(4ζ(2)) = 2π²`. -/
theorem zetaTwinDP_one (ϖ : A) : 3 * zetaTwinDP ϖ 1 = 2 * ϖ ^ 2 := by
  have hb : bernoulli 2 = 1 / 6 := by
    rw [bernoulli_eq_bernoulli'_of_ne_one (by norm_num), bernoulli'_two]
  have h3 : (3 : A) = algebraMap ℚ A 3 := by rw [map_ofNat]
  have h2 : (2 : A) = algebraMap ℚ A 2 := by rw [map_ofNat]
  rw [zetaTwinDP, hb, h3, h2, ← mul_assoc, ← map_mul]
  norm_num

/-- **The Rogers constant twin:** every formal value `z` of `ζ(2)` satisfies `6·z = ϖ²`,
i.e. `6 L(1) = ϖ²`. -/
theorem rogers_constant_twin (ϖ z : A) (hz : IsZetaTwin ϖ 1 z) : 6 * z = ϖ ^ 2 := by
  have h := zetaTwinDP_one ϖ
  rw [← hz] at h
  -- `h : 3 * (2 * 2! * z) = 2 * ϖ²`, i.e. `2 * (6 * z) = 2 * ϖ²`; cancel the unit `2`.
  have h' : (2 : A) * (6 * z) = 2 * ϖ ^ 2 := by
    rw [← h]; norm_num [Nat.factorial]; ring
  have hu : IsUnit (2 : A) := by
    have : (2 : A) = algebraMap ℚ A 2 := by rw [map_ofNat]
    rw [this]; exact (IsUnit.mk0 (2 : ℚ) two_ne_zero).map _
  exact hu.mul_left_cancel h'

end Zeta

end QOU.Core.PeriodTwins
