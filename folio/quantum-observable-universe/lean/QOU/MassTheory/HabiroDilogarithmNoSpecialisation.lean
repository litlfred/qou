import QOU.MassTheory.MarkovTracePoleStructure
import QOU.MassTheory.Backing.WedderburnBratteliRecursion

/-!
# No argument of the quantum dilogarithm puts the graded Markov trace in the Habiro ring

Write `Ẑ[q]` for the Habiro ring, `Ẑ[q] = lim_k ℤ[q]/((q;q)_k)`, and let `u ∈ Ẑ[q]`.

* `eq_zero_of_idem_of_evalI`: an idempotent of `Ẑ[q]` whose value at `q = i` is `0` is `0`.
  Two cyclotomic polynomials `Φ_m`, `Φ_{mp}` (`p` prime) are never comaximal in `ℤ[q]`, because
  modulo `p` the second is a power of the first, so the value `0` at one root of unity spreads to
  all of them.
* `idem_eq_zero_or_one`: `Ẑ[q]` has no idempotents other than `0` and `1`.
* `prod_limit`, `inv_prod_limit`: if the partial products of `∏ (1 - u wₙ)`, or their inverses,
  converge in `Ẑ[q]`, where the `wₙ` are units (for the quantum dilogarithm `wₙ` is a power of
  `q`), then the limit is `0`, or `u = 0` and the limit is `1`.
* `no_specialisation`: if the limit `L` is not `0`, then `L · 2y` is not in `Ẑ[q]`, where
  `(q² + 1)² y = q²`.  The number `2y` is the value at the identity of the part of the Markov trace
  on three strands carried by the block `(2,1)` (`weight_two_one`).

So no specialisation of `u` has both properties asked for in the residue-existence conjecture: a
non-zero product, and membership of every graded trace term in the Habiro ring.

## Base ring (§7c)

The Habiro ring is the object of the statement.  The trace weight lives in an arbitrary commutative
ring `K` containing it.  Nothing is archimedean and no field is used.

Refs:
- [habiro2004cyclotomic] K. Habiro, Cyclotomic completions of polynomial rings,
  Publ. RIMS 40 (2004) 1127–1146.
-/

namespace QOU.MassTheory.HabiroDilogarithmNoSpecialisation

open Polynomial QOU.MassTheory.MarkovTracePoleStructure

/-! ## Cyclotomic polynomials at `m` and `m p` -/

/-- `Φ_m` and `Φ_{mp}` are not comaximal in `ℤ[q]`. -/
theorem not_isCoprime_cyclotomic_mul_prime {m p : ℕ} (hp : p.Prime) (hm : 0 < m) :
    ¬ IsCoprime (cyclotomic m ℤ) (cyclotomic (m * p) ℤ) := by
  intro h
  have : Fact p.Prime := ⟨hp⟩
  have h' := h.map (mapRingHom (Int.castRingHom (ZMod p)))
  simp only [coe_mapRingHom, map_cyclotomic] at h'
  have key : ∃ e, 0 < e ∧ cyclotomic (m * p) (ZMod p) = cyclotomic m (ZMod p) ^ e := by
    by_cases hd : p ∣ m
    · exact ⟨p, hp.pos, cyclotomic_mul_prime_dvd_eq_pow (ZMod p) hd⟩
    · exact ⟨p - 1, Nat.sub_pos_of_lt hp.one_lt, cyclotomic_mul_prime_eq_pow_of_not_dvd (ZMod p) hd⟩
  obtain ⟨e, he, hE⟩ := key
  rw [hE, IsCoprime.pow_right_iff he, isCoprime_self] at h'
  have h0 := natDegree_eq_zero_of_isUnit h'
  rw [natDegree_cyclotomic] at h0
  exact (Nat.totient_pos.mpr hm).ne' h0

