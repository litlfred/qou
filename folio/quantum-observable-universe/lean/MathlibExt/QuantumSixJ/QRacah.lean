/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import MathlibExt.QPochhammer
import MathlibExt.QuantumSixJ.Racah
import MathlibExt.QuantumSixJ.RacahContiguous

/-!
# The Racah sum is a `q`-Racah polynomial

Over a commutative ring `R` with a unit `q`, put `δ = q + q⁻¹` and `p = q ^ 2`.  The Racah sum of
the quantum `6j` symbol, started at its largest face number `a 0`, is the terminating balanced
basic hypergeometric series

`₄φ₃(p ^ (-n), αβ p ^ (n + 1), p ^ (-x), γκ p ^ (x + 1); αp, βκp, γp; p, p)`

times `(-1) ^ a₀ [a₀ + 1]! / (∏ᵢ [a₀ - aᵢ]! ∏ⱼ [bⱼ - a₀]!)`.  This series is the `q`-Racah
polynomial of degree `n` in base `p`.

The proof compares the two sums term by term.  Each `q`-Pochhammer symbol is a ratio of quantum
factorials times `(-(q - q⁻¹)) ^ k` times a power of `q`.  There are four symbols above and four
below, so the powers of `q - q⁻¹` agree, and `∑ a = ∑ b` makes the powers of `q` agree.  Nothing is
cancelled, so the cleared identity holds in every commutative ring, also at `q = 1` and at roots
of unity.

## Main definitions

* `phiNum A C p z n`, `phiDen C p n`: the series `₄φ₃(A; C; p, z)` cut off after `z ^ n`, as a pair
  (numerator, denominator).
* `phi A C p z n`: the same series with `Ring.inverse`; `phiDen_mul_phi` compares the two.
* `qRacahPoly p α β γ κ n x`: the `q`-Racah polynomial.

## Main results

* `racahSum_mul_phiDen`: the identification, cleared, in every commutative ring.
* `racahSum_eq_qRacahPoly`: the identification with the `q`-Racah polynomial, when the denominator
  `(p; p)_n ⋯` is a unit.

## References

* [kirillovreshetikhin1989] A. N. Kirillov, N. Yu. Reshetikhin, *Representations of the algebra
  `U_q(sl(2))`, `q`-orthogonal polynomials and invariants of links*, 1989, §5.
* R. Koekoek, P. A. Lesky, R. F. Swarttouw, *Hypergeometric Orthogonal Polynomials and Their
  `q`-Analogues*, Springer 2010, §14.2.
-/

set_option autoImplicit false

namespace MathlibExt.QuantumSixJ

open Finset QPochhammerMachinery

variable {R : Type*} [CommRing R]

/-! ## Terminating `₄φ₃` series -/

/-- `(a; p)_{k + m} = (a; p)_k (a p ^ k; p)_m`. -/
theorem qPochhammerFinite_add (a p : R) (k m : ℕ) :
    qPochhammerFinite a p (k + m) =
      qPochhammerFinite a p k * qPochhammerFinite (a * p ^ k) p m := by
  unfold qPochhammerFinite
  rw [prod_range_add]
  congr 1
  exact prod_congr rfl fun i _ => by rw [pow_add]; ring

/-- The denominator `(p; p)_n ∏ⱼ (Cⱼ; p)_n` of a `₄φ₃` series cut off after `z ^ n`. -/
noncomputable def phiDen (C : Fin 3 → R) (p : R) (n : ℕ) : R :=
  qPochhammerFinite p p n * ∏ j, qPochhammerFinite (C j) p n

/-- The factors of `phiDen C p (k + m)` that are not in `phiDen C p k`. -/
noncomputable def phiTail (C : Fin 3 → R) (p : R) (k m : ℕ) : R :=
  qPochhammerFinite (p * p ^ k) p m * ∏ j, qPochhammerFinite (C j * p ^ k) p m

