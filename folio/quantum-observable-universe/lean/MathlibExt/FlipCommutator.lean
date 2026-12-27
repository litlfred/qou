import Mathlib.Data.Matrix.Mul
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.Data.Fintype.Pi
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Abel
import Mathlib.Tactic.Module
import Mathlib.Tactic.NormNum
import Mathlib.Algebra.Order.Ring.Int
import Mathlib.Algebra.Order.BigOperators.Ring.Finset

/-!
# Nested commutators of tensor-position flips at `q = 1`

On `(ℤ²)^{⊗ι}`, with basis the words `s : ι → Fin 2`, the flip `P i j` exchanges tensor
factors `i` and `j`. For a chain of distinct positions `c 0, c 1, …`, the nested ring commutator
`Z = [ … [[P₀, P₁], P₂] …, P_{n+1}]`, `Pₖ = P (c k) (c (k+1))`, has an entry `±1`, satisfies
`Zᵀ = (-1)^(n+1) Z`, and so `tr (Z * Z) = (-1)^(n+1) · Σ Z_{st}²` is a nonzero integer of sign
`(-1)^(n+1)`.
-/

set_option autoImplicit false

namespace MathlibExt.FlipCommutator

open Matrix

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- The words: basis of `(ℤ²)^{⊗ι}`. -/
abbrev S (ι : Type*) := ι → Fin 2

/-- Exchange the letters at positions `i` and `j`. -/
def swapAt (i j : ι) (s : S ι) : S ι := s ∘ Equiv.swap i j

omit [Fintype ι] in
theorem swapAt_swapAt (i j : ι) (s : S ι) : swapAt i j (swapAt i j s) = s := by
  funext k; simp [swapAt]

/-- The flip of tensor factors `i` and `j`, as an integer matrix. -/
def P (i j : ι) : Matrix (S ι) (S ι) ℤ := fun s t => if s = swapAt i j t then 1 else 0

theorem P_transpose (i j : ι) : (P i j)ᵀ = P i j := by
  ext s t
  simp only [transpose_apply, P]
  by_cases h : s = swapAt i j t
  · rw [if_pos h, if_pos (by rw [h, swapAt_swapAt])]
  · rw [if_neg h, if_neg (fun h' => h (by rw [h', swapAt_swapAt]))]

