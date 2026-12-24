import Mathlib.Algebra.Polynomial.BigOperators
import Mathlib.Tactic

/-!
# Contiguity relations and continuation by descent

-- Ref: [garoufalidis-wheeler-modular] §3.3 (the continuation behind Theorem 1.4).

A sequence `g l` (a function at `z - l`) is summed against the coefficients of `∏ (1 - a_i X)` and of `∏ (1 - b_j X)`,
and up to a factor `ζ` both sums are the same value `c`. Eliminate one term:

* `shift_relation`: `(1 - ζ) g 0` as a combination of `g 1, …, g r`;
* `raising_relation`: a multiple of `c` as a combination of `g 0, …, g (r-1)`.

The second half is the continuation principle: a function that satisfies `G x = Σ_l c_l x · G (y_l x)` on a set
which all points reach by finitely many steps `x ↦ y_l x` extends to every point (`descend`, `descendAll`).
-/

set_option autoImplicit false

namespace QCalculus.ContiguityDescent

open Finset Polynomial

section LinProd

variable {k ι : Type*} [Field k] [Fintype ι]

/-- `∏_i (1 - a_i X)`. -/
noncomputable def linProd (a : ι → k) : k[X] := ∏ i, (1 - C (a i) * X)

theorem linProd_degree_le (a : ι → k) : (linProd a).degree ≤ Fintype.card ι := by
  refine (degree_prod_le _ _).trans ((Finset.sum_le_card_nsmul _ _ 1 fun i _ => ?_).trans (by simp))
  compute_degree

theorem linProd_coeff_zero (a : ι → k) : (linProd a).coeff 0 = 1 := by
  rw [coeff_zero_eq_eval_zero, linProd, eval_prod]; simp

theorem linProd_ne_zero (a : ι → k) : linProd a ≠ 0 := fun h => by
  have := linProd_coeff_zero a; rw [h] at this; simp at this

theorem linProd_coeff_card (a : ι → k) : (linProd a).coeff (Fintype.card ι) = ∏ i, -a i := by
  have h := coeff_prod_of_natDegree_le (s := (univ : Finset ι)) (fun i => 1 - C (a i) * X) 1 fun i _ => by
    refine (natDegree_sub_le _ _).trans (max_le (by simp) ((natDegree_C_mul_le _ _).trans natDegree_X_le))
  rw [card_univ, mul_one] at h
  rw [linProd, h]
  exact prod_congr rfl fun i _ => by simp [coeff_one]

end LinProd

section Relations

variable {k : Type*} [Field k]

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

variable {c : Fin n → X → k} {y : Fin n → X → X} {S : Set X} {g : X → k}

theorem Reach.succ (hS : ∀ x ∈ S, ∀ l, y l x ∈ S) : ∀ {m : ℕ} {x : X}, Reach y S m x → Reach y S (m + 1) x
  | 0, x, h => fun l => hS x h l
  | m + 1, _, h => fun l => Reach.succ hS (m := m) (h l)

theorem Reach.mono (hS : ∀ x ∈ S, ∀ l, y l x ∈ S) {m m' : ℕ} (h : m ≤ m') {x : X} (hx : Reach y S m x) :
    Reach y S m' x := by
  induction h with
  | refl => exact hx
  | step _ ih => exact ih.succ hS

theorem descend_succ (hg : ∀ x ∈ S, g x = ∑ l, c l x * g (y l x)) :
    ∀ {m : ℕ} {x : X}, Reach y S m x → descend c y g (m + 1) x = descend c y g m x
  | 0, x, h => (hg x h).symm
  | m + 1, x, h => sum_congr rfl fun l _ => by rw [descend_succ hg (h l)]

theorem descend_eq (hS : ∀ x ∈ S, ∀ l, y l x ∈ S) (hg : ∀ x ∈ S, g x = ∑ l, c l x * g (y l x)) {m m' : ℕ} (h : m ≤ m')
    {x : X} (hx : Reach y S m x) : descend c y g m' x = descend c y g m x := by
  induction h with
  | refl => rfl
  | step h ih => rw [descend_succ hg (hx.mono hS h), ih]

open Classical in
/-- The continuation of `g` from `S` to every point with a level. -/
noncomputable def descendAll (c : Fin n → X → k) (y : Fin n → X → X) (S : Set X) (g : X → k) (x : X) : k :=
  if h : ∃ m, Reach y S m x then descend c y g (Nat.find h) x else 0

theorem descendAll_eq (hS : ∀ x ∈ S, ∀ l, y l x ∈ S) (hg : ∀ x ∈ S, g x = ∑ l, c l x * g (y l x)) {m : ℕ} {x : X}
    (hx : Reach y S m x) : descendAll c y S g x = descend c y g m x := by
  classical
  have h : ∃ m, Reach y S m x := ⟨m, hx⟩
  rw [descendAll, dif_pos h]
  exact (descend_eq hS hg (Nat.find_min' h hx) (Nat.find_spec h)).symm

theorem descendAll_rec (hS : ∀ x ∈ S, ∀ l, y l x ∈ S) (hg : ∀ x ∈ S, g x = ∑ l, c l x * g (y l x)) {m : ℕ} {x : X}
    (hx : Reach y S m x) : descendAll c y S g x = ∑ l, c l x * descendAll c y S g (y l x) := by
  have hx' := hx.succ hS
  rw [descendAll_eq hS hg hx']
  exact sum_congr rfl fun l _ => by rw [descendAll_eq hS hg (hx' l)]

/-- **Uniqueness**: a function with the same recursion on a stable set, equal to `g` on `S`, is the continuation. -/
theorem descend_unique {T : Set X} {G : X → k} (hT : ∀ x ∈ T, ∀ l, y l x ∈ T)
    (hG : ∀ x ∈ T, G x = ∑ l, c l x * G (y l x)) (hGg : ∀ x ∈ T, x ∈ S → G x = g x) :
    ∀ {m : ℕ} {x : X}, x ∈ T → Reach y S m x → G x = descend c y g m x
  | 0, x, hx, h => hGg x hx h
  | m + 1, x, hx, h => by
    rw [hG x hx]
    exact sum_congr rfl fun l _ => by rw [descend_unique hT hG hGg (hT x hx l) (h l)]

end Descent

end QCalculus.ContiguityDescent
