import MathlibExt.PimsnerPopa.Expectation
import MathlibExt.PimsnerPopa.OrderedRing
import Mathlib.Algebra.Module.LinearMap.Defs
import Mathlib.Algebra.Module.Pi

/-!
# The Pimsner–Popa inequality for finite-dimensional inclusions with a trace

Let `N = ⊕_k M_{n_k} ⊂ M = ⊕_l M_{d_l}` with embedding matrix `a`, a trace on `M` with weights
`t_l > 0`, its restriction with weights `s_k > 0`, and `E : M → N` the trace-preserving conditional
expectation (`MathlibExt.PimsnerPopa.condExp`). Pimsner and Popa (Theorem 6.1) show that
`E(Z) ⪰ λ Z` for every `Z ⪰ 0`, with `λ⁻¹ = max_l Σ_k min(a_kl, n_k) s_k / t_l`, and that no larger
`λ` works. The inequality is **`condExp_ge_smul`** here; that the constant is the best one is
`le_of_condExp_ge` in `MathlibExt.PimsnerPopa.BestConstant`.

Both hold over every ordered commutative ring: no square root, division or limit is used. The
weights `t_l / s_k` of `E` enter as elements `w k l` with `s_k w_kl = t_l`.

## Why it holds

It is enough to take `Z = ξ ξᵀ` with `ξ` in one block `l`, and to test against a vector `y`. Split
`ξ` and `y` into their parts in the blocks `k`; each part is an array, `X_k` and `Y_k`, with
`a_kl` rows (the copies) and `n_k` columns. Then `⟨ξ, y⟩ = Σ_k tr(X_k Y_kᵀ)`, and
`⟨y, E(Z) y⟩ ≥ Σ_k w_kl ‖X_k Y_kᵀ‖²`, because `E` averages the copies and the other blocks
only add squares.

1. `tr(X_k Y_kᵀ)² ≤ min(a_kl, n_k) ‖X_k Y_kᵀ‖²` (`sq_trace_pairing_le`). The trace is a sum of
   `a_kl` diagonal entries, which gives the bound with `a_kl`. It is also a sum over the `n_k` columns, and
   after making the columns of `X_k` orthogonal the squares of the `n_k` terms add up to at most
   `‖X_k Y_kᵀ‖²`, which gives the bound with `n_k`. This is where the minimum comes from.
2. Cauchy–Schwarz over `k` with the weights `min(a_kl, n_k) s_k` gives
   `λ ⟨ξ, y⟩² ≤ ⟨y, E(Z) y⟩` (`column_le`, `rankOne_le`).
3. A positive semidefinite `Z` is a sum of such squares (`kernel_factor`).

-- Ref: [pimsner-popa-1986] Theorem 6.1
-/

namespace MathlibExt.PimsnerPopa