theorem P_mul_P (i j : ι) : P i j * P i j = 1 := by
  ext s t
  simp only [mul_apply, P, mul_ite, mul_one, mul_zero, one_apply]
  rw [Finset.sum_ite_eq' Finset.univ (swapAt i j t) (fun x => if s = swapAt i j x then (1:ℤ) else 0)]
  simp only [Finset.mem_univ, if_true, swapAt_swapAt]

/-- The one-letter word: letter `1` at `j`, letter `0` elsewhere. -/
def oh (j : ι) : S ι := fun i => if i = j then 1 else 0

omit [Fintype ι] in
theorem swapAt_oh (a b j : ι) : swapAt a b (oh j) = oh (Equiv.swap a b j) := by
  funext i
  simp only [swapAt, oh, Function.comp_apply]
  congr 1
  exact propext ⟨fun h => by rw [← h, Equiv.swap_apply_self], fun h => by
    rw [h, Equiv.swap_apply_self]⟩

theorem oh_injective : Function.Injective (oh : ι → S ι) := by
  intro j k h
  have := congrFun h j
  by_contra hne
  simp [oh, hne] at this

/-- The basis vector of the word `oh j`. -/
def E (j : ι) : S ι → ℤ := Pi.single (oh j) 1

theorem P_mulVec_E (a b j : ι) : P a b *ᵥ E j = E (Equiv.swap a b j) := by
  funext s
  simp [Matrix.mulVec, dotProduct, E, Pi.single_apply, P, ← swapAt_oh]

/-! ## The nested commutator along a chain of positions -/

variable (c : ℕ → ι)

/-- `P_k`, the flip of the consecutive chain positions `c k` and `c (k + 1)`. -/
def Pc (k : ℕ) : Matrix (S ι) (S ι) ℤ := P (c k) (c (k + 1))

/-- The nested ring commutator `Y n = [ … [[P₀, P₁], P₂] …, Pₙ]`. -/
def Y : ℕ → Matrix (S ι) (S ι) ℤ
  | 0 => Pc c 0
  | n + 1 => Y n * Pc c (n + 1) - Pc c (n + 1) * Y n

theorem Y_transpose (n : ℕ) : (Y c n)ᵀ = (-1 : ℤ) ^ n • Y c n := by
  induction n with
  | zero => simp [Y, Pc, P_transpose]
  | succ n ih =>
    simp only [Y, transpose_sub, transpose_mul, ih, Pc, P_transpose, smul_mul_assoc,
      mul_smul_comm, pow_succ, mul_neg, mul_one, neg_smul, smul_sub]
    abel

/-- Along a chain of distinct positions, `Y (n + 1)` carries the word with letter `1` at `c 0`
to `±(oh c (n+2) - oh c (n+1))`. -/
theorem Y_mulVec_E (n : ℕ) (hc : ∀ i j, i ≤ n + 2 → j ≤ n + 2 → c i = c j → i = j) :
    Y c (n + 1) *ᵥ E (c 0) = (-1 : ℤ) ^ (n + 1) • (E (c (n + 2)) - E (c (n + 1))) := by
  have ne : ∀ i j, i ≤ n + 2 → j ≤ n + 2 → i ≠ j → c i ≠ c j := fun i j hi hj hij h =>
    hij (hc i j hi hj h)
  induction n with
  | zero =>
    have h01 := ne 0 1 (by omega) (by omega) (by omega)
    have h02 := ne 0 2 (by omega) (by omega) (by omega)
    have h12 := ne 1 2 (by omega) (by omega) (by omega)
    simp only [Y, sub_mulVec, ← mulVec_mulVec, Pc, P_mulVec_E, Equiv.swap_apply_left,
      Equiv.swap_apply_of_ne_of_ne h01 h02, zero_add, pow_one, neg_smul, one_smul, neg_sub]
  | succ m ih =>
    have ih' := ih (fun i j hi hj => hc i j (by omega) (by omega))
      (fun i j hi hj => ne i j (by omega) (by omega))
    have h0a := ne 0 (m + 2) (by omega) (by omega) (by omega)
    have h0b := ne 0 (m + 3) (by omega) (by omega) (by omega)
    have h1a := ne (m + 1) (m + 2) (by omega) (by omega) (by omega)
    have h1b := ne (m + 1) (m + 3) (by omega) (by omega) (by omega)
    rw [Y, sub_mulVec, ← mulVec_mulVec, ← mulVec_mulVec, Pc, P_mulVec_E,
      Equiv.swap_apply_of_ne_of_ne h0a h0b, ih', mulVec_smul, mulVec_sub, P_mulVec_E,
      P_mulVec_E, Equiv.swap_apply_left, Equiv.swap_apply_of_ne_of_ne h1a h1b]
    rw [show m + 1 + 2 = m + 3 by omega, show m + 1 + 1 = m + 2 by omega, pow_succ]
    module

/-- An entry `±1` of `Y (n + 1)`. -/
theorem Y_entry (n : ℕ) (hc : ∀ i j, i ≤ n + 2 → j ≤ n + 2 → c i = c j → i = j) :
    Y c (n + 1) (oh (c (n + 2))) (oh (c 0)) = (-1 : ℤ) ^ (n + 1) := by
  have h := congrFun (Y_mulVec_E c n hc) (oh (c (n + 2)))
  have hne : oh (c (n + 2)) ≠ oh (c (n + 1)) := fun e =>
    absurd (hc _ _ le_rfl (by omega) (oh_injective e)) (by omega)
  simp only [E, mulVec_single, Pi.smul_apply, Pi.sub_apply, Pi.single_apply, if_pos,
    if_neg hne, smul_eq_mul, sub_zero, mul_one] at h
  rw [← h]
  simp

/-- `tr (Y (n+1) * Y (n+1)) = (-1)^(n+1) · Σ Y_{st}²`, with the sum at least `1`. -/
theorem trace_Y_sq (n : ℕ) (hc : ∀ i j, i ≤ n + 2 → j ≤ n + 2 → c i = c j → i = j) :
    ∃ N : ℤ, 1 ≤ N ∧ trace (Y c (n + 1) * Y c (n + 1)) = (-1 : ℤ) ^ (n + 1) * N := by
  refine ⟨∑ s, ∑ t, Y c (n + 1) s t * Y c (n + 1) s t, ?_, ?_⟩
  · have hst : Y c (n + 1) (oh (c (n + 2))) (oh (c 0)) * Y c (n + 1) (oh (c (n + 2))) (oh (c 0)) = 1 := by
      rw [Y_entry c n hc, ← pow_add, ← two_mul, pow_mul]; norm_num
    calc (1 : ℤ) = Y c (n + 1) (oh (c (n + 2))) (oh (c 0)) * Y c (n + 1) (oh (c (n + 2))) (oh (c 0)) := hst.symm
      _ ≤ ∑ t, Y c (n + 1) (oh (c (n + 2))) t * Y c (n + 1) (oh (c (n + 2))) t :=
          Finset.single_le_sum (f := fun t => Y c (n + 1) (oh (c (n + 2))) t * Y c (n + 1) (oh (c (n + 2))) t)
            (fun t _ => mul_self_nonneg _) (Finset.mem_univ _)
      _ ≤ ∑ s, ∑ t, Y c (n + 1) s t * Y c (n + 1) s t :=
          Finset.single_le_sum (f := fun s => ∑ t, Y c (n + 1) s t * Y c (n + 1) s t)
            (fun s _ => Finset.sum_nonneg fun t _ => mul_self_nonneg _) (Finset.mem_univ _)
  · have hT : Y c (n + 1) = (-1 : ℤ) ^ (n + 1) • (Y c (n + 1))ᵀ := by
      rw [Y_transpose, smul_smul, ← pow_add, ← two_mul, pow_mul]; norm_num
    conv_lhs => arg 1; arg 2; rw [hT]
    rw [mul_smul_comm, trace_smul, smul_eq_mul]
    congr 1

/-- The leading coefficient at `q = 1`: `2 (tr (Y P Y P) - tr (Y Y P P)) = tr (Y' Y')`. -/
theorem two_lead (n : ℕ) :
    2 * (trace (Y c n * Pc c (n + 1) * Y c n * Pc c (n + 1)) -
      trace (Y c n * Y c n * Pc c (n + 1) * Pc c (n + 1))) =
      trace (Y c (n + 1) * Y c (n + 1)) := by
  set A := Y c n
  set Q := Pc c (n + 1)
  have hQ : Q * Q = 1 := P_mul_P _ _
  have e1 : trace (Q * A * Q * A) = trace (A * Q * A * Q) := by
    rw [show Q * A * Q * A = Q * (A * Q * A) by simp only [mul_assoc], trace_mul_comm]
  have e2 : trace (A * Q * Q * A) = trace (A * A * Q * Q) := by
    rw [trace_mul_comm (A * Q * Q) A]; simp only [mul_assoc]
  have e3 : trace (Q * A * A * Q) = trace (A * A * Q * Q) := by
    rw [show Q * A * A * Q = Q * (A * A * Q) by simp only [mul_assoc], trace_mul_comm]
  simp only [Y, sub_mul, mul_sub, trace_sub, ← mul_assoc]
  rw [e1, e2, e3]; ring

end MathlibExt.FlipCommutator
