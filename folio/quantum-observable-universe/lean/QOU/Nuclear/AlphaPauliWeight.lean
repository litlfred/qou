import QOU.Nuclear.AlphaNormOperator
import Mathlib.Tactic.NormNum.NatFactorial

/-!
# How much of an α the Pauli principle leaves outside a heavy daughter

`weight m N` is the eigenvalue of the norm operator (times `k ^ N`) for `N` quanta in the relative
motion, when the daughter fills the shells below `m i` for the species of nucleon `i`. It is the sum
of the multinomial coefficients of the multidegrees that are left.

* `form_allowed_spread`: it is the weight of the allowed part of the cluster state.
* `weight_eq_zero`: no weight below `∑ m i` quanta.
* `weight_sum`: one multidegree is left at `∑ m i` quanta, so the weight is one multinomial.
* `card_mul_weight_le`: the surviving fraction `weight m N / k ^ N` does not decrease with `N`.
* `weight_alpha`: for two protons above 5 filled shells and two neutrons above 6, the fraction at 22
  quanta is `22! / (5!² 6!² 4²²)`, below `1/116`.

Commutative rings for the form, natural numbers for the counts. No measured value appears.
-/

namespace QOU.Nuclear.AlphaNormOperator

open MvPolynomial Finset

variable {R : Type*} [CommRing R] {ι σ : Type*} [Fintype ι] [DecidableEq ι] [DecidableEq σ]

/-- The multidegrees with `N` quanta that avoid the filled shells. -/
def allowed (m : ι → ℕ) (N : ℕ) : Finset (ι → ℕ) :=
  (piAntidiag univ N).filter fun n => ∀ i, m i ≤ n i

theorem mem_allowed {m : ι → ℕ} {N : ℕ} {n : ι → ℕ} :
    n ∈ allowed m N ↔ ∑ i, n i = N ∧ ∀ i, m i ≤ n i := by
  simp [allowed]

/-- The weight left by the daughter at `N` quanta, times `k ^ N`. -/
def weight (m : ι → ℕ) (N : ℕ) : ℕ := ∑ n ∈ allowed m N, Nat.multinomial univ n

/-- The part of a state that avoids the filled shells. -/
noncomputable def allowedPart (m : ι → ℕ) (N : ℕ) :
    MvPolynomial (ι × σ) R →+ MvPolynomial (ι × σ) R :=
  ∑ n ∈ allowed m N, part (Finsupp.equivFunOnFinite.symm n)

