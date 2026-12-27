import CompactQuantumMetrics.OqSU2BudgetLittleQJacobi
import Mathlib.Algebra.Polynomial.Roots

/-!
# The Haar pairing on the Cartan block is nondegenerate

Thread "Audit the q-Bessel special-function dictionary" (2026-11-27); bean `qou-q3dc`
(q-NS Part A). `OqSU2BudgetLittleQJacobi` shows that on the Cartan block `K[ζ]`, `ζ = βγ`,
the Haar state `h` makes `L = X₊X₋` symmetric, so eigenpolynomials with different eigenvalues
are orthogonal. This file proves the missing half: the pairing `(P, Q) ↦ h(P(ζ) Q(ζ))` is
**nondegenerate**. So orthogonality is an honest orthogonality, and `ζ` satisfies no
polynomial relation in `O_q(SU(2))`.

## Results (over a commutative ring `K`, `q : Kˣ`, with every `1 − q^{2(m+1)}` a unit)

Over a field the hypothesis says that `p = q²` is not a root of unity.

* `qHilbert_nondegenerate`: the `q`-Hilbert moment form is nondegenerate. If
  `p` and all `1 − p^{m+1}` are units and `Σ_{j ≤ n} c_j / (1 − p^{i+j+1}) = 0` for every
  `i ≤ n`, then every `c_j = 0`. The proof is a Lagrange argument and needs no determinant.
  The numerator polynomial `N(x) = Σ_j c_j Π_{k ≠ j} (1 − p^{k+1} x)` has degree `≤ n` and
  vanishes at the `n + 1` points `p^0, …, p^n`, whose differences are units, so `N = 0`. Evaluating `N` at
  `p^{-(j+1)}` isolates `c_j` times a unit.
* `haarState_ev_mul_zetaB_pow`: `h(P(ζ) ζ^i) = Σ_j P_j h(ζ^{i+j})`.
* `haarMoment_eq`: `h(ζ^m) = (−q)^m (1 − p) / (1 − p^{m+1})`.
* `cartan_pairing_nondegenerate`: if `h(P(ζ) ζ^i) = 0` for all `i`, then `P = 0`.
* `ev_injective`: `P ↦ P(ζ)` is injective. `ζ` is transcendental over `K` inside
  `O_q(SU(2))`.
* `qSqNum_ne_zero_of_not_root`: the hypothesis `[n+1]_{q²} ≠ 0` used upstream follows.

## What this gives

With `haarState_eigen_orthogonal`, the eigenpolynomials of `L` (the little `q`-Jacobi
polynomials `p_n(ζ; 1, 1; q²)`) are orthogonal for a **nondegenerate** form. The norms
`h(p_n²)` are therefore nonzero as soon as the `p_n` span `K[ζ]`. That spanning is in
`OqSU2LittleQJacobiBasis`.

## Not established

