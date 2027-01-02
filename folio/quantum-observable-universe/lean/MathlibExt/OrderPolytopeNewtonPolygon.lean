/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Polynomial.Laurent
import MathlibExt.LinearExtensionMajorIndex
import MathlibExt.OrderPolytopeQEhrhart

/-!
# The Newton polygon of the `q`-Ehrhart polynomial of an order polytope

Let `P` be a naturally labelled poset on `m` elements and
`F(q, x) = Σ_π q^(maj π) ∏ᵢ ([i - des π] + q^(i - des π) x)`, over the linear extensions `π` of `P`,
with `i` from `1` to `m`. This is `[m]!` times the `q`-Ehrhart polynomial of the order polytope of
the dual poset. Let `b₁ ≤ ⋯ ≤ b_m` be the depths of the elements of `P` in increasing order.

* `lead_low`, `lead_high`: for `k ≤ m` the coefficient of `x^k` in `F` has lowest exponent
  `b₁ + ⋯ + b_k` and highest exponent `m (m - 1) / 2 + k`, both with positive coefficients (Kim and
  Song, arXiv 1704.05621, Propositions 4.1 and 4.2).
* `newton_numerator`: the Newton polygon of `F` is the convex hull of the points `(0, 0)`,
  `(b₁ + ⋯ + b_i, i)`, `(h, m)` and `(h - m, 0)`, with `h = m (m + 1) / 2` (Theorem 2.5).

For the lowest exponent, a permutation with `s ≤ k` descents contributes `maj - s k + k (k + 1) / 2`
with coefficient one, and one with `s > k` descents contributes more than the minimum. So the lowest
terms cannot cancel.
-/

set_option autoImplicit false

namespace MathlibExt.OrderPolytopeNewtonPolygon

open Finset Polynomial LaurentPolynomial MathlibExt.PPartitionLinearExtension
  MathlibExt.LinearExtensionMajorIndex MathlibExt.OrderPolytopeQEhrhart

/-- Laurent polynomials in `q` with integer coefficients. -/
local notation "Λ" => LaurentPolynomial ℤ

/-! ### Extreme terms -/

/-- The substitution `X ↦ q^ε`. -/
noncomputable def sub (ε : ℤ) : ℤ[X] →+* Λ := eval₂RingHom (Int.castRingHom Λ) (T ε)

theorem sub_X (ε : ℤ) : sub ε X = T ε := eval₂_X _ _

theorem sub_C (ε a : ℤ) : sub ε (Polynomial.C a) = a := eval₂_C _ _

/-- In the direction `ε = ±1` the first exponent of `f` is `e` or later, and the coefficient at `e`
is `c`. -/
def Lead (ε : ℤ) (f : Λ) (e c : ℤ) : Prop := ∃ P : ℤ[X], f = T e * sub ε P ∧ P.coeff 0 = c

variable {ε : ℤ}

theorem Lead.mul {f g : Λ} {e e' c c' : ℤ} (hf : Lead ε f e c) (hg : Lead ε g e' c') :
    Lead ε (f * g) (e + e') (c * c') := by
  obtain ⟨P, rfl, rfl⟩ := hf
  obtain ⟨Q, rfl, rfl⟩ := hg
  exact ⟨P * Q, by rw [map_mul, T_add]; ring, mul_coeff_zero _ _⟩