open Finset

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **`tr(X Yᵀ)² ≤ min(a, n) · ‖X Yᵀ‖²`** for `a × n` arrays. -/
theorem sq_trace_pairing_le (a n : ℕ) (X Y : Fin a → Fin n → R) :
    (∑ j, ∑ x, X j x * Y j x) ^ 2
      ≤ (min a n : ℕ) * ∑ j, ∑ i, (∑ x, X j x * Y i x) ^ 2 := by
  rcases le_total a n with han | han
  · rw [min_eq_left han]
    refine (sq_sum_le_card_mul_sum_sq (s := univ)).trans ?_
    rw [card_univ, Fintype.card_fin]
    refine mul_le_mul_of_nonneg_left (sum_le_sum fun j _ => ?_) (Nat.cast_nonneg _)
    exact single_le_sum (f := fun i => (∑ x, X j x * Y i x) ^ 2) (fun i _ => sq_nonneg _)
      (mem_univ j)
  · rw [min_eq_right han]
    obtain ⟨c, X', Y', hc, h1, h2, -⟩ := orthogonalise n (fun x j => X j x) fun x i => Y i x
    have hl : c * ∑ j, ∑ x, X j x * Y j x = ∑ x, ∑ j, X' x j * Y' x j := by
      rw [mul_sum, sum_comm (s := (univ : Finset (Fin n)))]
      exact sum_congr rfl fun j _ => h1 j j
    have hr : c ^ 2 * ∑ j, ∑ i, (∑ x, X j x * Y i x) ^ 2
        = ∑ x, (∑ j, X' x j ^ 2) * ∑ i, Y' x i ^ 2 := by
      calc c ^ 2 * ∑ j, ∑ i, (∑ x, X j x * Y i x) ^ 2
          = ∑ j, ∑ i, ∑ x, ∑ x', (X' x j * X' x' j) * (Y' x i * Y' x' i) := by
            simp only [mul_sum]
            refine sum_congr rfl fun j _ => sum_congr rfl fun i _ => ?_
            rw [← mul_pow, h1 j i, sq, sum_mul_sum]
            exact sum_congr rfl fun x _ => sum_congr rfl fun x' _ => by ring
        _ = ∑ x, ∑ x', (∑ j, X' x j * X' x' j) * ∑ i, Y' x i * Y' x' i := by
            simp only [sum_mul_sum]
            rw [sum_congr rfl fun j _ => sum_comm, sum_comm]
            refine sum_congr rfl fun x _ => ?_
            rw [sum_congr rfl fun j _ => sum_comm, sum_comm]
        _ = _ := by
            refine sum_congr rfl fun x _ => ?_
            rw [Fintype.sum_eq_single x fun x' hx => by rw [h2 x x' (Ne.symm hx), zero_mul]]
            simp only [sq]
    have hfin : c ^ 2 * (∑ j, ∑ x, X j x * Y j x) ^ 2
        ≤ c ^ 2 * ((n : R) * ∑ j, ∑ i, (∑ x, X j x * Y i x) ^ 2) := by
      calc c ^ 2 * (∑ j, ∑ x, X j x * Y j x) ^ 2 = (∑ x, ∑ j, X' x j * Y' x j) ^ 2 := by
            rw [← mul_pow, hl]
        _ ≤ (n : R) * ∑ x, (∑ j, X' x j * Y' x j) ^ 2 := by
            simpa using sq_sum_le_card_mul_sum_sq (s := (univ : Finset (Fin n)))
              (f := fun x => ∑ j, X' x j * Y' x j)
        _ ≤ (n : R) * ∑ x, (∑ j, X' x j ^ 2) * ∑ i, Y' x i ^ 2 :=
            mul_le_mul_of_nonneg_left (sum_le_sum fun x _ => sum_mul_sq_le_sq_mul_sq _ _ _)
              (Nat.cast_nonneg _)
        _ = _ := by rw [← hr]; ring
    exact le_of_mul_le_mul_left hfin (pow_pos hc 2)

variable {L K : Type*} [Fintype L] [Fintype K]

/-- Cauchy–Schwarz with the trace weights, in one block of the large algebra: if `P_k² ≤ m_k G_k`,
`s_k w_k = t` and `λ Σ_k m_k s_k ≤ t`, then `λ (Σ_k P_k)² ≤ Σ_k w_k G_k`. -/
theorem column_le {lam t : R} {s w : K → R} (m : K → R) (ht : 0 < t) (hs : ∀ k, 0 < s k)
    (hw : ∀ k, s k * w k = t) (hm : ∀ k, 0 ≤ m k) (hlam : 0 ≤ lam)
    (h : lam * ∑ k, m k * s k ≤ t) (P G : K → R) (hG : ∀ k, 0 ≤ G k)
    (hP : ∀ k, P k ^ 2 ≤ m k * G k) :
    lam * (∑ k, P k) ^ 2 ≤ ∑ k, w k * G k := by
  have hw0 : ∀ k, 0 ≤ w k := fun k =>
    nonneg_of_mul_nonneg_right (a := s k) (by rw [hw k]; exact ht.le) (hs k)
  have h0 : 0 ≤ ∑ k, w k * G k := sum_nonneg fun k _ => mul_nonneg (hw0 k) (hG k)
  have h1 : (∑ k, t * P k) ^ 2 ≤ (∑ k, m k * s k) * ∑ k, t * (w k * G k) :=
    sq_sum_le_sum_mul_sum _ _ _ (fun k => mul_nonneg (hm k) (hs k).le)
      (fun k => mul_nonneg ht.le (mul_nonneg (hw0 k) (hG k))) fun k => by
        calc (t * P k) ^ 2 = t ^ 2 * P k ^ 2 := by ring
          _ ≤ t ^ 2 * (m k * G k) := mul_le_mul_of_nonneg_left (hP k) (sq_nonneg _)
          _ = _ := by linear_combination (-(t * m k * G k)) * hw k
  rw [← mul_sum, ← mul_sum] at h1
  refine le_of_mul_le_mul_left (a := t ^ 2) ?_ (pow_pos ht 2)
  calc t ^ 2 * (lam * (∑ k, P k) ^ 2) = lam * (t * ∑ k, P k) ^ 2 := by ring
    _ ≤ lam * ((∑ k, m k * s k) * (t * ∑ k, w k * G k)) := mul_le_mul_of_nonneg_left h1 hlam
    _ = (lam * ∑ k, m k * s k) * (t * ∑ k, w k * G k) := by ring
    _ ≤ t * (t * ∑ k, w k * G k) := mul_le_mul_of_nonneg_right h (mul_nonneg ht.le h0)
    _ = _ := by ring

variable [DecidableEq L] [DecidableEq K] {a : K → L → ℕ} {n : K → ℕ}

/-- The inequality for the block-diagonal part of `ξ ξᵀ`. -/
theorem rankOne_le {lam : R} {t : L → R} {s : K → R} {w : K → L → R} (ht : ∀ l, 0 < t l)
    (hs : ∀ k, 0 < s k) (hw : ∀ k l, s k * w k l = t l) (hlam : 0 ≤ lam)
    (h : ∀ l, lam * ∑ k, ((min (a k l) (n k) : ℕ) : R) * s k ≤ t l) (ξ y : Idx a n → R) :
    lam * ∑ p, ∑ q, y p * y q * (if p.big = q.big then ξ p * ξ q else 0)
      ≤ ∑ p, ∑ q, y p * y q * condExp w (fun p q => ξ p * ξ q) p q := by
  have hw0 : ∀ k l, 0 ≤ w k l := fun k l =>
    nonneg_of_mul_nonneg_right (a := s k) (by rw [hw k l]; exact (ht l).le) (hs k)
  have hL : ∑ p, ∑ q, y p * y q * (if p.big = q.big then ξ p * ξ q else 0)
      = ∑ l, (∑ k, ∑ i : Fin (a k l), ∑ x, ξ ⟨k, ⟨l, i⟩, x⟩ * y ⟨k, ⟨l, i⟩, x⟩) ^ 2 := by
    have h1 : ∀ l, ∑ k, ∑ i : Fin (a k l), ∑ x, ξ ⟨k, ⟨l, i⟩, x⟩ * y ⟨k, ⟨l, i⟩, x⟩
        = ∑ p : Idx a n, if p.big = l then ξ p * y p else 0 := fun l => by
      rw [sum_big _ l fun p hp => if_neg hp]
      simp [Idx.big]
    simp only [h1, sq, sum_mul_sum]
    rw [sum_comm (s := (univ : Finset L))]
    refine sum_congr rfl fun p _ => ?_
    rw [sum_comm (s := (univ : Finset L))]
    refine sum_congr rfl fun q _ => ?_
    rw [Fintype.sum_eq_single p.big fun l hl => by rw [if_neg (Ne.symm hl), zero_mul]]
    by_cases hpq : q.big = p.big
    · simp only [hpq, if_true]; ring
    · simp [hpq, Ne.symm hpq]
  rw [hL, quadForm_condExp, mul_sum]
  have hcol : ∀ l, lam * (∑ k, ∑ i : Fin (a k l), ∑ x,
        ξ ⟨k, ⟨l, i⟩, x⟩ * y ⟨k, ⟨l, i⟩, x⟩) ^ 2
      ≤ ∑ k, w k l * ∑ j : Fin (a k l), ∑ i : Fin (a k l),
          (∑ x, ξ ⟨k, ⟨l, j⟩, x⟩ * y ⟨k, ⟨l, i⟩, x⟩) ^ 2 := fun l =>
    column_le (fun k => ((min (a k l) (n k) : ℕ) : R)) (ht l) hs (fun k => hw k l)
      (fun k => Nat.cast_nonneg _) hlam (h l) _ _
      (fun k => sum_nonneg fun _ _ => sum_nonneg fun _ _ => sq_nonneg _) fun k =>
        sq_trace_pairing_le (a k l) (n k) (fun j x => ξ ⟨k, ⟨l, j⟩, x⟩)
          (fun i x => y ⟨k, ⟨l, i⟩, x⟩)
  refine (sum_le_sum fun l _ => hcol l).trans ?_
  rw [sum_comm]
  refine sum_le_sum fun k _ => ?_
  rw [Fintype.sum_sigma]
  refine sum_le_sum fun l _ => ?_
  rw [sum_comm, mul_sum]
  refine sum_le_sum fun i _ => ?_
  rw [Fintype.sum_sigma, mul_sum]
  exact single_le_sum (f := fun l' => ∑ j : Fin (a k l'),
      w k l' * (∑ x, ξ ⟨k, ⟨l', j⟩, x⟩ * y ⟨k, ⟨l, i⟩, x⟩) ^ 2)
    (fun l' _ => sum_nonneg fun j _ => mul_nonneg (hw0 k l') (sq_nonneg _)) (mem_univ l)

