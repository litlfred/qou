import Mathlib.LinearAlgebra.Lagrange
import Mathlib.Algebra.Polynomial.BigOperators
import Mathlib.Tactic

/-!
# Contiguity relations and continuation by descent

-- Ref: [garoufalidis-wheeler-modular] §3.3 (the continuation behind Theorem 1.4).

Two linear relations tie a sequence `g l` (a function at `z - l`) to a sequence `h l` (the same function with
lowered numerator parameters). They invert each other through a Bézout identity between `∏ (1 - a_i X)` and
`∏ (1 - b_j X)`:

* `bezout`: explicit cofactors, by Lagrange interpolation at the points `1/b_j` and `1/a_i`;
* `contiguity_inverse`: `g 0` as a combination of the `h l`, `l < r`;
* `shift_relation`: `(1 - ζ) g 0` as a combination of `g 1, …, g r`.

The second half is the continuation principle: a function that satisfies `G x = Σ_l c_l x · G (y_l x)` on a set
which all points reach by finitely many steps `x ↦ y_l x` extends to every point (`descend`, `descendAll`).
No division by an unnamed determinant occurs: the only denominators are values `1 - a_i/b_j`, `1 - a_i/a_k`, `1 - b_i/b_k`.
-/

set_option autoImplicit false

namespace QCalculus.ContiguityDescent

open Finset Polynomial

section Bezout

variable {k ι : Type*} [Field k] [Fintype ι]

/-- `∏_i (1 - a_i X)`. -/
noncomputable def linProd (a : ι → k) : k[X] := ∏ i, (1 - C (a i) * X)

theorem linProd_degree_le (a : ι → k) : (linProd a).degree ≤ Fintype.card ι := by
  refine (degree_prod_le _ _).trans ((Finset.sum_le_card_nsmul _ _ 1 fun i _ => ?_).trans (by simp))
  compute_degree

theorem linProd_eval_inv {a : ι → k} (i : ι) (h : a i ≠ 0) : (linProd a).eval (a i)⁻¹ = 0 := by
  rw [linProd, eval_prod]
  exact prod_eq_zero (mem_univ i) (by simp [h])

theorem linProd_coeff_zero (a : ι → k) : (linProd a).coeff 0 = 1 := by
  rw [coeff_zero_eq_eval_zero, linProd, eval_prod]; simp

theorem linProd_ne_zero (a : ι → k) : linProd a ≠ 0 := fun h => by
  have := linProd_coeff_zero a; rw [h] at this; simp at this

variable [DecidableEq ι]

/-- The cofactor of `∏ (1 - a_i X)`: the polynomial of degree `< r` with the values `1/∏ (1 - a_i/b_j)` at `1/b_j`. -/
noncomputable def cofactor (a b : ι → k) : k[X] :=
  ∑ j, C (((linProd a).eval (b j)⁻¹)⁻¹) * Lagrange.basis univ (fun l => (b l)⁻¹) j

theorem cofactor_degree_lt (a : ι → k) {b : ι → k} (hb : Function.Injective b) :
    (cofactor a b).degree < Fintype.card ι := by
  have h := Lagrange.degree_interpolate_lt (s := univ) (v := fun l => (b l)⁻¹)
    (fun j => ((linProd a).eval (b j)⁻¹)⁻¹) (inv_injective.comp hb).injOn
  rwa [Lagrange.interpolate_apply] at h

theorem cofactor_eval (a : ι → k) {b : ι → k} (hb : Function.Injective b) (j : ι) :
    (cofactor a b).eval (b j)⁻¹ = ((linProd a).eval (b j)⁻¹)⁻¹ := by
  have h := Lagrange.eval_interpolate_at_node (s := univ) (v := fun l => (b l)⁻¹)
    (fun j => ((linProd a).eval (b j)⁻¹)⁻¹) (inv_injective.comp hb).injOn (mem_univ j)
  rwa [Lagrange.interpolate_apply] at h

omit [DecidableEq ι] in
theorem linProd_eval_ne_zero {a b : ι → k} (h0 : ∀ j, b j ≠ 0) (hab : ∀ i j, a i ≠ b j) (j : ι) :
    (linProd a).eval (b j)⁻¹ ≠ 0 := by
  rw [linProd, eval_prod]
  refine prod_ne_zero_iff.2 fun i _ => ?_
  simp only [eval_sub, eval_one, eval_mul, eval_C, eval_X]
  intro h
  exact hab i j (by rw [sub_eq_zero, eq_mul_inv_iff_mul_eq₀ (h0 j), one_mul] at h; exact h.symm)

