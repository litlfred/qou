import QOU.Electromagnetism.ChargeOnLoops
import Mathlib.Algebra.Ring.Defs
import Mathlib.Algebra.Ring.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

set_option autoImplicit false
set_option linter.unusedSimpArgs false
set_option linter.unusedVariables false
set_option linter.unusedTactic false

/-!
# The action of a chain from the crossings of like strands

`S` is the crossing of a strand with itself, scaled so that it is `-1` on antisymmetric states and `t` on
symmetric ones. On `m` like strands take the states in which one strand has another letter than the rest. Such
a state is a function of the position. The crossing of the strands `i` and `i + 1` is `cross i`. The state
`pair i` is antisymmetric in the strands `i` and `i + 1`.

* `cross_quadratic`, `cross_braid`, `cross_far`: the relations of the Hecke algebra on these states.
* `cross_pair`, `cross_next`, `cross_prev`, `cross_pair_far`: `cross i` sends `pair j` to
  `t • pair j - A i j • pair i` with `A i i = 1 + t`, `A i (i+1) = -1`, `A (i+1) i = -t`, else `0`.
  This is `A = V + t Vᵀ` for the chain.
* `quadratic_forces`, `braid_forces`, `braid_of_product`: for two crossings of this kind the relations force
  the diagonal `1 + t` and the product `t` of the two other entries, up to zero divisors.
* `joined_hecke`, `bound_turn`, `bound_not_hecke`: two unlike strands joined to one strand satisfy the
  quadratic relation; bound ones have a number as full turn and do not.
* `bound_or_joined`: on two equal letters and an unlike one the braid relation forces `κ = 0` or
  `κ = s (q - q⁻¹)`, up to zero divisors. There is nothing between bound and joined.
* `cross_letters`: the twenty arrows `a → b` have the intersection numbers `± (δ(a,d) - δ(b,c))` with `c → d`.
* `unlike_not_hecke`: a crossing whose square is the number `s²` satisfies the quadratic relation with the
  scale `s` only if `s (q - q⁻¹)` kills it. So bound unlike strands have no Hecke crossing for `q² ≠ 1`.
-/

namespace QOU.Electromagnetism.CoherentCrossings

variable {R : Type*} [CommRing R]

/-- The crossing of the strands `i` and `i + 1` on states with one different letter. -/
def cross (t : R) (i : ℕ) (f : ℕ → R) : ℕ → R := fun k =>
  if k = i then (t - 1) * f i + f (i + 1) else if k = i + 1 then t * f i else t * f k

/-- Antisymmetric in the strands `i` and `i + 1`. -/
def pair (t : R) (i : ℕ) : ℕ → R := fun k => if k = i then 1 else if k = i + 1 then -t else 0

