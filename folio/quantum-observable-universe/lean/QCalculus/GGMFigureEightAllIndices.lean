import QCalculus.GGMFigureEightWronskian
import QCalculus.ThreeTermRecurrence
import Mathlib.Data.Int.Interval
import Mathlib.RingTheory.HahnSeries.PowerSeries
import Mathlib.RingTheory.HahnSeries.Summable
import Mathlib.Algebra.Polynomial.Laurent

/-!
# Garoufalidis–Gu–Mariño, Theorem 9, for every integer index and on both sides of `|q| = 1`

Garoufalidis–Gu–Mariño, *Peacock patterns and resurgence in complex Chern–Simons theory*, §3.1,
Theorem 9, eqs. (49)–(55). `QCalculus.GGMFigureEightWronskian` proves the theorem for indices
`m, ℓ ≥ 0` in `R⟦q⟧`. This module proves it for all integers `m, ℓ`, over every commutative ring
`R`, in the ring `R⸨q⸩` of Laurent series, and adds the symmetry `q ↦ q⁻¹`.

For a unit `s` of `R⸨q⸩` put

  `t_{m,n}(s) = (-1)ⁿ s^{n(n+1)/2 + mn} / (s;s)_n²`,   `H_n(s) = Σ_{j=1}^n (1 + s^j)/(1 - s^j)`,
  `G⁰_m(s) = Σ_n t_{m,n}(s)`,   `G¹_m(s; e) = Σ_n t_{m,n}(s) (2m + e + 2 H_n(s))`.

At `s = q` these are the series (51) for `|q| < 1`, with `e = E₁(q)`. At `s = q⁻¹` they are the
expansions, in powers of `q`, of the same sums for `|q| > 1`; there `e = E₁(q⁻¹) = -E₁(q)`. The
constant `e` is arbitrary in every statement below.

* `isSol_G0`, `isSol_G1`: eq. (49) for every integer `m`, at `s = q`; `isSol_G0_inv`,
  `isSol_G1_inv` at `s = q⁻¹`.
* `G0_inv`, `G1_inv`: `G⁰_m(q⁻¹) = G⁰_{-m}(q)` and `G¹_m(q⁻¹; -e) = -G¹_{-m}(q; e)`.
* `casoratian`, `casoratian_inv`: eqs. (52) and (54), for every integer `m`, on both sides.
* `cocycle_SL`: eq. (55) for all integers `m, ℓ`, with one element of `SL(2, ℤ[T, T⁻¹])` for each
  pair `(m, ℓ)` that serves every ring `R` and every `e`.
* `two_mul_solution`: the columns are a fundamental solution: twice any solution of (49) is a
  combination of the two columns, with constant coefficients.

## Two misprints in the source

The source extends the series to `|q| > 1` by `G^j_m(q⁻¹) = (-1)^j G^j_m(q)`. The index on the right
has to be `-m`: this is what the sums give (`G0_inv`, `G1_inv`), and it is what the source prints
for the knot `5₂` (`H⁺_{k,m}(q⁻¹) = (-1)^k H⁻_{k,-m}(q)`).

Eq. (53) is printed as `W_m(q⁻¹) = W_{-m}(q) diag(1, -1)`. The rows of `W_m` carry the indices `m`
and `m + 1`, and `-(m + 1)` is not `-m + 1`, so the correct law exchanges the rows:

  `W_m(q⁻¹) = (0 1; 1 0) W_{-m-1}(q) diag(1, -1)`   (`symmetry`).

The printed form contradicts (52), because the two sides have determinants `2` and `-2`:
`symmetry_as_printed_false`.

-- Ref: [garoufalidis-gu-marino2023peacock] Theorem 9, eqs. (49)–(55), §3.1, pp. 14–15
-/

set_option autoImplicit false

open HahnSeries PowerSeries
open scoped LaurentPolynomial

namespace QCalculus.GGMFigureEight.AllIndices

open QCalculus.GGMFigureEight QCalculus.ThreeTerm

/-- The ring `R⸨X⸩` of Laurent series in one variable with coefficients in `R`. -/
local notation:9000 R "⸨X⸩" => HahnSeries ℤ R

/-- A power series, as a Laurent series. -/
noncomputable local instance {R : Type*} [CommRing R] : Coe R⟦X⟧ R⸨X⸩ :=
  ⟨HahnSeries.ofPowerSeries ℤ R⟩

/-! ### The terms, over any commutative ring -/

section Terms

variable {A : Type*} [CommRing A]

/-- `t_{m,n}(s) = (-1)ⁿ s^{n(n+1)/2 + mn} / (s;s)_n²` for a unit `s`. -/
noncomputable def term (s : Aˣ) (m : ℤ) (n : ℕ) : A :=
  (-1) ^ n * ((s ^ (((n + 1).choose 2 : ℤ) + m * n) : Aˣ) : A) *
    (∏ i ∈ Finset.range n, Ring.inverse (1 - (s : A) ^ (i + 1))) ^ 2

/-- `H_n(s) = Σ_{j=1}^n (1 + s^j)/(1 - s^j)`. -/
noncomputable def harm (s : Aˣ) (n : ℕ) : A :=
  ∑ i ∈ Finset.range n, (1 + (s : A) ^ (i + 1)) * Ring.inverse (1 - (s : A) ^ (i + 1))

/-- `1/(1 - s^{-j}) = -s^j/(1 - s^j)`. -/
theorem inverse_one_sub_inv (s : Aˣ) (j : ℕ) (h : IsUnit (1 - (s : A) ^ j)) :
    Ring.inverse (1 - ((s⁻¹ : Aˣ) : A) ^ j) = -((s : A) ^ j * Ring.inverse (1 - (s : A) ^ j)) := by
  obtain ⟨w, hw⟩ := h
  have e : (1 - ((s⁻¹ : Aˣ) : A) ^ j) = ((-(s⁻¹ ^ j * w) : Aˣ) : A) := by
    have h1 : ((s⁻¹ : Aˣ) : A) ^ j * (s : A) ^ j = 1 := by
      rw [← mul_pow, Units.inv_mul, one_pow]
    push_cast
    rw [hw]
    linear_combination -h1
  have e2 : (s : A) ^ j = ((s ^ j : Aˣ) : A) := by push_cast; rfl
  rw [e, Ring.inverse_unit, ← hw, Ring.inverse_unit, e2, ← Units.val_mul, ← Units.val_neg]
  congr 1
  rw [inv_neg, mul_inv, inv_pow, inv_inv]

