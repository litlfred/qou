import HeckeTemperleyLieb.RSSYTSchur
import Mathlib.RingTheory.PowerSeries.Basic
import Mathlib.Algebra.Order.Antidiag.Pi

/-!
# QOU.Mathlib.JacobiTrudi — alternants in the complete symmetric polynomials

Let `h_r(x)` be the complete symmetric polynomial in `x_1, …, x_N` over a commutative ring, `0` for
`r < 0`. For every exponent vector `α`,

`a_α(x) = a_δ(x) · det (h_{α_i − j}(x))`   (`alt_eq_jt`),

with `a_α = det (x_i ^ α_j)` and `δ = (0, 1, …, N − 1)`. For `α = λ + δ` the determinant is the Schur
polynomial of `λ` (`jt_expo`), the Jacobi–Trudi formula. No division is used.

Proof. The generating series `H = ∑ h_r T^r` satisfies `H · ∏ (1 − x_l T) = 1`. Leaving out the factor
`l = i` gives `∑ x_i^r T^r = H · ∏_{l ≠ i} (1 − x_l T)`, and the last product has degree below `N`. So
`x_i^α = ∑_{j < N} h_{α − j} c_{j i}` with coefficients `c` that do not depend on `α`. Taking
determinants, `a_α = det (h_{α_i − j}) · det c`; for `α = δ` the first factor is triangular with ones
on the diagonal, so `det c = a_δ`.

-- Ref: [macdonald1995] I.3, (3.6).
-/

set_option autoImplicit false

namespace QOU.Mathlib.JacobiTrudi

open Finset QOU.Mathlib.Bialternant QOU.Mathlib.RSSYTSchur

variable {R : Type*} [CommRing R] {N : ℕ}

/-- The complete symmetric polynomial `h_r(x)`. -/
def hsym (x : Fin N → R) (r : ℕ) : R := ∑ κ ∈ piAntidiag univ r, ∏ j, x j ^ κ j

/-- `h_t(x)` for an integer `t`, zero for `t < 0`. -/
def hz (x : Fin N → R) (t : ℤ) : R := if 0 ≤ t then hsym x t.toNat else 0

theorem hz_natCast (x : Fin N → R) (r : ℕ) : hz x r = hsym x r := by simp [hz]

theorem hz_sub_of_le (x : Fin N → R) {a b : ℕ} (h : b ≤ a) : hz x ((a : ℤ) - b) = hsym x (a - b) := by
  rw [← Nat.cast_sub h, hz_natCast]

theorem hz_sub_of_lt (x : Fin N → R) {a b : ℕ} (h : a < b) : hz x ((a : ℤ) - b) = 0 :=
  if_neg (by omega)

theorem hsym_zero (x : Fin N → R) : hsym x 0 = 1 := by simp [hsym]

/-- The generating series of the complete symmetric polynomials. -/
def hser (x : Fin N → R) : PowerSeries R := PowerSeries.mk (hsym x)

theorem geom_mul (y : R) :
    PowerSeries.mk (fun r => y ^ r) * (1 - PowerSeries.C y * PowerSeries.X) = 1 := by
  refine PowerSeries.ext fun m => ?_
  rw [mul_sub, mul_one, mul_left_comm, map_sub, PowerSeries.coeff_C_mul]
  cases m with
  | zero => simp
  | succ m =>
    rw [PowerSeries.coeff_succ_mul_X, PowerSeries.coeff_mk, PowerSeries.coeff_mk,
      PowerSeries.coeff_one, if_neg (Nat.succ_ne_zero m)]
    ring

theorem hser_eq_prod (x : Fin N → R) : hser x = ∏ j, PowerSeries.mk fun r => x j ^ r := by
  refine PowerSeries.ext fun r => ?_
  rw [hser, PowerSeries.coeff_mk, PowerSeries.coeff_prod, hsym]
  symm
  refine sum_bij' (fun l _ => ⇑l) (fun κ _ => Finsupp.equivFunOnFinite.symm κ) ?_ ?_ ?_ ?_ ?_
  · intro l hl
    exact mem_piAntidiag.2 ⟨(mem_finsuppAntidiag.1 hl).1, fun _ _ => mem_univ _⟩
  · intro κ hκ
    exact mem_finsuppAntidiag.2 ⟨(mem_piAntidiag.1 hκ).1, subset_univ _⟩
  · intro l _; ext; rfl
  · intro κ _; rfl
  · intro l _; exact prod_congr rfl fun j _ => by rw [PowerSeries.coeff_mk]

