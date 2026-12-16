import Mathlib.Algebra.BigOperators.Group.List.Basic
import Mathlib.Data.List.Perm.Basic
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Algebra.BigOperators.Ring.List
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# The two-term mass tower depends only on slot counts; its binding is quadratic in `(Z, N)`

Pure algebra; no physical reading and no measured value.

`ident:mass-endomorphism-tower` evaluates a braid on `n` generators from its slot volumes
`V₀, …, V_{n−2}` as

  `𝔪 = |∏ Vᵢ| + Σᵢ g(Vᵢ) + w · Σ_{i<j} g(Vᵢ Vⱼ)`,   `g(x) = −Li₂^q(−|x|)`, `w = z²`.

This file keeps `g` and `w` abstract (any function, any weight) and proves:

* `pairSumL_append`: the induction step. Appending slots adds their own pair sum and the cross
  sum with every slot already present.
* `pairSumL_perm`, `singleSumL_perm`: the tower does not depend on the order of the slots.
* `core_expand`: on a list made of `c` copies of each value `t`, the tower is a function of the
  counts alone (`countCore`).
* `binding_closed_form`: for the atom slot list of the chain atom word (two slots per proton
  `p₁, p₂`, two per neutron `n₁, n₂`, `Z − 1` pp bonds, one pn bond, `N − 1` nn bonds) against
  the free list (bond slots replaced by the unit), with `Z = a + 1`, `N = b + 1`, the binding
  `B = core(free) − core(atom)` is an explicit quadratic polynomial in `(a, b)`. Everything is over a
  commutative ring, so the file states `2B` with doubled coefficients (no division).
* `binding_second_diff_Z`, `binding_second_diff_N`, `binding_mixed_diff`, `binding_diag`: the
  recursion in `Z` and `N` and its constant second differences.
* `kappa_eq_zero_of_linear`: if the binding on `Z = N` is affine in `A`, then `2κ = 0` for the
  (doubled) quadratic coefficient `κ = c20 + c11 + c02`. The `A²` growth comes only from the all-pairs
  term: `c20`, `c11`, `c02` are `w` times the change in pair interaction when a unit slot is
  replaced by a bond slot.
* `prod_atom`: the product term of the atom list is the free one times `bppᵃ · bpn · bnnᵇ`.

Which slot values the production word carries is a fact about the word
(`computations/mass_at_3A_proper.py`, `atom_braid_word_3A`), checked by
`exact_atom_trace.py`; this file takes the values as variables.
-/

namespace QOU.MassTheory.TwoTermTowerCounts

open List

section Lists

variable {R : Type*} [CommRing R] (g : R → R)

/-- Sum of `g(vᵢ vⱼ)` over the pairs `i < j` of a list. -/
def pairSumL : List R → R
  | [] => 0
  | v :: l => (l.map fun u => g (v * u)).sum + pairSumL l

/-- Sum of `g(vᵢ)`. -/
def singleSumL (l : List R) : R := (l.map g).sum

/-- Cross sum `Σ_{v ∈ l₁, u ∈ l₂} g(v u)`. -/
def crossSum (l₁ l₂ : List R) : R := (l₁.map fun v => (l₂.map fun u => g (v * u)).sum).sum

/-- The two sums of the tower (the product term is kept separately). -/
def core (w : R) (l : List R) : R := singleSumL g l + w * pairSumL g l

/-- **Induction step.** Appending slots adds their pair sum and the cross sum with the old slots. -/
theorem pairSumL_append (l₁ l₂ : List R) :
    pairSumL g (l₁ ++ l₂) = pairSumL g l₁ + pairSumL g l₂ + crossSum g l₁ l₂ := by
  induction l₁ with
  | nil => simp [pairSumL, crossSum]
  | cons v l ih =>
    simp only [cons_append, pairSumL, ih, crossSum, map_cons, sum_cons, map_append, sum_append]
    ring

