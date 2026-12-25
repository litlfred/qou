import BraidKnotOctonion.HeckeTensorFrobenius
import BraidKnotOctonion.SchurTwoBranching

/-!
# Two-row characters of the Hecke algebra are differences of weight traces

`H_{n+1}(q)` acts on `V^{⊗(n+1)}`, `V = R²`, by the Jimbo braiding, which preserves the number of
letters `1` in a word. Let `W_w(h)` be the trace of `h` on the words with `w` letters `1`. For a
two-row diagram `(a, b)` with `a + b = n + 1` cells,

`χ^{(a,b)}(h) = W_a(h) − W_{a+1}(h)`.

This is `character_twoRow`, over every commutative ring in which `q` and the `1 − q^m`, `m ≠ 0`, are
units, and `χ` is the character of the seminormal representation, the Specht module of the shape.

Proof. By Ram's Theorem 3.8 (`trace_diag_eq`) in two letters `1, t`,
`∑_w W_w(h) t^w = ∑_λ χ^λ(h) s_λ(1, t)`. The Schur polynomial `s_{(a,b)}(1, t)` is
`t^b + ⋯ + t^a`, and `s_λ(1, t) = 0` for three rows or more. The identity holds at the points
`t = q^k`, whose differences are units, so the coefficients agree (`coeff_eq_zero_of_pow`):
`W_w` is the sum of the characters of the `(a, b)` with `b ≤ w ≤ a` (`weightTr_eq`). This also gives
the mirror symmetry `W_w = W_{n+1−w}` (`weightTr_symm`).

-- Ref: [ram1991-frobenius-formula] Theorem 3.8; [jimbo1986].
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.TwoRowWeight

open Finset QOU.Mathlib QOU.SchurWeyl QOU.SchurWeyl.GenericParameter QOU.SchurWeyl.HeckeFrobenius
open QOU.SchurWeyl.HeckeTensorFrobenius QOU.SchurWeyl.MarkovWeights QOU.Braiding.JimboCoproduct
open QOU.Mathlib.RSSYTSchur

variable {R : Type*} [CommRing R] {q qi : R} {n : ℕ}

/-! ### Coefficients of a polynomial from its values at powers of `q` -/

/-- A polynomial of degree less than `N` that vanishes at `N` points with unit differences is `0`. -/
theorem poly_eq_zero (t : ℕ → R) (ht : ∀ i j, i < j → IsUnit (t i - t j)) (N : ℕ)
    (p : Polynomial R) (hd : p.degree < N) (hp : ∀ k < N, p.eval (t k) = 0) : p = 0 := by
  induction N generalizing p with
  | zero => exact Polynomial.degree_eq_bot.1 (by simpa using hd)
  | succ N ih =>
    nontriviality R
    obtain ⟨r, rfl⟩ := Polynomial.dvd_iff_isRoot.2 (hp N (Nat.lt_succ_self N))
    have hr : r = 0 := by
      refine ih r ?_ fun k hk => ?_
      · by_contra hc
        rw [not_lt] at hc
        rw [mul_comm, (Polynomial.monic_X_sub_C (t N)).degree_mul, Polynomial.degree_X_sub_C] at hd
        have h1 : ((N + 1 : ℕ) : WithBot ℕ) ≤ r.degree + 1 := by
          push_cast; exact add_le_add_right hc 1
        exact absurd hd (not_lt.2 h1)
      · have h := hp k (by omega)
        rw [Polynomial.eval_mul, Polynomial.eval_sub, Polynomial.eval_X, Polynomial.eval_C] at h
        exact (ht k N hk).mul_right_eq_zero.1 h
    rw [hr, mul_zero]

theorem isUnit_pow_sub (hqi : q * qi = 1) (hq : GenericUnits q) (i j : ℕ) (h : i < j) :
    IsUnit (q ^ i - q ^ j) := by
  obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_lt h
  have h1 := hq ((d + 1 : ℕ) : ℤ) (by omega)
  rw [rzpow_natCast] at h1
  have e : q ^ i - q ^ (i + d + 1) = q ^ i * (1 - q ^ (d + 1)) := by ring
  rw [e]
  exact ((IsUnit.of_mul_eq_one (a := q) qi hqi).pow i).mul h1

/-- Coefficients that vanish against all powers of `q` are `0`. -/
theorem coeff_eq_zero_of_pow (hqi : q * qi = 1) (hq : GenericUnits q) (N : ℕ) (c : ℕ → R)
    (h : ∀ k, ∑ w ∈ range N, c w * (q ^ k) ^ w = 0) (w : ℕ) (hw : w < N) : c w = 0 := by
  have hp := poly_eq_zero (fun k => q ^ k) (isUnit_pow_sub hqi hq) N
    (∑ w ∈ range N, Polynomial.C (c w) * Polynomial.X ^ w) ?_ fun k _ => by
      simpa [Polynomial.eval_finset_sum] using h k
  · have := congrArg (fun p => Polynomial.coeff p w) hp
    simpa [Polynomial.finset_sum_coeff, Polynomial.coeff_X_pow, hw] using this
  · refine (Polynomial.degree_sum_le _ _).trans_lt ((Finset.sup_lt_iff (WithBot.bot_lt_coe N)).2
      fun w hw => ?_)
    exact (Polynomial.degree_C_mul_X_pow_le w _).trans_lt (Nat.cast_lt.2 (mem_range.1 hw))

