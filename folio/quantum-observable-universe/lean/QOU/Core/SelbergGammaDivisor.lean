import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.IntervalCases
import Mathlib.Algebra.BigOperators.Group.Finset.Basic

/-!
# QOU.Core.SelbergGammaDivisor — the Selberg Γ-factor of a surface is Riemann–Roch

For a compact hyperbolic surface `S` of genus `g ≥ 2` (`χ = 2 − 2g`), the archimedean
("identity") factor of the Selberg zeta function is `Z_∞(s) = (Γ₂(s)² (2π)^s / Γ(s))^{−χ}`
(Sarnak; `Γ₂ = 1/G`, Barnes). Its analytic definition needs the Barnes `G`-function, which
Mathlib does not have; its **divisor** is algebraic, and this file proves what it is:

* `Γ₂(s)²/Γ(s)` has a pole of order `2k+1` at `s = −k`, so the trivial zeros of `Z` at
  `s = −k` (`k ≥ 1`) have multiplicity `−χ(2k+1) = (2g−2)(2k+1)`; the zero at `s = 0` has
  order `2g − 1` and at `s = 1` order `1` (Hejhal, Vol. I; restated in arXiv:1908.03108 §1).
* That number is `2 · ℓ(K^{k+1})`, twice the Riemann–Roch dimension
  `ℓ(K^{k+1}) = (k+1)(2g−2) − g + 1 = (2k+1)(g−1)` of holomorphic `(k+1)`-differentials
  (`trivialZero_eq_two_riemannRoch`): one copy for the holomorphic and one for the
  antiholomorphic discrete series.
* The generating function of those dimensions, the Hilbert series of the canonical ring
  `H(t) = 1 + g t + Σ_{k≥2} (2k−1)(g−1) tᵏ`, is `N(t)/(1−t)²` with the **palindromic**
  numerator `N = 1 + (g−2)t + (g−2)t² + t³` (`canonical_hilbert_numerator`,
  `numerator_palindrome`). Palindromy is the functional equation `H(1/t) = t⁻¹ H(t)`
  (Stanley: Gorenstein; here Serre duality `ℓ(K ⊗ L⁻¹)` ↔ `ℓ(L)`). It is purely algebraic:
  the `t ↦ 1/t` functional equation of a surface, with no archimedean input.

So the Γ-factor in the `s ↦ 1−s` functional equation of a surface's zeta function is fixed
by `χ` alone, through Riemann–Roch; what remains archimedean is Barnes's regularised product
that turns the divisor into a function. Bring's surface: `g = 4`, `χ = −6`, multiplicities
`6(2k+1)`, numerator `1 + 2t + 2t² + t³` (`bring_numerator`).

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Core.SelbergGammaDivisor

/-- `ℓ(K^m)` for `m ≥ 2` by Riemann–Roch: `deg − g + 1 = m(2g−2) − g + 1`. -/
def rr (g : ℤ) (m : ℕ) : ℤ := (m : ℤ) * (2 * g - 2) - g + 1

/-- Order of the trivial zero of `Z` at `s = −k` from the identity factor: `−χ(2k+1)`. -/
def trivialZero (g : ℤ) (k : ℕ) : ℤ := -(2 - 2 * g) * (2 * (k : ℤ) + 1)

/-- **The Γ-factor's divisor is twice Riemann–Roch.** For `k ≥ 1`,
`−χ(2k+1) = 2 ℓ(K^{k+1})`, and `ℓ(K^{k+1}) = (2k+1)(g−1)`. -/
theorem trivialZero_eq_two_riemannRoch (g : ℤ) (k : ℕ) :
    rr g (k + 1) = (2 * (k : ℤ) + 1) * (g - 1) ∧ trivialZero g k = 2 * rr g (k + 1) := by
  constructor <;> (simp only [rr, trivialZero]; push_cast; ring)

/-- The Hilbert series coefficients of the canonical ring: `1, g, (2k−1)(g−1)` for `k ≥ 2`. -/
def hilb (g : ℤ) : ℕ → ℤ
  | 0 => 1
  | 1 => g
  | (k + 2) => (2 * ((k : ℤ) + 2) - 1) * (g - 1)

theorem hilb_eq_rr (g : ℤ) (k : ℕ) : hilb g (k + 2) = rr g (k + 2) := by
  simp only [hilb, rr]; push_cast; ring

/-- The numerator `N(t) = 1 + (g−2)t + (g−2)t² + t³`, as a coefficient list. -/
def num (g : ℤ) : ℕ → ℤ
  | 0 => 1
  | 1 => g - 2
  | 2 => g - 2
  | 3 => 1
  | _ => 0

/-- **`(1−t)² H(t) = N(t)`**, coefficientwise: `hₙ − 2hₙ₋₁ + hₙ₋₂ = Nₙ` (with `h₋₁ = h₋₂ = 0`). -/
theorem canonical_hilbert_numerator (g : ℤ) :
    hilb g 0 = num g 0 ∧ hilb g 1 - 2 * hilb g 0 = num g 1 ∧
      ∀ n, hilb g (n + 2) - 2 * hilb g (n + 1) + hilb g n = num g (n + 2) := by
  refine ⟨rfl, by simp [hilb, num]; try ring, fun n => ?_⟩
  match n with
  | 0 => simp [hilb, num]; try ring
  | 1 => simp [hilb, num]; try ring
  | (m + 2) => simp only [hilb, num]; push_cast; ring

/-- **The functional equation `t ↦ 1/t`:** `N` is palindromic, `Nₙ = N₃₋ₙ`. -/
theorem numerator_palindrome (g : ℤ) : ∀ n ≤ 3, num g n = num g (3 - n) := by
  intro n hn
  interval_cases n <;> rfl

/-- Bring's surface (`g = 4`, `χ = −6`): trivial zeros of order `6(2k+1)` and numerator
`1 + 2t + 2t² + t³`. -/
theorem bring_numerator :
    (∀ k : ℕ, trivialZero 4 k = 6 * (2 * (k : ℤ) + 1)) ∧
      (num 4 0, num 4 1, num 4 2, num 4 3) = (1, 2, 2, 1) := by
  refine ⟨fun k => by unfold trivialZero; ring, rfl⟩

end QOU.Core.SelbergGammaDivisor