theorem hser_mul (x : Fin N → R) :
    hser x * ∏ j, (1 - PowerSeries.C (x j) * PowerSeries.X) = 1 := by
  rw [hser_eq_prod, ← prod_mul_distrib]
  exact prod_eq_one fun j _ => geom_mul (x j)

/-- `h` does not see a zero variable. -/
theorem hsym_cons_zero (x : Fin N → R) (r : ℕ) :
    hsym (Fin.cons 0 x : Fin (N + 1) → R) r = hsym x r := by
  have h1 := hser_mul (Fin.cons 0 x : Fin (N + 1) → R)
  rw [Fin.prod_univ_succ] at h1
  simp only [Fin.cons_zero, Fin.cons_succ, map_zero, zero_mul, sub_zero, one_mul] at h1
  have h2 : hser (Fin.cons 0 x : Fin (N + 1) → R) = hser x := by
    calc _ = hser (Fin.cons 0 x : Fin (N + 1) → R) *
          (hser x * ∏ j, (1 - PowerSeries.C (x j) * PowerSeries.X)) := by rw [hser_mul, mul_one]
      _ = hser x * (hser (Fin.cons 0 x : Fin (N + 1) → R) *
          ∏ j, (1 - PowerSeries.C (x j) * PowerSeries.X)) := by ring
      _ = hser x := by rw [h1, mul_one]
  simpa [hser] using congrArg (PowerSeries.coeff r) h2

/-- The coefficients of `∏_{l ≠ i} (1 − x_l T)`. -/
noncomputable def cof (x : Fin N → R) (i : Fin N) (j : ℕ) : R :=
  PowerSeries.coeff j (∏ l ∈ univ.erase i, (1 - PowerSeries.C (x l) * PowerSeries.X))

theorem coeff_prod_eq_zero {ι : Type*} (s : Finset ι) (y : ι → R) :
    ∀ j, s.card < j →
      PowerSeries.coeff j (∏ l ∈ s, (1 - PowerSeries.C (y l) * PowerSeries.X)) = 0 := by
  induction s using Finset.cons_induction with
  | empty => intro j hj; rw [prod_empty, PowerSeries.coeff_one, if_neg (by simp at hj; omega)]
  | cons a s ha ih =>
    intro j hj
    rw [card_cons] at hj
    obtain ⟨j, rfl⟩ : ∃ j', j = j' + 1 := ⟨j - 1, by omega⟩
    rw [prod_cons, sub_mul, one_mul, map_sub, ih _ (by omega), mul_assoc, PowerSeries.coeff_C_mul,
      PowerSeries.coeff_succ_X_mul, ih _ (by omega), mul_zero, sub_zero]

/-- `x_i^α = ∑_{j < N} h_{α − j} c_{i j}`, with `c` independent of `α`. -/
theorem pow_eq_sum (x : Fin N → R) (i : Fin N) (α : ℕ) :
    x i ^ α = ∑ j : Fin N, cof x i j * hz x ((α : ℤ) - (j : ℕ)) := by
  have h1 : (∏ l ∈ univ.erase i, (1 - PowerSeries.C (x l) * PowerSeries.X)) * hser x =
      PowerSeries.mk fun r => x i ^ r := by
    have h := hser_mul x
    rw [← mul_prod_erase univ _ (mem_univ i)] at h
    set P := ∏ l ∈ univ.erase i, (1 - PowerSeries.C (x l) * PowerSeries.X)
    calc P * hser x = P * hser x * (PowerSeries.mk (fun r => x i ^ r) *
          (1 - PowerSeries.C (x i) * PowerSeries.X)) := by rw [geom_mul, mul_one]
      _ = (hser x * ((1 - PowerSeries.C (x i) * PowerSeries.X) * P)) *
          PowerSeries.mk (fun r => x i ^ r) := by ring
      _ = _ := by rw [h, one_mul]
  have h2 := congrArg (PowerSeries.coeff α) h1
  rw [PowerSeries.coeff_mk, PowerSeries.coeff_mul,
    Nat.sum_antidiagonal_eq_sum_range_succ_mk] at h2
  rw [← h2, Fin.sum_univ_eq_sum_range (fun j => cof x i j * hz x ((α : ℤ) - (j : ℕ))) N]
  have e : ∀ j ∈ range (α + 1), PowerSeries.coeff j
      (∏ l ∈ univ.erase i, (1 - PowerSeries.C (x l) * PowerSeries.X)) *
        PowerSeries.coeff (α - j) (hser x) = cof x i j * hz x ((α : ℤ) - (j : ℕ)) := fun j hj => by
    rw [hz_sub_of_le x (by simpa [Nat.lt_succ_iff] using hj), hser, PowerSeries.coeff_mk, cof]
  rw [sum_congr rfl e]
  have hN : (univ.erase i).card < N := by
    rw [card_erase_of_mem (mem_univ i), card_univ, Fintype.card_fin]; have := i.2; omega
  have a1 : ∑ j ∈ range (α + 1), cof x i j * hz x ((α : ℤ) - (j : ℕ)) =
      ∑ j ∈ range (α + 1 + N), cof x i j * hz x ((α : ℤ) - (j : ℕ)) :=
    sum_subset (range_subset_range.2 (by omega)) fun j _ hj => by
      rw [hz_sub_of_lt x (by simpa using hj), mul_zero]
  have a2 : ∑ j ∈ range N, cof x i j * hz x ((α : ℤ) - (j : ℕ)) =
      ∑ j ∈ range (α + 1 + N), cof x i j * hz x ((α : ℤ) - (j : ℕ)) :=
    sum_subset (range_subset_range.2 (by omega)) fun j _ hj => by
      rw [cof, coeff_prod_eq_zero _ _ _ (by simp at hj; omega), zero_mul]
  rw [a1, a2]

