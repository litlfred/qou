import Mathlib.Tactic

/-!
# The `(1, 0, −1)` functional depends only on the exponent sum

`τ = χ_(3) − χ_(1³)` on `H₃(q)` (the weights the α_em linchpin needs) reads only
the trivial and sign blocks, where `σᵢ^{±1}` acts by `q^{±1}` and `(−q⁻¹)^{±1}`.
So `τ(w) = q^e − (−q⁻¹)^e` with `e` the exponent sum of `w` (the writhe of the
closure), and under `q ↦ q⁻¹` it is even for odd `e`, odd for even `e`.

Electron `σ₀σ₁σ₀`: `e = 3`, `τ = q³ + q⁻³`. Linchpin `(σ₁σ₂)⁵`: `e = 10`,
`τ = q¹⁰ − q⁻¹⁰`. Pure algebra over any commutative ring `K` with unit `q : Kˣ`.
-/

namespace QOU.AlphaEM.TauExp

variable {K : Type*} [CommRing K]

abbrev Letter := Fin 2 × Bool

def sign (l : Letter) : ℤ := if l.2 then 1 else -1
def expSum (w : List Letter) : ℤ := (w.map sign).sum

def symLetter (q : Kˣ) : Letter → K
  | (_, true) => (q : K)
  | (_, false) => ((q⁻¹ : Kˣ) : K)
def altLetter (q : Kˣ) : Letter → K
  | (_, true) => -((q⁻¹ : Kˣ) : K)
  | (_, false) => -(q : K)
def symWord (q : Kˣ) (w : List Letter) : K := (w.map (symLetter q)).prod
def altWord (q : Kˣ) (w : List Letter) : K := (w.map (altLetter q)).prod

theorem symWord_eq (q : Kˣ) (w : List Letter) :
    symWord q w = ((q ^ expSum w : Kˣ) : K) := by
  induction w with
  | nil => simp [symWord, expSum]
  | cons l w ih =>
    simp only [symWord, expSum, List.map_cons, List.prod_cons, List.sum_cons] at *
    rw [ih, zpow_add, Units.val_mul]
    obtain ⟨_, b⟩ := l; cases b <;> simp [symLetter, sign]

theorem altWord_eq (q : Kˣ) (w : List Letter) :
    altWord q w = (((-q⁻¹ : Kˣ) ^ expSum w : Kˣ) : K) := by
  have hinv_neg : (-q⁻¹ : Kˣ)⁻¹ = -q :=
    inv_eq_of_mul_eq_one_right (by ext; simp)
  induction w with
  | nil => simp [altWord, expSum]
  | cons l w ih =>
    simp only [altWord, expSum, List.map_cons, List.prod_cons, List.sum_cons] at *
    rw [ih, zpow_add, Units.val_mul]
    obtain ⟨_, b⟩ := l
    cases b
    · simp [altLetter, sign, hinv_neg]
    · simp [altLetter, sign]

/-- **The `(1,0,−1)` functional depends only on the exponent sum `e`:
    `τ(w) = q^e − (−q⁻¹)^e`.** -/
theorem tau_eq (q : Kˣ) (w : List Letter) :
    symWord q w - altWord q w =
      ((q ^ expSum w : Kˣ) : K) - (((-q⁻¹ : Kˣ) ^ expSum w : Kˣ) : K) := by
  rw [symWord_eq q w, altWord_eq q w]

/-- Bar parity: under `q ↦ q⁻¹`, `τ` is even for odd `e` and odd for even `e`. -/
theorem tau_bar (q : Kˣ) (e : ℤ) :
    (((q⁻¹ ^ e : Kˣ) : K) - (((-(q⁻¹)⁻¹ : Kˣ) ^ e : Kˣ) : K)) =
      -((((-1 : Kˣ) ^ e : Kˣ) : K)) *
        (((q ^ e : Kˣ) : K) - (((-q⁻¹ : Kˣ) ^ e : Kˣ) : K)) := by
  have hm1 : (-1 : Kˣ) * (-1 : Kˣ) = 1 := by ext; norm_num
  have h1 : (((-1 : Kˣ) ^ e : Kˣ) : K) * (((-1 : Kˣ) ^ e : Kˣ) : K) = 1 := by
    rw [← Units.val_mul, ← mul_zpow, hm1, one_zpow, Units.val_one]
  have hneg_q : (-(q⁻¹)⁻¹ : Kˣ) = (-1 : Kˣ) * q := by ext; simp
  have hneg_qi : (-q⁻¹ : Kˣ) = (-1 : Kˣ) * q⁻¹ := by ext; simp
  rw [hneg_q, hneg_qi, mul_zpow, mul_zpow, Units.val_mul, Units.val_mul]
  linear_combination (-(((q⁻¹ ^ e : Kˣ) : K))) * h1

end QOU.AlphaEM.TauExp