/-- If `Φ_m` and `Φ_{mp}` both divide `f (1 - f)`, they divide the same one of `f`, `1 - f`. -/
theorem cyclotomic_dvd_iff {m p : ℕ} (hp : p.Prime) (hm : 0 < m) {f : ℤ[X]}
    (h1 : cyclotomic m ℤ ∣ f * (1 - f)) (h2 : cyclotomic (m * p) ℤ ∣ f * (1 - f)) :
    cyclotomic m ℤ ∣ f ↔ cyclotomic (m * p) ℤ ∣ f := by
  have hn := not_isCoprime_cyclotomic_mul_prime hp hm
  have P1 : Prime (cyclotomic m ℤ) := (cyclotomic.irreducible hm).prime
  have P2 : Prime (cyclotomic (m * p) ℤ) := (cyclotomic.irreducible (Nat.mul_pos hm hp.pos)).prime
  constructor
  · intro h
    rcases P2.dvd_or_dvd h2 with h3 | ⟨b, hb⟩
    · exact h3
    · obtain ⟨a, ha⟩ := h
      exact (hn ⟨a, b, by linear_combination (-1 : ℤ[X]) * ha - hb⟩).elim
  · intro h
    rcases P1.dvd_or_dvd h1 with h3 | ⟨b, hb⟩
    · exact h3
    · obtain ⟨a, ha⟩ := h
      exact (hn ⟨b, a, by linear_combination (-1 : ℤ[X]) * ha - hb⟩).elim

/-- If `Φ_j ∣ f (1 - f)` for all `1 ≤ j ≤ n` and `Φ_4 ∣ f`, then `Φ_j ∣ f` for all these `j`. -/
theorem cyclotomic_dvd_of_four {n : ℕ} (hn : 4 ≤ n) {f : ℤ[X]}
    (h : ∀ j, 0 < j → j ≤ n → cyclotomic j ℤ ∣ f * (1 - f)) (h4 : cyclotomic 4 ℤ ∣ f) :
    ∀ j, 0 < j → j ≤ n → cyclotomic j ℤ ∣ f := by
  have h2 : cyclotomic 2 ℤ ∣ f :=
    (cyclotomic_dvd_iff (m := 2) Nat.prime_two (by norm_num) (h 2 (by norm_num) (by omega))
      (h 4 (by norm_num) hn)).2 h4
  have h1 : cyclotomic 1 ℤ ∣ f :=
    (cyclotomic_dvd_iff (m := 1) Nat.prime_two (by norm_num) (h 1 (by norm_num) (by omega))
      (h 2 (by norm_num) (by omega))).2 h2
  intro j
  induction j using Nat.strong_induction_on with
  | _ j ih =>
    intro hj hjn
    rcases Nat.lt_or_ge 1 j with hj1 | hj1
    · have hp := Nat.minFac_prime (n := j) (by omega)
      obtain ⟨m, hm⟩ := Nat.minFac_dvd j
      have hm0 : 0 < m := by
        rcases Nat.eq_zero_or_pos m with h0 | h0
        · rw [h0] at hm; omega
        · exact h0
      have hjm : j = m * j.minFac := by rw [mul_comm]; exact hm
      have hlt : m < j := by
        have h2p := hp.two_le
        calc m < m * 2 := by omega
          _ ≤ m * j.minFac := Nat.mul_le_mul_left m h2p
          _ = j := hjm.symm
      have hstep := cyclotomic_dvd_iff hp hm0 (h m hm0 (by omega)) (hjm ▸ h j hj hjn)
      have := hstep.1 (ih m hlt hm0 (by omega))
      rwa [← hjm] at this
    · have : j = 1 := by omega
      rw [this]; exact h1

/-! ## Idempotents of the Habiro ring -/