/-- **The Bézout identity** for `∏ (1 - a_i X)` and `∏ (1 - b_j X)`, with explicit cofactors. -/
theorem bezout [Nonempty ι] {a b : ι → k} (ha0 : ∀ i, a i ≠ 0) (hb0 : ∀ j, b j ≠ 0) (ha : Function.Injective a)
    (hb : Function.Injective b) (hab : ∀ i j, a i ≠ b j) :
    cofactor a b * linProd a + cofactor b a * linProd b = 1 := by
  have hv : Function.Injective (Sum.elim (fun i => (a i)⁻¹) fun j => (b j)⁻¹) := by
    rintro (i | i) (j | j) h <;> simp only [Sum.elim_inl, Sum.elim_inr] at h
    · rw [ha (inv_injective h)]
    · exact absurd (inv_injective h) (hab i j)
    · exact absurd (inv_injective h).symm (hab j i)
    · rw [hb (inv_injective h)]
  have hc : 0 < Fintype.card ι := Fintype.card_pos
  have hcard : ((univ : Finset (ι ⊕ ι)).card : WithBot ℕ) = (Fintype.card ι : WithBot ℕ) + Fintype.card ι := by
    rw [card_univ, Fintype.card_sum]; push_cast; rfl
  have hdeg : ∀ (a b : ι → k), Function.Injective b →
      (cofactor a b * linProd a).degree < (univ : Finset (ι ⊕ ι)).card := fun a b hb => by
    rw [hcard]
    refine (degree_mul_le _ _).trans_lt ?_
    refine WithBot.add_lt_add_of_lt_of_le ?_ (cofactor_degree_lt a hb) (linProd_degree_le a)
    exact fun h => linProd_ne_zero a (degree_eq_bot.1 h)
  refine Polynomial.eq_of_degrees_lt_of_eval_index_eq (s := univ) (v := Sum.elim (fun i => (a i)⁻¹) fun j => (b j)⁻¹)
    hv.injOn ((degree_add_le _ _).trans_lt (max_lt (hdeg a b hb) (hdeg b a ha))) ?_ ?_
  · rw [degree_one, card_univ, Fintype.card_sum]; exact_mod_cast (by omega : 0 < Fintype.card ι + Fintype.card ι)
  · rintro (i | j) -
    · simp only [Sum.elim_inl, eval_add, eval_mul, eval_one]
      rw [linProd_eval_inv i (ha0 i), mul_zero, zero_add, cofactor_eval b ha,
        inv_mul_cancel₀ (linProd_eval_ne_zero ha0 (fun i j => (hab j i).symm) i)]
    · simp only [Sum.elim_inr, eval_add, eval_mul, eval_one]
      rw [linProd_eval_inv j (hb0 j), mul_zero, add_zero, cofactor_eval a hb,
        inv_mul_cancel₀ (linProd_eval_ne_zero hb0 hab j)]

end Bezout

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

/-- **Inverse contiguity.** If the sequence `h` is `g` pushed through `u` and, up to the units `ζ l`, also `g` pushed
through `v`, and `P u + Q v = 1`, then `g 0` is a combination of the `h l`. -/
theorem contiguity_inverse {g h ζ : ℕ → k} {u v P Q : k[X]} {n : ℕ} (hP : P.degree < n) (hQ : Q.degree < n)
    (hPQ : P * u + Q * v = 1) (hζ : ∀ l, ζ l ≠ 0) (hu : ∀ l, functional (fun m => g (m + l)) u = h l)
    (hv : ∀ l, ζ l * functional (fun m => g (m + l)) v = h l) :
    g 0 = ∑ l ∈ range n, (P.coeff l + Q.coeff l * (ζ l)⁻¹) * h l := by
  have h1 : functional g 1 = g 0 := by
    rw [functional_eq_sum g 1 (n := 1) (by simp)]; simp
  rw [← h1, ← hPQ, map_add, functional_mul g P u hP, functional_mul g Q v hQ, ← sum_add_distrib]
  refine sum_congr rfl fun l _ => ?_
  rw [hu l, add_mul, mul_assoc, ← hv l, inv_mul_cancel_left₀ (hζ l)]

/-- **The shift relation**, solved for the value at the highest point. -/
theorem shift_relation {g : ℕ → k} {ζ c : k} {u v : k[X]} {n : ℕ} (hu : u.degree < (n + 1 : ℕ)) (hv : v.degree < (n + 1 : ℕ))
    (hu0 : u.coeff 0 = 1) (hv0 : v.coeff 0 = 1) (h1 : functional g u = c) (h2 : ζ * functional g v = c) :
    (1 - ζ) * g 0 = ∑ l ∈ range n, (ζ * v.coeff (l + 1) - u.coeff (l + 1)) * g (l + 1) := by
  rw [functional_eq_sum g u hu, sum_range_succ', hu0] at h1
  rw [functional_eq_sum g v hv, sum_range_succ', hv0] at h2
  simp only [sub_mul, sum_sub_distrib, mul_assoc, ← mul_sum]
  linear_combination h1 - h2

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