open Matrix in
/-- `det (h_{α_i − j}(x))`. -/
def jt (x : Fin N → R) (α : Fin N → ℕ) : R :=
  (of fun a j : Fin N => hz x ((α a : ℤ) - (j : ℕ))).det

open Matrix in
theorem jt_stair (x : Fin N → R) : jt x (stair N) = 1 := by
  rw [jt, det_of_lowerTriangular]
  · refine prod_eq_one fun i _ => ?_
    rw [of_apply, stair, hz_sub_of_le x le_rfl, Nat.sub_self, hsym_zero]
  · intro i j hij
    exact hz_sub_of_lt x (show (i : ℕ) < j from hij)

open Matrix in
theorem alt_eq_mul (x : Fin N → R) (α : Fin N → ℕ) :
    alt x α = (of fun i j : Fin N => cof x i j).det * jt x α := by
  rw [alt, jt, ← det_transpose (of fun a j : Fin N => hz x ((α a : ℤ) - (j : ℕ))), ← det_mul]
  congr 1
  ext i a
  rw [mul_apply, of_apply, pow_eq_sum]
  rfl

/-- **Alternants in the complete symmetric polynomials.** -/
theorem alt_eq_jt (x : Fin N → R) (α : Fin N → ℕ) : alt x α = alt x (stair N) * jt x α := by
  rw [alt_eq_mul x (stair N), jt_stair, mul_one, ← alt_eq_mul]

open Matrix in
theorem jt_eq_sum (x : Fin N → R) (α : Fin N → ℕ) :
    jt x α = ∑ w : Equiv.Perm (Fin N), ((Equiv.Perm.sign w : ℤ) : R) *
      ∏ a, hz x ((α a : ℤ) - (w a : ℕ)) := by
  rw [jt, ← det_transpose, det_apply']
  rfl

open Matrix in
theorem jt_perm (x : Fin N → R) (σ : Equiv.Perm (Fin N)) (α : Fin N → ℕ) :
    jt x (α ∘ σ) = ((Equiv.Perm.sign σ : ℤ) : R) * jt x α :=
  det_permute σ (of fun a j : Fin N => hz x ((α a : ℤ) - (j : ℕ)))

open Matrix in
theorem jt_of_tie (x : Fin N → R) (α : Fin N → ℕ) {a b : Fin N} (hab : a ≠ b) (h : α a = α b) :
    jt x α = 0 :=
  det_zero_of_row_eq hab (by funext j; simp only [of_apply, h])

theorem map_hsym {S : Type*} [CommRing S] (φ : R →+* S) (x : Fin N → R) (r : ℕ) :
    φ (hsym x r) = hsym (fun i => φ (x i)) r := by simp [hsym]

theorem map_jt {S : Type*} [CommRing S] (φ : R →+* S) (x : Fin N → R) (α : Fin N → ℕ) :
    φ (jt x α) = jt (fun i => φ (x i)) α := by
  have h : ∀ t, φ (hz x t) = hz (fun i => φ (x i)) t := fun t => by
    unfold hz; split_ifs <;> simp [map_hsym]
  simp only [jt_eq_sum, map_sum, map_mul, map_prod, h, map_intCast]

end QOU.Mathlib.JacobiTrudi