theorem phiDen_add (C : Fin 3 → R) (p : R) (k m : ℕ) :
    phiDen C p (k + m) = phiDen C p k * phiTail C p k m := by
  simp only [phiDen, phiTail, qPochhammerFinite_add, prod_mul_distrib]
  ring

/-- The numerator of `₄φ₃(A; C; p, z)`, cut off after `z ^ n`, over the denominator `phiDen`. -/
noncomputable def phiNum (A : Fin 4 → R) (C : Fin 3 → R) (p z : R) (n : ℕ) : R :=
  ∑ k ∈ range (n + 1), (∏ i, qPochhammerFinite (A i) p k) * z ^ k * phiTail C p k (n - k)

/-- The series `₄φ₃(A; C; p, z) = ∑ₖ ∏ᵢ (Aᵢ; p)ₖ / ((p; p)ₖ ∏ⱼ (Cⱼ; p)ₖ) z ^ k`, cut off after
`z ^ n`.  If some `Aᵢ` is `p ^ (-n)`, all later terms vanish. -/
noncomputable def phi (A : Fin 4 → R) (C : Fin 3 → R) (p z : R) (n : ℕ) : R :=
  ∑ k ∈ range (n + 1),
    (∏ i, qPochhammerFinite (A i) p k) * Ring.inverse (phiDen C p k) * z ^ k

/-- The pair `phiNum`, `phiDen` stands for the series. -/
theorem phiDen_mul_phi (A : Fin 4 → R) (C : Fin 3 → R) (p z : R) (n : ℕ)
    (hu : IsUnit (phiDen C p n)) : phiDen C p n * phi A C p z n = phiNum A C p z n := by
  rw [phi, phiNum, mul_sum]
  refine sum_congr rfl fun k hk => ?_
  have hkn : k + (n - k) = n := by have := mem_range.1 hk; omega
  have h := phiDen_add C p k (n - k)
  rw [hkn] at h
  have huk : IsUnit (phiDen C p k) := isUnit_of_mul_isUnit_left (h ▸ hu)
  have hc := Ring.mul_inverse_cancel _ huk
  rw [h]
  linear_combination
    phiTail C p k (n - k) * (∏ i, qPochhammerFinite (A i) p k) * z ^ k * hc

/-! ## `q`-Pochhammer symbols as ratios of quantum factorials -/

section Unit

variable (q : Rˣ)

/-- The loop variable `δ = q + q⁻¹`. -/
def loopOf : R := (q : R) + ((q⁻¹ : Rˣ) : R)

/-- `1 - q ^ (2 m) = -(q - q⁻¹) q ^ m [m]` for every integer `m`. -/
theorem one_sub_sq_zpow (m : ℤ) :
    1 - (((q ^ 2) ^ m : Rˣ) : R) =
      -((q : R) - ((q⁻¹ : Rˣ) : R)) * ((q ^ m : Rˣ) : R) * zInt (loopOf q) m := by
  have key : ∀ n : ℕ, ((q : R) - ((q⁻¹ : Rˣ) : R)) * zInt (loopOf q) n =
      ((q ^ (n : ℤ) : Rˣ) : R) - ((q ^ (-(n : ℤ)) : Rˣ) : R) := by
    intro n
    rw [zInt_natCast, loopOf, sub_mul_qInt _ _ q.mul_inv]
    simp
  have gen : ((q : R) - ((q⁻¹ : Rˣ) : R)) * zInt (loopOf q) m =
      ((q ^ m : Rˣ) : R) - ((q ^ (-m) : Rˣ) : R) := by
    obtain ⟨n, rfl | rfl⟩ := m.eq_nat_or_neg
    · exact key n
    · rw [zInt_neg, neg_neg]; linear_combination -key n
  have h1 : ((q ^ m : Rˣ) : R) * ((q ^ (-m) : Rˣ) : R) = 1 := by
    rw [← Units.val_mul, ← zpow_add]; simp
  have h2 : (((q ^ 2) ^ m : Rˣ) : R) = ((q ^ m : Rˣ) : R) * ((q ^ m : Rˣ) : R) := by
    rw [← Units.val_mul, ← zpow_add, ← zpow_natCast, ← zpow_mul]
    congr 2; push_cast; ring
  rw [h2]
  linear_combination ((q ^ m : Rˣ) : R) * gen - h1