theorem pairSumL_perm {l l' : List R} (h : l.Perm l') : pairSumL g l = pairSumL g l' := by
  induction h with
  | nil => rfl
  | cons x h ih => rw [pairSumL, pairSumL, ih, (h.map _).sum_eq]
  | swap x y l =>
    simp only [pairSumL, map_cons, sum_cons, mul_comm x y]
    ring
  | trans _ _ ih₁ ih₂ => exact ih₁.trans ih₂

theorem singleSumL_perm {l l' : List R} (h : l.Perm l') : singleSumL g l = singleSumL g l' :=
  (h.map g).sum_eq

/-- The tower does not depend on the order of the slots. -/
theorem core_perm (w : R) {l l' : List R} (h : l.Perm l') : core g w l = core g w l' := by
  rw [core, core, singleSumL_perm g h, pairSumL_perm g h]

/-- A list given by (value, multiplicity) pairs, expanded slot by slot. -/
def expand : List (R × ℕ) → List R
  | [] => []
  | p :: l => replicate p.2 p.1 ++ expand l

theorem sum_map_expand (f : R → R) (l : List (R × ℕ)) :
    ((expand l).map f).sum = (l.map fun p => (p.2 : R) * f p.1).sum := by
  induction l with
  | nil => simp [expand]
  | cons p l ih =>
    simp [expand, map_append, sum_append, ih, map_replicate, sum_replicate, nsmul_eq_mul]

theorem prod_expand (l : List (R × ℕ)) :
    (expand l).prod = (l.map fun p => p.1 ^ p.2).prod := by
  induction l with
  | nil => simp [expand]
  | cons p l ih => simp [expand, prod_append, ih, prod_replicate]

theorem pairSumL_replicate (n : ℕ) (t : R) :
    pairSumL g (replicate n t) = (n.choose 2 : R) * g (t * t) := by
  induction n with
  | zero => simp [pairSumL]
  | succ n ih =>
    rw [replicate_succ, pairSumL, ih, map_replicate, sum_replicate, nsmul_eq_mul,
      Nat.choose_succ_succ, Nat.choose_one_right]
    push_cast
    ring

/-- Pair sum in count form. -/
def countPair : List (R × ℕ) → R
  | [] => 0
  | p :: l => (p.2.choose 2 : R) * g (p.1 * p.1)
      + (l.map fun u => (p.2 : R) * u.2 * g (p.1 * u.1)).sum + countPair l

/-- Single sum in count form. -/
def countSingle (l : List (R × ℕ)) : R := (l.map fun p => (p.2 : R) * g p.1).sum

/-- The tower in count form. -/
def countCore (w : R) (l : List (R × ℕ)) : R := countSingle g l + w * countPair g l

theorem pairSumL_expand (l : List (R × ℕ)) : pairSumL g (expand l) = countPair g l := by
  induction l with
  | nil => simp [expand, pairSumL, countPair]
  | cons p l ih =>
    rw [expand, pairSumL_append, ih, pairSumL_replicate, countPair, crossSum, map_replicate,
      sum_replicate, nsmul_eq_mul, sum_map_expand, ← sum_map_mul_left]
    simp only [mul_assoc]
    ring

/-- **The tower depends only on the counts.** -/
theorem core_expand (w : R) (l : List (R × ℕ)) : core g w (expand l) = countCore g w l := by
  rw [core, countCore, pairSumL_expand, singleSumL, sum_map_expand, countSingle]

end Lists

section Nuclear

variable {K : Type*} [CommRing K]
variable (g : K → K) (w p₁ p₂ n₁ n₂ bpp bpn bnn : K)

/-- `2 · C(n, 2) = n (n − 1)`, division-free. -/
theorem two_mul_choose_two (n : ℕ) : (2 : K) * (n.choose 2 : K) = n * ((n : K) - 1) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Nat.choose_succ_succ, Nat.choose_one_right]
    push_cast
    rw [mul_add, ih]
    ring

