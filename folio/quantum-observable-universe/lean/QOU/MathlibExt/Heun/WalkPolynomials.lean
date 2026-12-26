import Mathlib.Algebra.MonoidAlgebra.Basic
import Mathlib.Data.Fin.VecNotation
import Mathlib.Data.Nat.Choose.Vandermonde
import Mathlib.Tactic.FinCases
import QOU.MathlibExt.Heun.LatticeWalks

/-!
# Closed walks as constant terms of Laurent polynomials

The Laurent polynomials in three variables are the group ring `ℤ[ℤ³]`. The closed walks of length
`n` on a lattice are counted by the constant term of the `n`-th power of the sum of its steps. For
the four cubic lattices this constant term is the number in `LatticeWalks`:

* `ct_diamond`: `CT (S S̄)ⁿ = diamondWalks n`, `S` the sum of the four bonds
  `0, (1,1,0), (1,0,1), (0,1,1)`;
* `ct_fcc`: `CT Wⁿ = fccWalks n`, `W` the sum of the twelve nearest neighbours; `W = S S̄ − 4`;
* `ct_sc`, `ct_sc_odd`: simple cubic, six neighbours;
* `ct_bcc`, `ct_bcc_odd`: body-centred cubic, eight neighbours.
-/

namespace LatticeWalk

open Finset AddMonoidAlgebra

/-- Laurent polynomials in three variables. -/
abbrev Laurent := AddMonoidAlgebra ℤ (Fin 3 → ℤ)

/-- The monomial with exponent `(a, b, c)`. -/
noncomputable def mon (a b c : ℤ) : Laurent := single ![a, b, c] 1