/-- The scalar `∏_{i < k} (-(q - q⁻¹) q ^ (m + i))` between a `q`-Pochhammer symbol and a product
of quantum integers. -/
def pochWeight (m : ℤ) (k : ℕ) : R :=
  ∏ i ∈ range k, (-((q : R) - ((q⁻¹ : Rˣ) : R)) * ((q ^ (m + i) : Rˣ) : R))

theorem poch_zpow (m : ℤ) (k : ℕ) :
    qPochhammerFinite (((q ^ 2) ^ m : Rˣ) : R) ((q ^ 2 : Rˣ) : R) k =
      pochWeight q m k * ∏ i ∈ range k, zInt (loopOf q) (m + i) := by
  rw [qPochhammerFinite, pochWeight, ← prod_mul_distrib]
  refine prod_congr rfl fun i _ => ?_
  rw [← one_sub_sq_zpow, zpow_add, zpow_natCast, Units.val_mul, Units.val_pow_eq_pow_val _ i]

/-- `[d + 1] ⋯ [d + k] · [d]! = [d + k]!`. -/
theorem prod_rising (δ : R) (d k : ℕ) :
    (∏ i ∈ range k, zInt δ ((d : ℤ) + 1 + i)) * qFact δ d = qFact δ (d + k) := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [prod_range_succ, ← Nat.add_assoc, qFact_succ, ← ih,
      show (d : ℤ) + 1 + k = ((d + k + 1 : ℕ) : ℤ) by push_cast; ring, zInt_natCast]
    ring

/-- `[-N] [-N + 1] ⋯ [-N + k - 1] · [N - k]! = (-1) ^ k [N]!` for `k ≤ N`. -/
theorem prod_falling (δ : R) (N k : ℕ) (h : k ≤ N) :
    (∏ i ∈ range k, zInt δ (-(N : ℤ) + i)) * qFact δ (N - k) = (-1) ^ k * qFact δ N := by
  induction k with
  | zero => simp
  | succ k ih =>
    have ih := ih (by omega)
    rw [show N - k = N - (k + 1) + 1 by omega, qFact_succ] at ih
    rw [prod_range_succ, show -(N : ℤ) + k = -((N - (k + 1) + 1 : ℕ) : ℤ) by omega,
      zInt_neg, zInt_natCast, pow_succ]
    linear_combination -ih

theorem poch_neg_eq_zero (N k : ℕ) (h : N < k) :
    qPochhammerFinite (((q ^ 2) ^ (-(N : ℤ)) : Rˣ) : R) ((q ^ 2 : Rˣ) : R) k = 0 := by
  rw [poch_zpow, prod_eq_zero (i := N) (mem_range.2 h) (by simp), mul_zero]

/-- The balancing condition makes the weights of the four upper and the four lower symbols
agree, up to `p ^ k`. -/
theorem pochWeight_balance {u₀ u₁ u₂ u₃ l₀ l₁ l₂ l₃ : ℤ}
    (h : u₀ + u₁ + u₂ + u₃ + 2 = l₀ + l₁ + l₂ + l₃) (k : ℕ) :
    pochWeight q u₀ k * pochWeight q u₁ k * pochWeight q u₂ k * pochWeight q u₃ k
        * ((q ^ 2 : Rˣ) : R) ^ k =
      pochWeight q l₀ k * pochWeight q l₁ k * pochWeight q l₂ k * pochWeight q l₃ k := by
  have hk : ((q ^ 2 : Rˣ) : R) ^ k = ∏ _i ∈ range k, ((q ^ 2 : Rˣ) : R) := by simp
  simp only [pochWeight, hk, ← prod_mul_distrib]
  refine prod_congr rfl fun i _ => ?_
  have e : (q ^ (u₀ + i) * q ^ (u₁ + i) * q ^ (u₂ + i) * q ^ (u₃ + i) * q ^ 2 : Rˣ) =
      q ^ (l₀ + i) * q ^ (l₁ + i) * q ^ (l₂ + i) * q ^ (l₃ + i) := by
    rw [← zpow_natCast q 2]
    simp only [← zpow_add]
    congr 1; push_cast; linarith
  have e' := congrArg (Units.val) e
  simp only [Units.val_mul] at e'
  linear_combination ((q : R) - ((q⁻¹ : Rˣ) : R)) ^ 4 * e'