theorem cross_quadratic (t : R) (i : ℕ) (f : ℕ → R) (k : ℕ) :
    cross t i (cross t i f) k = (t - 1) * cross t i f k + t * f k := by
  have n1 : i ≠ i + 1 := by omega
  have n2 : i ≠ i + 1 + 1 := by omega
  have n3 : i + 1 + 1 ≠ i := by omega
  by_cases h : k = i
  · rw [h]; simp [cross, n1, n2, n3]; try ring
  · by_cases h' : k = i + 1
    · rw [h']; simp [cross, n1, n2, n3]; try ring
    · by_cases h'' : k = i + 1 + 1
      · rw [h'']; simp [cross, n1, n2, n3]; try ring
      · simp [cross, h, h', h'']; try ring

theorem cross_braid (t : R) (i : ℕ) (f : ℕ → R) (k : ℕ) :
    cross t i (cross t (i + 1) (cross t i f)) k =
      cross t (i + 1) (cross t i (cross t (i + 1) f)) k := by
  have n1 : i ≠ i + 1 := by omega
  have n2 : i ≠ i + 1 + 1 := by omega
  have n3 : i + 1 + 1 ≠ i := by omega
  by_cases h : k = i
  · rw [h]; simp [cross, n1, n2, n3]; try ring
  · by_cases h' : k = i + 1
    · rw [h']; simp [cross, n1, n2, n3]; try ring
    · by_cases h'' : k = i + 1 + 1
      · rw [h'']; simp [cross, n1, n2, n3]; try ring
      · simp [cross, h, h', h'']; try ring

theorem cross_far (t : R) (i j : ℕ) (hij : i + 2 ≤ j) (f : ℕ → R) (k : ℕ) :
    cross t i (cross t j f) k = cross t j (cross t i f) k := by
  have a1 : i ≠ j := by omega
  have a2 : i ≠ j + 1 := by omega
  have a3 : i + 1 ≠ j := by omega
  have a4 : i + 1 ≠ j + 1 := by omega
  by_cases h : k = i
  · subst h; simp [cross, a1, a2, a3, a4]; ring
  · by_cases h' : k = i + 1
    · subst h'; simp [cross, a1, a2, a3, a4]
    · by_cases h1 : k = j
      · subst h1; simp [cross, a1.symm, a3.symm, h, h', a2.symm, a4.symm]; ring
      · by_cases h2 : k = j + 1
        · subst h2; simp [cross, a1.symm, a3.symm, h, h', a2.symm, a4.symm]
        · simp [cross, h, h', h1, h2]

theorem cross_pair (t : R) (i k : ℕ) :
    cross t i (pair t i) k = t * pair t i k - (1 + t) * pair t i k := by
  have n1 : i ≠ i + 1 := by omega
  have n2 : i ≠ i + 1 + 1 := by omega
  have n3 : i + 1 + 1 ≠ i := by omega
  by_cases h : k = i
  · rw [h]; simp [cross, pair, n1, n2, n3]; try ring
  · by_cases h' : k = i + 1
    · rw [h']; simp [cross, pair, n1, n2, n3]; try ring
    · by_cases h'' : k = i + 1 + 1
      · rw [h'']; simp [cross, pair, n1, n2, n3]; try ring
      · simp [cross, pair, h, h', h'']; try ring

theorem cross_next (t : R) (i k : ℕ) :
    cross t i (pair t (i + 1)) k = t * pair t (i + 1) k - (-1) * pair t i k := by
  have n1 : i ≠ i + 1 := by omega
  have n2 : i ≠ i + 1 + 1 := by omega
  have n3 : i + 1 + 1 ≠ i := by omega
  by_cases h : k = i
  · rw [h]; simp [cross, pair, n1, n2, n3]; try ring
  · by_cases h' : k = i + 1
    · rw [h']; simp [cross, pair, n1, n2, n3]; try ring
    · by_cases h'' : k = i + 1 + 1
      · rw [h'']; simp [cross, pair, n1, n2, n3]; try ring
      · simp [cross, pair, h, h', h'']; try ring

theorem cross_prev (t : R) (i k : ℕ) :
    cross t (i + 1) (pair t i) k = t * pair t i k - (-t) * pair t (i + 1) k := by
  have n1 : i ≠ i + 1 := by omega
  have n2 : i ≠ i + 1 + 1 := by omega
  have n3 : i + 1 + 1 ≠ i := by omega
  by_cases h : k = i
  · rw [h]; simp [cross, pair, n1, n2, n3]; try ring
  · by_cases h' : k = i + 1
    · rw [h']; simp [cross, pair, n1, n2, n3]; try ring
    · by_cases h'' : k = i + 1 + 1
      · rw [h'']; simp [cross, pair, n1, n2, n3]; try ring
      · simp [cross, pair, h, h', h'']; try ring

theorem cross_pair_far (t : R) (i j : ℕ) (h : i + 2 ≤ j ∨ j + 2 ≤ i) (k : ℕ) :
    cross t i (pair t j) k = t * pair t j k := by
  have a1 : i ≠ j := by omega
  have a2 : i ≠ j + 1 := by omega
  have a3 : i + 1 ≠ j := by omega
  have a4 : i + 1 ≠ j + 1 := by omega
  by_cases h : k = i
  · subst h; simp [cross, pair, a1, a2, a3, a4]
  · by_cases h' : k = i + 1
    · subst h'; simp [cross, pair, a1, a2, a3, a4]
    · simp [cross, h, h']

/-! ## The relations force the action -/

/-- `x ↦ t x - a(x) e₁` on two curves, with `a(e₁) = d`, `a(e₂) = b`. -/
def one (t d b : R) (p : R × R) : R × R := (t * p.1 - (d * p.1 + b * p.2), t * p.2)

/-- `x ↦ t x - a(x) e₂` with `a(e₂) = d`, `a(e₁) = c`. -/
def two (t d c : R) (p : R × R) : R × R := (t * p.1, t * p.2 - (d * p.2 + c * p.1))

theorem quadratic_forces (t d b : R)
    (h : ∀ p, (one t d b (one t d b p)).1 = (t - 1) * (one t d b p).1 + t * p.1) :
    d * (d - (1 + t)) = 0 := by
  have e := h (1, 0)
  simp only [one] at e
  linear_combination e

theorem braid_forces (t b c : R)
    (h : ∀ p, one t (1 + t) b (two t (1 + t) c (one t (1 + t) b p)) =
      two t (1 + t) c (one t (1 + t) b (two t (1 + t) c p))) : (1 + t) * (t - b * c) = 0 := by
  have e := congrArg Prod.fst (h (1, 0))
  simp only [one, two] at e
  linear_combination e

theorem braid_of_product (t b c : R) (hbc : b * c = t) (p : R × R) :
    one t (1 + t) b (two t (1 + t) c (one t (1 + t) b p)) =
      two t (1 + t) c (one t (1 + t) b (two t (1 + t) c p)) := by
  apply Prod.ext
  · simp only [one, two]
    linear_combination (-(1 + t) * p.1 - b * p.2) * hbc
  · simp only [one, two]
    linear_combination (c * p.1 + (1 + t) * p.2) * hbc

/-! ## Two unlike strands: bound or joined

On the states `V W` and `W V` with two fixed letters the crossing is `(x, y) ↦ (κ x + s y, s x)`. For `κ = 0`
it is the crossing of bound strands; for `κ = s (q - q⁻¹)` that of two letters of one Hecke strand. -/

def mixed (κ s : R) (p : R × R) : R × R := (κ * p.1 + s * p.2, s * p.1)

/-- Joined: the quadratic relation with the scale `s` holds on unlike letters too. -/
theorem joined_hecke (s q q' : R) (hq : q * q' = 1) (p : R × R) :
    mixed (s * (q - q')) s (mixed (s * (q - q')) s p) =
      (s * (q - q') * (mixed (s * (q - q')) s p).1 + s ^ 2 * p.1,
        s * (q - q') * (mixed (s * (q - q')) s p).2 + s ^ 2 * p.2) := by
  apply Prod.ext <;> simp only [mixed] <;> ring

/-- Bound: a full turn is the number `s²`. -/
theorem bound_turn (s : R) (p : R × R) : mixed 0 s (mixed 0 s p) = (s ^ 2 * p.1, s ^ 2 * p.2) := by
  apply Prod.ext <;> simp only [mixed] <;> ring

/-- Bound strands do not satisfy the quadratic relation unless `s² (q - q⁻¹) = 0`. -/
theorem bound_not_hecke (s q q' : R)
    (h : ∀ p, (mixed 0 s (mixed 0 s p)).2 = s * (q - q') * (mixed 0 s p).2 + s ^ 2 * p.2) :
    s ^ 2 * (q - q') = 0 := by
  have e := h (1, 0)
  simp only [mixed] at e
  linear_combination -e

/-- Crossing of the first two strands on the states `VVW`, `VWV`, `WVV`. -/
def left (κ s q : R) (p : R × R × R) : R × R × R := (s * q * p.1, κ * p.2.1 + s * p.2.2, s * p.2.1)

/-- Crossing of the last two strands. -/
def right (κ s q : R) (p : R × R × R) : R × R × R := (κ * p.1 + s * p.2.1, s * p.1, s * q * p.2.2)

/-- **Bound or joined, nothing between.** -/
theorem bound_or_joined (κ s q q' : R) (hq : q * q' = 1)
    (h : ∀ p, left κ s q (right κ s q (left κ s q p)) = right κ s q (left κ s q (right κ s q p))) :
    s * κ * (κ - s * (q - q')) = 0 := by
  have e := congrArg Prod.fst (h (1, 0, 0))
  simp only [left, right] at e
  linear_combination (-q') * e + (s ^ 2 * κ * q - s * κ ^ 2) * hq

/-- **The intersection numbers in letters**, for the computed table of the twenty curves. -/
theorem cross_letters : ∀ x y : Fin 20, ChargeOnLoops.cross x y =
    ChargeOnLoops.sgn (ChargeOnLoops.arrow x) * ChargeOnLoops.sgn (ChargeOnLoops.arrow y) *
      ((if (ChargeOnLoops.arrow x).1 = (ChargeOnLoops.arrow y).2 then 1 else 0) -
        (if (ChargeOnLoops.arrow x).2 = (ChargeOnLoops.arrow y).1 then 1 else 0)) := by decide +kernel

/-- `x` is the crossing, in the commutative ring that it generates over the numbers. -/
theorem unlike_not_hecke (s q q' x : R) (hq : q * q' = 1) (hx : x * x = s ^ 2)
    (h : (x - s * q) * (x + s * q') = 0) : s * (q - q') * x = 0 := by
  linear_combination hx - h - s ^ 2 * hq

end QOU.Electromagnetism.CoherentCrossings