/-- **The norm operator of the cluster channel.** The allowed part of a cluster state with `N` quanta
has weight `weight m N` times that of the relative motion. -/
theorem form_allowed_spread (m : ι → ℕ) {N : ℕ} {p : MvPolynomial σ R} (p' : MvPolynomial σ R)
    (hp : p.IsHomogeneous N) :
    form (spread p') (allowedPart m N (spread (ι := ι) p)) = weight m N * form p' p := by
  rw [allowedPart, AddMonoidHom.finset_sum_apply, map_sum, weight, Nat.cast_sum, sum_mul]
  refine sum_congr rfl fun n hn => ?_
  have hN : N = ∑ i, (Finsupp.equivFunOnFinite.symm n) i := by
    simpa using (mem_allowed.1 hn).1.symm
  rw [form_part_spread _ _ (hN ▸ hp)]
  rfl

theorem weight_eq_zero {m : ι → ℕ} {N : ℕ} (h : N < ∑ i, m i) : weight m N = 0 := by
  rw [weight, sum_eq_zero_iff_of_nonneg fun _ _ => Nat.zero_le _]
  intro n hn
  obtain ⟨h1, h2⟩ := mem_allowed.1 hn
  have := sum_le_sum fun i (_ : i ∈ univ) => h2 i
  omega

theorem weight_sum (m : ι → ℕ) : weight m (∑ i, m i) = Nat.multinomial univ m := by
  have h : allowed m (∑ i, m i) = {m} := by
    ext n
    rw [mem_allowed, mem_singleton]
    constructor
    · rintro ⟨h1, h2⟩
      funext i
      exact ((sum_eq_sum_iff_of_le fun i _ => h2 i).1 h1.symm i (mem_univ i)).symm
    · rintro rfl
      exact ⟨rfl, fun _ => le_rfl⟩
  rw [weight, h, sum_singleton]

theorem weight_le (m : ι → ℕ) (N : ℕ) : weight m N ≤ Fintype.card ι ^ N := by
  have h : (Fintype.card ι) ^ N = ∑ n ∈ piAntidiag (univ : Finset ι) N, Nat.multinomial univ n := by
    have := sum_pow_eq_sum_piAntidiag (univ : Finset ι) (fun _ => (1 : ℕ)) N
    simpa using this
  rw [h]
  exact sum_le_sum_of_subset (filter_subset _ _)

/-- Pascal's rule for multinomial coefficients. -/
theorem multinomial_eq_sum (n : ι → ℕ) (hn : ∑ i, n i ≠ 0) :
    Nat.multinomial univ n =
      ∑ i, if n i = 0 then 0 else Nat.multinomial univ (n - Pi.single i 1) := by
  obtain ⟨N, hN⟩ := Nat.exists_eq_succ_of_ne_zero hn
  have key : ∀ k : ι → ℕ, (Nat.multinomial univ k : ℤ) =
      ((∑ i, X i : MvPolynomial ι ℤ) ^ ∑ i, k i).coeff (Finsupp.equivFunOnFinite.symm k) := fun k =>
    (coeff_sum_pow (S := ℤ) (Finsupp.equivFunOnFinite.symm k)).symm
  have : (Nat.multinomial univ n : ℤ) =
      ∑ i, if n i = 0 then 0 else (Nat.multinomial univ (n - Pi.single i 1) : ℤ) := by
    rw [key, hN, pow_succ, mul_sum, coeff_sum]
    refine sum_congr rfl fun i _ => ?_
    rw [coeff_mul_X']
    by_cases h : n i = 0
    · simp [h]
    · have hs : ∑ j, (n - Pi.single i 1 : ι → ℕ) j = N := by
        have h1 : ∑ j, ((n - Pi.single i 1 : ι → ℕ) j + (Pi.single i 1 : ι → ℕ) j) = ∑ j, n j := by
          refine sum_congr rfl fun j _ => ?_
          by_cases hj : j = i
          · subst hj; simp; omega
          · simp [hj]
        rw [sum_add_distrib, sum_pi_single'] at h1
        simp at h1 ⊢
        omega
      rw [if_pos (by simpa using h), if_neg h, key, hs]
      congr 1
      ext j
      by_cases hj : j = i
      · subst hj; simp
      · simp [hj]
  exact_mod_cast this

/-- **The surviving fraction grows with the relative motion.** -/
theorem card_mul_weight_le (m : ι → ℕ) (N : ℕ) :
    Fintype.card ι * weight m N ≤ weight m (N + 1) := by
  have h1 : weight m (N + 1) = ∑ i, ∑ n ∈ allowed m (N + 1),
      if n i = 0 then 0 else Nat.multinomial univ (n - Pi.single i 1) := by
    rw [sum_comm]
    refine sum_congr rfl fun n hn => multinomial_eq_sum n ?_
    rw [(mem_allowed.1 hn).1]; exact N.succ_ne_zero
  rw [h1, ← smul_eq_mul, ← card_univ, ← sum_const]
  refine sum_le_sum fun i _ => ?_
  have hinj : Set.InjOn (fun n : ι → ℕ => n + Pi.single i 1) (allowed m N) :=
    fun _ _ _ _ h => add_right_cancel h
  have h2 : weight m N = ∑ n ∈ (allowed m N).image fun n => n + Pi.single i 1,
      if n i = 0 then 0 else Nat.multinomial univ (n - Pi.single i 1) := by
    rw [sum_image hinj]
    refine sum_congr rfl fun n _ => ?_
    have h3 : n + Pi.single i 1 - Pi.single i 1 = n := funext fun j => by simp
    simp [h3]
  rw [h2]
  refine sum_le_sum_of_subset fun n hn => ?_
  obtain ⟨k, hk, rfl⟩ := mem_image.1 hn
  obtain ⟨h3, h4⟩ := mem_allowed.1 hk
  refine mem_allowed.2 ⟨?_, fun j => (h4 j).trans (Nat.le_add_right _ _)⟩
  simp [sum_add_distrib, h3]

/-- The shells open to the two protons and the two neutrons outside a daughter with at least 70
protons and 112 neutrons in filled shells. -/
def alphaShells (i : Fin 4) : ℕ := if i.val < 2 then 5 else 6

theorem weight_alpha_eq_zero {N : ℕ} (h : N < 22) : weight alphaShells N = 0 :=
  weight_eq_zero (by simpa [alphaShells, Fin.sum_univ_four] using h)

theorem weight_alpha :
    weight alphaShells 22 * (Nat.factorial 5 ^ 2 * Nat.factorial 6 ^ 2) = Nat.factorial 22 := by
  have h := weight_sum alphaShells
  have h22 : ∑ i, alphaShells i = 22 := by simp [alphaShells, Fin.sum_univ_four]
  rw [h22] at h
  have hs := Nat.multinomial_spec univ alphaShells
  rw [h22, ← h] at hs
  rw [← hs, Fin.prod_univ_four, show alphaShells 0 = 5 from rfl, show alphaShells 1 = 5 from rfl,
    show alphaShells 2 = 6 from rfl, show alphaShells 3 = 6 from rfl]
  ring

/-- At 22 quanta less than one part in 116 of the α survives. -/
theorem weight_alpha_lt : 116 * weight alphaShells 22 < 4 ^ 22 := by
  have h := weight_alpha
  rw [show Nat.factorial 5 = 120 by rfl, show Nat.factorial 6 = 720 by rfl,
    show Nat.factorial 22 = 1124000727777607680000 by rfl] at h
  rw [show (4 : ℕ) ^ 22 = 17592186044416 by norm_num]
  omega

end QOU.Nuclear.AlphaNormOperator