/-! ## The identification -/

/-- The upper parameters `p ^ (-n), p ^ (a₀ + 2), p ^ (-x), p ^ (-y)` with `n = b₀ - a₀`,
`x = b₁ - a₀`, `y = b₂ - a₀`. -/
def racahUpper (a : Fin 4 → ℕ) (b : Fin 3 → ℕ) : Fin 4 → R :=
  ![(((q ^ 2) ^ (-((b 0 - a 0 : ℕ) : ℤ)) : Rˣ) : R), (((q ^ 2) ^ (((a 0 + 1 : ℕ) : ℤ) + 1) : Rˣ) : R),
    (((q ^ 2) ^ (-((b 1 - a 0 : ℕ) : ℤ)) : Rˣ) : R), (((q ^ 2) ^ (-((b 2 - a 0 : ℕ) : ℤ)) : Rˣ) : R)]

/-- The lower parameters `p ^ (a₀ - aᵢ + 1)`, `i = 1, 2, 3`. -/
def racahLower (a : Fin 4 → ℕ) : Fin 3 → R :=
  fun i => (((q ^ 2) ^ (((a 0 - a i.succ : ℕ) : ℤ) + 1) : Rˣ) : R)

/-- The factorials of the first Racah term: `∏ᵢ [a₀ - aᵢ]! ∏ⱼ [bⱼ - a₀]!`. -/
def racahHead (δ : R) (a : Fin 4 → ℕ) (b : Fin 3 → ℕ) : R :=
  (∏ i : Fin 3, qFact δ (a 0 - a i.succ)) * ∏ j, qFact δ (b j - a 0)

variable {q}

private theorem term_algebra {T P₀ P₁ P₂ P₃ D₁ D₂ D₃ G₀ G₁ G₂ S₀ S₁ S₂ N₀ N₁ N₂ Pt F ε pk
    u₀ u₁ u₂ u₃ l₀ l₁ l₂ l₃ : R}
    (ht : T * (P₀ * 1 * (P₁ * D₁) * (P₂ * D₂) * (P₃ * D₃) * (S₀ * S₁ * S₂)) = Pt * F)
    (hw : u₀ * u₁ * u₂ * u₃ * pk = l₀ * l₁ * l₂ * l₃)
    (f₀ : G₀ * S₀ = ε * N₀) (f₁ : G₁ * S₁ = ε * N₁) (f₂ : G₂ * S₂ = ε * N₂) (hε : ε * ε = 1) :
    T * (D₁ * D₂ * D₃ * (N₀ * N₁ * N₂)) * (l₀ * P₀ * (l₁ * P₁ * (l₂ * P₂) * (l₃ * P₃))) =
      ε * F * (u₀ * G₀ * (u₁ * Pt) * (u₂ * G₁) * (u₃ * G₂) * pk) := by
  have n₀ : N₀ = ε * (G₀ * S₀) := by linear_combination -ε * f₀ - N₀ * hε
  have n₁ : N₁ = ε * (G₁ * S₁) := by linear_combination -ε * f₁ - N₁ * hε
  have n₂ : N₂ = ε * (G₂ * S₂) := by linear_combination -ε * f₂ - N₂ * hε
  rw [n₀, n₁, n₂]
  linear_combination l₀ * l₁ * l₂ * l₃ * ε ^ 3 * (G₀ * G₁ * G₂) * ht
    - ε * F * (G₀ * G₁ * G₂) * Pt * hw
    + l₀ * l₁ * l₂ * l₃ * ε * (G₀ * G₁ * G₂) * Pt * F * hε

