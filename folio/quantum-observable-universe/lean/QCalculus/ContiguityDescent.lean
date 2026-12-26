import Mathlib.Algebra.Algebra.Bilinear
import Mathlib.Algebra.Polynomial.BigOperators
import Mathlib.Tactic.ComputeDegree
import Mathlib.Tactic.LinearCombination

/-!
# Contiguity relations and continuation by descent (over `[CommRing k]`)

-- Ref: [garoufalidis-wheeler-modular] §3.3 (the continuation behind Theorem 1.4).

A sequence `g l` (a function at `z - l`) is summed against the coefficients of `∏ (1 - a_i X)` and of `∏ (1 - b_j X)`,
and up to a factor `ζ` both sums are the same value `c`. Eliminate one term:

* `shift_relation`: `(1 - ζ) g 0` as a combination of `g 1, …, g r`;
* `raising_relation`: a multiple of `c` as a combination of `g 0, …, g (r-1)`.

The second half is the continuation principle: a function that satisfies `G x = Σ_l c_l x · G (y_l x)` on a set
which all points reach by finitely many steps `x ↦ y_l x` extends to every point (`descend`, `descendAll`).

Upgraded from PR #18664 to pure `[CommRing k]` and constructive `DecidablePred` instances (zero `[Field]`,
zero local `Classical`, zero `Matrix`, zero `ℝ`).
-/

set_option autoImplicit false

namespace QCalculus.ContiguityDescent

open Finset Polynomial

section LinProd

variable {k ι : Type*} [CommRing k] [Fintype ι]

/-- `∏_i (1 - a_i X)`. -/
noncomputable def linProd (a : ι → k) : k[X] := ∏ i, (1 - C (a i) * X)

theorem linProd_degree_le (a : ι → k) : (linProd a).degree ≤ Fintype.card ι := by
  refine (degree_prod_le _ _).trans ((Finset.sum_le_card_nsmul _ _ 1 fun i _ => ?_).trans (by simp))
  compute_degree

theorem linProd_coeff_zero (a : ι → k) : (linProd a).coeff 0 = 1 := by
  rw [coeff_zero_eq_eval_zero, linProd, eval_prod]; simp

theorem linProd_ne_zero [Nontrivial k] (a : ι → k) : linProd a ≠ 0 := fun h => by
  have := linProd_coeff_zero a; rw [h] at this; simp at this

theorem linProd_coeff_card (a : ι → k) : (linProd a).coeff (Fintype.card ι) = ∏ i, -a i := by
  have h := coeff_prod_of_natDegree_le (s := (univ : Finset ι)) (fun i => 1 - C (a i) * X) 1 fun i _ => by
    refine (natDegree_sub_le _ _).trans (max_le (by simp) ((natDegree_C_mul_le _ _).trans natDegree_X_le))
  rw [card_univ, mul_one] at h
  rw [linProd, h]
  exact prod_congr rfl fun i _ => by simp [coeff_one]

end LinProd

section Relations

variable {k : Type*} [CommRing k]

/-- The linear functional `X^l ↦ g l` on polynomials. -/
noncomputable def functional (g : ℕ → k) : k[X] →ₗ[k] k := Polynomial.lsum fun l => LinearMap.mulRight k (g l)