/-- Atom slot counts, `Z = a + 1`, `N = b + 1`. -/
def atomCounts (a b : ℕ) : List (K × ℕ) :=
  [(p₁, a + 1), (p₂, a + 1), (n₁, b + 1), (n₂, b + 1), (bpp, a), (bpn, 1), (bnn, b)]

/-- Free slot counts: the `A − 1 = a + b + 1` interface slots carry the unit. -/
def freeCounts (a b : ℕ) : List (K × ℕ) :=
  [(p₁, a + 1), (p₂, a + 1), (n₁, b + 1), (n₂, b + 1), (1, a + b + 1)]

/-- Binding of the two sums: free tower minus atom tower, slot by slot. -/
def binding (a b : ℕ) : K :=
  core g w (expand (freeCounts p₁ p₂ n₁ n₂ a b))
    - core g w (expand (atomCounts p₁ p₂ n₁ n₂ bpp bpn bnn a b))

/-! The coefficients below are **twice** the coefficients of the quadratic `B(a, b)`, so that
every statement is division-free over a commutative ring. -/

/-- Twice the constant coefficient. -/
def c00 : K :=
  2 * (g 1 - g bpn + w * (g (p₁ * 1) + g (p₂ * 1) + g (n₁ * 1) + g (n₂ * 1))
    - w * (g (p₁ * bpn) + g (p₂ * bpn) + g (n₁ * bpn) + g (n₂ * bpn)))

/-- Twice the coefficient of `a`. -/
def c10 : K :=
  2 * (g 1 - g bpp) + w * (g (1 * 1) + 4 * g (p₁ * 1) + 4 * g (p₂ * 1) + 2 * g (n₁ * 1)
      + 2 * g (n₂ * 1))
    - w * (-g (bpp * bpp) + 2 * g (p₁ * bpp) + 2 * g (p₂ * bpp) + 2 * g (n₁ * bpp)
      + 2 * g (n₂ * bpp) + 2 * g (bpp * bpn) + 2 * g (p₁ * bpn) + 2 * g (p₂ * bpn))

/-- Twice the coefficient of `b`. -/
def c01 : K :=
  2 * (g 1 - g bnn) + w * (g (1 * 1) + 2 * g (p₁ * 1) + 2 * g (p₂ * 1) + 4 * g (n₁ * 1)
      + 4 * g (n₂ * 1))
    - w * (-g (bnn * bnn) + 2 * g (p₁ * bnn) + 2 * g (p₂ * bnn) + 2 * g (n₁ * bnn)
      + 2 * g (n₂ * bnn) + 2 * g (bpn * bnn) + 2 * g (n₁ * bpn) + 2 * g (n₂ * bpn))

/-- Twice the coefficient of `a²`: a unit slot replaced by a pp bond slot, against itself and
the protons. -/
def c20 : K :=
  w * ((g (1 * 1) - g (bpp * bpp)) + 2 * (g (p₁ * 1) - g (p₁ * bpp))
    + 2 * (g (p₂ * 1) - g (p₂ * bpp)))

/-- Twice the coefficient of `a b`. -/
def c11 : K :=
  2 * (w * ((g (1 * 1) - g (bpp * bnn)) + (g (p₁ * 1) - g (p₁ * bnn))
    + (g (p₂ * 1) - g (p₂ * bnn)) + (g (n₁ * 1) - g (n₁ * bpp)) + (g (n₂ * 1) - g (n₂ * bpp))))

/-- Twice the coefficient of `b²`. -/
def c02 : K :=
  w * ((g (1 * 1) - g (bnn * bnn)) + 2 * (g (n₁ * 1) - g (n₁ * bnn))
    + 2 * (g (n₂ * 1) - g (n₂ * bnn)))