/-- One term of the Racah sum against one term of the series. -/
theorem racahTerm_mul_phiDen {a : Fin 4 → ℕ} {b : Fin 3 → ℕ} (hab : ∑ i, a i = ∑ j, b j)
    (ha : ∀ i, a i ≤ a 0) (k : ℕ) (hb : ∀ j, a 0 + k ≤ b j) :
    racahTerm (loopOf q) a b (a 0 + k) * racahHead (loopOf q) a b *
        phiDen (racahLower q a) ((q ^ 2 : Rˣ) : R) k =
      (-1) ^ k * qFact (loopOf q) (a 0 + 1) *
        ((∏ i, qPochhammerFinite (racahUpper q a b i) ((q ^ 2 : Rˣ) : R) k)
          * ((q ^ 2 : Rˣ) : R) ^ k) := by
  set δ : R := loopOf q with hδ
  have ht := racahTerm_mul_denominators δ hab (s := a 0 + k) (fun i => (ha i).trans (by omega)) hb
  have h1 := ha 1; have h2 := ha 2; have h3 := ha 3
  have k0 := hb 0; have k1 := hb 1; have k2 := hb 2
  simp only [Fin.sum_univ_four, Fin.sum_univ_three] at hab
  have hw := pochWeight_balance q (u₀ := -((b 0 - a 0 : ℕ) : ℤ)) (u₁ := ((a 0 + 1 : ℕ) : ℤ) + 1)
    (u₂ := -((b 1 - a 0 : ℕ) : ℤ)) (u₃ := -((b 2 - a 0 : ℕ) : ℤ)) (l₀ := ((0 : ℕ) : ℤ) + 1)
    (l₁ := ((a 0 - a 1 : ℕ) : ℤ) + 1) (l₂ := ((a 0 - a 2 : ℕ) : ℤ) + 1)
    (l₃ := ((a 0 - a 3 : ℕ) : ℤ) + 1) (by omega) k
  have r0 := prod_rising δ 0 k
  have r1 := prod_rising δ (a 0 - a 1) k
  have r2 := prod_rising δ (a 0 - a 2) k
  have r3 := prod_rising δ (a 0 - a 3) k
  have rt := prod_rising δ (a 0 + 1) k
  have f0 := prod_falling δ (b 0 - a 0) k (by omega)
  have f1 := prod_falling δ (b 1 - a 0) k (by omega)
  have f2 := prod_falling δ (b 2 - a 0) k (by omega)
  have hp : ((q ^ 2 : Rˣ) : R) = (((q ^ 2) ^ (((0 : ℕ) : ℤ) + 1) : Rˣ) : R) := by simp
  have hp' : qPochhammerFinite ((q ^ 2 : Rˣ) : R) ((q ^ 2 : Rˣ) : R) k =
      pochWeight q (((0 : ℕ) : ℤ) + 1) k * ∏ i ∈ range k, zInt δ (((0 : ℕ) : ℤ) + 1 + i) := by
    rw [← poch_zpow, ← hp]
  simp only [racahParts, List.map_append, List.prod_append, List.map_ofFn, List.prod_ofFn,
    Fin.prod_univ_four, Fin.prod_univ_three, Function.comp_apply] at ht
  rw [show a 0 + k - a 0 = 0 + k by omega, show a 0 + k - a 1 = a 0 - a 1 + k by omega,
    show a 0 + k - a 2 = a 0 - a 2 + k by omega, show a 0 + k - a 3 = a 0 - a 3 + k by omega,
    show b 0 - (a 0 + k) = b 0 - a 0 - k by omega, show b 1 - (a 0 + k) = b 1 - a 0 - k by omega,
    show b 2 - (a 0 + k) = b 2 - a 0 - k by omega,
    show a 0 + k + 1 = a 0 + 1 + k by omega, ← r0, ← r1, ← r2, ← r3, ← rt] at ht
  simp only [racahHead, phiDen, racahLower, racahUpper, Fin.prod_univ_four, Fin.prod_univ_three,
    Matrix.cons_val, poch_zpow, hp', ← hδ, Fin.succ_zero_eq_one, Fin.succ_one_eq_two,
    show (2 : Fin 3).succ = 3 from rfl]
  have hz : qFact δ 0 = 1 := qFact_zero δ
  rw [hz] at ht
  exact term_algebra ht hw f0 f1 f2 (by rw [← mul_pow]; simp)