* Positivity `h(p_n²) > 0` (an ordered-field statement; #9646 covers `h(a* a) ≥ 0`).
* The case `q² = 1` (classical limit). There the moments are `(−1)^m/(m+1)`, the Hilbert matrix,
  and the same argument works with `1/(x + k + 1)` in place of `1/(1 − p^{k+1} x)`. It is
  not done here.

Everything is algebraic. No empirical value enters any proof. Sorry-free.
-/

namespace QOU.AlgebraicSubstrate.OqSU2

open Polynomial Finset

section QHilbert

variable {K : Type*} [CommRing K]

/-- The Lagrange numerator `N(x) = Σ_{j ≤ n} c_j Π_{k ≤ n, k ≠ j} (1 − p^{k+1} x)`. -/
noncomputable def lagNum (p : K) (n : ℕ) (c : ℕ → K) : K[X] :=
  ∑ j ∈ range (n + 1), C (c j) * ∏ k ∈ (range (n + 1)).erase j, (1 - C (p ^ (k + 1)) * X)

theorem natDegree_lagNum_le (p : K) (n : ℕ) (c : ℕ → K) : (lagNum p n c).natDegree ≤ n := by
  unfold lagNum
  apply natDegree_sum_le_of_forall_le
  intro j hj
  refine (natDegree_C_mul_le _ _).trans ?_
  refine (natDegree_prod_le _ _).trans ?_
  have h1 : ∀ k ∈ (range (n + 1)).erase j, (1 - C (p ^ (k + 1)) * X : K[X]).natDegree ≤ 1 := by
    intro k _
    refine (natDegree_sub_le _ _).trans ?_
    simp only [natDegree_one, zero_le, max_eq_right]
    exact (natDegree_C_mul_le _ _).trans natDegree_X_le
  refine (sum_le_sum h1).trans ?_
  simp [card_erase_of_mem hj]

theorem eval_lagNum (p : K) (n : ℕ) (c : ℕ → K) (x : K) :
    (lagNum p n c).eval x =
      ∑ j ∈ range (n + 1), c j * ∏ k ∈ (range (n + 1)).erase j, (1 - p ^ (k + 1) * x) := by
  simp [lagNum, eval_finset_sum, eval_prod]

/-- `p^a − p^b` is a unit for `a ≠ b` when `p` and every `1 − p^{m+1}` are units. -/
theorem pow_sub_pow_isUnit {p : K} (hp0 : IsUnit p) (hu : ∀ m : ℕ, IsUnit (1 - p ^ (m + 1)))
    {a b : ℕ} (hab : a ≠ b) : IsUnit (p ^ a - p ^ b) := by
  have key : ∀ a d : ℕ, IsUnit (p ^ a - p ^ (a + d + 1)) := fun a d => by
    rw [show p ^ a - p ^ (a + d + 1) = p ^ a * (1 - p ^ (d + 1)) by ring]
    exact (hp0.pow a).mul (hu d)
  rcases Nat.lt_or_gt_of_ne hab with h | h
  · obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_lt h
    exact key a d
  · obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_lt h
    rw [← neg_sub]
    exact (key b d).neg

/-- A polynomial of degree `≤ n` that vanishes at `n + 1` points whose differences are units is
zero. Over every commutative ring. -/
theorem eq_zero_of_eval_eq_zero_of_isUnit_sub {x : ℕ → K} (hx : ∀ a b, a ≠ b → IsUnit (x a - x b))
    (n : ℕ) : ∀ f : K[X], f.natDegree ≤ n → (∀ i ≤ n, f.eval (x i) = 0) → f = 0 := by
  induction n with
  | zero =>
    intro f hf h
    have h0 := h 0 le_rfl
    rw [eq_C_of_natDegree_le_zero hf, eval_C] at h0
    rw [eq_C_of_natDegree_le_zero hf, h0, C_0]
  | succ n ih =>
    intro f hf h
    have hfac := mul_divByMonic_eq_iff_isRoot.2 (h (n + 1) le_rfl)
    have hg : f /ₘ (X - C (x (n + 1))) = 0 := by
      refine ih _ ?_ fun i hi => ?_
      · rcases subsingleton_or_nontrivial K with hK | hK
        · exact (natDegree_of_subsingleton (R := K)).le.trans (Nat.zero_le _)
        · rw [natDegree_divByMonic _ (monic_X_sub_C _), natDegree_X_sub_C]
          omega
      · have h1 := h i (by omega)
        rw [← hfac, eval_mul, eval_sub, eval_X, eval_C] at h1
        exact (hx i (n + 1) (by omega)).mul_right_eq_zero.1 h1
    rw [← hfac, hg, mul_zero]

/-- **The `q`-Hilbert form is nondegenerate.** Over a commutative ring, for a unit `p`
with every `1 − p^{m+1}` a unit (over a field: `p ≠ 0` and `p` not a root of unity), the division
being `Ring.inverse`. -/
theorem qHilbert_nondegenerate {p : K} (hp0 : IsUnit p) (hu : ∀ m : ℕ, IsUnit (1 - p ^ (m + 1)))
    (n : ℕ) (c : ℕ → K)
    (h : ∀ i ≤ n, ∑ j ∈ range (n + 1), c j * Ring.inverse (1 - p ^ (i + j + 1)) = 0) :
    ∀ j ≤ n, c j = 0 := by
  -- Step 1: the numerator vanishes.
  have hN : lagNum p n c = 0 := by
    refine eq_zero_of_eval_eq_zero_of_isUnit_sub (x := fun i => p ^ i)
      (fun a b hab => pow_sub_pow_isUnit hp0 hu hab) n _ (natDegree_lagNum_le p n c) fun i hi => ?_
    · rw [eval_lagNum]
      have hfac : ∀ k : ℕ, (1 : K) - p ^ (k + 1) * p ^ (i : ℕ) = 1 - p ^ ((i : ℕ) + k + 1) := by
        intro k; rw [← pow_add]; congr 2; omega
      simp_rw [hfac]
      have hterm : ∀ j ∈ range (n + 1),
          c j * ∏ k ∈ (range (n + 1)).erase j, (1 - p ^ ((i : ℕ) + k + 1)) =
            (∏ k ∈ range (n + 1), (1 - p ^ ((i : ℕ) + k + 1))) *
              (c j * Ring.inverse (1 - p ^ ((i : ℕ) + j + 1))) := by
        intro j hj
        rw [← mul_prod_erase (range (n + 1)) (fun k => (1 : K) - p ^ ((i : ℕ) + k + 1)) hj]
        have hA := Ring.mul_inverse_cancel _ (hu (i + j))
        linear_combination (-(c j * ∏ k ∈ (range (n + 1)).erase j, (1 - p ^ ((i : ℕ) + k + 1)))) * hA
      rw [sum_congr rfl hterm, ← mul_sum, h i hi, mul_zero]
  -- Step 2: evaluate at `p^{-(j+1)}`.
  intro j hj
  have hjm : j ∈ range (n + 1) := mem_range.mpr (Nat.lt_succ_of_le hj)
  set w : K := ((hp0.unit⁻¹ : Kˣ) : K) ^ (j + 1) with hw
  have hpw : p ^ (j + 1) * w = 1 := by
    rw [hw, ← mul_pow, IsUnit.mul_val_inv, one_pow]
  have hev := congrArg (eval w) hN
  rw [eval_lagNum, eval_zero] at hev
  rw [sum_eq_single j] at hev
  · have hprod : IsUnit (∏ k ∈ (range (n + 1)).erase j, (1 - p ^ (k + 1) * w)) := by
      refine IsUnit.prod_iff.2 fun k hk => ?_
      have hkj : k ≠ j := ne_of_mem_erase hk
      refine isUnit_of_mul_isUnit_right (x := p ^ (j + 1)) ?_
      rw [show p ^ (j + 1) * (1 - p ^ (k + 1) * w) = p ^ (j + 1) - p ^ (k + 1) by
        linear_combination (-(p ^ (k + 1))) * hpw]
      exact pow_sub_pow_isUnit hp0 hu (by omega)
    exact hprod.mul_left_eq_zero.1 hev
  · intro b _ hbj
    have hjb : j ∈ (range (n + 1)).erase b := mem_erase.mpr ⟨fun h => hbj h.symm, hjm⟩
    rw [prod_eq_zero hjb (by rw [hpw, sub_self]), mul_zero]
  · intro h; exact absurd hjm h

end QHilbert

section Haar

variable {K : Type*} [CommRing K] (q : Kˣ)

theorem jk_mul_sub_one {S : Type*} [CommRing S] (x : S) (n : ℕ) :
    jk x n * (x - 1) = x ^ n - 1 := by
  induction n with
  | zero => simp [jk]
  | succ n ih => rw [jk_succ, add_mul, ih]; ring

/-- `[n+1]_{q²} ≠ 0` follows from `q²` not being a root of unity. -/
theorem qSqNum_ne_zero_of_not_root (hp : ∀ m : ℕ, ((q : K) * q) ^ (m + 1) ≠ 1) (n : ℕ) :
    qSqNum q n ≠ 0 := by
  intro h0
  have := jk_mul_sub_one ((q : K) * q) (n + 1)
  rw [← qSqNum_eq_jk, h0, zero_mul] at this
  exact hp n (sub_eq_zero.mp this.symm)

/-- `[n+1]_{q²}` is a unit when every `1 − q^{2(m+1)}` is. -/
theorem qSqNum_isUnit (hu : ∀ m : ℕ, IsUnit (1 - ((q : K) * q) ^ (m + 1))) (n : ℕ) :
    IsUnit (qSqNum q n) := by
  have hm := jk_mul_sub_one ((q : K) * q) (n + 1)
  rw [← qSqNum_eq_jk] at hm
  have hprod : IsUnit (qSqNum q n * ((q : K) * q - 1)) := by
    rw [hm, show ((q : K) * q) ^ (n + 1) - 1 = -(1 - ((q : K) * q) ^ (n + 1)) by ring]
    exact (hu n).neg
  exact isUnit_of_mul_isUnit_left hprod

/-- `h(ζ^m) = (−q)^m (1 − p)/(1 − p^{m+1})`, `p = q²`, the division being `Ring.inverse`. -/
theorem haarMoment_eq (hu : ∀ m : ℕ, IsUnit (1 - ((q : K) * q) ^ (m + 1))) (m : ℕ) :
    haarMoment q m =
      (-(q : K)) ^ m * (1 - (q : K) * q) * Ring.inverse (1 - ((q : K) * q) ^ (m + 1)) := by
  have hm := jk_mul_sub_one ((q : K) * q) (m + 1)
  rw [← qSqNum_eq_jk] at hm
  have ha := Ring.mul_inverse_cancel _ (qSqNum_isUnit q hu m)
  have hb := Ring.mul_inverse_cancel _ (hu m)
  rw [haarMoment]
  generalize Ring.inverse (qSqNum q m) = a at ha ⊢
  generalize Ring.inverse (1 - ((q : K) * q) ^ (m + 1)) = b at hb ⊢
  generalize qSqNum q m = S at ha hm ⊢
  generalize ((q : K) * q) ^ (m + 1) = P at hb hm ⊢
  generalize (-(q : K)) ^ m = x
  linear_combination (-x * (a * b * P - a * b + a + b * ((q : K) * q) - b)) * ha +
    (-a ^ 2 * x * S) * hb + (a * b * x) * hm

/-- `h(P(ζ) ζ^i) = Σ_j P_j h(ζ^{j+i})`. -/
theorem haarState_ev_mul_zetaB_pow (P : K[X]) (i : ℕ) :
    haarState q (ev q P * zetaB q ^ i) =
      ∑ j ∈ range (P.natDegree + 1), P.coeff j * haarMoment q (j + i) := by
  rw [ev, aeval_eq_sum_range, sum_mul, map_sum]
  refine sum_congr rfl fun j _ => ?_
  rw [smul_mul_assoc, ← pow_add, map_smul, haarState_zetaB_pow, smul_eq_mul]

/-- **The Haar pairing on the Cartan block is nondegenerate.** Over a commutative ring,
when every `1 − q^{2(m+1)}` is a unit (over a field: `q²` not a root of unity). -/
theorem cartan_pairing_nondegenerate (hu : ∀ m : ℕ, IsUnit (1 - ((q : K) * q) ^ (m + 1)))
    (P : K[X]) (h : ∀ i : ℕ, haarState q (ev q P * zetaB q ^ i) = 0) : P = 0 := by
  set n := P.natDegree
  set p : K := (q : K) * q
  have hp0 : IsUnit p := by simp [p]
  have hp1 : IsUnit ((1 : K) - p) := by simpa using hu 0
  have key := qHilbert_nondegenerate hp0 hu n (fun j => P.coeff j * (-(q : K)) ^ j) ?_
  · ext j
    rw [coeff_zero]
    by_cases hj : j ≤ n
    · have := key j hj
      exact (q.isUnit.neg.pow j).mul_left_eq_zero.1 this
    · exact coeff_eq_zero_of_natDegree_lt (by omega)
  · intro i _
    have hi := h i
    rw [haarState_ev_mul_zetaB_pow] at hi
    have hrw : ∀ j ∈ range (n + 1), P.coeff j * haarMoment q (j + i) =
        ((-(q : K)) ^ i * (1 - p)) *
          (P.coeff j * (-(q : K)) ^ j * Ring.inverse (1 - p ^ (i + j + 1))) := by
      intro j _
      rw [haarMoment_eq q hu, show j + i + 1 = i + j + 1 by omega, pow_add]
      ring
    rw [sum_congr rfl hrw, ← mul_sum] at hi
    exact ((q.isUnit.neg.pow i).mul hp1).mul_right_eq_zero.1 hi

/-- `P ↦ P(ζ)` is injective: `ζ = βγ` satisfies no polynomial relation. -/
theorem ev_injective (hu : ∀ m : ℕ, IsUnit (1 - ((q : K) * q) ^ (m + 1))) :
    Function.Injective (ev q) := by
  rw [injective_iff_map_eq_zero]
  intro P hP
  exact cartan_pairing_nondegenerate q hu P (fun i => by rw [hP, zero_mul, map_zero])

/-- The pairing in symmetric form: `h(P(ζ) Q(ζ)) = 0` for every `Q` forces `P = 0`. -/
theorem cartan_pairing_nondegenerate' (hu : ∀ m : ℕ, IsUnit (1 - ((q : K) * q) ^ (m + 1)))
    (P : K[X]) (h : ∀ Q : K[X], haarState q (ev q P * ev q Q) = 0) : P = 0 :=
  cartan_pairing_nondegenerate q hu P fun i => by
    simpa [ev, map_pow] using h (X ^ i)

/-- The Haar moments are natural: a ring map takes `h(ζ^k)` to `h(ζ^k)`. -/
theorem map_haarMoment {L : Type*} [CommRing L] (φ : K →+* L) (hu : ∀ k, IsUnit (qSqNum q k)) (k : ℕ) :
    φ (haarMoment q k) = haarMoment (Units.map (φ : K →* L) q) k := by
  have h1 : φ (qSqNum q k) = qSqNum (Units.map (φ : K →* L) q) k := by simp [qSqNum]
  have h2 : φ (Ring.inverse (qSqNum q k)) = Ring.inverse (qSqNum (Units.map (φ : K →* L) q) k) := by
    rw [← h1]
    refine ((hu k).map φ).mul_left_cancel ?_
    rw [← map_mul, Ring.mul_inverse_cancel _ (hu k), Ring.mul_inverse_cancel _ ((hu k).map φ), map_one]
  simp [haarMoment, h2]

/-- **The Haar pairing on the Cartan block is nondegenerate modulo every ideal.** If all
`h(P(ζ) ζ^i)` lie in the ideal `I`, so do all coefficients of `P`. -/
theorem coeff_mem_of_haarState_mem (hu : ∀ m : ℕ, IsUnit (1 - ((q : K) * q) ^ (m + 1)))
    (I : Ideal K) (P : K[X]) (h : ∀ i : ℕ, haarState q (ev q P * zetaB q ^ i) ∈ I) (j : ℕ) :
    P.coeff j ∈ I := by
  let φ := Ideal.Quotient.mk I
  let r : (K ⧸ I)ˣ := Units.map (φ : K →* K ⧸ I) q
  have hu' : ∀ m : ℕ, IsUnit (1 - ((r : K ⧸ I) * r) ^ (m + 1)) := fun m => by
    simpa [r] using (hu m).map φ
  have h0 : P.map φ = 0 := by
    refine cartan_pairing_nondegenerate r hu' _ fun i => ?_
    rw [haarState_ev_mul_zetaB_pow]
    have h1 := Ideal.Quotient.eq_zero_iff_mem.2 (h i)
    rw [haarState_ev_mul_zetaB_pow, map_sum] at h1
    rw [← h1]
    refine (sum_subset (range_mono (Nat.succ_le_succ natDegree_map_le)) fun k _ hk => ?_).trans
      (sum_congr rfl fun k _ => ?_)
    · rw [coeff_eq_zero_of_natDegree_lt (by simpa using hk), zero_mul]
    · rw [coeff_map, map_mul, map_haarMoment q (Ideal.Quotient.mk I) (qSqNum_isUnit q hu)]
  rw [← Ideal.Quotient.eq_zero_iff_mem, ← coeff_map, h0, coeff_zero]

/-- An element `x` is a unit as soon as every ideal that contains `x` contains a unit. -/
theorem isUnit_of_forall_ideal {x : K} (h : ∀ I : Ideal K, x ∈ I → ∃ u ∈ I, IsUnit u) :
    IsUnit x := by
  obtain ⟨u, hu, hu'⟩ := h _ (Ideal.mem_span_singleton_self x)
  exact isUnit_of_dvd_unit (Ideal.mem_span_singleton.1 hu) hu'

/-- Let the lowest coefficient `W_n` of `W` be a unit. If all coefficients of `P W` lie in an
ideal, so do all coefficients of `P`. -/
theorem coeff_mem_of_mul_mem (I : Ideal K) {W : K[X]} {n : ℕ} (h0 : ∀ k < n, W.coeff k = 0)
    (hn : IsUnit (W.coeff n)) {P : K[X]} (h : ∀ k, (P * W).coeff k ∈ I) (j : ℕ) :
    P.coeff j ∈ I := by
  induction j using Nat.strong_induction_on with
  | _ j ih =>
    have h1 := h (j + n)
    rw [coeff_mul, ← add_sum_erase _ _ (mem_antidiagonal.2 (rfl : (j, n).1 + (j, n).2 = j + n))] at h1
    refine (Ideal.mul_unit_mem_iff_mem I hn).1 ((I.add_mem_iff_left ?_).1 h1)
    refine I.sum_mem fun x hx => ?_
    obtain ⟨hne, hx⟩ := mem_erase.1 hx
    rw [mem_antidiagonal] at hx
    rcases Nat.lt_or_ge x.1 j with hlt | hge
    · exact I.mul_mem_right _ (ih _ hlt)
    · have : x.1 ≠ j := fun he => hne (Prod.ext he (by omega))
      rw [h0 x.2 (by omega), mul_zero]
      exact I.zero_mem

end Haar

end QOU.AlgebraicSubstrate.OqSU2