theorem functional_eq_sum (g : ℕ → k) (p : k[X]) {n : ℕ} (hn : p.degree < n) :
    functional g p = ∑ l ∈ range n, p.coeff l * g l := by
  rcases eq_or_ne p 0 with rfl | h
  · simp
  rw [functional, lsum_apply, sum_over_range' _ (by simp) n ((natDegree_lt_iff_degree_lt h).2 hn)]
  rfl

theorem functional_X_pow_mul (g : ℕ → k) (m : ℕ) (p : k[X]) :
    functional g (X ^ m * p) = functional (fun l => g (l + m)) p := by
  induction p using Polynomial.induction_on' with
  | add p q hp hq => rw [mul_add, map_add, map_add, hp, hq]
  | monomial n c =>
    rw [X_pow_mul, monomial_mul_X_pow]
    simp [functional, lsum_apply]

theorem functional_mul (g : ℕ → k) (p u : k[X]) {n : ℕ} (hn : p.degree < n) :
    functional g (p * u) = ∑ l ∈ range n, p.coeff l * functional (fun m => g (m + l)) u := by
  have hp : p = ∑ l ∈ range n, C (p.coeff l) * X ^ l := by
    rcases eq_or_ne p 0 with rfl | h
    · simp
    · exact as_sum_range_C_mul_X_pow' p ((natDegree_lt_iff_degree_lt h).2 hn)
  conv_lhs => rw [hp]
  rw [Finset.sum_mul, map_sum]
  refine sum_congr rfl fun l _ => ?_
  rw [mul_assoc, ← smul_eq_C_mul, map_smul, functional_X_pow_mul, smul_eq_mul]

/-- **The shift relation**, solved for the value at the highest point. -/
theorem shift_relation {g : ℕ → k} {ζ c : k} {u v : k[X]} {n : ℕ} (hu : u.degree < (n + 1 : ℕ)) (hv : v.degree < (n + 1 : ℕ))
    (hu0 : u.coeff 0 = 1) (hv0 : v.coeff 0 = 1) (h1 : functional g u = c) (h2 : ζ * functional g v = c) :
    (1 - ζ) * g 0 = ∑ l ∈ range n, (ζ * v.coeff (l + 1) - u.coeff (l + 1)) * g (l + 1) := by
  rw [functional_eq_sum g u hu, sum_range_succ', hu0] at h1
  rw [functional_eq_sum g v hv, sum_range_succ', hv0] at h2
  simp only [sub_mul, sum_sub_distrib, mul_assoc, ← mul_sum]
  linear_combination h1 - h2

/-- **The raising relation**: the value `c` without the point furthest away. -/
theorem raising_relation {g : ℕ → k} {ζ c : k} {u v : k[X]} {n : ℕ} (hu : u.degree < (n + 1 : ℕ)) (hv : v.degree < (n + 1 : ℕ))
    (h1 : functional g u = c) (h2 : ζ * functional g v = c) :
    (ζ * v.coeff n - u.coeff n) * c = ∑ l ∈ range n, ζ * (v.coeff n * u.coeff l - u.coeff n * v.coeff l) * g l := by
  rw [functional_eq_sum g u hu, sum_range_succ] at h1
  rw [functional_eq_sum g v hv, sum_range_succ] at h2
  have e : ∀ l, ζ * (v.coeff n * u.coeff l - u.coeff n * v.coeff l) * g l =
      ζ * v.coeff n * (u.coeff l * g l) - ζ * u.coeff n * (v.coeff l * g l) := fun l => by ring
  simp only [e, sum_sub_distrib, ← mul_sum]
  linear_combination -(ζ * v.coeff n) * h1 + u.coeff n * h2

end Relations

section Descent

variable {k X : Type*} [CommRing k] {n : ℕ}

/-- `m` steps of the recursion `G x = Σ_l c_l x · G (y_l x)`. -/
def descend (c : Fin n → X → k) (y : Fin n → X → X) (g : X → k) : ℕ → X → k
  | 0 => g
  | m + 1 => fun x => ∑ l, c l x * descend c y g m (y l x)

/-- All `m`-fold descendants of `x` lie in `S`. -/
def Reach (y : Fin n → X → X) (S : Set X) : ℕ → X → Prop
  | 0 => fun x => x ∈ S
  | m + 1 => fun x => ∀ l, Reach y S m (y l x)

/-- `R` holds at `x` and at all its descendants up to generation `m`. -/
def Upto (y : Fin n → X → X) (R : X → Prop) : ℕ → X → Prop
  | 0 => R
  | m + 1 => fun x => R x ∧ ∀ l, Upto y R m (y l x)

variable {c : Fin n → X → k} {y : Fin n → X → X} {S : Set X} {R : X → Prop} {g : X → k}

theorem Upto.self : ∀ {m : ℕ} {x : X}, Upto y R m x → R x
  | 0, _, h => h
  | _ + 1, _, h => h.1

/-- More steps than needed give the same value. The recursion is used only at the descendants that occur. -/
theorem descend_eq (hS : ∀ x ∈ S, ∀ l, y l x ∈ S) (hg : ∀ x, R x → x ∈ S → g x = ∑ l, c l x * g (y l x)) :
    ∀ {m m' : ℕ} {x : X}, m ≤ m' → Reach y S m x → Upto y R m' x → descend c y g m' x = descend c y g m x
  | 0, 0, _, _, _, _ => rfl
  | 0, m' + 1, x, _, hx, h => by
    rw [descend, descend, hg x h.1 hx]
    exact sum_congr rfl fun l _ => by rw [descend_eq hS hg (Nat.zero_le m') (hS x hx l) (h.2 l), descend]
  | m + 1, m' + 1, x, hm, hx, h =>
    sum_congr rfl fun l _ => by rw [descend_eq hS hg (Nat.le_of_succ_le_succ hm) (hx l) (h.2 l)]

theorem Reach.trans : ∀ {i m : ℕ} {x : X}, Reach y {x | Reach y S m x} i x → Reach y S (i + m) x
  | 0, m, x, h => by rw [Nat.zero_add]; exact h
  | i + 1, m, x, h => by rw [Nat.succ_add]; exact fun l => Reach.trans (h l)

/-- The continuation of `g` from `S` to every point with a level, computed with the least number of steps. -/
def descendAll (c : Fin n → X → k) (y : Fin n → X → X) (S : Set X)
    [DecidablePred fun x => ∃ m, Reach y S m x] [∀ x, DecidablePred (Reach y S · x)]
    (g : X → k) (x : X) : k :=
  if h : ∃ m, Reach y S m x then descend c y g (Nat.find h) x else 0

theorem descendAll_eq [DecidablePred fun x => ∃ m, Reach y S m x] [∀ x, DecidablePred (Reach y S · x)]
    (hS : ∀ x ∈ S, ∀ l, y l x ∈ S) (hg : ∀ x, R x → x ∈ S → g x = ∑ l, c l x * g (y l x)) {m : ℕ}
    {x : X} (hx : Reach y S m x) (hR : Upto y R m x) : descendAll c y S g x = descend c y g m x := by
  have h : ∃ m, Reach y S m x := ⟨m, hx⟩
  rw [descendAll, dif_pos h]
  exact (descend_eq hS hg (Nat.find_min' h hx) (Nat.find_spec h) hR).symm

theorem descendAll_of_mem [DecidablePred fun x => ∃ m, Reach y S m x] [∀ x, DecidablePred (Reach y S · x)]
    {x : X} (hx : x ∈ S) : descendAll c y S g x = g x := by
  have h : ∃ m, Reach y S m x := ⟨0, hx⟩
  rw [descendAll, dif_pos h, (Nat.find_eq_zero h).2 hx, descend]

end Descent

end QCalculus.ContiguityDescent