/-- **Closed form.** Twice the binding is a quadratic polynomial in `(a, b) = (Z − 1, N − 1)`. -/
theorem binding_closed_form (a b : ℕ) :
    2 * binding g w p₁ p₂ n₁ n₂ bpp bpn bnn a b =
      c00 g w p₁ p₂ n₁ n₂ bpn + c10 g w p₁ p₂ n₁ n₂ bpp bpn * a
        + c01 g w p₁ p₂ n₁ n₂ bpn bnn * b + c20 g w p₁ p₂ bpp * a ^ 2
        + c11 g w p₁ p₂ n₁ n₂ bpp bnn * (a * b) + c02 g w n₁ n₂ bnn * b ^ 2 := by
  have hab := two_mul_choose_two (K := K) (a + b + 1)
  have ha := two_mul_choose_two (K := K) a
  have hb := two_mul_choose_two (K := K) b
  simp only [binding, core_expand, countCore, countSingle, countPair, freeCounts, atomCounts,
    map_cons, map_nil, sum_cons, sum_nil, c00, c10, c01, c20, c11, c02]
  have h12 : Nat.choose 1 2 = 0 := rfl
  simp only [h12, Nat.cast_zero, zero_mul, zero_add, add_zero] at hab ⊢
  push_cast at ha hb hab ⊢
  linear_combination (w * g (1 * 1)) * hab - (w * g (bpp * bpp)) * ha - (w * g (bnn * bnn)) * hb

/-- First step in `Z`. -/
theorem binding_step_Z (a b : ℕ) :
    2 * binding g w p₁ p₂ n₁ n₂ bpp bpn bnn (a + 1) b =
      2 * binding g w p₁ p₂ n₁ n₂ bpp bpn bnn a b + c10 g w p₁ p₂ n₁ n₂ bpp bpn
        + c20 g w p₁ p₂ bpp * (2 * a + 1) + c11 g w p₁ p₂ n₁ n₂ bpp bnn * b := by
  rw [binding_closed_form, binding_closed_form]; push_cast; ring

/-- First step in `N`. -/
theorem binding_step_N (a b : ℕ) :
    2 * binding g w p₁ p₂ n₁ n₂ bpp bpn bnn a (b + 1) =
      2 * binding g w p₁ p₂ n₁ n₂ bpp bpn bnn a b + c01 g w p₁ p₂ n₁ n₂ bpn bnn
        + c02 g w n₁ n₂ bnn * (2 * b + 1) + c11 g w p₁ p₂ n₁ n₂ bpp bnn * a := by
  rw [binding_closed_form, binding_closed_form]; push_cast; ring

theorem binding_second_diff_Z (a b : ℕ) :
    2 * (binding g w p₁ p₂ n₁ n₂ bpp bpn bnn (a + 2) b
      - 2 * binding g w p₁ p₂ n₁ n₂ bpp bpn bnn (a + 1) b
      + binding g w p₁ p₂ n₁ n₂ bpp bpn bnn a b) = 2 * c20 g w p₁ p₂ bpp := by
  have h0 := binding_closed_form g w p₁ p₂ n₁ n₂ bpp bpn bnn a b
  have h1 := binding_closed_form g w p₁ p₂ n₁ n₂ bpp bpn bnn (a + 1) b
  have h2 := binding_closed_form g w p₁ p₂ n₁ n₂ bpp bpn bnn (a + 2) b
  push_cast at h0 h1 h2
  linear_combination h2 - 2 * h1 + h0

theorem binding_second_diff_N (a b : ℕ) :
    2 * (binding g w p₁ p₂ n₁ n₂ bpp bpn bnn a (b + 2)
      - 2 * binding g w p₁ p₂ n₁ n₂ bpp bpn bnn a (b + 1)
      + binding g w p₁ p₂ n₁ n₂ bpp bpn bnn a b) = 2 * c02 g w n₁ n₂ bnn := by
  have h0 := binding_closed_form g w p₁ p₂ n₁ n₂ bpp bpn bnn a b
  have h1 := binding_closed_form g w p₁ p₂ n₁ n₂ bpp bpn bnn a (b + 1)
  have h2 := binding_closed_form g w p₁ p₂ n₁ n₂ bpp bpn bnn a (b + 2)
  push_cast at h0 h1 h2
  linear_combination h2 - 2 * h1 + h0

