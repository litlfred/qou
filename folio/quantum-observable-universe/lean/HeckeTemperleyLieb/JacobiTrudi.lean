import HeckeTemperleyLieb.RSSYTSchur
import Mathlib.RingTheory.PowerSeries.Basic
import Mathlib.Algebra.Order.Antidiag.Pi

/-!
# QOU.Mathlib.JacobiTrudi — alternants in the complete symmetric polynomials

Let `h_r(x)` be the complete symmetric polynomial in `x_1, …, x_N` over a commutative ring, `0` for
`r < 0`. For every exponent vector `α`,

`a_α(x) = a_δ(x) · det (h_{α_i − j}(x))`   (`alt_eq_jt`),

with `a_α = det (x_i ^ α_j)` and `δ = (0, 1, …, N − 1)`. For `α = λ + δ` the determinant is the Schur
polynomial of `λ` (`jt_expo` in `BraidKnotOctonion/SchurCauchy.lean`), the Jacobi–Trudi formula. No division is used.

Proof. The generating series `H = ∑ h_r T^r` satisfies `H · ∏ (1 − x_l T) = 1`. Leaving out the factor
`l = i` gives `∑ x_i^r T^r = H · ∏_{l ≠ i} (1 − x_l T)`, and the last product has degree below `N`. So
`x_i^α = ∑_{j < N} h_{α − j} c_{j i}` with coefficients `c` that do not depend on `α`. Taking
determinants, `a_α = det (h_{α_i − j}) · det c`; for `α = δ` the first factor is triangular with ones
on the diagonal, so `det c = a_δ`. Determinants are written as alternating sums (`vol`).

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

/-! ### Alternating sums -/

/-- The value on `F_1, …, F_N ∈ R^N` of the alternating form that is `1` on the standard basis:
`∑_σ sgn(σ) ∏_a F_a(σ a)`. -/
def vol (F : Fin N → Fin N → R) : R :=
  ∑ σ : Equiv.Perm (Fin N), ((Equiv.Perm.sign σ : ℤ) : R) * ∏ a, F a (σ a)

theorem vol_perm (F : Fin N → Fin N → R) (τ : Equiv.Perm (Fin N)) :
    vol (F ∘ τ) = ((Equiv.Perm.sign τ : ℤ) : R) * vol F := by
  rw [vol, vol, mul_sum]
  refine Fintype.sum_equiv (Equiv.mulRight τ⁻¹) _ _ fun σ => ?_
  have h1 : ∏ a, F a ((σ * τ⁻¹) a) = ∏ a, (F ∘ τ) a (σ a) := by
    rw [← Equiv.prod_comp τ]
    simp [Equiv.Perm.mul_apply]
  have h2 : ((Equiv.Perm.sign τ : ℤ) : R) * ((Equiv.Perm.sign τ : ℤ) : R) = 1 := by
    rw [← Int.cast_mul, ← Units.val_mul, Int.units_mul_self]; simp
  rw [Equiv.coe_mulRight, h1, Equiv.Perm.sign_mul, Equiv.Perm.sign_inv, Units.val_mul, Int.cast_mul]
  linear_combination (-(((Equiv.Perm.sign σ : ℤ) : R) * ∏ a, (F ∘ τ) a (σ a))) * h2

theorem vol_of_tie (F : Fin N → Fin N → R) {a b : Fin N} (hab : a ≠ b) (h : F a = F b) :
    vol F = 0 := by
  refine sum_involution (fun σ _ => σ * Equiv.swap a b) (fun σ _ => ?_) (fun σ _ _ => ?_)
    (fun _ _ => mem_univ _) (fun σ _ => ?_)
  · have h1 : ∏ c, F c ((σ * Equiv.swap a b) c) = ∏ c, F c (σ c) := by
      rw [← Equiv.prod_comp (Equiv.swap a b)]
      refine prod_congr rfl fun c _ => ?_
      rw [Equiv.Perm.mul_apply, Equiv.swap_apply_self]
      rcases eq_or_ne c a with rfl | ha
      · rw [Equiv.swap_apply_left, h]
      rcases eq_or_ne c b with rfl | hb
      · rw [Equiv.swap_apply_right, h]
      · rw [Equiv.swap_apply_of_ne_of_ne ha hb]
    rw [h1, Equiv.Perm.sign_mul, Equiv.Perm.sign_swap hab]
    simp
  · intro e
    have := congrArg (fun τ : Equiv.Perm (Fin N) => τ a) e
    simp only [Equiv.Perm.mul_apply, Equiv.swap_apply_left] at this
    exact hab (σ.injective this).symm
  · simp only [mul_assoc, Equiv.swap_mul_self, mul_one]

