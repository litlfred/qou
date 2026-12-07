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
  (`rogers_constant_twin`, the `m = 1` case below).
* **`ζ(2m)` (anchor A1).** `2·(2m)!·ζ_ϖ(2m) = (−1)^{m+1}·2^{2m}·B_{2m}·ϖ^{2m}`
  (`zetaTwin`, `zetaTwin_spec`), divided-power form, no fraction. The anchor evaluation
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

/-- The formal value `ζ_ϖ(2m) = (−1)^{m+1} 2^{2m−1} B_{2m} ϖ^{2m}/(2m)!`, `ϖ` the Tate
period (standing for `π`). The division is by a rational number, inside `ℚ`. -/
noncomputable def zetaTwin (ϖ : A) (m : ℕ) : A :=
  algebraMap ℚ A ((-1) ^ (m + 1) * 2 ^ (2 * m) * bernoulli (2 * m) / (2 * (2 * m).factorial))
    * ϖ ^ (2 * m)

/-- **Divided-power form:** `2·(2m)!·ζ_ϖ(2m) = (−1)^{m+1}·2^{2m}·B_{2m}·ϖ^{2m}`. -/
theorem zetaTwin_spec (ϖ : A) (m : ℕ) :
    2 * ((2 * m).factorial : A) * zetaTwin ϖ m =
      algebraMap ℚ A ((-1) ^ (m + 1) * 2 ^ (2 * m) * bernoulli (2 * m)) * ϖ ^ (2 * m) := by
  have hf : (2 * ((2 * m).factorial : ℚ)) ≠ 0 := by positivity
  rw [zetaTwin, ← mul_assoc, show (2 * ((2 * m).factorial : A)) =
    algebraMap ℚ A (2 * ((2 * m).factorial : ℚ)) by rw [map_mul, map_natCast, map_ofNat], ← map_mul, mul_div_cancel₀ _ hf]

/-- **The Rogers constant twin** (`m = 1`): `6·ζ_ϖ(2) = ϖ²`, i.e. `6 L(1) = ϖ²`. -/
theorem rogers_constant_twin (ϖ : A) : 6 * zetaTwin ϖ 1 = ϖ ^ 2 := by
  have hb : bernoulli 2 = 1 / 6 := by
    rw [bernoulli_eq_bernoulli'_of_ne_one (by norm_num), bernoulli'_two]
  have h6 : (6 : A) = algebraMap ℚ A 6 := by rw [map_ofNat]
  rw [zetaTwin, hb, h6, ← mul_assoc, ← map_mul]
  norm_num

end Zeta

end QOU.Core.PeriodTwins