/-! ### Weight traces -/

/-- The number of letters `1` of a word. -/
def ones {N : ℕ} (c : Fin N → Fin 2) : ℕ := ∑ i, (c i : ℕ)

theorem ones_le {N : ℕ} (c : Fin N → Fin 2) : ones c ≤ N := by
  refine (sum_le_sum fun i _ => Nat.le_of_lt_succ (c i).2).trans ?_
  simp

/-- `W_w(h)`: the trace of `h` on the words with `w` letters `1`. -/
noncomputable def weightTr (hqi : q * qi = 1) (w : ℕ) (h : Hecke R q qi n) : R :=
  ∑ c : Fin (n + 1) → Fin 2, if ones c = w then jimboEnd hqi h (Pi.single c 1) c else 0

theorem weightTr_eq_zero (hqi : q * qi = 1) {w : ℕ} (hw : n + 1 < w) (h : Hecke R q qi n) :
    weightTr hqi w h = 0 :=
  sum_eq_zero fun c _ => if_neg fun e => by have := ones_le c; omega

/-- `tr(D h) = ∑_w W_w(h) t^w` for `D = diag(1, t)^{⊗(n+1)}`. -/
theorem trace_diag_weight (hqi : q * qi = 1) (t : R) (h : Hecke R q qi n) :
    LinearMap.trace R (Vec R n 2) (diagOpₗ ![1, t] * jimboEnd hqi h) =
      ∑ w ∈ range (n + 2), weightTr hqi w h * t ^ w := by
  rw [trace_eq_diagSum, diagSum]
  have e : ∀ c : Fin (n + 1) → Fin 2,
      (∏ i : Fin n, ![1, t] (c i.castSucc)) * ![1, t] (c (Fin.last n)) = t ^ ones c := fun c => by
    rw [← Fin.prod_univ_castSucc (fun i => ![1, t] (c i)), ones, ← prod_pow_eq_pow_sum]
    refine prod_congr rfl fun i _ => ?_
    rcases Fin.exists_fin_two.mp ⟨c i, rfl⟩ with h | h <;> simp [h]
  simp only [weightTr, sum_mul, ite_mul, zero_mul]
  rw [sum_comm]
  refine sum_congr rfl fun c _ => ?_
  rw [e, sum_ite_eq, if_pos (mem_range.2 (by have := ones_le c; omega)), mul_comm]

/-- `s_λ(1, t) = t^b + ⋯ + t^a` for `λ = (a, b)`, and `0` for three rows. -/
theorem schurTwo_one (t : R) (μ : YoungDiagram) (N : ℕ) (hN : μ.rowLen 0 < N) :
    schurTwo 1 t μ = ∑ w ∈ range N,
      (if μ.rowLen 2 = 0 ∧ μ.rowLen 1 ≤ w ∧ w ≤ μ.rowLen 0 then 1 else 0) * t ^ w := by
  rcases Nat.eq_zero_or_pos (μ.rowLen 2) with h | h
  · have hanti := μ.rowLen_anti 0 1 (by omega)
    rw [schurTwo_of_two_rows 1 t μ h, one_mul, mul_sum]
    simp only [h, true_and, ite_mul, one_mul, zero_mul, one_pow]
    rw [← sum_filter]
    refine sum_nbij' (fun i => μ.rowLen 1 + i) (fun w => w - μ.rowLen 1) ?_ ?_ ?_ ?_ ?_
    · intro i hi; simp only [mem_filter, mem_range] at hi ⊢; omega
    · intro w hw; simp only [mem_filter, mem_range] at hw ⊢; omega
    · intro i _; simp
    · intro w hw; exact Nat.add_sub_cancel' (mem_filter.1 hw).2.1
    · intro i _; rw [pow_add]
  · rw [schurTwo_eq_zero_of_three_rows 1 t μ h]
    exact (sum_eq_zero fun w _ => by rw [if_neg (by omega), zero_mul]).symm

variable (hqi : q * qi = 1) (hq : GenericUnits q)