theorem Lead.add {f g : Λ} {e c c' : ℤ} (hf : Lead ε f e c) (hg : Lead ε g e c') :
    Lead ε (f + g) e (c + c') := by
  obtain ⟨P, rfl, rfl⟩ := hf
  obtain ⟨Q, rfl, rfl⟩ := hg
  exact ⟨P + Q, by rw [map_add, mul_add], coeff_add _ _ _⟩

theorem lead_zero (ε e : ℤ) : Lead ε 0 e 0 := ⟨0, by simp, by simp⟩

theorem lead_sum {ι : Type*} (s : Finset ι) (f : ι → Λ) (e : ℤ) (c : ι → ℤ)
    (h : ∀ i ∈ s, Lead ε (f i) e (c i)) : Lead ε (∑ i ∈ s, f i) e (∑ i ∈ s, c i) := by
  induction s using Finset.cons_induction with
  | empty => simpa using lead_zero ε e
  | cons i s hi ih =>
    rw [sum_cons, sum_cons]
    exact (h i (mem_cons_self _ _)).add (ih fun j hj => h j (mem_cons_of_mem hj))

theorem lead_T (ε e : ℤ) : Lead ε (T e) e 1 := ⟨1, by simp, by simp⟩

/-- A term that starts later contributes nothing at `e`. -/
theorem Lead.weaken {f : Λ} {e e' c : ℤ} (h : Lead ε f e' c) {j : ℕ} (hj : j ≠ 0)
    (he : e' = e + ε * j) : Lead ε f e 0 := by
  obtain ⟨P, rfl, -⟩ := h
  refine ⟨X ^ j * P, ?_, by simp [mul_coeff_zero, coeff_X_pow, hj.symm]⟩
  rw [map_mul, map_pow, sub_X, T_pow, he, T_add, mul_comm (j : ℤ) ε]; ring

theorem Lead.weaken_low {f : Λ} {e e' c : ℤ} (h : Lead 1 f e' c) (he : e < e') : Lead 1 f e 0 :=
  h.weaken (j := (e' - e).toNat) (by omega) (by omega)

theorem Lead.weaken_high {f : Λ} {e e' c : ℤ} (h : Lead (-1) f e' c) (he : e' < e) :
    Lead (-1) f e 0 := h.weaken (j := (e - e').toNat) (by omega) (by omega)

theorem apply_T_mul_sub (ε e : ℤ) (P : ℤ[X]) (i : ℤ) :
    (T e * sub ε P : Λ).coeff i = ∑ n ∈ P.support, if e + ε * n = i then P.coeff n else 0 := by
  have h : T e * sub ε P = ∑ n ∈ P.support, (AddMonoidAlgebra.single (e + ε * n) (P.coeff n) : Λ) := by
    conv_lhs => rw [P.as_sum_support_C_mul_X_pow]
    rw [map_sum, mul_sum]
    refine sum_congr rfl fun n _ => ?_
    rw [map_mul, map_pow, sub_X, sub_C, T_pow, mul_left_comm, ← T_add, mul_comm (n : ℤ) ε]
    have h1 := single_eq_C_mul_T (R := ℤ) (P.coeff n) (e + ε * n)
    refine Eq.trans ?_ h1.symm
    congr 1
  rw [h, AddMonoidAlgebra.coeff_sum, Finsupp.finsetSum_apply]
  exact sum_congr rfl fun n _ => Finsupp.single_apply

theorem Lead.apply {f : Λ} {e c : ℤ} (hε : ε ≠ 0) (h : Lead ε f e c) : f.coeff e = c := by
  obtain ⟨P, rfl, rfl⟩ := h
  rw [apply_T_mul_sub]
  have h1 : ∀ n : ℕ, e + ε * n = e ↔ n = 0 := fun n => by
    simp [hε]
  (try simp only [h1, sum_ite_eq'])
  split_ifs with h2
  · rfl
  · exact (notMem_support_iff.1 h2).symm

theorem Lead.apply_low {f : Λ} {e c i : ℤ} (h : Lead 1 f e c) (hi : f.coeff i ≠ 0) : e ≤ i := by
  obtain ⟨P, rfl, -⟩ := h
  rw [apply_T_mul_sub] at hi
  obtain ⟨n, -, hn⟩ := exists_ne_zero_of_sum_ne_zero hi
  have := (ite_ne_right_iff.1 hn).1
  omega

theorem Lead.apply_high {f : Λ} {e c i : ℤ} (h : Lead (-1) f e c) (hi : f.coeff i ≠ 0) : i ≤ e := by
  obtain ⟨P, rfl, -⟩ := h
  rw [apply_T_mul_sub] at hi
  obtain ⟨n, -, hn⟩ := exists_ne_zero_of_sum_ne_zero hi
  have := (ite_ne_right_iff.1 hn).1
  omega

/-! ### The `q`-integers -/

/-- The variable `q`, as a unit. -/
noncomputable def qv : Λˣ := ⟨T 1, T (-1), by rw [← T_add]; simp, by rw [← T_add]; simp⟩

theorem qv_zpow (k : ℤ) : ((qv ^ k : Λˣ) : Λ) = T k := by
  have h : ∀ n : ℕ, ((qv ^ n : Λˣ) : Λ) = T n := fun n => by
    rw [Units.val_pow_eq_pow_val]
    show (T 1 : Λ) ^ n = _
    rw [T_pow, mul_one]
  rcases Int.eq_nat_or_neg k with ⟨n, rfl | rfl⟩
  · rw [zpow_natCast, h]
  · rw [zpow_neg, zpow_natCast]
    refine Units.inv_eq_of_mul_eq_one_right ?_
    rw [h, ← T_add]; simp

theorem qz_succ_low (n : ℕ) : Lead 1 (qz qv ((n : ℤ) + 1)) 0 1 := by
  induction n with
  | zero => rw [qz_succ]; simpa using lead_T 1 0
  | succ n ih =>
    rw [qz_succ, qv_zpow]
    simpa using ih.add ((lead_T 1 ((n + 1 : ℕ) : ℤ)).weaken_low (by omega : (0 : ℤ) < _))

theorem qz_succ_high (n : ℕ) : Lead (-1) (qz qv ((n : ℤ) + 1)) n 1 := by
  induction n with
  | zero => rw [qz_succ]; simpa using lead_T (-1) 0
  | succ n ih =>
    rw [qz_succ, qv_zpow]
    simpa using (ih.weaken_high (by omega : (n : ℤ) < (n + 1 : ℕ))).add
      (lead_T (-1) ((n + 1 : ℕ) : ℤ))

theorem qz_neg (a : ℕ) : qz qv (-(a : ℤ)) = -(T (-(a : ℤ)) * qz qv a) := by
  have h := qz_add qv (-(a : ℤ)) a
  rw [neg_add_cancel, qz_zero, qv_zpow] at h
  exact eq_neg_of_add_eq_zero_left h.symm

theorem Lead.neg {f : Λ} {e c : ℤ} (h : Lead ε f e c) : Lead ε (-f) e (-c) := by
  obtain ⟨P, rfl, rfl⟩ := h
  exact ⟨-P, by rw [map_neg, mul_neg], coeff_neg _ _⟩

theorem qz_neg_low (a : ℕ) : ∃ c, Lead 1 (qz qv (-(a : ℤ))) (-(a : ℤ)) c := by
  cases a with
  | zero => exact ⟨0, by simpa using lead_zero 1 0⟩
  | succ a =>
    rw [qz_neg]
    have := ((lead_T 1 (-((a + 1 : ℕ) : ℤ))).mul (qz_succ_low a)).neg
    rw [add_zero] at this
    exact ⟨_, by exact_mod_cast this⟩

theorem qz_neg_high (a : ℕ) : ∃ c, Lead (-1) (qz qv (-(a : ℤ))) (-1) c := by
  cases a with
  | zero => exact ⟨0, by simpa using lead_zero (-1) (-1)⟩
  | succ a =>
    rw [qz_neg]
    have := ((lead_T (-1) (-((a + 1 : ℕ) : ℤ))).mul (qz_succ_high a)).neg
    rw [show -((a + 1 : ℕ) : ℤ) + a = -1 by push_cast; ring] at this
    exact ⟨_, by exact_mod_cast this⟩

/-! ### The two products -/

/-- The factor `[j] + q^j x`. -/
noncomputable def factor (j : ℤ) : Λ[X] :=
  Polynomial.C (qz qv j) + Polynomial.C ((qv ^ j : Λˣ) : Λ) * X

/-- The factors with positive index. -/
noncomputable def posProd (r : ℕ) : Λ[X] := ∏ i ∈ range r, factor ((i : ℤ) + 1)

/-- The factors with non-positive index. -/
noncomputable def negProd (s : ℕ) : Λ[X] := ∏ a ∈ range s, factor (-(a : ℤ))

theorem coeff_mul_factor_succ (G : Λ[X]) (j : ℤ) (k : ℕ) :
    (G * factor j).coeff (k + 1) = G.coeff (k + 1) * qz qv j + G.coeff k * T j := by
  rw [factor, mul_add, coeff_add, coeff_mul_C, ← mul_assoc, coeff_mul_X, coeff_mul_C, qv_zpow]

theorem coeff_mul_factor_zero (G : Λ[X]) (j : ℤ) :
    (G * factor j).coeff 0 = G.coeff 0 * qz qv j := by
  rw [mul_coeff_zero]; simp [factor]

theorem choose_two_succ (n : ℕ) : ((n + 1).choose 2 : ℤ) = n + n.choose 2 := by
  rw [Nat.choose_succ_succ' n 1, Nat.choose_one_right]; push_cast; ring

theorem posProd_low (r : ℕ) : ∀ k, (k ≤ r → Lead 1 ((posProd r).coeff k) ((k + 1).choose 2 : ℕ) 1) ∧
    (r < k → (posProd r).coeff k = 0) := by
  induction r with
  | zero =>
    intro k
    refine ⟨fun hk => ?_, fun hk => ?_⟩
    · obtain rfl := Nat.le_zero.1 hk
      simpa [posProd] using lead_T 1 0
    · rw [posProd, prod_range_zero, coeff_one, if_neg hk.ne']
  | succ r ih =>
    intro k
    have hG : posProd (r + 1) = posProd r * factor ((r : ℤ) + 1) := prod_range_succ _ _
    rw [hG]
    cases k with
    | zero =>
      refine ⟨fun _ => ?_, fun h => absurd h (Nat.not_lt_zero _)⟩
      rw [coeff_mul_factor_zero]
      simpa using ((ih 0).1 (Nat.zero_le _)).mul (qz_succ_low r)
    | succ k =>
      rw [coeff_mul_factor_succ]
      refine ⟨fun hk => ?_, fun hk => ?_⟩
      · have h2 := ((ih k).1 (by omega)).mul (lead_T 1 ((r : ℤ) + 1))
        have hc := choose_two_succ (k + 1)
        rcases (Nat.le_of_succ_le_succ hk).eq_or_lt with rfl | hlt
        · rw [(ih (k + 1)).2 (Nat.lt_succ_self k), zero_mul, zero_add]
          convert h2 using 1
          · rw [hc]; push_cast; ring
          · rfl
        · have h1 := ((ih (k + 1)).1 hlt).mul (qz_succ_low r)
          rw [add_zero, mul_one] at h1
          have h3 := h2.weaken_low (e := ((k + 1 + 1).choose 2 : ℕ)) (by rw [hc]; push_cast; omega)
          simpa using h1.add h3
      · rw [(ih (k + 1)).2 (by omega), (ih k).2 (by omega), zero_mul, zero_mul, add_zero]

theorem negProd_low (s : ℕ) : (∀ k, ∃ c, Lead 1 ((negProd s).coeff k) (-(s.choose 2 : ℕ)) c) ∧
    Lead 1 ((negProd s).coeff s) (-(s.choose 2 : ℕ)) 1 ∧ ∀ k, s < k → (negProd s).coeff k = 0 := by
  induction s with
  | zero =>
    have h0 : ∀ k, (negProd 0).coeff k = if k = 0 then 1 else 0 := fun k => by
      rw [negProd, prod_range_zero, coeff_one]
    refine ⟨fun k => ?_, ?_, fun k hk => by rw [h0, if_neg hk.ne']⟩
    · rw [h0]
      split_ifs
      · exact ⟨1, by simpa using lead_T 1 0⟩
      · exact ⟨0, lead_zero _ _⟩
    · rw [h0, if_pos rfl]; simpa using lead_T 1 0
  | succ s ih =>
    obtain ⟨ih1, ih2, ih3⟩ := ih
    have hG : negProd (s + 1) = negProd s * factor (-(s : ℤ)) := prod_range_succ _ _
    have he : (-((s + 1).choose 2 : ℕ) : ℤ) = -(s.choose 2 : ℕ) + -(s : ℤ) := by
      rw [choose_two_succ]; ring
    obtain ⟨c, hc⟩ := qz_neg_low s
    rw [hG, he]
    refine ⟨fun k => ?_, ?_, fun k hk => ?_⟩
    · obtain ⟨c₁, h₁⟩ := ih1 k
      cases k with
      | zero => rw [coeff_mul_factor_zero]; exact ⟨_, h₁.mul hc⟩
      | succ k =>
        obtain ⟨c₂, h₂⟩ := ih1 k
        rw [coeff_mul_factor_succ]
        exact ⟨_, (h₁.mul hc).add (h₂.mul (lead_T 1 _))⟩
    · rw [coeff_mul_factor_succ, ih3 _ (Nat.lt_succ_self s), zero_mul, zero_add]
      simpa using ih2.mul (lead_T 1 (-(s : ℤ)))
    · obtain ⟨k, rfl⟩ : ∃ l, k = l + 1 := ⟨k - 1, by omega⟩
      rw [coeff_mul_factor_succ, ih3 _ (by omega), ih3 k (by omega), zero_mul, zero_mul, add_zero]

/-- The lowest term of the coefficient of `x^k` in the full product. -/
theorem prod_low (s r k : ℕ) (hk : k ≤ s + r) :
    (s ≤ k → Lead 1 ((negProd s * posProd r).coeff k)
      (-(s.choose 2 : ℕ) + ((k - s + 1).choose 2 : ℕ)) 1) ∧
      ∃ c, Lead 1 ((negProd s * posProd r).coeff k) (-(s.choose 2 : ℕ)) c := by
  obtain ⟨h1, h2, h3⟩ := negProd_low s
  rw [coeff_mul]
  constructor
  · intro hs
    have h := lead_sum (ε := 1) (antidiagonal k)
      (fun p => (negProd s).coeff p.1 * (posProd r).coeff p.2)
      (-(s.choose 2 : ℕ) + ((k - s + 1).choose 2 : ℕ)) (fun p => if p = (s, k - s) then 1 else 0)
      fun p hp => by
        have hp := mem_antidiagonal.1 hp
        show Lead 1 ((negProd s).coeff p.1 * (posProd r).coeff p.2) _
          (if p = (s, k - s) then 1 else 0)
        split_ifs with h
        · rw [h]
          simpa using h2.mul ((posProd_low r (k - s)).1 (by omega))
        · have hne : p.1 ≠ s := fun h' => h (Prod.ext h' (by simp; omega))
          rcases lt_or_gt_of_ne hne with hlt | hgt
          · by_cases hr : p.2 ≤ r
            · obtain ⟨c, hc⟩ := h1 p.1
              refine (hc.mul ((posProd_low r p.2).1 hr)).weaken_low ?_
              have h4 : (k - s + 1).choose 2 < (p.2 + 1).choose 2 := by
                have h5 : (k - s + 1 + 1).choose 2 ≤ (p.2 + 1).choose 2 :=
                  Nat.choose_le_choose 2 (by omega)
                have h6 := choose_two_succ (k - s + 1)
                omega
              omega
            · rw [(posProd_low r p.2).2 (by omega), mul_zero]; exact lead_zero _ _
          · rw [h3 _ hgt, zero_mul]; exact lead_zero _ _
    have hmem : (s, k - s) ∈ antidiagonal k := mem_antidiagonal.2 (by simp; omega)
    rwa [sum_ite_eq', if_pos hmem] at h
  · have : ∀ p : ℕ × ℕ, ∃ c, Lead 1 ((negProd s).coeff p.1 * (posProd r).coeff p.2)
        (-(s.choose 2 : ℕ)) c := fun p => by
      by_cases hr : p.2 ≤ r
      · obtain ⟨c, hc⟩ := h1 p.1
        have h4 := hc.mul ((posProd_low r p.2).1 hr)
        rcases Nat.eq_zero_or_pos p.2 with h0 | h0
        · exact ⟨_, by simpa [h0] using h4⟩
        · refine ⟨0, h4.weaken_low ?_⟩
          have : 0 < (p.2 + 1).choose 2 := Nat.choose_pos (by omega)
          omega
      · exact ⟨0, by rw [(posProd_low r p.2).2 (by omega), mul_zero]; exact lead_zero _ _⟩
    choose c hc using this
    exact ⟨_, lead_sum _ _ _ c fun p _ => hc p⟩

/-- All coefficients of `G`, with `x` of weight one, have highest exponent at most `e`; the
coefficients at the top are those of `c`. -/
def Top (G : Λ[X]) (e : ℤ) (c : ℤ[X]) : Prop := ∀ k : ℕ, Lead (-1) (G.coeff k) (e + k) (c.coeff k)

theorem Top.mul {G H : Λ[X]} {e e' : ℤ} {c c' : ℤ[X]} (hG : Top G e c) (hH : Top H e' c') :
    Top (G * H) (e + e') (c * c') := fun k => by
  rw [coeff_mul, coeff_mul]
  refine lead_sum _ _ _ _ fun p hp => ?_
  have hp := mem_antidiagonal.1 hp
  have h := (hG p.1).mul (hH p.2)
  rwa [show e + p.1 + (e' + p.2) = e + e' + k by rw [← hp]; push_cast; ring] at h

theorem top_factor {j e a b : ℤ} (h0 : Lead (-1) (qz qv j) e a) (h1 : Lead (-1) (T j) (e + 1) b) :
    Top (factor j) e (Polynomial.C a + Polynomial.C b * X) := by
  have hc : ∀ {S : Type} [CommRing S] (u v : S) (k : ℕ),
      (Polynomial.C u + Polynomial.C v * X).coeff (k + 1) = if k = 0 then v else 0 :=
    fun u v k => by
      rw [coeff_add, coeff_C_succ, coeff_C_mul, coeff_X, zero_add]
      by_cases h : k = 0
      · subst h; simp
      · rw [if_neg (by omega), if_neg h, mul_zero]
  intro k
  cases k with
  | zero => simpa [factor] using h0
  | succ k =>
    rw [factor, hc, hc, qv_zpow]
    by_cases h : k = 0
    · subst h; simpa using h1
    · rw [if_neg h, if_neg h]; exact lead_zero _ _

theorem posProd_top (r : ℕ) : Top (posProd r) (r.choose 2 : ℕ) ((1 + X) ^ r) := by
  induction r with
  | zero =>
    intro k
    rw [posProd, prod_range_zero, pow_zero, coeff_one, coeff_one]
    split_ifs with h
    · subst h; simpa using lead_T (-1) 0
    · exact lead_zero _ _
  | succ r ih =>
    have h := ih.mul (top_factor (qz_succ_high r) (lead_T (-1) ((r : ℤ) + 1)))
    rw [Polynomial.C_1, one_mul] at h
    rw [posProd, prod_range_succ, pow_succ, choose_two_succ, add_comm (r : ℤ) (r.choose 2 : ℤ)]
    exact h

theorem negProd_top (s : ℕ) : ∃ c, Top (negProd s) (-(s : ℤ)) c := by
  induction s with
  | zero => exact ⟨1, by simpa [negProd, posProd] using posProd_top 0⟩
  | succ s ih =>
    obtain ⟨c, hc⟩ := ih
    obtain ⟨a, ha⟩ := qz_neg_high s
    have hb : ∃ b, Lead (-1) (T (-(s : ℤ))) (-1 + 1) b := by
      rcases Nat.eq_zero_or_pos s with rfl | hs
      · exact ⟨1, by simpa using lead_T (-1) 0⟩
      · exact ⟨0, (lead_T (-1) (-(s : ℤ))).weaken_high (by omega)⟩
    obtain ⟨b, hb⟩ := hb
    have h := hc.mul (top_factor ha hb)
    rw [show -(s : ℤ) + -1 = -((s + 1 : ℕ) : ℤ) by push_cast; ring] at h
    exact ⟨_, by rw [negProd, prod_range_succ]; exact h⟩

/-! ### The coefficients of the numerator -/

variable {m : ℕ}

theorem two_mul_choose (n : ℕ) : (2 : ℤ) * (n.choose 2 : ℕ) = n * (n - 1) := by
  induction n with
  | zero => simp
  | succ n ih => rw [choose_two_succ, mul_add, ih]; push_cast; ring

/-- The contribution of a permutation. -/
noncomputable def term (π : Equiv.Perm (Fin m)) : Λ[X] :=
  Polynomial.C ((qv : Λ) ^ maj (descent π) m) *
    ∏ i ∈ range m, factor ((i + 1 : ℤ) - des (descent π) m)

theorem numerator_eq (r : Fin m → Fin m → Prop) [DecidableRel r] :
    numerator r qv = ∑ π ∈ linearExtensions (fun i j => r j i), term π := rfl

theorem prod_factor (s r : ℕ) :
    ∏ i ∈ range (s + r), factor ((i + 1 : ℤ) - s) = negProd s * posProd r := by
  rw [prod_range_add, negProd, ← prod_range_reflect, posProd]
  refine congrArg₂ _ (prod_congr rfl fun i hi => congrArg _ ?_)
    (prod_congr rfl fun i _ => congrArg _ ?_)
  · have := mem_range.1 hi; omega
  · push_cast; ring

theorem des_le (π : Equiv.Perm (Fin m)) : des (descent π) m ≤ m - 1 := by
  have h : des (descent π) m ≤ ∑ i ∈ range (m - 1), 1 := sum_le_sum fun i _ => descent_le_one π i
  simpa using h

theorem coeff_term (π : Equiv.Perm (Fin m)) (k : ℕ) : (term π).coeff k =
    T (maj (descent π) m) *
      (negProd (des (descent π) m) * posProd (m - des (descent π) m)).coeff k := by
  have h1 := des_le π
  have h2 := prod_factor (des (descent π) m) (m - des (descent π) m)
  rw [Nat.add_sub_cancel' (by omega)] at h2
  rw [term, h2, coeff_C_mul, ← qv_zpow, zpow_natCast, Units.val_pow_eq_pow_val]

/-- `maj - s k + k (k + 1) / 2`, where `s` is the number of descents. -/
noncomputable def lowExp (π : Equiv.Perm (Fin m)) (k : ℕ) : ℤ :=
  maj (descent π) m - k * des (descent π) m + ((k + 1).choose 2 : ℕ)

variable {r : Fin m → Fin m → Prop} [DecidableRel r]

/-- **Kim and Song, Lemma 4.3.** For `des π ≤ k ≤ m` the contribution of `π` to the coefficient of
`x^k` starts at the exponent `maj π - k des π + k (k + 1) / 2`, with coefficient one. -/
theorem term_lowest (π : Equiv.Perm (Fin m)) {k : ℕ} (hsk : des (descent π) m ≤ k) (hk : k ≤ m) :
    Lead 1 ((term π).coeff k) (lowExp π k) 1 := by
  have hs := des_le π
  obtain ⟨h1, -⟩ := prod_low (des (descent π) m) (m - des (descent π) m) k (by omega)
  rw [coeff_term]
  have h3 := (lead_T 1 (maj (descent π) m)).mul (h1 hsk)
  have h4 : (maj (descent π) m : ℤ) + (-((des (descent π) m).choose 2 : ℕ) +
      ((k - des (descent π) m + 1).choose 2 : ℕ)) = lowExp π k := by
    have h5 := two_mul_choose (des (descent π) m)
    have h6 := two_mul_choose (k - des (descent π) m + 1)
    have h7 := two_mul_choose (k + 1)
    push_cast [Nat.cast_sub hsk] at h6 h7
    rw [lowExp]
    nlinarith
  rwa [h4, one_mul] at h3

/-- Every exponent in the contribution of `π` is at least `maj π - des π (des π - 1) / 2`. -/
theorem term_lowest' (π : Equiv.Perm (Fin m)) {k : ℕ} (hk : k ≤ m) :
    ∃ c, Lead 1 ((term π).coeff k) (maj (descent π) m - (des (descent π) m).choose 2) c := by
  have hs := des_le π
  obtain ⟨-, c, h2⟩ := prod_low (des (descent π) m) (m - des (descent π) m) k (by omega)
  rw [coeff_term]
  exact ⟨_, (lead_T 1 (maj (descent π) m)).mul h2⟩

theorem term_low {π : Equiv.Perm (Fin m)} (hπ : π ∈ linearExtensions r) {k : ℕ} (hk : k ≤ m) :
    Lead 1 ((term π).coeff k) (smallSum (depth r) k)
      (if des (descent π) m ≤ k ∧ lowExp π k = smallSum (depth r) k then 1 else 0) := by
  have hs := des_le π
  have hsum := sum_sort_le hπ hk
  by_cases hsk : des (descent π) m ≤ k
  · have h3 := term_lowest π hsk hk
    split_ifs with h
    · rwa [h.2] at h3
    · exact h3.weaken_low (lt_of_le_of_ne hsum fun h' => h ⟨hsk, h'.symm⟩)
  · rw [if_neg fun h => hsk h.1]
    obtain ⟨c, h3⟩ := term_lowest' π hk
    refine h3.weaken_low ?_
    have h4 := sum_sort_le hπ (k := des (descent π) m) (by omega)
    have h5 := smallSum_lt (one_le_depth (r := r)) (not_le.1 hsk) (by omega)
    have h6 := two_mul_choose (des (descent π) m)
    have h7 := choose_two_succ (des (descent π) m)
    have h8 : (smallSum (depth r) k : ℤ) < smallSum (depth r) (des (descent π) m) := by
      exact_mod_cast h5
    nlinarith

theorem maj_add_choose_le (δ : ℕ → ℕ) (hδ : ∀ i, δ i ≤ 1) (N : ℕ) :
    (∑ i ∈ range N, (δ i : ℤ)) ≤ N ∧
    ∑ i ∈ range N, ((i : ℤ) + 1) * δ i +
      ((N + 1 - ∑ i ∈ range N, δ i).choose 2 : ℕ) ≤ ((N + 1).choose 2 : ℕ) := by
  induction N with
  | zero => simp
  | succ N ih =>
    obtain ⟨h1, h2⟩ := ih
    have h1' : ∑ i ∈ range N, δ i ≤ N := by exact_mod_cast h1
    have h3 := choose_two_succ (N + 1)
    rw [sum_range_succ, sum_range_succ, sum_range_succ, h3]
    have h4 : δ N = 0 ∨ δ N = 1 := by have := hδ N; omega
    rcases h4 with h4 | h4 <;> rw [h4]
    · refine ⟨by push_cast; linarith, ?_⟩
      rw [add_zero, show N + 1 + 1 - ∑ i ∈ range N, δ i = N + 1 - ∑ i ∈ range N, δ i + 1 by omega,
        choose_two_succ]
      push_cast [Nat.cast_sub (show ∑ i ∈ range N, δ i ≤ N + 1 by omega)]
      have : (0 : ℤ) ≤ ∑ i ∈ range N, (δ i : ℤ) := sum_nonneg fun _ _ => Int.natCast_nonneg _
      linarith
    · refine ⟨by push_cast; linarith, ?_⟩
      rw [show N + 1 + 1 - (∑ i ∈ range N, δ i + 1) = N + 1 - ∑ i ∈ range N, δ i by omega]
      push_cast
      linarith

theorem term_high (π : Equiv.Perm (Fin m)) (k : ℕ) :
    Lead (-1) ((term π).coeff k) ((m.choose 2 : ℕ) + k)
      (if des (descent π) m = 0 then m.choose k else 0) := by
  rw [coeff_term]
  by_cases h0 : des (descent π) m = 0
  · have hmaj : maj (descent π) m = 0 := by
      refine sum_eq_zero fun i hi => ?_
      rw [(sum_eq_zero_iff_of_nonneg fun _ _ => Nat.zero_le _).1 h0 i hi, mul_zero]
    rw [if_pos h0, h0, hmaj]
    have h := posProd_top m k
    rw [add_comm (1 : ℤ[X]) X, coeff_X_add_one_pow] at h
    simpa [negProd] using h
  · rw [if_neg h0]
    obtain ⟨c, hc⟩ := negProd_top (des (descent π) m)
    have h1 := (lead_T (-1) (maj (descent π) m)).mul
      ((hc.mul (posProd_top (m - des (descent π) m))) k)
    refine h1.weaken_high ?_
    have h2 := (maj_add_choose_le (descent π) (descent_le_one π) (m - 1)).2
    have h3 := des_le π
    rw [Nat.sub_add_cancel (by omega)] at h2
    have h4 : (maj (descent π) m : ℤ) = ∑ i ∈ range (m - 1), ((i : ℤ) + 1) * descent π i := by
      rw [maj]; push_cast; rfl
    have h5 : des (descent π) m = ∑ i ∈ range (m - 1), descent π i := rfl
    rw [← h4, ← h5] at h2
    omega

theorem refl_mem (hr : ∀ x y, r x y → x ≤ y) : Equiv.refl (Fin m) ∈ linearExtensions r :=
  mem_linearExtensions.2 fun _ _ h => hr _ _ h

theorem des_refl : des (descent (Equiv.refl (Fin m))) m = 0 :=
  sum_eq_zero fun i _ => by
    unfold descent
    rw [if_neg]
    rintro ⟨h, hlt⟩
    exact absurd (Fin.lt_def.1 hlt) (by simp)

/-- **Kim and Song, Proposition 4.2.** For `k ≤ m` the coefficient of `x^k` starts at the exponent
`b₁ + ⋯ + b_k`, with a positive coefficient. -/
theorem lead_low (hr : ∀ x y, r x y → x ≤ y) {k : ℕ} (hk : k ≤ m) :
    ∃ c, 0 < c ∧ Lead 1 ((∑ π ∈ linearExtensions r, term π).coeff k) (smallSum (depth r) k) c := by
  obtain ⟨π, hπ, h1, h2⟩ := exists_eq hr hk
  rw [finset_sum_coeff]
  refine ⟨_, ?_, lead_sum _ _ _ _ fun π hπ => term_low hπ hk⟩
  refine sum_pos' (fun _ _ => by split_ifs <;> simp) ⟨π, hπ, ?_⟩
  rw [if_pos ⟨h1, h2.symm⟩]; exact one_pos

/-- **Kim and Song, Proposition 4.1.** For `k ≤ m` the coefficient of `x^k` ends at the exponent
`m (m - 1) / 2 + k`, with a positive coefficient. -/
theorem lead_high (hr : ∀ x y, r x y → x ≤ y) {k : ℕ} (hk : k ≤ m) :
    ∃ c, 0 < c ∧
      Lead (-1) ((∑ π ∈ linearExtensions r, term π).coeff k) ((m.choose 2 : ℕ) + k) c := by
  rw [finset_sum_coeff]
  refine ⟨_, ?_, lead_sum _ _ _ _ fun π _ => term_high π k⟩
  refine sum_pos' (fun _ _ => by split_ifs <;> simp) ⟨_, refl_mem hr, ?_⟩
  rw [if_pos des_refl]; exact_mod_cast Nat.choose_pos hk

theorem coeff_eq_zero (π : Equiv.Perm (Fin m)) {k : ℕ} (hk : m < k) : (term π).coeff k = 0 := by
  rw [coeff_term, coeff_mul, sum_eq_zero, mul_zero]
  intro p hp
  have hp := mem_antidiagonal.1 hp
  have h1 := des_le π
  by_cases h : des (descent π) m < p.1
  · rw [(negProd_low _).2.2 _ h, zero_mul]
  · rw [(posProd_low _ _).2 (by omega), mul_zero]

/-! ### Newton polygons -/

/-- The convex hull of `(0, 0)`, the points `(b i, i)` for `1 ≤ i ≤ m`, `(h, m)` and `(h - m, 0)`.
For `b i = a₁ + ⋯ + a_i` this is the polygon `C(a₁, …, a_m; h)` of Kim and Song. -/
def polygon (m : ℕ) (b : ℕ → ℤ) (h : ℤ) : Set (ℚ × ℚ) :=
  convexHull ℚ ({(0, 0)} ∪ {p | ∃ i : ℕ, 1 ≤ i ∧ i ≤ m ∧ p = ((b i : ℚ), (i : ℚ))} ∪
    {((h : ℚ), (m : ℚ)), ((h : ℚ) - m, 0)})

/-- A convex set that contains two points of a line contains the points between them. -/
theorem line_mem {S : Set (ℚ × ℚ)} (hS : Convex ℚ S) {u v w e a b t : ℚ}
    (ha : (u + a * v, w + a * e) ∈ S) (hb : (u + b * v, w + b * e) ∈ S) (h1 : a ≤ t) (h2 : t ≤ b) :
    (u + t * v, w + t * e) ∈ S := by
  have h : Convex ℚ {t : ℚ | (u + t * v, w + t * e) ∈ S} := fun x hx y hy c d hc hd hcd => by
    have h3 := hS hx hy hc hd hcd
    show _ ∈ S
    convert h3 using 1
    ext
    · simp only [Prod.fst_add, Prod.smul_fst, smul_eq_mul]; linear_combination (-u) * hcd
    · simp only [Prod.snd_add, Prod.smul_snd, smul_eq_mul]; linear_combination (-w) * hcd
  exact h.ordConnected.out ha hb ⟨h1, h2⟩

/-- A set of exponents bounded in every row by `b` and by the line from `(h - m, 0)` to `(h, m)`,
and containing these bounds, spans the polygon. -/
theorem hull_eq_polygon {S : Set (ℤ × ℕ)} {b : ℕ → ℤ} {h : ℤ} (h0 : b 0 = 0)
    (hS : ∀ p ∈ S, p.2 ≤ m ∧ b p.2 ≤ p.1 ∧ p.1 ≤ h - m + p.2)
    (hlow : ∀ k ≤ m, (b k, k) ∈ S) (hhigh : ∀ k ≤ m, (h - m + k, k) ∈ S) :
    convexHull ℚ ((fun p : ℤ × ℕ => ((p.1 : ℚ), (p.2 : ℚ))) '' S) = polygon m b h := by
  have hconv : Convex ℚ (polygon m b h) := convex_convexHull ℚ _
  have hin : ∀ p, p ∈ ({(0, 0)} ∪ {p | ∃ i : ℕ, 1 ≤ i ∧ i ≤ m ∧ p = ((b i : ℚ), (i : ℚ))} ∪
      {((h : ℚ), (m : ℚ)), ((h : ℚ) - m, 0)} : Set (ℚ × ℚ)) → p ∈ polygon m b h :=
    fun p hp => subset_convexHull ℚ _ hp
  refine Set.Subset.antisymm (convexHull_min ?_ hconv) (convexHull_mono ?_)
  · rintro _ ⟨⟨i, k⟩, hp, rfl⟩
    obtain ⟨hk, h1, h2⟩ := hS _ hp
    simp only at hk h1 h2
    have hleft : ((b k : ℚ), (k : ℚ)) ∈ polygon m b h := by
      rcases Nat.eq_zero_or_pos k with rfl | hk0
      · rw [h0]; exact hin _ (.inl (.inl (by simp)))
      · exact hin _ (.inl (.inr ⟨k, hk0, hk, rfl⟩))
    have hright : ((h : ℚ) - m + k, (k : ℚ)) ∈ polygon m b h := by
      rcases Nat.eq_zero_or_pos m with rfl | hm
      · obtain rfl := Nat.le_zero.1 hk
        exact hin _ (.inr (.inl (by simp)))
      · have h3 := line_mem hconv (u := h - m) (v := 1) (w := 0) (e := 1) (a := 0) (b := m) (t := k)
          (by simpa using hin _ (.inr (.inr rfl))) (by simpa using hin _ (.inr (.inl rfl)))
          (Nat.cast_nonneg k) (by exact_mod_cast hk)
        simpa using h3
    have h1 : (b k : ℚ) ≤ i := by exact_mod_cast h1
    have h2 : (i : ℚ) ≤ h - m + k := by exact_mod_cast h2
    simpa using line_mem hconv (u := 0) (v := 1) (w := k) (e := 0) (by simpa using hleft)
      (by simpa using hright) h1 h2
  · rintro p ((hp | ⟨i, -, hi, rfl⟩) | hp | hp)
    · exact ⟨_, hlow 0 (Nat.zero_le _), by rw [hp, h0]; simp⟩
    · exact ⟨_, hlow i hi, rfl⟩
    · exact ⟨_, hhigh m le_rfl, by rw [hp]; simp⟩
    · exact ⟨_, hhigh 0 (Nat.zero_le _), by rw [hp]; simp⟩

/-- The exponents `(i, k)` of the monomials `q^i x^k` of a Laurent polynomial in `q` and `x`. -/
def exponents (F : Λ[X]) : Set (ℤ × ℕ) := {p | (F.coeff p.2).coeff p.1 ≠ 0}

/-- The Newton polygon: the convex hull of the exponents. -/
def newton (F : Λ[X]) : Set (ℚ × ℚ) :=
  convexHull ℚ ((fun p : ℤ × ℕ => ((p.1 : ℚ), (p.2 : ℚ))) '' exponents F)

/-- **Kim and Song, Theorem 2.5.** Let `r` respect the labels, and let `b₁ ≤ ⋯ ≤ b_m` be the depths
of its elements in increasing order. The Newton polygon of
`F(q, x) = Σ_π q^(maj π) ∏ᵢ ([i - des π] + q^(i - des π) x)`, over the linear extensions `π` of `r`,
is `C(b₁, …, b_m; m (m + 1) / 2)`. -/
theorem newton_numerator (hr : ∀ x y, r x y → x ≤ y) :
    newton (numerator (fun i j => r j i) qv) =
      polygon m (fun k => smallSum (depth r) k) ((m + 1).choose 2 : ℕ) := by
  have hF : numerator (fun i j => r j i) qv = ∑ π ∈ linearExtensions r, term π := rfl
  have hh : (((m + 1).choose 2 : ℕ) : ℤ) - m = (m.choose 2 : ℕ) := by rw [choose_two_succ]; ring
  rw [hF]
  refine hull_eq_polygon (by simp [smallSum, firstPlaces]) (fun p hp => ?_) (fun k hk => ?_)
    fun k hk => ?_
  · have hk : p.2 ≤ m := by
      by_contra h
      refine hp ?_
      rw [finset_sum_coeff, sum_eq_zero fun π _ => coeff_eq_zero π (not_le.1 h)]; rfl
    obtain ⟨c, -, hc⟩ := lead_low hr hk
    obtain ⟨c', -, hc'⟩ := lead_high hr hk
    exact ⟨hk, hc.apply_low hp, by rw [hh]; exact hc'.apply_high hp⟩
  · obtain ⟨c, hpos, hc⟩ := lead_low hr hk
    show _ ≠ 0
    rw [hc.apply one_ne_zero]; exact hpos.ne'
  · obtain ⟨c, hpos, hc⟩ := lead_high hr hk
    show _ ≠ 0
    rw [hh, hc.apply (by norm_num)]; exact hpos.ne'

end MathlibExt.OrderPolytopeNewtonPolygon