/-- The large algebra `⊕_l M_{d_l}`: kernels that are zero between different blocks `l`. -/
def bigAlgebra (R : Type*) [Zero R] (a : K → L → ℕ) (n : K → ℕ) : Set (Idx a n → Idx a n → R) :=
  {Z | ∀ p q, p.big ≠ q.big → Z p q = 0}

omit [LinearOrder R] [IsStrictOrderedRing R] in
/-- The conditional expectation as a linear map. -/
def condExpL (w : K → L → R) : (Idx a n → Idx a n → R) →ₗ[R] (Idx a n → Idx a n → R) where
  toFun Z := condExp w Z
  map_add' Y Z := by
    funext p q
    simp only [condExp, incl, partialTrace, Pi.add_apply, mul_add, sum_add_distrib]
  map_smul' c Z := by
    funext p q
    simp only [condExp, incl, partialTrace, Pi.smul_apply, smul_eq_mul, RingHom.id_apply, mul_sum]
    refine sum_congr rfl fun k _ => sum_congr rfl fun u _ => sum_congr rfl fun x _ =>
      sum_congr rfl fun x' _ => sum_congr rfl fun v _ => by ring

/-- **Pimsner–Popa, Theorem 6.1, the inequality**: for `Z ⪰ 0` in the large algebra,
`E(Z) ⪰ λ Z` whenever `λ Σ_k min(a_kl, n_k) s_k ≤ t_l` for every block `l`, that is, for every
`λ ≤ (max_l Σ_k min(a_kl, n_k) s_k / t_l)⁻¹`. Both `⪰` are written out: `E(Z) − λ Z` is symmetric
and its quadratic form is nonnegative.