/-- `W_w` is the sum of the characters of the two-row shapes `(a, b)` with `b ≤ w ≤ a`. -/
theorem weightTr_eq (w : ℕ) (h : Hecke R q qi n) :
    weightTr hqi w h = ∑ μ : {μ : YoungDiagram // μ.cells.card = n + 1},
      character qi hqi hq n μ.2 h *
        (if μ.1.rowLen 2 = 0 ∧ μ.1.rowLen 1 ≤ w ∧ w ≤ μ.1.rowLen 0 then 1 else 0) := by
  have hrow : ∀ μ : {μ : YoungDiagram // μ.cells.card = n + 1}, μ.1.rowLen 0 < n + 2 := fun μ => by
    have := μ.1.rowLen_eq_card (i := 0)
    have h2 := card_le_card (filter_subset (fun c : ℕ × ℕ => c.1 = 0) μ.1.cells)
    rw [YoungDiagram.row] at this
    have := μ.2
    omega
  rcases lt_or_ge w (n + 2) with hw | hw
  · refine sub_eq_zero.1 (coeff_eq_zero_of_pow hqi hq (n + 2) (fun w => weightTr hqi w h -
      ∑ μ : {μ : YoungDiagram // μ.cells.card = n + 1}, character qi hqi hq n μ.2 h *
        (if μ.1.rowLen 2 = 0 ∧ μ.1.rowLen 1 ≤ w ∧ w ≤ μ.1.rowLen 0 then 1 else 0))
      (fun k => ?_) w hw)
    simp only [sub_mul, sum_sub_distrib, sum_mul]
    rw [← trace_diag_weight hqi (q ^ k) h, trace_diag_eq hqi hq, sum_comm, sub_eq_zero,
      ← Equiv.sum_comp (partitionShapeEquiv (n + 1))]
    refine sum_congr rfl fun lam _ => ?_
    simp only [mul_assoc, ← mul_sum]
    rw [← schurTwo_one (q ^ k) _ (n + 2) (hrow _)]
    rfl
  · rw [weightTr_eq_zero hqi (by omega)]
    exact (sum_eq_zero fun μ _ => by rw [if_neg (by have := hrow μ; omega), mul_zero]).symm

theorem rowLen_add {μ : YoungDiagram} (h : μ.rowLen 2 = 0) :
    μ.rowLen 0 + μ.rowLen 1 = μ.cells.card := by
  conv_rhs => rw [eq_twoRow_of_rowLen_two_eq_zero μ h]
  exact (card_twoRow _).symm

include hq in
/-- **Weight traces are mirror symmetric**: `W_w = W_{n+1−w}`. -/
theorem weightTr_symm {w w' : ℕ} (hw : w + w' = n + 1) (h : Hecke R q qi n) :
    weightTr hqi w h = weightTr hqi w' h := by
  rw [weightTr_eq hqi hq, weightTr_eq hqi hq]
  refine sum_congr rfl fun μ _ => congrArg _ (if_congr ?_ rfl rfl)
  have := μ.2
  constructor <;> rintro ⟨h1, h2⟩ <;> have := rowLen_add h1 <;> omega

/-- **A two-row character is a difference of weight traces**: `χ^{(a,b)} = W_a − W_{a+1}`. -/
theorem character_twoRow {a b : ℕ} (hab : b ≤ a) (hN : (twoRow a b hab).cells.card = n + 1)
    (h : Hecke R q qi n) :
    character qi hqi hq n hN h = weightTr hqi a h - weightTr hqi (a + 1) h := by
  have hc : a + b = n + 1 := (card_twoRow hab).symm.trans hN
  rw [weightTr_eq hqi hq, weightTr_eq hqi hq, ← sum_sub_distrib,
    sum_eq_single ⟨twoRow a b hab, hN⟩]
  · simp only [rowLen_twoRow_zero, rowLen_twoRow_one, TwoRowIdxReindex.rowLen_twoRow_two]
    rw [if_pos ⟨trivial, hab, le_rfl⟩, if_neg (by omega), mul_one, mul_zero, sub_zero]
  · rintro ⟨μ, hμ⟩ _ hne
    rw [← mul_sub]
    have : ¬ (μ.rowLen 2 = 0 ∧ μ.rowLen 0 = a) := fun ⟨h1, h2⟩ => hne (Subtype.ext (by
      have h3 := rowLen_add h1
      have h4 : μ.rowLen 1 = b := by omega
      subst h2 h4
      exact eq_twoRow_of_rowLen_two_eq_zero μ h1))
    have e : (μ.rowLen 2 = 0 ∧ μ.rowLen 1 ≤ a ∧ a ≤ μ.rowLen 0) ↔
        (μ.rowLen 2 = 0 ∧ μ.rowLen 1 ≤ a + 1 ∧ a + 1 ≤ μ.rowLen 0) := by
      constructor <;> rintro ⟨h1, h2, h3⟩ <;> have h4 := rowLen_add h1 <;>
        refine ⟨h1, ?_, ?_⟩ <;> by_contra hh <;> exact this ⟨h1, by omega⟩
    simp only [e, sub_self, mul_zero]
  · exact fun hh => absurd (mem_univ _) hh

end QOU.SchurWeyl.TwoRowWeight