theorem mon_mul (a b c a' b' c' : ℤ) : mon a b c * mon a' b' c' = mon (a + a') (b + b') (c + c') := by
  rw [mon, mon, single_mul_single, mon, mul_one]; congr 1; ext i; fin_cases i <;> rfl

theorem mon_zero : mon 0 0 0 = 1 := by
  rw [mon, one_def]; congr 1; ext i; fin_cases i <;> rfl

theorem mon_pow (a b c : ℤ) (n : ℕ) : mon a b c ^ n = mon (n * a) (n * b) (n * c) := by
  induction n with
  | zero => simp [mon_zero]
  | succ n ih => rw [pow_succ, ih, mon_mul]; push_cast; congr 1 <;> ring

/-- The constant term. -/
def ct (p : Laurent) : ℤ := p.coeff 0

theorem ct_sum {ι : Type*} (s : Finset ι) (f : ι → Laurent) : ct (∑ i ∈ s, f i) = ∑ i ∈ s, ct (f i) := by
  simp only [ct, AddMonoidAlgebra.coeff_sum, Finsupp.finset_sum_apply]

theorem ct_intCast_mul (r : ℤ) (p : Laurent) : ct (r * p) = r * ct p := by
  rw [show (r : Laurent) * p = r • p by rw [zsmul_eq_mul]]; simp only [ct, AddMonoidAlgebra.coeff_smul, Finsupp.smul_apply, smul_eq_mul]

theorem ct_mon (a b c : ℤ) : ct (mon a b c) = if a = 0 ∧ b = 0 ∧ c = 0 then 1 else 0 := by
  rw [ct, mon, AddMonoidAlgebra.coeff_single, Finsupp.single_apply]
  refine if_congr ⟨fun h => ⟨congrFun h 0, congrFun h 1, congrFun h 2⟩, fun ⟨h0, h1, h2⟩ => ?_⟩ rfl rfl
  subst h0 h1 h2; ext i; fin_cases i <;> rfl

theorem sum_choose_sq {i n : ℕ} (h : i ≤ n) : ∑ r ∈ range (n + 1), (i.choose r : ℤ) ^ 2 = i.centralBinom := by
  have h1 : ∑ r ∈ range (n + 1), (i.choose r : ℤ) ^ 2 = ∑ r ∈ range (i + 1), (i.choose r : ℤ) ^ 2 := by
    refine (sum_subset (range_mono (by omega)) fun r _ hr => ?_).symm
    rw [Nat.choose_eq_zero_of_lt (by simpa using hr)]; norm_num
  have h2 : (2 * i).choose i = ∑ r ∈ range (i + 1), i.choose r ^ 2 := by
    rw [two_mul, Nat.add_choose_eq, Nat.sum_antidiagonal_eq_sum_range_succ (fun a b => i.choose a * i.choose b)]
    refine sum_congr rfl fun r hr => ?_
    rw [Nat.choose_symm (by simpa [Nat.lt_succ_iff] using hr), pow_two]
  rw [h1, Nat.centralBinom, h2]; push_cast; rfl

/-- The binomial theorem with a longer range of summation. -/
theorem add_pow_range {A : Type*} [CommRing A] (x y : A) {i n : ℕ} (h : i ≤ n) :
    (x + y) ^ i = ∑ r ∈ range (n + 1), (i.choose r : A) * (x ^ r * y ^ (i - r)) := by
  rw [add_pow]
  refine (sum_congr rfl fun r _ => mul_comm _ _).trans (sum_subset (range_mono (by omega)) fun r _ hr => ?_)
  rw [Nat.choose_eq_zero_of_lt (by simpa using hr), Nat.cast_zero, zero_mul]

/-- The constant term of a product of two sums of monomials. -/
theorem ct_sum_mul_sum {ι κ : Type*} (s : Finset ι) (t : Finset κ) (x : ι → ℤ) (y : κ → ℤ) (f : ι → ℤ × ℤ × ℤ)
    (g : κ → ℤ × ℤ × ℤ) :
    ct ((∑ i ∈ s, (x i : Laurent) * mon (f i).1 (f i).2.1 (f i).2.2)
        * ∑ j ∈ t, (y j : Laurent) * mon (-(g j).1) (-(g j).2.1) (-(g j).2.2))
      = ∑ i ∈ s, ∑ j ∈ t, if f i = g j then x i * y j else 0 := by
  rw [sum_mul_sum, ct_sum]
  refine sum_congr rfl fun i _ => ?_
  rw [ct_sum]
  refine sum_congr rfl fun j _ => ?_
  rw [show (x i : Laurent) * mon (f i).1 (f i).2.1 (f i).2.2 * ((y j : Laurent) * mon (-(g j).1) (-(g j).2.1) (-(g j).2.2))
      = ((x i * y j : ℤ) : Laurent) * (mon (f i).1 (f i).2.1 (f i).2.2 * mon (-(g j).1) (-(g j).2.1) (-(g j).2.2)) by
    push_cast; ring, mon_mul, ct_intCast_mul, ct_mon, mul_ite, mul_one, mul_zero]
  refine if_congr ?_ rfl rfl
  rw [Prod.ext_iff, Prod.ext_iff, ← sub_eq_add_neg, ← sub_eq_add_neg, ← sub_eq_add_neg, sub_eq_zero, sub_eq_zero, sub_eq_zero]

/-- For distinct monomials the constant term of `p p̄` is the sum of the squares of the
coefficients. -/
theorem ct_sum_sq {ι : Type*} (s : Finset ι) (x : ι → ℤ) (f : ι → ℤ × ℤ × ℤ) (hf : ∀ i ∈ s, ∀ j ∈ s, f i = f j → i = j) :
    ct ((∑ i ∈ s, (x i : Laurent) * mon (f i).1 (f i).2.1 (f i).2.2)
        * ∑ j ∈ s, (x j : Laurent) * mon (-(f j).1) (-(f j).2.1) (-(f j).2.2)) = ∑ i ∈ s, x i ^ 2 := by
  rw [ct_sum_mul_sum]
  refine sum_congr rfl fun i hi => ?_
  rw [sum_eq_single_of_mem i hi fun j hj hne => if_neg fun h => hne (hf i hi j hj h).symm, if_pos rfl, pow_two]

/-! ## The diamond lattice -/

/-- The four bonds of the diamond lattice, in direction `e = ±1`. -/
noncomputable def bonds (e : ℤ) : Laurent := (1 + mon e e 0) + (mon e 0 e + mon 0 e e)

/-- The index set of the expansion of a power of three-step type. -/
def box (n : ℕ) : Finset (ℕ × ℕ × ℕ) := range (n + 1) ×ˢ range (n + 1) ×ˢ range (n + 1)

/-- Multinomial coefficients. -/
def coef (n : ℕ) (p : ℕ × ℕ × ℕ) : ℤ := n.choose p.1 * (p.1.choose p.2.1 * (n - p.1).choose p.2.2)

theorem sum_coef_sq (n : ℕ) :
    ∑ p ∈ box n, coef n p ^ 2 = diamondWalks n := by
  rw [box, sum_product, diamondWalks, Nat.sum_antidiagonal_eq_sum_range_succ_mk]
  refine sum_congr rfl fun i hi => ?_
  have hi' : i ≤ n := by simpa [Nat.lt_succ_iff] using hi
  rw [sum_product, Nat.add_sub_cancel' hi', ← sum_choose_sq hi', ← sum_choose_sq (Nat.sub_le n i), mul_assoc, sum_mul_sum,
    mul_sum]
  refine sum_congr rfl fun r _ => ?_
  rw [mul_sum]
  exact sum_congr rfl fun t _ => by simp only [coef]; ring

theorem bonds_pow (e : ℤ) (n : ℕ) : bonds e ^ n = ∑ p ∈ box n, (coef n p : Laurent)
    * mon (e * (p.2.1 + p.2.2)) (e * (p.2.1 + (n - p.1 - p.2.2))) (e * (n - p.1)) := by
  rw [bonds, add_pow_range _ _ le_rfl, box, sum_product]
  refine sum_congr rfl fun i hi => ?_
  have hi' : i ≤ n := by simpa [Nat.lt_succ_iff] using hi
  rw [sum_product, add_comm (1 : Laurent), add_pow_range _ _ hi', add_pow_range _ _ (Nat.sub_le n i), sum_mul_sum, mul_sum]
  refine sum_congr rfl fun r _ => ?_
  rw [mul_sum]
  refine sum_congr rfl fun t _ => ?_
  rcases Nat.lt_or_ge (n - i) t with ht | ht
  · simp only [coef]; rw [Nat.choose_eq_zero_of_lt ht]; push_cast; ring
  · rw [one_pow, mul_one, mon_pow, mon_pow, mon_pow]
    simp only [coef]
    rw [show mon (e * (r + t)) (e * (r + (n - i - t))) (e * (n - i))
      = mon (r * e) (r * e) (r * 0) * (mon (t * e) (t * 0) (t * e)
        * mon ((n - i - t : ℕ) * 0) ((n - i - t : ℕ) * e) ((n - i - t : ℕ) * e)) by
      rw [mon_mul, mon_mul, Nat.cast_sub ht, Nat.cast_sub hi']; congr 1 <;> ring]
    push_cast; ring

/-- **The closed walks on the diamond lattice are counted by a constant term.** -/
theorem ct_diamond (n : ℕ) : ct ((bonds 1 * bonds (-1)) ^ n) = diamondWalks n := by
  rw [mul_pow, bonds_pow, bonds_pow, ← sum_coef_sq]
  have h := ct_sum_sq (box n) (coef n)
    (fun p => (((p.2.1 : ℤ) + p.2.2, (p.2.1 : ℤ) + (n - p.1 - p.2.2), (n : ℤ) - p.1))) (by
      rintro ⟨i, r, t⟩ _ ⟨i', r', t'⟩ _ h
      simp only [Prod.mk.injEq] at h ⊢
      omega)
  rw [← h]
  congr 2 <;> refine sum_congr rfl fun p _ => ?_ <;> congr 2 <;> ring

/-! ## The face-centred cubic lattice -/

/-- The sum of the twelve nearest neighbours in the face-centred cubic lattice. -/
noncomputable def fccSteps : Laurent :=
  (mon 1 1 0 + mon 1 (-1) 0 + mon (-1) 1 0 + mon (-1) (-1) 0) + (mon 1 0 1 + mon 1 0 (-1) + mon (-1) 0 1 + mon (-1) 0 (-1))
    + (mon 0 1 1 + mon 0 1 (-1) + mon 0 (-1) 1 + mon 0 (-1) (-1))

theorem bonds_mul : bonds 1 * bonds (-1) = fccSteps + 4 := by
  have h4 : (4 : Laurent) = mon 0 0 0 + mon 0 0 0 + mon 0 0 0 + mon 0 0 0 := by rw [mon_zero]; norm_num
  rw [bonds, bonds, fccSteps, h4, ← mon_zero]
  simp only [add_mul, mul_add, mon_mul]
  norm_num
  ring

/-- **The closed walks on the face-centred cubic lattice are counted by a constant term.** -/
theorem ct_fcc (n : ℕ) : ct (fccSteps ^ n) = fccWalks n := by
  rw [show fccSteps = bonds 1 * bonds (-1) + (-4 : ℤ) by rw [bonds_mul]; push_cast; ring,
    (Commute.all _ _).add_pow', ct_sum, fccWalks]
  refine sum_congr rfl fun p _ => ?_
  rw [nsmul_eq_mul, show ((n.choose p.1 : ℕ) : Laurent) * ((bonds 1 * bonds (-1)) ^ p.1 * ((-4 : ℤ) : Laurent) ^ p.2)
    = ((n.choose p.1 * (-4) ^ p.2 : ℤ) : Laurent) * (bonds 1 * bonds (-1)) ^ p.1 by push_cast; ring, ct_intCast_mul,
    ct_diamond, mul_assoc]

/-! ## The simple cubic lattice -/

/-- The three steps `x, y, z` in direction `e = ±1`. -/
noncomputable def axes (e : ℤ) : Laurent := (mon e 0 0 + mon 0 e 0) + mon 0 0 e

theorem axes_pow (e : ℤ) (n : ℕ) : axes e ^ n = ∑ p ∈ range (n + 1) ×ˢ range (n + 1),
    ((n.choose p.1 * p.1.choose p.2 : ℤ) : Laurent) * mon (e * p.2) (e * (p.1 - p.2)) (e * (n - p.1)) := by
  rw [axes, add_pow_range _ _ le_rfl, sum_product]
  refine sum_congr rfl fun i hi => ?_
  have hi' : i ≤ n := by simpa [Nat.lt_succ_iff] using hi
  rw [add_pow_range _ _ hi', sum_mul, mul_sum]
  refine sum_congr rfl fun r _ => ?_
  rcases Nat.lt_or_ge i r with hr | hr
  · rw [Nat.choose_eq_zero_of_lt hr]; push_cast; ring
  · rw [mon_pow, mon_pow, mon_pow]
    simp only
    rw [show mon (e * r) (e * (i - r)) (e * (n - i)) = mon (r * e) (r * 0) (r * 0) * mon ((i - r : ℕ) * 0) ((i - r : ℕ) * e)
      ((i - r : ℕ) * 0) * mon ((n - i : ℕ) * 0) ((n - i : ℕ) * 0) ((n - i : ℕ) * e) by
      rw [mon_mul, mon_mul, Nat.cast_sub hr, Nat.cast_sub hi']; congr 1 <;> ring]
    push_cast; ring

/-- The closed walks on the honeycomb lattice are counted by a constant term, and walks with
different numbers of forward and backward steps are not closed. -/
theorem ct_axes (n m : ℕ) : ct (axes 1 ^ n * axes (-1) ^ m) = if n = m then honeycombWalks n else 0 := by
  split_ifs with h
  · subst h
    have h1 : ∑ p ∈ range (n + 1) ×ˢ range (n + 1), (n.choose p.1 * p.1.choose p.2 : ℤ) ^ 2 = honeycombWalks n := by
      rw [sum_product, honeycombWalks, Nat.sum_antidiagonal_eq_sum_range_succ_mk]
      refine sum_congr rfl fun i hi => ?_
      have hi' : i ≤ n := by simpa [Nat.lt_succ_iff] using hi
      rw [Nat.add_sub_cancel' hi', ← sum_choose_sq hi', mul_sum]
      exact sum_congr rfl fun r _ => by ring
    have h2 := ct_sum_sq (range (n + 1) ×ˢ range (n + 1)) (fun p => (n.choose p.1 * p.1.choose p.2 : ℤ))
      (fun p => ((p.2 : ℤ), (p.1 : ℤ) - p.2, (n : ℤ) - p.1)) (by
        rintro ⟨i, r⟩ _ ⟨i', r'⟩ _ h
        simp only [Prod.mk.injEq] at h ⊢
        omega)
    rw [axes_pow, axes_pow, ← h1, ← h2]
    congr 2 <;> refine sum_congr rfl fun p _ => ?_ <;> congr 2 <;> ring
  · have h2 := ct_sum_mul_sum (range (n + 1) ×ˢ range (n + 1)) (range (m + 1) ×ˢ range (m + 1))
      (fun p => (n.choose p.1 * p.1.choose p.2 : ℤ)) (fun p => (m.choose p.1 * p.1.choose p.2 : ℤ))
      (fun p => ((p.2 : ℤ), (p.1 : ℤ) - p.2, (n : ℤ) - p.1)) (fun p => ((p.2 : ℤ), (p.1 : ℤ) - p.2, (m : ℤ) - p.1))
    rw [sum_eq_zero fun i _ => sum_eq_zero fun j _ => if_neg (by simp only [Prod.mk.injEq]; omega)] at h2
    rw [axes_pow, axes_pow, ← h2]
    congr 2 <;> refine sum_congr rfl fun p _ => ?_ <;> congr 2 <;> ring

/-- The sum of the six nearest neighbours in the simple cubic lattice. -/
noncomputable def scSteps : Laurent := axes 1 + axes (-1)

theorem ct_scSteps (m : ℕ) : ct (scSteps ^ m)
    = ∑ p ∈ antidiagonal m, (m.choose p.1 : ℤ) * if p.1 = p.2 then honeycombWalks p.1 else 0 := by
  rw [scSteps, (Commute.all _ _).add_pow', ct_sum]
  refine sum_congr rfl fun p _ => ?_
  rw [nsmul_eq_mul, show ((m.choose p.1 : ℕ) : Laurent) = ((m.choose p.1 : ℤ) : Laurent) by push_cast; rfl, ct_intCast_mul,
    ct_axes]

/-- **The closed walks on the simple cubic lattice are counted by a constant term.** -/
theorem ct_sc (n : ℕ) : ct (scSteps ^ (2 * n)) = scWalks n := by
  rw [ct_scSteps, sum_eq_single_of_mem (n, n) (by rw [mem_antidiagonal]; ring), if_pos rfl, scWalks, Nat.centralBinom]
  rintro ⟨i, j⟩ hp hne
  rw [mem_antidiagonal] at hp
  rw [if_neg, mul_zero]
  intro h
  refine hne (Prod.ext ?_ ?_) <;> dsimp only at hp h ⊢ <;> omega

theorem ct_sc_odd (n : ℕ) : ct (scSteps ^ (2 * n + 1)) = 0 := by
  rw [ct_scSteps]
  refine sum_eq_zero fun p hp => ?_
  rw [mem_antidiagonal] at hp
  rw [if_neg (by omega), mul_zero]

/-! ## The body-centred cubic lattice -/

/-- The sum of the eight nearest neighbours `(±1, ±1, ±1)` in the body-centred cubic lattice,
factored. -/
noncomputable def bccSteps : Laurent :=
  (mon 1 0 0 + mon (-1) 0 0) * ((mon 0 1 0 + mon 0 (-1) 0) * (mon 0 0 1 + mon 0 0 (-1)))

theorem bccSteps_eq : bccSteps = mon 1 1 1 + mon 1 1 (-1) + mon 1 (-1) 1 + mon 1 (-1) (-1) + mon (-1) 1 1 + mon (-1) 1 (-1)
    + mon (-1) (-1) 1 + mon (-1) (-1) (-1) := by
  rw [bccSteps]; simp only [add_mul, mul_add, mon_mul]; norm_num; ring

theorem ct_bccSteps (m : ℕ) : ct (bccSteps ^ m) = (∑ i ∈ range (m + 1), (m.choose i : ℤ) * if 2 * i = m then 1 else 0) ^ 3 := by
  have e (a b c : ℤ) : (mon a b c + mon (-a) (-b) (-c)) ^ m
      = ∑ i ∈ range (m + 1), ((m.choose i : ℤ) : Laurent) * mon ((2 * i - m) * a) ((2 * i - m) * b) ((2 * i - m) * c) := by
    rw [add_pow_range _ _ le_rfl]
    refine sum_congr rfl fun i hi => ?_
    have hi' : i ≤ m := by simpa [Nat.lt_succ_iff] using hi
    rw [mon_pow, mon_pow, mon_mul, Nat.cast_sub hi', Int.cast_natCast]
    congr 2 <;> ring
  have e1 := e 1 0 0; have e2 := e 0 1 0; have e3 := e 0 0 1
  simp only [neg_zero] at e1 e2 e3
  rw [bccSteps, mul_pow, mul_pow, e1, e2, e3, pow_succ, pow_two, mul_assoc]
  simp only [sum_mul, mul_sum, ct_sum]
  refine sum_congr rfl fun i _ => sum_congr rfl fun j _ => sum_congr rfl fun k _ => ?_
  rw [show ∀ (x y z : ℤ) (p q r : Laurent), (x : Laurent) * p * ((y : Laurent) * q * ((z : Laurent) * r))
    = ((x * (y * z) : ℤ) : Laurent) * (p * (q * r)) by intros; push_cast; ring, mon_mul, mon_mul, ct_intCast_mul, ct_mon]
  simp only [mul_zero, mul_one, add_zero, zero_add, sub_eq_zero]
  norm_cast
  by_cases hi : 2 * i = m <;> by_cases hj : 2 * j = m <;> by_cases hk : 2 * k = m <;> simp [hi, hj, hk]

theorem ct_bcc (n : ℕ) : ct (bccSteps ^ (2 * n)) = bccWalks n := by
  rw [ct_bccSteps, bccWalks, sum_eq_single_of_mem n (by rw [mem_range]; omega), if_pos rfl, mul_one, Nat.centralBinom]
  intro i _ hne
  rw [if_neg (by omega), mul_zero]

theorem ct_bcc_odd (n : ℕ) : ct (bccSteps ^ (2 * n + 1)) = 0 := by
  rw [ct_bccSteps, sum_eq_zero fun i _ => by rw [if_neg (by omega), mul_zero]]; norm_num

end LatticeWalk