/-- **The Racah sum is a terminating `₄φ₃` series**, cleared, in every commutative ring.  Here
`a 0` is the largest face number (`racahSum_comp_perm` brings any data to this form), and `n` is
at least the smallest of the `b j - a 0`, so that the cut-off drops only zero terms. -/
theorem racahSum_mul_phiDen {a : Fin 4 → ℕ} {b : Fin 3 → ℕ} (hab : ∑ i, a i = ∑ j, b j)
    (ha : ∀ i, a i ≤ a 0) (hb : ∀ j, a 0 ≤ b j) {n : ℕ} (hn : ∃ j, b j ≤ a 0 + n) :
    racahSum (loopOf q) a b * racahHead (loopOf q) a b *
        phiDen (racahLower q a) ((q ^ 2 : Rˣ) : R) n =
      (-1) ^ a 0 * qFact (loopOf q) (a 0 + 1) *
        phiNum (racahUpper q a b) (racahLower q a) ((q ^ 2 : Rˣ) : R) ((q ^ 2 : Rˣ) : R) n := by
  have hlo : racahLo a = a 0 := by
    have h1 := ha 1; have h2 := ha 2; have h3 := ha 3
    simp only [racahLo]; omega
  have hhi : ∀ s, s ≤ racahHi b ↔ ∀ j, s ≤ b j := by
    intro s
    simp [racahHi, Fin.forall_fin_succ]
  have hle : a 0 ≤ racahHi b := (hhi _).2 hb
  have hle' : racahHi b ≤ a 0 + n := by
    obtain ⟨j, hj⟩ := hn
    exact ((hhi _).1 le_rfl j).trans hj
  have hsum : racahSum (loopOf q) a b = ∑ k ∈ range (racahHi b - a 0 + 1),
      (-1) ^ (a 0 + k) * racahTerm (loopOf q) a b (a 0 + k) := by
    rw [racahSum, hlo, show Icc (a 0) (racahHi b) = Ico (a 0) (racahHi b + 1) from rfl,
      sum_Ico_eq_sum_range, show racahHi b + 1 - a 0 = racahHi b - a 0 + 1 by omega]
  have hphi : phiNum (racahUpper q a b) (racahLower q a) ((q ^ 2 : Rˣ) : R) ((q ^ 2 : Rˣ) : R) n =
      ∑ k ∈ range (racahHi b - a 0 + 1),
        (∏ i, qPochhammerFinite (racahUpper q a b i) ((q ^ 2 : Rˣ) : R) k) *
          ((q ^ 2 : Rˣ) : R) ^ k * phiTail (racahLower q a) ((q ^ 2 : Rˣ) : R) k (n - k) := by
    refine (sum_subset (range_subset_range.2 (by omega)) fun k _ hk => ?_).symm
    have hk : ¬ a 0 + k ≤ racahHi b := by rw [mem_range] at hk; omega
    rw [hhi, not_forall] at hk
    obtain ⟨j, hj⟩ := hk
    have hz : ∏ i, qPochhammerFinite (racahUpper q a b i) ((q ^ 2 : Rˣ) : R) k = 0 := by
      have hz := poch_neg_eq_zero q (b j - a 0) k (by have := hb j; omega)
      fin_cases j
      · exact prod_eq_zero (mem_univ 0) hz
      · exact prod_eq_zero (mem_univ 2) hz
      · exact prod_eq_zero (mem_univ 3) hz
    rw [hz, zero_mul, zero_mul]
  rw [hsum, hphi, sum_mul, sum_mul, mul_sum]
  refine sum_congr rfl fun k hk => ?_
  have hk : a 0 + k ≤ racahHi b := by rw [mem_range] at hk; omega
  have h := racahTerm_mul_phiDen (q := q) hab ha k ((hhi _).1 hk)
  have hd := phiDen_add (racahLower q a) ((q ^ 2 : Rˣ) : R) k (n - k)
  rw [show k + (n - k) = n by omega] at hd
  have he : ((-1 : R) ^ k) * (-1) ^ k = 1 := by rw [← mul_pow]; simp
  rw [hd, pow_add]
  linear_combination (-1) ^ a 0 * (-1) ^ k * phiTail (racahLower q a) ((q ^ 2 : Rˣ) : R) k (n - k) * h
    + (-1) ^ a 0 * qFact (loopOf q) (a 0 + 1) *
      ((∏ i, qPochhammerFinite (racahUpper q a b i) ((q ^ 2 : Rˣ) : R) k) *
        ((q ^ 2 : Rˣ) : R) ^ k * phiTail (racahLower q a) ((q ^ 2 : Rˣ) : R) k (n - k)) * he