theorem binding_mixed_diff (a b : ℕ) :
    2 * (binding g w p₁ p₂ n₁ n₂ bpp bpn bnn (a + 1) (b + 1)
      - binding g w p₁ p₂ n₁ n₂ bpp bpn bnn (a + 1) b
      - binding g w p₁ p₂ n₁ n₂ bpp bpn bnn a (b + 1)
      + binding g w p₁ p₂ n₁ n₂ bpp bpn bnn a b) = c11 g w p₁ p₂ n₁ n₂ bpp bnn := by
  have h0 := binding_closed_form g w p₁ p₂ n₁ n₂ bpp bpn bnn a b
  have h1 := binding_closed_form g w p₁ p₂ n₁ n₂ bpp bpn bnn (a + 1) b
  have h2 := binding_closed_form g w p₁ p₂ n₁ n₂ bpp bpn bnn a (b + 1)
  have h3 := binding_closed_form g w p₁ p₂ n₁ n₂ bpp bpn bnn (a + 1) (b + 1)
  push_cast at h0 h1 h2 h3
  linear_combination h3 - h1 - h2 + h0

/-- Twice the quadratic coefficient on the diagonal `Z = N`. -/
def kappa : K := c20 g w p₁ p₂ bpp + c11 g w p₁ p₂ n₁ n₂ bpp bnn + c02 g w n₁ n₂ bnn

/-- On `Z = N = n + 1`: `2B = κ n² + (c10 + c01) n + c00` (doubled coefficients). -/
theorem binding_diag (n : ℕ) :
    2 * binding g w p₁ p₂ n₁ n₂ bpp bpn bnn n n =
      kappa g w p₁ p₂ n₁ n₂ bpp bnn * n ^ 2
        + (c10 g w p₁ p₂ n₁ n₂ bpp bpn + c01 g w p₁ p₂ n₁ n₂ bpn bnn) * n
        + c00 g w p₁ p₂ n₁ n₂ bpn := by
  rw [binding_closed_form, kappa]; ring

/-- **No saturation without `κ = 0`.** If the binding on `Z = N` is affine in `n`, then
`2κ = 0` (so `κ = 0` in any ring without 2-torsion). -/
theorem kappa_eq_zero_of_linear (c d : K)
    (h : ∀ n : ℕ, binding g w p₁ p₂ n₁ n₂ bpp bpn bnn n n = c * n + d) :
    2 * kappa g w p₁ p₂ n₁ n₂ bpp bnn = 0 := by
  have h0 := binding_diag g w p₁ p₂ n₁ n₂ bpp bpn bnn 0
  have h1 := binding_diag g w p₁ p₂ n₁ n₂ bpp bpn bnn 1
  have h2 := binding_diag g w p₁ p₂ n₁ n₂ bpp bpn bnn 2
  rw [h] at h0 h1 h2
  push_cast at h0 h1 h2
  linear_combination -(h2 - 2 * h1 + h0)

/-- **Product term.** -/
theorem prod_atom (a b : ℕ) :
    (expand (atomCounts p₁ p₂ n₁ n₂ bpp bpn bnn a b)).prod =
      (expand (freeCounts p₁ p₂ n₁ n₂ a b)).prod * (bpp ^ a * bpn * bnn ^ b) := by
  simp only [prod_expand, atomCounts, freeCounts, map_cons, map_nil, prod_cons, prod_nil,
    one_pow, pow_one]
  ring

end Nuclear

end QOU.MassTheory.TwoTermTowerCounts
