import MathlibExt.PimsnerPopa.Expectation
import QOU.Transcendental.MathlibExt.PimsnerPopa.TracePairing
import QOU.Transcendental.MathlibExt.PimsnerPopa.ColumnLe

/-!
# The Pimsner–Popa inequality for quadratic forms

Part of the proof of the Pimsner–Popa inequality; overview in
`QOU.Transcendental.MathlibExt.PimsnerPopa`.

Archimedean step: T3 `quadForm_le`
-/

namespace MathlibExt.PimsnerPopa

open Finset

variable {L K : Type*} [Fintype L] [Fintype K] [DecidableEq L] [DecidableEq K]
  {a : K → L → ℕ} {n : K → ℕ}

/-- **`λ ⟨y, Z y⟩ ≤ ⟨y, E(Z) y⟩`** for `Z = Σ_c B_c B_cᵀ` block-diagonal over the large algebra,
when `λ Σ_k min(a_kl, n_k) s_k ≤ t_l` for every block `l`. -/
theorem quadForm_le {lam : ℝ} {t : L → ℝ} {s : K → ℝ} (ht : ∀ l, 0 < t l) (hs : ∀ k, 0 < s k)
    (hlam : 0 ≤ lam)
    (h : ∀ l, lam * ∑ k, ((min (a k l) (n k) : ℕ) : ℝ) * s k ≤ t l)
    {C : Type*} [Fintype C] (B : C → Idx a n → ℝ) (Z : Idx a n → Idx a n → ℝ)
    (hZ : ∀ p q, Z p q = ∑ c, B c p * B c q) (hblock : ∀ p q, p.big ≠ q.big → Z p q = 0)
    (y : Idx a n → ℝ) :
    lam * ∑ p, ∑ q, y p * y q * Z p q
      ≤ ∑ p, ∑ q, y p * y q * condExp (fun k l => t l / s k) Z p q := by
  -- the left side splits over the blocks of the large algebra
  have hL : ∑ p, ∑ q, y p * y q * Z p q
      = ∑ l, ∑ c, (∑ k, ∑ i : Fin (a k l), ∑ x, B c ⟨k, ⟨l, i⟩, x⟩ * y ⟨k, ⟨l, i⟩, x⟩) ^ 2 := by
    have h1 : ∀ l c, ∑ k, ∑ i : Fin (a k l), ∑ x, B c ⟨k, ⟨l, i⟩, x⟩ * y ⟨k, ⟨l, i⟩, x⟩
        = ∑ p : Idx a n, if p.big = l then B c p * y p else 0 := fun l c => by
      rw [sum_big _ l fun p hp => if_neg hp]
      simp [Idx.big]
    simp only [h1, sq, sum_mul_sum]
    have h2 : ∀ p q : Idx a n, y p * y q * Z p q = ∑ l, ∑ c,
        (if p.big = l then B c p * y p else 0) * (if q.big = l then B c q * y q else 0) :=
      fun p q => by
        rw [Fintype.sum_eq_single p.big fun l hl => sum_eq_zero fun c _ => by
          rw [if_neg (Ne.symm hl), zero_mul]]
        by_cases hpq : q.big = p.big
        · simp only [if_true, hpq, hZ, mul_sum]
          exact sum_congr rfl fun c _ => by ring
        · simp [hpq, hblock p q (Ne.symm hpq)]
    simp only [h2]
    rw [sum_congr rfl fun p _ => sum_comm, sum_comm]
    refine sum_congr rfl fun l _ => ?_
    rw [sum_congr rfl fun p _ => sum_comm, sum_comm]
  -- the right side is a sum of squares
  have hR : ∑ p, ∑ q, y p * y q * condExp (fun k l => t l / s k) Z p q
      = ∑ c, ∑ k, ∑ u : Σ l : L, Fin (a k l), ∑ v : Σ l : L, Fin (a k l),
          t v.1 / s k * (∑ x, B c ⟨k, v, x⟩ * y ⟨k, u, x⟩) ^ 2 := by
    rw [condExp, sum_incl _ (fun p q : Idx a n => y p * y q), sum_comm (s := (univ : Finset C))]
    refine sum_congr rfl fun k _ => ?_
    rw [sum_comm (s := (univ : Finset C))]
    refine sum_congr rfl fun u _ => ?_
    rw [sum_comm (s := (univ : Finset C))]
    simp only [partialTrace, hZ, sq, sum_mul_sum]
    simp only [mul_sum]
    rw [sum_congr rfl fun x _ => sum_comm, sum_comm]
    refine sum_congr rfl fun v _ => ?_
    rw [sum_congr rfl fun x _ => sum_comm, sum_comm]
    exact sum_congr rfl fun c _ => sum_congr rfl fun x _ => sum_congr rfl fun x' _ => by ring
  rw [hL, hR, sum_comm, mul_sum]
  refine sum_le_sum fun c _ => ?_
  -- one block and one column at a time
  have hcol : ∀ l, lam * (∑ k, ∑ i : Fin (a k l), ∑ x,
        B c ⟨k, ⟨l, i⟩, x⟩ * y ⟨k, ⟨l, i⟩, x⟩) ^ 2
      ≤ ∑ k, t l / s k * ∑ j : Fin (a k l), ∑ i : Fin (a k l),
          (∑ x, B c ⟨k, ⟨l, j⟩, x⟩ * y ⟨k, ⟨l, i⟩, x⟩) ^ 2 := fun l =>
    column_le (fun k => ((min (a k l) (n k) : ℕ) : ℝ)) hs (fun k => Nat.cast_nonneg _) hlam (h l)
      _ _ (fun k => by positivity) fun k =>
        sq_trace_pairing_le (a k l) (n k) (fun j x => B c ⟨k, ⟨l, j⟩, x⟩)
          (fun i x => y ⟨k, ⟨l, i⟩, x⟩)
  rw [mul_sum]
  refine (sum_le_sum fun l _ => hcol l).trans ?_
  rw [sum_comm]
  refine sum_le_sum fun k _ => ?_
  rw [Fintype.sum_sigma]
  refine sum_le_sum fun l _ => ?_
  rw [sum_comm, mul_sum]
  refine sum_le_sum fun i _ => ?_
  rw [Fintype.sum_sigma, mul_sum]
  exact single_le_sum (f := fun l' => ∑ j : Fin (a k l'),
      t l' / s k * (∑ x, B c ⟨k, ⟨l', j⟩, x⟩ * y ⟨k, ⟨l, i⟩, x⟩) ^ 2)
    (fun l' _ => sum_nonneg fun j _ => mul_nonneg (div_nonneg (ht l').le (hs k).le) (sq_nonneg _))
    (mem_univ l)

end MathlibExt.PimsnerPopa