/-! ## The `q`-Racah polynomial -/

/-- **The `q`-Racah polynomial** `R_n(μ(x); α, β, γ, κ | p)` in base `p`, as the series
`₄φ₃(p ^ (-n), αβ p ^ (n + 1), p ^ (-x), γκ p ^ (x + 1); αp, βκp, γp; p, p)` (Koekoek, Lesky and
Swarttouw, (14.2.1), with their `δ` written `κ`). -/
noncomputable def qRacahPoly (p α β γ κ : Rˣ) (n x : ℕ) : R :=
  phi ![((p ^ (-(n : ℤ)) : Rˣ) : R), ((α * β * p ^ ((n : ℤ) + 1) : Rˣ) : R),
      ((p ^ (-(x : ℤ)) : Rˣ) : R), ((γ * κ * p ^ ((x : ℤ) + 1) : Rˣ) : R)]
    ![((α * p : Rˣ) : R), ((β * κ * p : Rˣ) : R), ((γ * p : Rˣ) : R)] p p n

/-- The denominator of the series is a unit as soon as `1 - q ^ (2 m)` is one for
`1 ≤ m ≤ b₀`. -/
theorem isUnit_phiDen_racahLower {a : Fin 4 → ℕ} {b : Fin 3 → ℕ} (h0 : a 0 ≤ b 0)
    (hu : ∀ m : ℕ, 1 ≤ m → m ≤ b 0 → IsUnit (1 - (q : R) ^ (2 * m))) :
    IsUnit (phiDen (racahLower q a) ((q ^ 2 : Rˣ) : R) (b 0 - a 0)) := by
  have key : ∀ d : ℕ, d ≤ a 0 → IsUnit (qPochhammerFinite
      (((q ^ 2) ^ ((d : ℤ) + 1) : Rˣ) : R) ((q ^ 2 : Rˣ) : R) (b 0 - a 0)) := by
    intro d hd
    refine IsUnit.prod_iff.2 fun i hi => ?_
    have hi := mem_range.1 hi
    have h := hu (d + 1 + i) (by omega) (by omega)
    have e : (((q ^ 2) ^ ((d : ℤ) + 1) : Rˣ) : R) = (q : R) ^ (2 * (d + 1)) := by
      rw [show (d : ℤ) + 1 = ((d + 1 : ℕ) : ℤ) by push_cast; ring, zpow_natCast, ← pow_mul,
        Units.val_pow_eq_pow_val]
    rwa [e, Units.val_pow_eq_pow_val, ← pow_mul, ← pow_add, ← Nat.mul_add]
  refine IsUnit.mul ?_ (IsUnit.prod_iff.2 fun i _ => key _ (Nat.sub_le _ _))
  simpa using key 0 (Nat.zero_le _)