theorem cyclotomic_dvd_poch {n j : ℕ} (hj : 0 < j) (hjn : j ≤ n) : cyclotomic j ℤ ∣ poch n := by
  have h1 : cyclotomic j ℤ ∣ (1 - X ^ j : ℤ[X]) := by
    rw [← neg_sub, dvd_neg]; exact cyclotomic.dvd_X_pow_sub_one j ℤ
  refine h1.trans ?_
  have : (1 - X ^ j : ℤ[X]) = 1 - X ^ (0 + (j - 1) + 1) := by
    rw [show 0 + (j - 1) + 1 = j by omega]
  rw [this, poch, pochFrom]
  exact Finset.dvd_prod_of_mem (fun i => (1 - X ^ (0 + i + 1) : ℤ[X]))
    (Finset.mem_range.2 (by omega))

/-- If every `Φ_j`, `1 ≤ j ≤ n`, divides `f`, then `(q;q)_n` divides a power of `f`. -/
theorem poch_dvd_pow {n : ℕ} {f : ℤ[X]} (h : ∀ j, 0 < j → j ≤ n → cyclotomic j ℤ ∣ f) :
    poch n ∣ f ^ (n * n) := by
  have h1 : ∀ i ∈ Finset.range n, (1 - X ^ (0 + i + 1) : ℤ[X]) ∣ f ^ n := by
    intro i hi
    have hi' := Finset.mem_range.1 hi
    rw [zero_add, ← neg_sub, neg_dvd, ← prod_cyclotomic_eq_X_pow_sub_one (Nat.succ_pos i) ℤ]
    have h2 : ∏ d ∈ (i + 1).divisors, cyclotomic d ℤ ∣ ∏ _d ∈ (i + 1).divisors, f :=
      Finset.prod_dvd_prod_of_dvd _ _ fun d hd =>
        h d (Nat.pos_of_mem_divisors hd) ((Nat.divisor_le hd).trans hi')
    rw [Finset.prod_const] at h2
    exact h2.trans (pow_dvd_pow f ((Nat.card_divisors_le_self _).trans hi'))
  have h3 := Finset.prod_dvd_prod_of_dvd _ _ h1
  rw [Finset.prod_const, Finset.card_range, ← pow_mul] at h3
  exact h3

theorem eval_cyclotomic_four :
    eval₂ (Int.castRingHom GaussianInt) gaussI (cyclotomic 4 ℤ) = 0 := by
  have h := cyclotomic_prime_pow_eq_geom_sum (R := ℤ) (p := 2) (n := 1) Nat.prime_two
  norm_num [Finset.sum_range_succ] at h
  rw [h]
  simp [gaussI_sq]

theorem evalI_eq (x : Habiro) {n : ℕ} (hn : 4 ≤ n) {f : ℤ[X]}
    (hf : (x : (k : ℕ) → ℤ[X] ⧸ pochIdeal k) n = Ideal.Quotient.mk _ f) :
    evalI x = eval₂ (Int.castRingHom GaussianInt) gaussI f := by
  have hdown : ∀ d, d ≤ n - 4 →
      (x : (k : ℕ) → ℤ[X] ⧸ pochIdeal k) (n - d) = Ideal.Quotient.mk _ f := by
    intro d
    induction d with
    | zero => intro _; exact hf
    | succ d ih =>
      intro hd
      have hx := x.2 (n - (d + 1))
      have e : n - (d + 1) + 1 = n - d := by omega
      have := ih (by omega)
      rw [← hx]
      have aux : ∀ k, k = n - d → (x : (k : ℕ) → ℤ[X] ⧸ pochIdeal k) k = Ideal.Quotient.mk _ f := by
        rintro k rfl; exact this
      rw [aux _ e, Ideal.Quotient.factor_mk]
  have h4 : (x : (k : ℕ) → ℤ[X] ⧸ pochIdeal k) 4 = Ideal.Quotient.mk _ f := by
    have aux : ∀ k, n - (n - 4) = k →
        (x : (k : ℕ) → ℤ[X] ⧸ pochIdeal k) k = Ideal.Quotient.mk _ f := by
      rintro k rfl; exact hdown _ le_rfl
    exact aux 4 (by omega)
  simp only [evalI, RingHom.comp_apply, Subring.subtype_apply, Pi.evalRingHom_apply]
  rw [h4]
  simp

/-- An element of the Habiro ring that vanishes at every level `n ≥ 4` is zero. -/
theorem ext_ge_four {x y : Habiro}
    (h : ∀ n, 4 ≤ n → (x : (k : ℕ) → ℤ[X] ⧸ pochIdeal k) n = (y : (k : ℕ) → ℤ[X] ⧸ pochIdeal k) n) :
    x = y := by
  apply Subtype.ext
  funext n
  have key : ∀ d n, 4 ≤ n + d →
      (x : (k : ℕ) → ℤ[X] ⧸ pochIdeal k) n = (y : (k : ℕ) → ℤ[X] ⧸ pochIdeal k) n := by
    intro d
    induction d with
    | zero => intro n hn; exact h n (by omega)
    | succ d ih => intro n hn; rw [← x.2 n, ← y.2 n, ih (n + 1) (by omega)]
  exact key 4 n (by omega)

/-- **An idempotent of the Habiro ring that vanishes at `q = i` is zero.** -/
theorem eq_zero_of_idem_of_evalI {e : Habiro} (he : e * e = e) (h0 : evalI e = 0) : e = 0 := by
  refine ext_ge_four fun n hn => ?_
  obtain ⟨f, hf⟩ := Ideal.Quotient.mk_surjective ((e : (k : ℕ) → ℤ[X] ⧸ pochIdeal k) n)
  have hev : eval₂ (Int.castRingHom GaussianInt) gaussI f = 0 := by
    rw [← evalI_eq e hn hf.symm, h0]
  have hen : (e : (k : ℕ) → ℤ[X] ⧸ pochIdeal k) n * (e : (k : ℕ) → ℤ[X] ⧸ pochIdeal k) n
      = (e : (k : ℕ) → ℤ[X] ⧸ pochIdeal k) n :=
    congrArg (fun x : Habiro => (x : (k : ℕ) → ℤ[X] ⧸ pochIdeal k) n) he
  have hdvd : poch n ∣ f * (1 - f) := by
    rw [← Ideal.mem_span_singleton]
    change f * (1 - f) ∈ pochIdeal n
    rw [← Ideal.Quotient.eq_zero_iff_mem, mul_sub, mul_one, map_sub, map_mul, hf, hen, sub_self]
  have hall : ∀ j, 0 < j → j ≤ n → cyclotomic j ℤ ∣ f * (1 - f) := fun j hj hjn =>
    (cyclotomic_dvd_poch hj hjn).trans hdvd
  have h4 : cyclotomic 4 ℤ ∣ f := by
    have P : Prime (cyclotomic 4 ℤ) := (cyclotomic.irreducible (by norm_num)).prime
    rcases P.dvd_or_dvd (hall 4 (by norm_num) hn) with h | ⟨b, hb⟩
    · exact h
    · have := congrArg (eval₂ (Int.castRingHom GaussianInt) gaussI) hb
      rw [eval₂_mul, eval_cyclotomic_four, eval₂_sub, hev] at this
      simp at this
  have hp := poch_dvd_pow (cyclotomic_dvd_of_four hn hall h4)
  have hz : (e : (k : ℕ) → ℤ[X] ⧸ pochIdeal k) n ^ (n * n) = 0 := by
    rw [← hf, ← map_pow, Ideal.Quotient.eq_zero_iff_mem]
    exact Ideal.mem_span_singleton.2 hp
  have hidem : IsIdempotentElem ((e : (k : ℕ) → ℤ[X] ⧸ pochIdeal k) n) := hen
  obtain ⟨m, hm⟩ : ∃ m, n * n = m + 1 := ⟨n * n - 1, by
    have : 0 < n * n := Nat.mul_pos (by omega) (by omega)
    omega⟩
  rw [hm, hidem.pow_succ_eq] at hz
  exact hz

/-- **The Habiro ring has no idempotents other than `0` and `1`.** -/
theorem idem_eq_zero_or_one {e : Habiro} (he : e * e = e) : e = 0 ∨ e = 1 := by
  have h : evalI e * (evalI e - 1) = 0 := by rw [mul_sub, mul_one, ← map_mul, he, sub_self]
  rcases mul_eq_zero.1 h with h | h
  · exact Or.inl (eq_zero_of_idem_of_evalI he h)
  · right
    have h1 : (1 - e) * (1 - e) = 1 - e := by linear_combination he
    have := eq_zero_of_idem_of_evalI h1 (by rw [map_sub, map_one]; linear_combination (-1 : GaussianInt) * h)
    linear_combination (-1 : Habiro) * this

/-! ## Infinite products -/

/-- Convergence in the Habiro ring: at every level the sequence is eventually constant. -/
def ConvergesTo (P : ℕ → Habiro) (L : Habiro) : Prop :=
  ∀ k, ∃ N, ∀ M, N ≤ M →
    (P M : (k : ℕ) → ℤ[X] ⧸ pochIdeal k) k = (L : (k : ℕ) → ℤ[X] ⧸ pochIdeal k) k

theorem mul_prod_eq {R : Type*} [CommRing R] {u L : R} (h : u * L = 0) (w : ℕ → R) (N : ℕ) :
    L * ∏ n ∈ Finset.range N, (1 - u * w n) = L := by
  induction N with
  | zero => simp
  | succ N ih => rw [Finset.prod_range_succ, ← mul_assoc, ih]; linear_combination (-w N) * h

theorem limit_cases {u L : Habiro} (h0 : u * L = 0) (hL : L * L = L) :
    L = 0 ∨ (u = 0 ∧ L = 1) := by
  rcases idem_eq_zero_or_one hL with h | h
  · exact Or.inl h
  · exact Or.inr ⟨by rw [h, mul_one] at h0; exact h0, h⟩

/-- **The product.**  If `∏ (1 - u wₙ)`, with every `wₙ` a unit, converges in the Habiro ring, its
value is `0`, or `u = 0` and its value is `1`. -/
theorem prod_limit {u L : Habiro} (w : ℕ → Habiroˣ)
    (h : ConvergesTo (fun N => ∏ n ∈ Finset.range N, (1 - u * (w n : Habiro))) L) :
    L = 0 ∨ (u = 0 ∧ L = 1) := by
  have h0 : u * L = 0 := by
    apply Subtype.ext; funext k
    obtain ⟨N, hN⟩ := h k
    have a := hN N le_rfl
    have b := hN (N + 1) (Nat.le_succ N)
    simp only [Finset.prod_range_succ] at b
    have b' : (L : (k : ℕ) → ℤ[X] ⧸ pochIdeal k) k
        * (1 - (u : (k : ℕ) → ℤ[X] ⧸ pochIdeal k) k
            * ((w N : Habiro) : (k : ℕ) → ℤ[X] ⧸ pochIdeal k) k)
        = (L : (k : ℕ) → ℤ[X] ⧸ pochIdeal k) k := by rw [← a]; exact (b.trans a.symm)
    have c : ((w N : Habiro) : (k : ℕ) → ℤ[X] ⧸ pochIdeal k) k
        * ((↑(w N)⁻¹ : Habiro) : (k : ℕ) → ℤ[X] ⧸ pochIdeal k) k = 1 :=
      congrArg (fun x : Habiro => (x : (k : ℕ) → ℤ[X] ⧸ pochIdeal k) k) (w N).mul_inv
    change (u : (k : ℕ) → ℤ[X] ⧸ pochIdeal k) k * (L : (k : ℕ) → ℤ[X] ⧸ pochIdeal k) k = 0
    linear_combination (-((↑(w N)⁻¹ : Habiro) : (k : ℕ) → ℤ[X] ⧸ pochIdeal k) k) * b'
      - (u : (k : ℕ) → ℤ[X] ⧸ pochIdeal k) k * (L : (k : ℕ) → ℤ[X] ⧸ pochIdeal k) k * c
  refine limit_cases h0 ?_
  apply Subtype.ext; funext k
  obtain ⟨N, hN⟩ := h k
  have a := hN N le_rfl
  have b := congrArg (fun x : Habiro => (x : (k : ℕ) → ℤ[X] ⧸ pochIdeal k) k)
    (mul_prod_eq h0 (fun n => (w n : Habiro)) N)
  change (L : (k : ℕ) → ℤ[X] ⧸ pochIdeal k) k * (L : (k : ℕ) → ℤ[X] ⧸ pochIdeal k) k = _
  nth_rewrite 2 [← a]
  exact b

/-- **The reciprocal product.**  If the inverses `Pₙ` of the partial products of `∏ (1 - u wₙ)`
exist and converge in the Habiro ring, the limit is `0`, or `u = 0` and the limit is `1`. -/
theorem inv_prod_limit {u L : Habiro} (w : ℕ → Habiroˣ) (P : ℕ → Habiro)
    (hP : ∀ N, P N * ∏ n ∈ Finset.range N, (1 - u * (w n : Habiro)) = 1)
    (h : ConvergesTo P L) : L = 0 ∨ (u = 0 ∧ L = 1) := by
  have hstep : ∀ N, P (N + 1) * (1 - u * (w N : Habiro)) = P N := by
    intro N
    have h1 := hP N
    have h2 := hP (N + 1)
    rw [Finset.prod_range_succ] at h2
    linear_combination (-(P (N + 1) * (1 - u * (w N : Habiro)))) * h1 + P N * h2
  have h0 : u * L = 0 := by
    apply Subtype.ext; funext k
    obtain ⟨N, hN⟩ := h k
    have a := hN N le_rfl
    have b := hN (N + 1) (Nat.le_succ N)
    have s := congrArg (fun x : Habiro => (x : (k : ℕ) → ℤ[X] ⧸ pochIdeal k) k) (hstep N)
    have b' : (L : (k : ℕ) → ℤ[X] ⧸ pochIdeal k) k
        * (1 - (u : (k : ℕ) → ℤ[X] ⧸ pochIdeal k) k
            * ((w N : Habiro) : (k : ℕ) → ℤ[X] ⧸ pochIdeal k) k)
        = (L : (k : ℕ) → ℤ[X] ⧸ pochIdeal k) k := by
      nth_rewrite 1 [← b]; rw [← a]; exact s
    have c : ((w N : Habiro) : (k : ℕ) → ℤ[X] ⧸ pochIdeal k) k
        * ((↑(w N)⁻¹ : Habiro) : (k : ℕ) → ℤ[X] ⧸ pochIdeal k) k = 1 :=
      congrArg (fun x : Habiro => (x : (k : ℕ) → ℤ[X] ⧸ pochIdeal k) k) (w N).mul_inv
    change (u : (k : ℕ) → ℤ[X] ⧸ pochIdeal k) k * (L : (k : ℕ) → ℤ[X] ⧸ pochIdeal k) k = 0
    linear_combination (-((↑(w N)⁻¹ : Habiro) : (k : ℕ) → ℤ[X] ⧸ pochIdeal k) k) * b'
      - (u : (k : ℕ) → ℤ[X] ⧸ pochIdeal k) k * (L : (k : ℕ) → ℤ[X] ⧸ pochIdeal k) k * c
  refine limit_cases h0 ?_
  apply Subtype.ext; funext k
  obtain ⟨N, hN⟩ := h k
  have hLP : L * P N = L := by
    have h1 := mul_prod_eq h0 (fun n => (w n : Habiro)) N
    linear_combination (-(P N)) * h1 + L * hP N
  have b := congrArg (fun x : Habiro => (x : (k : ℕ) → ℤ[X] ⧸ pochIdeal k) k) hLP
  change (L : (k : ℕ) → ℤ[X] ⧸ pochIdeal k) k * (L : (k : ℕ) → ℤ[X] ⧸ pochIdeal k) k = _
  nth_rewrite 2 [← hN N le_rfl]
  exact b

/-! ## The graded trace on three strands -/

open QOU.SchurWeyl QOU.QBeta.WenzlWeight QOU.QInteger in
/-- The Markov weight of the block `(2,1)`: `(q² + 1)² y = q²`. -/
theorem weight_two_one {K : Type*} [CommRing K] (q : K) (hq : IsUnit q) (hq21 : IsUnit (q ^ 2 + 1))
    (h1 : IsUnit (q ^ 2 - 1)) (hgen : ∀ i : ℕ, 0 < i → IsUnit (1 - (q ^ 2 : K) ^ i)) :
    (q ^ 2 + 1) ^ 2 * ocneanuWeight q (q ^ 3 * Ring.inverse (q ^ 2 + 1))
      (twoRow 2 1 (by norm_num)) = q ^ 2 := by
  rw [QOU.Mass.TwoRowBratteliWeights.twoRow_weight_eq_y q hq hq21 h1 hgen,
    QOU.Mass.TwoRowBratteliWeights.y]
  have hb := QOU.Mass.TwoRowBratteliWeights.qIntBalZ_succ_eq q hq h1 1
  rw [Finset.sum_range_succ, Finset.sum_range_one, pow_zero, pow_one, pow_one] at hb
  have hcast : (((2 : ℕ) : ℤ) - ((1 : ℕ) : ℤ) + 1) = ((1 : ℕ) : ℤ) + 1 := by norm_num
  rw [hcast]
  have e := Ring.mul_inverse_cancel q hq
  have ht := Ring.mul_inverse_cancel _
    ((QOU.MassTheory.Backing.WedderburnBratteliRecursion.isUnit_two hq hq21).pow (2 + 1))
  set t := q + Ring.inverse q with htdef
  set J := Ring.inverse (t ^ (2 + 1))
  have hqt : q * t = q ^ 2 + 1 := by rw [htdef]; linear_combination e
  have hQ : qIntBalZ q (((1 : ℕ) : ℤ) + 1) = t := hq.mul_left_cancel (by rw [hb, hqt]; ring)
  rw [hQ, ← hqt]
  linear_combination q ^ 2 * ht

/-- **No specialisation.**  Let `ι` embed the Habiro ring in a commutative ring `K`, and let
`(q² + 1)² y = q²` in `K`.  If `L ∈ Ẑ[q]` is the value of a convergent product `∏ (1 - u wₙ)` or of
its reciprocal, and `L ≠ 0`, then `L · 2y` is not in the Habiro ring. -/
theorem no_specialisation {K : Type*} [CommRing K] (ι : Habiro →+* K) (hι : Function.Injective ι)
    {y : K} (hy : (ι (toHabiro X) ^ 2 + 1) ^ 2 * y = ι (toHabiro X) ^ 2)
    {u L : Habiro} (hcases : L = 0 ∨ (u = 0 ∧ L = 1)) (hL : L ≠ 0) :
    ¬ ∃ h : Habiro, ι h = ι L * (2 * y) := by
  rintro ⟨h, hh⟩
  obtain ⟨-, rfl⟩ := hcases.resolve_left hL
  have h1 : (toHabiro X ^ 2 + 1) ^ 2 * h = 2 * toHabiro X ^ 2 := hι (by
    simp only [map_mul, map_pow, map_add, map_one, map_ofNat, hh]
    linear_combination 2 * hy)
  have h2 := congrArg evalI h1
  simp only [map_mul, map_pow, map_add, map_one, map_ofNat, evalI_q, gaussI_sq] at h2
  norm_num at h2

end QOU.MassTheory.HabiroDilogarithmNoSpecialisation