-- Ref: [pimsner-popa-1986] Theorem 6.1 -/
theorem condExp_ge_smul {lam : R} {t : L → R} {s : K → R} {w : K → L → R} (ht : ∀ l, 0 < t l)
    (hs : ∀ k, 0 < s k) (hw : ∀ k l, s k * w k l = t l) (hlam : 0 ≤ lam)
    (h : ∀ l, lam * ∑ k, ((min (a k l) (n k) : ℕ) : R) * s k ≤ t l)
    {Z : Idx a n → Idx a n → R} (hZ : Z ∈ bigAlgebra R a n) (hsym : ∀ p q, Z q p = Z p q)
    (hpos : ∀ y : Idx a n → R, 0 ≤ ∑ p, ∑ q, y p * y q * Z p q) :
    (∀ p q, condExpL w Z q p - lam * Z q p = condExpL w Z p q - lam * Z p q) ∧
    ∀ y : Idx a n → R, 0 ≤ ∑ p, ∑ q, y p * y q * (condExpL w Z p q - lam * Z p q) := by
  refine ⟨fun p q => ?_, fun y => ?_⟩
  · rw [hsym p q]
    congr 1
    simp only [condExpL, LinearMap.coe_mk, AddHom.coe_mk, condExp, incl]
    refine sum_congr rfl fun k _ => sum_congr rfl fun u _ => ?_
    rw [sum_comm]
    refine sum_congr rfl fun x _ => sum_congr rfl fun x' _ => ?_
    have : partialTrace w Z k x' x = partialTrace w Z k x x' :=
      sum_congr rfl fun v _ => by rw [hsym]
    rw [this]; ring
  · obtain ⟨m, c, d, B, hc, hd, hB⟩ := kernel_factor univ Z hsym hpos fun p q hp =>
      absurd (mem_univ p) hp
    -- `c Z` is the sum of the pinched squares `d_i B_i B_iᵀ`
    have hB' : ∀ p q, c * Z p q = ∑ i, d i * (if p.big = q.big then B i p * B i q else 0) :=
      fun p q => by
        by_cases hpq : p.big = q.big
        · simp only [if_pos hpq, hB]
        · simp only [if_neg hpq, hZ p q hpq, mul_zero, sum_const_zero]
    have hE : c • condExpL w Z = ∑ i, d i • condExpL w (fun p q => B i p * B i q) := by
      rw [← map_smul, show c • Z = ∑ i, d i • (fun p q => B i p * B i q) by
        funext p q; simpa [Finset.sum_apply] using hB p q, map_sum]
      simp only [map_smul]
    have hE' : ∀ p q, c * condExpL w Z p q
        = ∑ i, d i * condExp w (fun p q => B i p * B i q) p q := fun p q => by
      have := congrFun (congrFun hE p) q
      simpa [Finset.sum_apply, condExpL] using this
    refine nonneg_of_mul_nonneg_right (a := c) ?_ hc
    have e : c * ∑ p, ∑ q, y p * y q * (condExpL w Z p q - lam * Z p q)
        = ∑ i, d i * (∑ p, ∑ q, y p * y q * condExp w (fun p q => B i p * B i q) p q
          - lam * ∑ p, ∑ q, y p * y q * (if p.big = q.big then B i p * B i q else 0)) := by
      have e1 : ∀ p q, c * (y p * y q * (condExpL w Z p q - lam * Z p q))
          = ∑ i, d i * (y p * y q * condExp w (fun p q => B i p * B i q) p q
            - lam * (y p * y q * (if p.big = q.big then B i p * B i q else 0))) := fun p q => by
        have h1 := hE' p q
        have h2 := hB' p q
        calc c * (y p * y q * (condExpL w Z p q - lam * Z p q))
            = y p * y q * (c * condExpL w Z p q) - lam * (y p * y q) * (c * Z p q) := by ring
          _ = _ := by
              rw [h1, h2, mul_sum, mul_sum, ← sum_sub_distrib]
              exact sum_congr rfl fun i _ => by ring
      simp only [mul_sum, e1]
      rw [sum_congr rfl fun p _ => sum_comm, sum_comm]
      refine sum_congr rfl fun i _ => ?_
      simp only [← mul_sum, sum_sub_distrib]
    rw [e]
    exact sum_nonneg fun i _ => mul_nonneg (hd i)
      (sub_nonneg.2 (rankOne_le ht hs hw hlam h (B i) y))

end MathlibExt.PimsnerPopa