theorem prod_inverse_inv (s : Aˣ) (h : ∀ j : ℕ, IsUnit (1 - (s : A) ^ (j + 1))) (n : ℕ) :
    ∏ i ∈ Finset.range n, Ring.inverse (1 - ((s⁻¹ : Aˣ) : A) ^ (i + 1)) =
      (-1) ^ n * (s : A) ^ ((n + 1).choose 2) *
        ∏ i ∈ Finset.range n, Ring.inverse (1 - (s : A) ^ (i + 1)) := by
  induction n with
  | zero => simp
  | succ n ih =>
    have hc : (n + 1 + 1).choose 2 = (n + 1).choose 2 + (n + 1) := by
      rw [Nat.choose_succ_succ' (n + 1) 1, Nat.choose_one_right]; ring
    rw [Finset.prod_range_succ, Finset.prod_range_succ, ih, inverse_one_sub_inv s _ (h n), hc]
    ring

/-- **The symmetry of the terms:** `t_{m,n}(s⁻¹) = t_{-m,n}(s)`. -/
theorem term_inv (s : Aˣ) (h : ∀ j : ℕ, IsUnit (1 - (s : A) ^ (j + 1))) (m : ℤ) (n : ℕ) :
    term s⁻¹ m n = term s (-m) n := by
  have hs : ((s⁻¹ ^ (((n + 1).choose 2 : ℤ) + m * n) : Aˣ) : A) *
      ((s : A) ^ ((n + 1).choose 2)) ^ 2 =
        ((s ^ (((n + 1).choose 2 : ℤ) + -m * n) : Aˣ) : A) := by
    have e : (s : A) ^ ((n + 1).choose 2) = ((s ^ (((n + 1).choose 2 : ℕ) : ℤ) : Aˣ) : A) := by
      rw [zpow_natCast]; push_cast; rfl
    rw [e, pow_two, ← Units.val_mul, ← Units.val_mul, inv_zpow', ← zpow_add, ← zpow_add]
    congr 2
    ring
  have h1 : ((-1 : A) ^ n) ^ 2 = 1 := by rw [← pow_mul, mul_comm, pow_mul]; simp
  unfold term
  rw [prod_inverse_inv s h, ← hs]
  linear_combination ((-1) ^ n * ((s⁻¹ ^ (((n + 1).choose 2 : ℤ) + m * n) : Aˣ) : A) *
    ((s : A) ^ ((n + 1).choose 2)) ^ 2 *
    (∏ i ∈ Finset.range n, Ring.inverse (1 - (s : A) ^ (i + 1))) ^ 2) * h1

/-- `H_n(s⁻¹) = -H_n(s)`. -/
theorem harm_inv (s : Aˣ) (h : ∀ j : ℕ, IsUnit (1 - (s : A) ^ (j + 1))) (n : ℕ) :
    harm s⁻¹ n = -harm s n := by
  unfold harm
  rw [← Finset.sum_neg_distrib]
  refine Finset.sum_congr rfl fun i _ => ?_
  have h1 : ((s⁻¹ : Aˣ) : A) ^ (i + 1) * (s : A) ^ (i + 1) = 1 := by
    rw [← mul_pow, Units.inv_mul, one_pow]
  rw [inverse_one_sub_inv s _ (h i)]
  linear_combination -Ring.inverse (1 - (s : A) ^ (i + 1)) * h1

/-- The step of the terms: `t_{m-1,n+1} (1 - s^{n+1})² = -s^m t_{m,n}`. -/
theorem term_step (s : Aˣ) (h : ∀ j : ℕ, IsUnit (1 - (s : A) ^ (j + 1))) (m : ℤ) (n : ℕ) :
    term s (m - 1) (n + 1) * (1 - (s : A) ^ (n + 1)) ^ 2 =
      -(((s ^ m : Aˣ) : A) * term s m n) := by
  have hc : (n + 1 + 1).choose 2 = (n + 1).choose 2 + (n + 1) := by
    rw [Nat.choose_succ_succ' (n + 1) 1, Nat.choose_one_right]; ring
  have he : ((s ^ (((n + 1 + 1).choose 2 : ℤ) + (m - 1) * ((n + 1 : ℕ) : ℤ)) : Aˣ) : A) =
      ((s ^ m : Aˣ) : A) * ((s ^ (((n + 1).choose 2 : ℤ) + m * n) : Aˣ) : A) := by
    rw [← Units.val_mul, ← zpow_add, hc]
    congr 2
    push_cast
    ring
  have hu := Ring.inverse_mul_cancel _ (h n)
  unfold term
  rw [he, Finset.prod_range_succ]
  generalize Ring.inverse (1 - (s : A) ^ (n + 1)) = B at hu ⊢
  generalize (1 - (s : A) ^ (n + 1)) = u at hu ⊢
  linear_combination ((-1) ^ (n + 1) * ((s ^ m : Aˣ) : A) *
    ((s ^ (((n + 1).choose 2 : ℤ) + m * n) : Aˣ) : A) *
    (∏ i ∈ Finset.range n, Ring.inverse (1 - (s : A) ^ (i + 1))) ^ 2 * (B * u + 1)) * hu

/-- Raising the index: `t_{m+1,n} = t_{m,n} sⁿ`. -/
theorem term_succ_index (s : Aˣ) (m : ℤ) (n : ℕ) : term s (m + 1) n = term s m n * (s : A) ^ n := by
  have he : ((s ^ (((n + 1).choose 2 : ℤ) + (m + 1) * n) : Aˣ) : A) =
      ((s ^ (((n + 1).choose 2 : ℤ) + m * n) : Aˣ) : A) * (s : A) ^ n := by
    rw [show (s : A) ^ n = ((s ^ (n : ℤ) : Aˣ) : A) by rw [zpow_natCast]; push_cast; rfl,
      ← Units.val_mul, ← zpow_add]
    congr 2
    ring
  unfold term
  rw [he]
  ring

theorem harm_succ (s : Aˣ) (n : ℕ) : harm s (n + 1) =
    harm s n + (1 + (s : A) ^ (n + 1)) * Ring.inverse (1 - (s : A) ^ (n + 1)) :=
  Finset.sum_range_succ _ _

end Terms

/-! ### Formal sums in `R⸨q⸩` -/

section Sums

variable {R : Type*} [CommRing R]

theorem coeff_coe (p : R⟦X⟧) (k : ℤ) :
    (p : R⸨X⸩).coeff k = if k < 0 then 0 else PowerSeries.coeff k.natAbs p := by
  obtain ⟨n, rfl | rfl⟩ := k.eq_nat_or_neg
  · rw [if_neg (by omega), Int.natAbs_natCast]
    exact ofPowerSeries_apply_coeff p n
  · rcases Nat.eq_zero_or_pos n with rfl | hn
    · simpa using ofPowerSeries_apply_coeff (Γ := ℤ) p 0
    · rw [if_pos (by omega), ofPowerSeries_apply]
      refine embDomain_notin_image_support ?_
      rintro ⟨k, -, hk⟩
      have hk' : (k : ℤ) = -(n : ℤ) := hk
      omega

/-- The sum of a sequence of Laurent series, coefficient by coefficient. It is defined when the
exponents that occur are bounded below and each exponent occurs in finitely many terms (a
`SummableFamily`), and is `0` otherwise. -/
noncomputable def fsum (f : ℕ → R⸨X⸩) : R⸨X⸩ :=
  Function.extend (fun s : SummableFamily ℤ R ℕ => ⇑s) SummableFamily.hsum 0 f

theorem fsum_eq {f : ℕ → R⸨X⸩} (s : SummableFamily ℤ R ℕ) (h : ⇑s = f) : fsum f = s.hsum := by
  rw [← h]
  exact SummableFamily.coe_injective.extend_apply _ _ s

/-- A sequence `q^{B+n} p_n` with power series `p_n` is summable. -/
theorem exists_family {f : ℕ → R⸨X⸩} (B : ℤ)
    (h : ∀ n : ℕ, ∃ p : R⟦X⟧, f n = single (B + n) (1 : R) * (p : R⸨X⸩)) :
    ∃ s : SummableFamily ℤ R ℕ, ⇑s = f := by
  have hz : ∀ (n : ℕ) (k : ℤ), k < B + n → (f n).coeff k = 0 := by
    intro n k hk
    obtain ⟨p, hp⟩ := h n
    have := coeff_single_mul_add (r := (1 : R)) (x := (p : R⸨X⸩)) (a := k - (B + n)) (b := B + n)
    rw [sub_add_cancel] at this
    rw [hp, this, coeff_coe, if_pos (by omega), mul_zero]
  refine ⟨⟨f, ?_, ?_⟩, rfl⟩
  · refine (BddBelow.isWF ⟨B, ?_⟩).isPWO
    intro k hk
    obtain ⟨n, hn⟩ := Set.mem_iUnion.mp hk
    by_contra hlt
    exact hn (hz n k (by omega))
  · intro k
    refine (Set.finite_le_nat (k - B).toNat).subset fun n hn => ?_
    by_contra hlt
    exact hn (hz n k (by simp only [Set.mem_setOf_eq] at hlt; omega))

/-- Telescoping: if `E 0 = 0` and `E (n + 1) = c · g n`, then `Σ E = c Σ g`. -/
theorem hsum_shift (E g : SummableFamily ℤ R ℕ) (c : R⸨X⸩) (h0 : E 0 = 0)
    (hs : ∀ n, E (n + 1) = c * g n) : E.hsum = c * g.hsum := by
  have hE : E = (c • g).embDomain ⟨Nat.succ, Nat.succ_injective⟩ := by
    refine SummableFamily.ext fun n => ?_
    cases n with
    | zero =>
      rw [h0, SummableFamily.embDomain_notin_range]
      rintro ⟨k, hk⟩
      exact Nat.succ_ne_zero k hk
    | succ n =>
      rw [hs]
      have := SummableFamily.embDomain_image (s := c • g)
        (f := ⟨Nat.succ, Nat.succ_injective⟩) (a := n)
      refine Eq.trans ?_ this.symm
      rw [SummableFamily.smul_apply, of_symm_smul_of_eq_mul]
  rw [hE, SummableFamily.hsum_embDomain, SummableFamily.hsum_smul]

/-- On sequences of power series the sum is the coefficientwise sum `formalSum`. -/
theorem hsum_eq_formalSum (s : SummableFamily ℤ R ℕ) (g : ℕ → R⟦X⟧) (hg : ∀ n, (qR R) ^ n ∣ g n)
    (h : ∀ n, s n = (g n : R⸨X⸩)) : s.hsum = (formalSum g : R⸨X⸩) := by
  ext k
  rw [SummableFamily.coeff_hsum, coeff_coe]
  simp only [h, coeff_coe]
  split_ifs with hk
  · simp
  · rw [coeff_formalSum]
    refine finsum_eq_sum_of_support_subset _ fun n hn => ?_
    rw [Finset.coe_range, Set.mem_Iio]
    by_contra hlt
    exact hn (PowerSeries.X_pow_dvd_iff.mp (hg n) _ (by omega))

end Sums

/-! ### The variable `q` and the two columns -/

section Columns

variable (R : Type*) [CommRing R]

/-- The variable `q`, as a unit of `R⸨q⸩`. -/
noncomputable def qU : (R⸨X⸩)ˣ where
  val := single 1 1
  inv := single (-1) 1
  val_inv := by rw [single_mul_single]; simp
  inv_val := by rw [single_mul_single]; simp

variable {R}

theorem qU_zpow (k : ℤ) : (((qU R) ^ k : (R⸨X⸩)ˣ) : R⸨X⸩) = single k 1 := by
  induction k using Int.induction_on with
  | zero => simp
  | succ n ih =>
    rw [zpow_add_one, Units.val_mul, ih]
    change single (n : ℤ) (1 : R) * single 1 1 = _
    rw [single_mul_single, one_mul]
  | pred n ih =>
    rw [zpow_sub_one, Units.val_mul, ih]
    change single (-(n : ℤ)) (1 : R) * single (-1) 1 = _
    rw [single_mul_single, one_mul, sub_eq_add_neg]

theorem qU_pow (k : ℕ) : ((qU R : (R⸨X⸩)ˣ) : R⸨X⸩) ^ k = (((qR R) ^ k : R⟦X⟧) : R⸨X⸩) := by
  rw [map_pow (ofPowerSeries ℤ R), ofPowerSeries_X]; rfl

theorem inverse_qU (j : ℕ) : IsUnit (1 - ((qU R : (R⸨X⸩)ˣ) : R⸨X⸩) ^ (j + 1)) ∧
    Ring.inverse (1 - ((qU R : (R⸨X⸩)ˣ) : R⸨X⸩) ^ (j + 1)) = (invOneSubPow R j : R⸨X⸩) := by
  have h : (invOneSubPow R j : R⸨X⸩) * (1 - ((qU R : (R⸨X⸩)ˣ) : R⸨X⸩) ^ (j + 1)) = 1 := by
    rw [qU_pow, ← map_one (ofPowerSeries ℤ R), ← map_sub (ofPowerSeries ℤ R),
      ← map_mul (ofPowerSeries ℤ R),
      invOneSubPow_mul]
  have hu : IsUnit (1 - ((qU R : (R⸨X⸩)ˣ) : R⸨X⸩) ^ (j + 1)) :=
    IsUnit.of_mul_eq_one (a := _) (invOneSubPow R j : R⸨X⸩) (by rw [mul_comm]; exact h)
  refine ⟨hu, ?_⟩
  linear_combination (-Ring.inverse (1 - ((qU R : (R⸨X⸩)ˣ) : R⸨X⸩) ^ (j + 1))) * h +
    (invOneSubPow R j : R⸨X⸩) * Ring.inverse_mul_cancel _ hu

theorem isUnit_qU (j : ℕ) : IsUnit (1 - ((qU R : (R⸨X⸩)ˣ) : R⸨X⸩) ^ (j + 1)) := (inverse_qU j).1

theorem prod_inverse_qU (n : ℕ) :
    ∏ i ∈ Finset.range n, Ring.inverse (1 - ((qU R : (R⸨X⸩)ˣ) : R⸨X⸩) ^ (i + 1)) =
      (invPochR R n : R⸨X⸩) := by
  rw [Finset.prod_congr rfl fun i _ => (inverse_qU i).2, invPochR]
  exact (map_prod (HahnSeries.ofPowerSeries ℤ R) _ _).symm

theorem harm_qU (n : ℕ) : harm (qU R) n = (harmR R n : R⸨X⸩) := by
  unfold harm harmR
  refine Eq.trans ?_ (map_sum (HahnSeries.ofPowerSeries ℤ R) _ _).symm
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [(inverse_qU i).2, qU_pow, map_mul, map_add, map_one]

theorem term_qU (m : ℤ) (n : ℕ) : term (qU R) m n =
    single (((n + 1).choose 2 : ℤ) + m * n) (1 : R) *
      (((-1) ^ n * (invPochR R n) ^ 2 : R⟦X⟧) : R⸨X⸩) := by
  unfold term
  rw [qU_zpow, prod_inverse_qU, map_mul (ofPowerSeries ℤ R)]
  have h : (((-1) ^ n : R⟦X⟧) : R⸨X⸩) = (-1) ^ n := by
    change HahnSeries.ofPowerSeries ℤ R ((-1) ^ n) = _
    simp
  rw [h, map_pow (ofPowerSeries ℤ R)]
  ring

/-- The exponents `n(n+1)/2 + mn` are at least `n - (2m² + 1)`. -/
theorem exponent_bound (m : ℤ) (n : ℕ) :
    ∃ r : ℕ, ((n + 1).choose 2 : ℤ) + m * n = -(2 * m ^ 2 + 1) + n + r := by
  have h : 2 * (((n + 1).choose 2 : ℕ) : ℤ) = n * (n + 1) := by
    have := Nat.triangle_succ n
    have h2 : (n + 1).choose 2 * 2 = (n + 1) * n := by
      rw [Nat.choose_two_right]
      exact Nat.div_mul_cancel (Nat.even_mul_pred_self (n + 1)).two_dvd
    have h3 := congrArg (Nat.cast : ℕ → ℤ) h2
    push_cast at h3
    linarith
  refine Int.le.dest (?_ : -(2 * m ^ 2 + 1) + (n : ℤ) ≤ _) |>.imp fun r hr => hr.symm
  nlinarith [sq_nonneg ((n : ℤ) + 2 * m - 1), sq_nonneg (m + 1), sq_nonneg m,
    sq_nonneg ((n : ℤ) + m), sq_nonneg ((n : ℤ) - 1)]

theorem term_mul_eq (m : ℤ) (n : ℕ) (g : R⟦X⟧) : ∃ p : R⟦X⟧,
    term (qU R) m n * (g : R⸨X⸩) = single (-(2 * m ^ 2 + 1) + (n : ℤ)) (1 : R) * (p : R⸨X⸩) := by
  obtain ⟨r, hr⟩ := exponent_bound m n
  refine ⟨(qR R) ^ r * ((-1) ^ n * (invPochR R n) ^ 2) * g, ?_⟩
  have e : (single (((n + 1).choose 2 : ℤ) + m * n) (1 : R) : R⸨X⸩) =
      single (-(2 * m ^ 2 + 1) + (n : ℤ)) (1 : R) * (((qR R) ^ r : R⟦X⟧) : R⸨X⸩) := by
    rw [hr, ← qU_pow, ← Units.val_pow_eq_pow_val, ← zpow_natCast, qU_zpow, single_mul_single,
      one_mul]
  rw [term_qU, e]
  simp only [map_mul]
  ring

/-- The terms of `G⁰_m(q)` form a summable family. -/
theorem exists_family0 (m : ℤ) : ∃ s : SummableFamily ℤ R ℕ, ⇑s = term (qU R) m :=
  exists_family _ fun n => by simpa using term_mul_eq (R := R) m n 1

/-- The terms of the harmonic part form a summable family. -/
theorem exists_familyH (m : ℤ) :
    ∃ s : SummableFamily ℤ R ℕ, ⇑s = fun n => term (qU R) m n * (2 * harm (qU R) n) :=
  exists_family _ fun n => by
    have h2 : ((2 * harmR R n : R⟦X⟧) : R⸨X⸩) = 2 * harm (qU R) n := by
      rw [harm_qU, two_mul, two_mul, map_add (ofPowerSeries ℤ R)]
    rw [← h2]
    exact term_mul_eq m n _

/-- `G⁰_m(s) = Σ_n (-1)ⁿ s^{n(n+1)/2 + mn}/(s;s)_n²` (eq. (51a)). -/
noncomputable def G0 (s : (R⸨X⸩)ˣ) (m : ℤ) : R⸨X⸩ := fsum (term s m)

/-- `G¹_m(s; e) = Σ_n (-1)ⁿ s^{n(n+1)/2 + mn}/(s;s)_n² (2m + e + 2 H_n(s))` (eq. (51b), where
`e = E₁(s)`). -/
noncomputable def G1 (s : (R⸨X⸩)ˣ) (e : R⸨X⸩) (m : ℤ) : R⸨X⸩ :=
  fsum fun n => term s m n * (2 * (m : R⸨X⸩) + e + 2 * harm s n)

/-- The families behind the two columns, with `G¹ = (2m + e) G⁰ + L`. -/
theorem families (m : ℤ) : ∃ s t : SummableFamily ℤ R ℕ, (∀ n, s n = term (qU R) m n) ∧
    (∀ n, t n = term (qU R) m n * (2 * harm (qU R) n)) ∧ G0 (qU R) m = s.hsum ∧
    ∀ e, G1 (qU R) e m = (2 * (m : R⸨X⸩) + e) * s.hsum + t.hsum := by
  obtain ⟨s, hs⟩ := exists_family0 (R := R) m
  obtain ⟨t, ht⟩ := exists_familyH (R := R) m
  refine ⟨s, t, congrFun hs, congrFun ht, fsum_eq s hs, fun e => ?_⟩
  rw [G1, fsum_eq ((2 * (m : R⸨X⸩) + e) • s + t), SummableFamily.hsum_add,
    SummableFamily.hsum_smul]
  funext n
  rw [SummableFamily.add_apply, SummableFamily.smul_apply, of_symm_smul_of_eq_mul, hs,
    congrFun ht n]
  ring

/-- The coefficients of (49): `2 - s^m`. -/
noncomputable def coef (s : (R⸨X⸩)ˣ) (m : ℤ) : R⸨X⸩ := 2 - ((s ^ m : (R⸨X⸩)ˣ) : R⸨X⸩)

/-- **Eq. (49) for `G⁰`**, for every integer `m`.
Cited result: arxiv-2012.00062v3#theorem:9 -/
theorem isSol_G0 : IsSol (coef (qU R)) (G0 (qU R)) := by
  intro m
  obtain ⟨sp, -, hp, -, ep, -⟩ := families (R := R) (m + 1)
  obtain ⟨s, -, h, -, e, -⟩ := families (R := R) m
  obtain ⟨sm, -, hm, -, em, -⟩ := families (R := R) (m - 1)
  have i1 := fun n => term_succ_index (qU R) m n
  have i2 := fun n => by simpa using term_succ_index (qU R) (m - 1) n
  have key := hsum_shift (sp - (2 : R⸨X⸩) • s + sm) s (-(((qU R) ^ m : (R⸨X⸩)ˣ) : R⸨X⸩)) ?_ ?_
  · rw [SummableFamily.hsum_add, SummableFamily.hsum_sub, SummableFamily.hsum_smul] at key
    rw [ep, e, em, coef]
    linear_combination key
  · rw [SummableFamily.add_apply, SummableFamily.sub_apply, SummableFamily.smul_apply,
      of_symm_smul_of_eq_mul, hp, h, hm, i1, i2]
    ring
  · intro n
    have st := term_step (qU R) isUnit_qU m n
    rw [SummableFamily.add_apply, SummableFamily.sub_apply, SummableFamily.smul_apply,
      of_symm_smul_of_eq_mul, hp, h, h, hm, i1, i2 (n + 1)]
    linear_combination st

/-- **Eq. (49) for `G¹`**, for every integer `m` and every constant `e`.
Cited result: arxiv-2012.00062v3#theorem:9 -/
theorem isSol_G1 (e : R⸨X⸩) : IsSol (coef (qU R)) (G1 (qU R) e) := by
  intro m
  have h0 := isSol_G0 (R := R) m
  obtain ⟨sp, tp, hp, kp, ep, fp⟩ := families (R := R) (m + 1)
  obtain ⟨s, t, h, k, e0, f⟩ := families (R := R) m
  obtain ⟨sm, tm, hm, km, em, fm⟩ := families (R := R) (m - 1)
  have i1 := fun n => term_succ_index (qU R) m n
  have i2 := fun n => by simpa using term_succ_index (qU R) (m - 1) n
  have key := hsum_shift (tp - (2 : R⸨X⸩) • t + tm + (2 : R⸨X⸩) • (sp - sm)) t
    (-(((qU R) ^ m : (R⸨X⸩)ˣ) : R⸨X⸩)) ?_ ?_
  · rw [SummableFamily.hsum_add, SummableFamily.hsum_add, SummableFamily.hsum_sub,
      SummableFamily.hsum_smul, SummableFamily.hsum_smul, SummableFamily.hsum_sub] at key
    rw [ep, e0, em, coef] at h0
    rw [fp, f, fm, coef]
    push_cast
    linear_combination key + (2 * (m : R⸨X⸩) + e) * h0
  · rw [SummableFamily.add_apply, SummableFamily.add_apply, SummableFamily.sub_apply,
      SummableFamily.smul_apply, SummableFamily.smul_apply, of_symm_smul_of_eq_mul,
      of_symm_smul_of_eq_mul, SummableFamily.sub_apply, hp, hm, kp, k, km, i1, i2]
    simp [harm]
  · intro n
    have st := term_step (qU R) isUnit_qU m n
    have hu := Ring.inverse_mul_cancel _ (isUnit_qU (R := R) n)
    rw [SummableFamily.add_apply, SummableFamily.add_apply, SummableFamily.sub_apply,
      SummableFamily.smul_apply, SummableFamily.smul_apply, of_symm_smul_of_eq_mul,
      of_symm_smul_of_eq_mul, SummableFamily.sub_apply, hp, hm, kp, k, k, km, i1,
      i2 (n + 1), harm_succ]
    generalize Ring.inverse (1 - ((qU R : (R⸨X⸩)ˣ) : R⸨X⸩) ^ (n + 1)) = B at hu ⊢
    linear_combination (2 * harm (qU R) n) * st +
      (2 * term (qU R) (m - 1) (n + 1) * (1 - ((qU R : (R⸨X⸩)ˣ) : R⸨X⸩) ^ (n + 1)) *
        (1 + ((qU R : (R⸨X⸩)ˣ) : R⸨X⸩) ^ (n + 1))) * hu

/-! ### The determinant -/

theorem term_qU_nat (m n : ℕ) : term (qU R) m n = (t0R R m n : R⸨X⸩) := by
  have e : (single (((n + 1).choose 2 : ℤ) + (m : ℤ) * n) (1 : R) : R⸨X⸩) =
      (((qR R) ^ ((n + 1).choose 2 + m * n) : R⟦X⟧) : R⸨X⸩) := by
    rw [← qU_pow, ← Units.val_pow_eq_pow_val, ← zpow_natCast, qU_zpow]
    push_cast
    rfl
  rw [term_qU, e, ← map_mul (ofPowerSeries ℤ R), t0R, coefAR]
  congr 1
  ring

/-- For `m ≥ 0` the first column is the series of `QCalculus.GGMFigureEightWronskian`. -/
theorem G0_nat (m : ℕ) : G0 (qU R) m = (G0R R m : R⸨X⸩) := by
  obtain ⟨s, -, h, -, e, -⟩ := families (R := R) m
  rw [e, G0R]
  exact hsum_eq_formalSum s _ (dvd_t0R m) fun n => by rw [h, term_qU_nat]

/-- For `m ≥ 0` the second column is `(2m + e) G⁰_m + L_m`. -/
theorem G1_nat (e : R⸨X⸩) (m : ℕ) :
    G1 (qU R) e m = (2 * (m : R⸨X⸩) + e) * (G0R R m : R⸨X⸩) + (LhR R m : R⸨X⸩) := by
  obtain ⟨s, t, -, k, e0, f⟩ := families (R := R) m
  have ht : t.hsum = (LhR R m : R⸨X⸩) :=
    hsum_eq_formalSum t _ (dvd_t1R m) fun n => by
      rw [k, term_qU_nat, harm_qU, map_mul (ofPowerSeries ℤ R), two_mul, two_mul,
        map_add (ofPowerSeries ℤ R)]
  rw [f, ← e0, G0_nat, ht]
  simp

/-- For `m ≥ 0` and `e = E₁(q)` the second column is the series of
`QCalculus.GGMFigureEightWronskian`. -/
theorem G1_nat_E1 (m : ℕ) : G1 (qU R) (E1R R : R⸨X⸩) m = (G1R R m : R⸨X⸩) := by
  rw [G1_nat, G1R_eq, map_add (ofPowerSeries ℤ R), map_mul (ofPowerSeries ℤ R),
    map_add (ofPowerSeries ℤ R)]
  congr 3
  change _ = HahnSeries.ofPowerSeries ℤ R (2 * (m : R⟦X⟧))
  rw [map_mul, map_ofNat, map_natCast]

/-- **Eqs. (52) and (54)** at `s = q`, for every integer `m` and every constant `e`: the
determinant `G⁰_m G¹_{m+1} - G¹_m G⁰_{m+1}` of `W_m` is `2`. For a `2 × 2` array `W` with rows
`(a, b)` and `(c, d)`, `W J Wᵀ = (ad - bc) J`, so (54) is the same statement.
Cited result: arxiv-2012.00062v3#theorem:9 -/
theorem casoratian (e : R⸨X⸩) (m : ℤ) :
    G0 (qU R) m * G1 (qU R) e (m + 1) - G1 (qU R) e m * G0 (qU R) (m + 1) = 2 := by
  rw [isSol_G0.casoratian (isSol_G1 e)]
  have h := congrArg (HahnSeries.ofPowerSeries ℤ R) (DR_eq_two (R := R) 0)
  rw [DR, G1R_eq, G1R_eq] at h
  have a0 := G0_nat (R := R) 0
  have a1 := G0_nat (R := R) 1
  have b0 := G1_nat (R := R) e 0
  have b1 := G1_nat (R := R) e 1
  simp only [Nat.cast_zero, Nat.cast_one] at a0 a1 b0 b1
  rw [a0, a1, b0, b1]
  simp only [map_sub, map_mul, map_add, map_ofNat, Nat.cast_zero, zero_add, Nat.cast_one, map_zero,
    map_one] at h
  linear_combination h

/-! ### The symmetry `q ↦ q⁻¹` -/

/-- **`G⁰_m(q⁻¹) = G⁰_{-m}(q)`.** -/
theorem G0_inv (m : ℤ) : G0 (qU R)⁻¹ m = G0 (qU R) (-m) :=
  congrArg fsum (funext fun n => term_inv _ isUnit_qU m n)

/-- **`G¹_m(q⁻¹; -e) = -G¹_{-m}(q; e)`.** With `e = E₁(q)` the constant on the left is
`E₁(q⁻¹) = -E₁(q)`. -/
theorem G1_inv (e : R⸨X⸩) (m : ℤ) : G1 (qU R)⁻¹ (-e) m = -G1 (qU R) e (-m) := by
  obtain ⟨s, t, h, k, -, f⟩ := families (R := R) (-m)
  rw [f, G1, fsum_eq (-((2 * ((-m : ℤ) : R⸨X⸩) + e) • s + t))]
  · rw [← SummableFamily.lsum_apply, map_neg, SummableFamily.lsum_apply, SummableFamily.hsum_add,
      SummableFamily.hsum_smul]
  · funext n
    rw [SummableFamily.neg_apply, SummableFamily.add_apply, SummableFamily.smul_apply,
      of_symm_smul_of_eq_mul, h, k, term_inv _ isUnit_qU, harm_inv _ isUnit_qU]
    push_cast
    ring

/-- **Eq. (53), corrected:** `W_m(q⁻¹) = (0 1; 1 0) W_{-m-1}(q) diag(1, -1)`, entry by entry. The
first row of the left side is the second row of `W_{-m-1}(q)`, and the second is the first, with
the sign of the second column changed.
Cited result: arxiv-2012.00062v3#theorem:9 -/
theorem symmetry (e : R⸨X⸩) (m : ℤ) :
    (G0 (qU R)⁻¹ m = G0 (qU R) (-m - 1 + 1) ∧
      G1 (qU R)⁻¹ (-e) m = -G1 (qU R) e (-m - 1 + 1)) ∧
    (G0 (qU R)⁻¹ (m + 1) = G0 (qU R) (-m - 1) ∧
      G1 (qU R)⁻¹ (-e) (m + 1) = -G1 (qU R) e (-m - 1)) := by
  refine ⟨⟨?_, ?_⟩, ?_, ?_⟩
  · rw [G0_inv, sub_add_cancel]
  · rw [G1_inv, sub_add_cancel]
  · rw [G0_inv, neg_add']
  · rw [G1_inv, neg_add']

theorem coef_inv (m : ℤ) : coef (qU R)⁻¹ m = coef (qU R) (-m) := by
  rw [coef, coef, inv_zpow']

/-- **Eq. (49) for `G⁰` at `s = q⁻¹`**, for every integer `m`. -/
theorem isSol_G0_inv : IsSol (coef (qU R)⁻¹) (G0 (qU R)⁻¹) := by
  intro m
  have h := isSol_G0 (R := R) (-m)
  rw [G0_inv, G0_inv, G0_inv, coef_inv, neg_add', neg_sub', sub_neg_eq_add]
  linear_combination h

/-- **Eq. (49) for `G¹` at `s = q⁻¹`**, for every integer `m` and every constant `e`. -/
theorem isSol_G1_inv (e : R⸨X⸩) : IsSol (coef (qU R)⁻¹) (G1 (qU R)⁻¹ (-e)) := by
  intro m
  have h := isSol_G1 (R := R) e (-m)
  rw [G1_inv, G1_inv, G1_inv, coef_inv, neg_add', neg_sub', sub_neg_eq_add]
  linear_combination -h

/-- **Eqs. (52) and (54)** at `s = q⁻¹`, for every integer `m` and every constant `e`. -/
theorem casoratian_inv (e : R⸨X⸩) (m : ℤ) :
    G0 (qU R)⁻¹ m * G1 (qU R)⁻¹ (-e) (m + 1) - G1 (qU R)⁻¹ (-e) m * G0 (qU R)⁻¹ (m + 1) = 2 := by
  have h := casoratian (R := R) e (-m - 1)
  rw [sub_add_cancel] at h
  rw [G0_inv, G0_inv, G1_inv, G1_inv, neg_add']
  linear_combination h

/-- **Eq. (53) as printed is false** wherever `4 ≠ 0`: for no integer `m` and no constant `e` is
`W_m(q⁻¹) = W_{-m}(q) diag(1, -1)`. -/
theorem symmetry_as_printed_false (h4 : (4 : R) ≠ 0) (e : R⸨X⸩) (m : ℤ) :
    ¬ ((G0 (qU R)⁻¹ m = G0 (qU R) (-m) ∧ G1 (qU R)⁻¹ (-e) m = -G1 (qU R) e (-m)) ∧
      (G0 (qU R)⁻¹ (m + 1) = G0 (qU R) (-m + 1) ∧
        G1 (qU R)⁻¹ (-e) (m + 1) = -G1 (qU R) e (-m + 1))) := by
  rintro ⟨⟨a, b⟩, c, d⟩
  have h1 := casoratian_inv (R := R) e m
  have h2 := casoratian (R := R) e (-m)
  rw [a, b, c, d] at h1
  have h : (4 : R⸨X⸩) = 0 := by linear_combination -h1 - h2
  apply h4
  have := congrArg (fun x : R⸨X⸩ => x.coeff 0) h
  have e4 : (4 : R⸨X⸩) = HahnSeries.C (4 : R) := (map_ofNat HahnSeries.C 4).symm
  rw [e4] at this
  simpa using this

/-! ### Eq. (55) and the fundamental property -/

/-- The coefficients of (49) as Laurent polynomials, `2 - T^m`. -/
noncomputable def polyCoef (m : ℤ) : ℤ[T;T⁻¹] := 2 - LaurentPolynomial.T m

/-- Evaluation of a Laurent polynomial at the unit `s`. -/
noncomputable def ev (s : (R⸨X⸩)ˣ) : ℤ[T;T⁻¹] →+* R⸨X⸩ :=
  LaurentPolynomial.eval₂ (Int.castRingHom _) s

theorem ev_polyCoef (s : (R⸨X⸩)ˣ) (m : ℤ) : ev s (polyCoef m) = coef s m := by
  have h : ev s (LaurentPolynomial.T m) = ((s ^ m : (R⸨X⸩)ˣ) : R⸨X⸩) := by
    obtain ⟨n, rfl | rfl⟩ := m.eq_nat_or_neg
    · rw [ev, LaurentPolynomial.eval₂_T_n, zpow_natCast, Units.val_pow_eq_pow_val]
    · rw [ev, LaurentPolynomial.eval₂_T_neg_n, zpow_neg, zpow_natCast, ← inv_pow,
        Units.val_pow_eq_pow_val]
  rw [polyCoef, map_sub, h, map_ofNat, coef]

/-- The entries of the array `P_{m,ℓ}` of eq. (55): Laurent polynomials with integer
coefficients. -/
noncomputable def P (m l : ℤ) (i j : Fin 2) : ℤ[T;T⁻¹] :=
  conn polyCoef (m + (i : ℕ)) (l + (j : ℕ))

/-- `P_{m,ℓ}` has determinant one, so it is an element of `SL(2, ℤ[T, T⁻¹])`. -/
theorem det_P (m l : ℤ) : P m l 0 0 * P m l 1 1 - P m l 0 1 * P m l 1 0 = 1 := by
  simpa [P] using conn_det polyCoef m l

/-- **Eq. (55)**, at `s = q` and at `s = q⁻¹`, for all integers `m, ℓ` and every constant `e`. The
`(i, j)` entry of `W_m J W_ℓᵀ` is `G⁰_{m+i} G¹_{ℓ+j} - G¹_{m+i} G⁰_{ℓ+j}`, and it is twice the
`(i, j)` entry of `P_{m,ℓ} ∈ SL(2, ℤ[T, T⁻¹])` (`det_P`) at `T = s`. The same `P_{m,ℓ}` serves both
sides, every ring `R` and every `e`.
Cited result: arxiv-2012.00062v3#theorem:9 -/
theorem cocycle_SL (e : R⸨X⸩) (m l : ℤ) (i j : Fin 2) :
    G0 (qU R) (m + (i : ℕ)) * G1 (qU R) e (l + (j : ℕ)) -
        G1 (qU R) e (m + (i : ℕ)) * G0 (qU R) (l + (j : ℕ)) = 2 * ev (qU R) (P m l i j) ∧
    G0 (qU R)⁻¹ (m + (i : ℕ)) * G1 (qU R)⁻¹ (-e) (l + (j : ℕ)) -
        G1 (qU R)⁻¹ (-e) (m + (i : ℕ)) * G0 (qU R)⁻¹ (l + (j : ℕ)) =
      2 * ev (qU R)⁻¹ (P m l i j) := by
  have hP : ∀ s : (R⸨X⸩)ˣ, ev s (P m l i j) = conn (coef s) (m + (i : ℕ)) (l + (j : ℕ)) := by
    intro s
    rw [P, map_conn]
    simp only [ev_polyCoef]
  have c1 := casoratian (R := R) e 0
  have c2 := casoratian_inv (R := R) e 0
  rw [zero_add] at c1 c2
  constructor
  · rw [isSol_G0.casoratian_two (isSol_G1 e), c1, hP, mul_comm]
  · rw [isSol_G0_inv.casoratian_two (isSol_G1_inv e), c2, hP, mul_comm]

/-- **The columns of `W_m` are a fundamental solution of (49):** twice a solution `z` is the
combination of the two columns whose constant coefficients are the Casoratians of `z` with them.
If `2` is invertible in `R`, the columns are therefore a basis of the solutions. -/
theorem two_mul_solution (e : R⸨X⸩) {z : ℤ → R⸨X⸩} (hz : IsSol (coef (qU R)) z) (m : ℤ) :
    2 * z m = (z 0 * G1 (qU R) e 1 - G1 (qU R) e 0 * z 1) * G0 (qU R) m +
      (G0 (qU R) 0 * z 1 - z 0 * G0 (qU R) 1) * G1 (qU R) e m := by
  have c := casoratian (R := R) e 0
  rw [zero_add] at c
  rw [hz.eq_sol m, isSol_G0.eq_sol m, (isSol_G1 e).eq_sol m]
  linear_combination (-(sol (coef (qU R)) (1, 0) m * z 0 + sol (coef (qU R)) (0, 1) m * z 1)) * c

/-- The families behind the two columns at `s = q⁻¹`. -/
theorem families_inv (m : ℤ) : ∃ s t : SummableFamily ℤ R ℕ, (∀ n, s n = term (qU R)⁻¹ m n) ∧
    (∀ n, t n = term (qU R)⁻¹ m n * (2 * harm (qU R)⁻¹ n)) ∧ G0 (qU R)⁻¹ m = s.hsum ∧
    ∀ e, G1 (qU R)⁻¹ e m = (2 * (m : R⸨X⸩) + e) * s.hsum + t.hsum := by
  obtain ⟨s, t, hs, ht, h0, h1⟩ := families (R := R) (-m)
  refine ⟨s, -t, fun n => (hs n).trans (term_inv _ isUnit_qU m n).symm, fun n => ?_, (G0_inv m).trans h0, fun e => ?_⟩
  · rw [SummableFamily.neg_apply, ht, term_inv _ isUnit_qU, harm_inv _ isUnit_qU]
    ring
  · have h := G1_inv (R := R) (-e) m
    rw [neg_neg, h1] at h
    have k : (-t).hsum = -t.hsum := by
      rw [← SummableFamily.lsum_apply, map_neg, SummableFamily.lsum_apply]
    rw [h, k]
    push_cast
    ring

/-- `1 - q^{-(j+1)}` is a unit. -/
theorem isUnit_qU_inv (j : ℕ) : IsUnit (1 - (((qU R)⁻¹ : (R⸨X⸩)ˣ) : R⸨X⸩) ^ (j + 1)) := by
  have h : 1 - (((qU R)⁻¹ : (R⸨X⸩)ˣ) : R⸨X⸩) ^ (j + 1) =
      -((((qU R)⁻¹ ^ (j + 1) : (R⸨X⸩)ˣ) : R⸨X⸩) * (1 - ((qU R : (R⸨X⸩)ˣ) : R⸨X⸩) ^ (j + 1))) := by
    have k : (((qU R)⁻¹ ^ (j + 1) : (R⸨X⸩)ˣ) : R⸨X⸩) * ((qU R : (R⸨X⸩)ˣ) : R⸨X⸩) ^ (j + 1) = 1 := by
      rw [← Units.val_pow_eq_pow_val, ← Units.val_mul, ← mul_pow, inv_mul_cancel, one_pow, Units.val_one]
    rw [mul_sub, k, mul_one, Units.val_pow_eq_pow_val]
    ring
  rw [h]
  exact ((Units.isUnit _).mul (isUnit_qU j)).neg

/-- **The two columns for the figure-eight knot at every integer index**, every item of
`prop:ggm-figure-eight-wronskian-all-indices`. `qU R` is `q` as a unit of the ring of Laurent series, and `(qU R)⁻¹` is `q⁻¹`.
(0) The denominators are units, and both columns are sums of summable families, at `q` and at `q⁻¹`. (1) The recurrence. (2) The
determinant is `2`. (3) The two-index determinant is twice an entry of `P m l`, which has determinant one and is written with the two
solutions `u`, `v` that start `(1, 0)` and `(0, 1)`. (4) The symmetry, its form for the arrays `W_m`, and that the printed form fails
if `4 ≠ 0`. (5) The columns are a fundamental solution, and a combination that vanishes has coefficients killed by `2`. (6) For `m ≥ 0`
and `e = E₁` they are the power series of `GGMFigureEightWronskian.lean`. -/
theorem figure_eight_wronskian_all_indices :
    ((∀ j : ℕ, IsUnit (1 - ((qU R : (R⸨X⸩)ˣ) : R⸨X⸩) ^ (j + 1)) ∧ IsUnit (1 - (((qU R)⁻¹ : (R⸨X⸩)ˣ) : R⸨X⸩) ^ (j + 1))) ∧
      ∀ s : (R⸨X⸩)ˣ, s = qU R ∨ s = (qU R)⁻¹ → ∀ m : ℤ, ∃ f g : SummableFamily ℤ R ℕ, (∀ n, f n = term s m n) ∧
        (∀ n, g n = term s m n * (2 * harm s n)) ∧ G0 s m = f.hsum ∧
        ∀ e, G1 s e m = (2 * (m : R⸨X⸩) + e) * f.hsum + g.hsum) ∧
    (∀ (e : R⸨X⸩) (m : ℤ),
      (G0 (qU R) (m + 1) - (2 - (((qU R) ^ m : (R⸨X⸩)ˣ) : R⸨X⸩)) * G0 (qU R) m + G0 (qU R) (m - 1) = 0 ∧
        G1 (qU R) e (m + 1) - (2 - (((qU R) ^ m : (R⸨X⸩)ˣ) : R⸨X⸩)) * G1 (qU R) e m + G1 (qU R) e (m - 1) = 0) ∧
      G0 (qU R)⁻¹ (m + 1) - (2 - (((qU R)⁻¹ ^ m : (R⸨X⸩)ˣ) : R⸨X⸩)) * G0 (qU R)⁻¹ m + G0 (qU R)⁻¹ (m - 1) = 0 ∧
        G1 (qU R)⁻¹ (-e) (m + 1) - (2 - (((qU R)⁻¹ ^ m : (R⸨X⸩)ˣ) : R⸨X⸩)) * G1 (qU R)⁻¹ (-e) m +
          G1 (qU R)⁻¹ (-e) (m - 1) = 0) ∧
    (∀ (e : R⸨X⸩) (m : ℤ), G0 (qU R) m * G1 (qU R) e (m + 1) - G1 (qU R) e m * G0 (qU R) (m + 1) = 2 ∧
      G0 (qU R)⁻¹ m * G1 (qU R)⁻¹ (-e) (m + 1) - G1 (qU R)⁻¹ (-e) m * G0 (qU R)⁻¹ (m + 1) = 2) ∧
    (∀ m l : ℤ, P m l 0 0 * P m l 1 1 - P m l 0 1 * P m l 1 0 = 1 ∧
      (∀ u v : ℤ → ℤ[T;T⁻¹], IsSol polyCoef u → u 0 = 1 → u 1 = 0 → IsSol polyCoef v → v 0 = 0 → v 1 = 1 → ∀ i j : Fin 2,
        P m l i j = u (m + (i : ℕ)) * v (l + (j : ℕ)) - v (m + (i : ℕ)) * u (l + (j : ℕ))) ∧
      ∀ (e : R⸨X⸩) (i j : Fin 2),
        G0 (qU R) (m + (i : ℕ)) * G1 (qU R) e (l + (j : ℕ)) - G1 (qU R) e (m + (i : ℕ)) * G0 (qU R) (l + (j : ℕ)) =
            2 * ev (qU R) (P m l i j) ∧
          G0 (qU R)⁻¹ (m + (i : ℕ)) * G1 (qU R)⁻¹ (-e) (l + (j : ℕ)) -
              G1 (qU R)⁻¹ (-e) (m + (i : ℕ)) * G0 (qU R)⁻¹ (l + (j : ℕ)) = 2 * ev (qU R)⁻¹ (P m l i j)) ∧
    (∀ (e : R⸨X⸩) (m : ℤ), (G0 (qU R)⁻¹ m = G0 (qU R) (-m) ∧ G1 (qU R)⁻¹ (-e) m = -G1 (qU R) e (-m)) ∧
      ((G0 (qU R)⁻¹ m = G0 (qU R) (-m - 1 + 1) ∧ G1 (qU R)⁻¹ (-e) m = -G1 (qU R) e (-m - 1 + 1)) ∧
        G0 (qU R)⁻¹ (m + 1) = G0 (qU R) (-m - 1) ∧ G1 (qU R)⁻¹ (-e) (m + 1) = -G1 (qU R) e (-m - 1)) ∧
      ((4 : R) ≠ 0 → ¬ ((G0 (qU R)⁻¹ m = G0 (qU R) (-m) ∧ G1 (qU R)⁻¹ (-e) m = -G1 (qU R) e (-m)) ∧
        G0 (qU R)⁻¹ (m + 1) = G0 (qU R) (-m + 1) ∧ G1 (qU R)⁻¹ (-e) (m + 1) = -G1 (qU R) e (-m + 1)))) ∧
    (∀ e : R⸨X⸩, (∀ z : ℤ → R⸨X⸩, IsSol (coef (qU R)) z → ∀ m : ℤ,
        2 * z m = (z 0 * G1 (qU R) e 1 - G1 (qU R) e 0 * z 1) * G0 (qU R) m +
          (G0 (qU R) 0 * z 1 - z 0 * G0 (qU R) 1) * G1 (qU R) e m) ∧
      ∀ a b : R⸨X⸩, (∀ m : ℤ, a * G0 (qU R) m + b * G1 (qU R) e m = 0) → 2 * a = 0 ∧ 2 * b = 0) ∧
    ∀ m : ℕ, G0 (qU R) m = (G0R R m : R⸨X⸩) ∧ G1 (qU R) (E1R R : R⸨X⸩) m = (G1R R m : R⸨X⸩) := by
  refine ⟨⟨fun j => ⟨isUnit_qU j, isUnit_qU_inv j⟩, ?_⟩,
    fun e m => ⟨⟨isSol_G0 m, isSol_G1 e m⟩, isSol_G0_inv m, isSol_G1_inv e m⟩, fun e m => ⟨casoratian e m, casoratian_inv e m⟩,
    fun m l => ⟨det_P m l, fun u v hu u0 u1 hv v0 v1 i j => ?_, fun e i j => cocycle_SL e m l i j⟩,
    fun e m => ⟨⟨G0_inv m, G1_inv e m⟩, symmetry e m, fun h4 => symmetry_as_printed_false h4 e m⟩,
    fun e => ⟨fun z hz m => two_mul_solution e hz m, fun a b h => ?_⟩, fun m => ⟨G0_nat m, G1_nat_E1 m⟩⟩
  · rintro s (rfl | rfl) m
    · exact families m
    · exact families_inv m
  · have hu' : ∀ k, u k = sol polyCoef (1, 0) k := hu.eq_of_eq (isSol_sol _ _) (by simp [u0]) (by simp [u1])
    have hv' : ∀ k, v k = sol polyCoef (0, 1) k := hv.eq_of_eq (isSol_sol _ _) (by simp [v0]) (by simp [v1])
    rw [hu', hu', hv', hv', P, conn]
  · have c := casoratian (R := R) e 0
    have h0 := h 0
    have h1 := h 1
    rw [zero_add] at c
    exact ⟨by linear_combination (-a) * c + G1 (qU R) e 1 * h0 - G1 (qU R) e 0 * h1,
      by linear_combination (-b) * c + G0 (qU R) 0 * h1 - G0 (qU R) 1 * h0⟩

end Columns

end QCalculus.GGMFigureEight.AllIndices