/-- **The Racah sum is a `q`-Racah polynomial** in base `p = q ^ 2`, of degree `n = b₀ - a₀` at
`x = b₁ - a₀`.  The parameters are the powers of `p` with exponents `a₀ - a₁` for `α`,
`a₀ + a₁ + 1 - b₀` for `β`, `a₀ - a₃` for `γ` and `a₀ + a₃ - b₁ - b₂ - 1` for `κ`.  The ring is any
commutative ring in which `1 - q ^ (2 m)` is a unit for `1 ≤ m ≤ b₀`; `racahSum_mul_phiDen` is the
cleared form without this hypothesis. -/
theorem racahSum_eq_qRacahPoly {a : Fin 4 → ℕ} {b : Fin 3 → ℕ} (hab : ∑ i, a i = ∑ j, b j)
    (ha : ∀ i, a i ≤ a 0) (hb : ∀ j, a 0 ≤ b j)
    (hu : ∀ m : ℕ, 1 ≤ m → m ≤ b 0 → IsUnit (1 - (q : R) ^ (2 * m))) :
    racahSum (loopOf q) a b * racahHead (loopOf q) a b =
      (-1) ^ a 0 * qFact (loopOf q) (a 0 + 1) *
        qRacahPoly (q ^ 2) ((q ^ 2) ^ ((a 0 : ℤ) - a 1)) ((q ^ 2) ^ ((a 0 : ℤ) + a 1 + 1 - b 0))
          ((q ^ 2) ^ ((a 0 : ℤ) - a 3)) ((q ^ 2) ^ ((a 0 : ℤ) + a 3 - b 1 - b 2 - 1))
          (b 0 - a 0) (b 1 - a 0) := by
  replace hu := isUnit_phiDen_racahLower (hb 0) hu
  have h := racahSum_mul_phiDen (q := q) hab ha hb (n := b 0 - a 0) ⟨0, by omega⟩
  rw [← phiDen_mul_phi _ _ _ _ _ hu] at h
  have h1 := ha 1; have h2 := ha 2; have h3 := ha 3
  have k0 := hb 0; have k1 := hb 1; have k2 := hb 2
  simp only [Fin.sum_univ_four, Fin.sum_univ_three] at hab
  have hpoly : qRacahPoly (q ^ 2) ((q ^ 2) ^ ((a 0 : ℤ) - a 1))
      ((q ^ 2) ^ ((a 0 : ℤ) + a 1 + 1 - b 0)) ((q ^ 2) ^ ((a 0 : ℤ) - a 3))
      ((q ^ 2) ^ ((a 0 : ℤ) + a 3 - b 1 - b 2 - 1)) (b 0 - a 0) (b 1 - a 0) =
      phi (racahUpper q a b) (racahLower q a) ((q ^ 2 : Rˣ) : R) ((q ^ 2 : Rˣ) : R)
        (b 0 - a 0) := by
    unfold qRacahPoly
    congr 1
    · rw [racahUpper]
      simp only [← zpow_add]
      congr 4 <;> first | omega | (congr 4; omega)
    · funext i
      simp only [racahLower, ← zpow_add, ← zpow_add_one]
      fin_cases i <;> simp only [Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, Matrix.cons_val] <;>
        congr 2 <;> simp <;> omega
  rw [hpoly]
  apply hu.mul_left_cancel
  linear_combination h

end Unit

end MathlibExt.QuantumSixJ