/-- An alternating form on the images of `F_1, …, F_N` under a linear map with values `C_j` on the
standard basis. -/
theorem vol_mul (C F : Fin N → Fin N → R) :
    vol (fun a i => ∑ j, C j i * F a j) = vol C * vol F := by
  have h1 : vol (fun a i => ∑ j, C j i * F a j) =
      ∑ f : Fin N → Fin N, (∏ a, F a (f a)) * vol (C ∘ f) := by
    simp only [vol, prod_univ_sum, mul_sum, Fintype.piFinset_univ, prod_mul_distrib]
    rw [sum_comm]
    exact sum_congr rfl fun f _ => sum_congr rfl fun σ _ => by simp only [Function.comp_apply]; ring
  rw [h1, vol.eq_def F, mul_sum]
  symm
  refine sum_of_injOn (fun σ : Equiv.Perm (Fin N) => (σ : Fin N → Fin N))
    (fun σ _ τ _ e => DFunLike.coe_injective e) (fun _ _ => mem_univ _) (fun f _ hf => ?_)
    fun σ _ => ?_
  · have hinj : ¬ Function.Injective f := fun hinj =>
      hf ⟨Equiv.ofBijective f (Finite.injective_iff_bijective.1 hinj), mem_univ _, rfl⟩
    simp only [Function.Injective, not_forall] at hinj
    obtain ⟨a, b, h, hab⟩ := hinj
    rw [vol_of_tie (C ∘ f) hab (by simp only [Function.comp_apply, h]), mul_zero]
  · rw [vol_perm]; ring

/-- `det (h_{α_i − j}(x))`. -/
def jt (x : Fin N → R) (α : Fin N → ℕ) : R := vol fun a j => hz x ((α a : ℤ) - (j : ℕ))

theorem jt_eq_sum (x : Fin N → R) (α : Fin N → ℕ) :
    jt x α = ∑ w : Equiv.Perm (Fin N), ((Equiv.Perm.sign w : ℤ) : R) *
      ∏ a, hz x ((α a : ℤ) - (w a : ℕ)) := rfl

theorem jt_stair (x : Fin N → R) : jt x (stair N) = 1 := by
  rw [jt_eq_sum, sum_eq_single (1 : Equiv.Perm (Fin N))]
  · rw [Equiv.Perm.sign_one, prod_eq_one fun a _ => ?_]
    · simp
    · rw [Equiv.Perm.one_apply, stair, hz_sub_of_le x le_rfl, Nat.sub_self, hsym_zero]
  · intro w _ hw
    by_contra h0
    have hle : ∀ a, w a ≤ a := fun a => not_lt.1 fun h => h0 (by
      rw [prod_eq_zero (mem_univ a) (hz_sub_of_lt x h), mul_zero])
    have hs : ∑ a, (w a : ℕ) = ∑ a : Fin N, (a : ℕ) := Equiv.sum_comp w fun a => (a : ℕ)
    exact hw (Equiv.ext fun a =>
      Fin.ext ((sum_eq_sum_iff_of_le fun a _ => Fin.le_def.1 (hle a)).1 hs a (mem_univ a)))
  · exact fun h => absurd (mem_univ _) h

theorem alt_eq_mul (x : Fin N → R) (α : Fin N → ℕ) :
    alt x α = vol (fun j i : Fin N => cof x i j) * jt x α := by
  rw [jt, ← vol_mul, alt_eq_sum, vol]
  simp only [pow_eq_sum]

/-- **Alternants in the complete symmetric polynomials.** -/
theorem alt_eq_jt (x : Fin N → R) (α : Fin N → ℕ) : alt x α = alt x (stair N) * jt x α := by
  rw [alt_eq_mul x (stair N), jt_stair, mul_one, ← alt_eq_mul]

theorem jt_perm (x : Fin N → R) (σ : Equiv.Perm (Fin N)) (α : Fin N → ℕ) :
    jt x (α ∘ σ) = ((Equiv.Perm.sign σ : ℤ) : R) * jt x α :=
  vol_perm (fun a j => hz x ((α a : ℤ) - (j : ℕ))) σ

theorem jt_of_tie (x : Fin N → R) (α : Fin N → ℕ) {a b : Fin N} (hab : a ≠ b) (h : α a = α b) :
    jt x α = 0 :=
  vol_of_tie _ hab (by simp only [h])

theorem map_hsym {S : Type*} [CommRing S] (φ : R →+* S) (x : Fin N → R) (r : ℕ) :
    φ (hsym x r) = hsym (fun i => φ (x i)) r := by simp [hsym]

theorem map_jt {S : Type*} [CommRing S] (φ : R →+* S) (x : Fin N → R) (α : Fin N → ℕ) :
    φ (jt x α) = jt (fun i => φ (x i)) α := by
  have h : ∀ t, φ (hz x t) = hz (fun i => φ (x i)) t := fun t => by
    unfold hz; split_ifs <;> simp [map_hsym]
  simp only [jt_eq_sum, map_sum, map_mul, map_prod, h, map_intCast]

end QOU.Mathlib.JacobiTrudi
