import P6.C_Pin0_0
import P6.C_Pin0_1
import P6.C_Pin0_2
import P6.C_Pin0_3
import P6.C_Pin0_4
import P6.C_Pin0_5
import P6.C_Pin0_6
import P6.C_Pin0_7
import P6.C_Col0
import P6.C_Pin1_0
import P6.C_Pin1_1
import P6.C_Pin1_2
import P6.C_Pin1_3
import P6.C_Pin1_4
import P6.C_Pin1_5
import P6.C_Pin1_6
import P6.C_Pin1_7
import P6.C_Col1
import P6.C_Pin2_0
import P6.C_Pin2_1
import P6.C_Pin2_2
import P6.C_Pin2_3
import P6.C_Pin2_4
import P6.C_Pin2_5
import P6.C_Pin2_6
import P6.C_Pin2_7
import P6.C_Col2
import P6.C_Pin3_0
import P6.C_Pin3_1
import P6.C_Pin3_2
import P6.C_Pin3_3
import P6.C_Pin3_4
import P6.C_Pin3_5
import P6.C_Pin3_6
import P6.C_Pin3_7
import P6.C_Col3
import P6.C_Pin4_0
import P6.C_Pin4_1
import P6.C_Pin4_2
import P6.C_Pin4_3
import P6.C_Pin4_4
import P6.C_Pin4_5
import P6.C_Pin4_6
import P6.C_Pin4_7
import P6.C_Col4
import P6.C_M34
import P6.C_MQ0
import P6.C_MQ1
import P6.C_MQ2
import P6.C_MQ3
import P6.C_MQ4
import P6.C_MQ5
import P6.C_MQ6
import P6.C_MQ7
import P6.C_MQ8
import P6.C_MQ9
import P6.C_MQ10
import P6.C_MQ11
import P6.C_MQ12
import P6.C_MQ13
import P6.C_MQ14
import P6.C_MQ15
import P6.C_MQ16
import P6.C_MQ17
import P6.C_MQ18
import P6.C_MQ19
import P6.C_MQ20
import P6.C_MQ21
import P6.C_MQ22
import P6.C_MQ23
import P6.C_MQ24
import P6.C_MQ25
import P6.C_MQ26
import P6.C_MQ27
import P6.C_M345
import P6.C_Fin
import Mathlib.Tactic

/-!
# The degree-6 pentagon of the natural rational associator, assembled

Each `C_*` module proves one finite identity of normal forms by `decide +kernel`.
This module adds them up, using only that evaluation `ev` is additive and that the
truncated product `mulN 7` and collection `norm` are sound (`ev_mulN`, `ev_norm`).
-/
open QOU.BraidsAndKnots.RationalAssociator.U4NF
namespace P6

theorem sum_chunks {α M : Type*} [AddCommMonoid M] (f : List α → M) (hnil : f [] = 0)
    (happ : ∀ a b, f (a ++ b) = f a + f b) (n K : ℕ) (l : List α) (hl : l.length ≤ n * K) :
    f l = ∑ k ∈ Finset.range K, f (chunk n k l) := by
  have step : ∀ k, f (l.drop (n * k)) = f (chunk n k l) + f (l.drop (n * (k + 1))) := by
    intro k
    rw [chunk, ← happ, Nat.mul_succ, ← List.drop_drop, List.take_append_drop]
  have key : ∀ K', f l = (∑ k ∈ Finset.range K', f (chunk n k l)) + f (l.drop (n * K')) := by
    intro K'
    induction K' with
    | zero => simp
    | succ K' ih => rw [ih, step, Finset.sum_range_succ, add_assoc]
  rw [key K, List.drop_eq_nil_of_le hl, hnil, add_zero]

theorem decP_append (a b : List (ℤ × ℕ)) : decP (a ++ b) = decP a ++ decP b := by
  induction a with
  | nil => rfl
  | cons x a ih => obtain ⟨c, n⟩ := x; simp [decP, ih]

theorem evalPoly_append (N : ℕ) (px py : Poly) (a b : List (ℤ × String)) :
    evalPoly N px py (a ++ b) = evalPoly N px py a ++ evalPoly N px py b := by
  induction a with
  | nil => rfl
  | cons x a ih => obtain ⟨c, s⟩ := x; simp [evalPoly, ih]

section
variable {R : Type*} [Ring R] {A T : Fin 3 → R}
  (hT : ∀ g i, T g * A i - A i * T g = evW A (dLetter g i))
  (hc : ∀ g, g ≠ 2 → Commute (T 2) (T g))
  (hz : ∀ m₁ m₂ : Mono, 7 ≤ degM m₁ + degM m₂ → evM A T m₁ * evM A T m₂ = 0)

theorem ev_decP_append (a b : List (ℤ × ℕ)) :
    ev A T (decP (a ++ b)) = ev A T (decP a) + ev A T (decP b) := by
  rw [decP_append, ev_append]

include hc in
theorem phi_eq (px py : Poly) (F0 F1 F2 F3 F4 F5 F6 F7 E : List (ℤ × ℕ))
    (p0 : norm (evalPoly 7 px py (chunk 10 0 Lall)) = decP F0)
    (p1 : norm (evalPoly 7 px py (chunk 10 1 Lall)) = decP F1)
    (p2 : norm (evalPoly 7 px py (chunk 10 2 Lall)) = decP F2)
    (p3 : norm (evalPoly 7 px py (chunk 10 3 Lall)) = decP F3)
    (p4 : norm (evalPoly 7 px py (chunk 10 4 Lall)) = decP F4)
    (p5 : norm (evalPoly 7 px py (chunk 10 5 Lall)) = decP F5)
    (p6 : norm (evalPoly 7 px py (chunk 10 6 Lall)) = decP F6)
    (p7 : norm (evalPoly 7 px py (chunk 10 7 Lall)) = decP F7)
    (hcol : norm (decP (F0 ++ F1 ++ F2 ++ F3 ++ F4 ++ F5 ++ F6 ++ F7)) = decP E) :
    ev A T (evalPoly 7 px py Lall) = ev A T (decP E) := by
  have hl : Lall.length ≤ 10 * 8 := Nat.le_of_ble_eq_true (by decide +kernel)
  rw [sum_chunks (fun L => ev A T (evalPoly 7 px py L)) (by simp [evalPoly, ev])
    (fun a b => by simp only [evalPoly_append, ev_append]) 10 8 Lall hl]
  simp only [Finset.sum_range_succ, Finset.sum_range_zero, zero_add]
  rw [← ev_norm hc (evalPoly 7 px py (chunk 10 0 Lall)), ← ev_norm hc (evalPoly 7 px py (chunk 10 1 Lall)),
    ← ev_norm hc (evalPoly 7 px py (chunk 10 2 Lall)), ← ev_norm hc (evalPoly 7 px py (chunk 10 3 Lall)),
    ← ev_norm hc (evalPoly 7 px py (chunk 10 4 Lall)), ← ev_norm hc (evalPoly 7 px py (chunk 10 5 Lall)),
    ← ev_norm hc (evalPoly 7 px py (chunk 10 6 Lall)), ← ev_norm hc (evalPoly 7 px py (chunk 10 7 Lall)),
    p0, p1, p2, p3, p4, p5, p6, p7, ← hcol, ev_norm hc]
  simp only [ev_decP_append]

/-- The value of `2903040 · Φ(x, y)` at the `i`-th pentagon substitution. -/
def Φv (i : Fin 5) : R := ev A T (evalPoly 7 (subs i).1 (subs i).2 Lall)

include hT hc hz in
/-- **Degree-6 pentagon, in evaluated form.** For any ring with elements `A`, `T` obeying the
semidirect commutation rules of `U(𝔱₄)` and killing products of degree `≥ 7`,
`D · Φ₁₂,₃₄ · Φ₁₃,₂₃ … = …`, written with `D = 2903040` cleared. -/
theorem pentagon_ev :
    (2903040 : R) * (Φv (A := A) (T := T) 0 * Φv (A := A) (T := T) 1) =
      Φv (A := A) (T := T) 2 * Φv (A := A) (T := T) 3 * Φv (A := A) (T := T) 4 := by
  have h0 : Φv (A := A) (T := T) 0 = ev A T (decP E0e) :=
    phi_eq hc _ _ _ _ _ _ _ _ _ _ _ pin0_0 pin0_1 pin0_2 pin0_3 pin0_4 pin0_5 pin0_6 pin0_7 col0
  have h1 : Φv (A := A) (T := T) 1 = ev A T (decP E1e) :=
    phi_eq hc _ _ _ _ _ _ _ _ _ _ _ pin1_0 pin1_1 pin1_2 pin1_3 pin1_4 pin1_5 pin1_6 pin1_7 col1
  have h2 : Φv (A := A) (T := T) 2 = ev A T (decP E2e) :=
    phi_eq hc _ _ _ _ _ _ _ _ _ _ _ pin2_0 pin2_1 pin2_2 pin2_3 pin2_4 pin2_5 pin2_6 pin2_7 col2
  have h3 : Φv (A := A) (T := T) 3 = ev A T (decP E3e) :=
    phi_eq hc _ _ _ _ _ _ _ _ _ _ _ pin3_0 pin3_1 pin3_2 pin3_3 pin3_4 pin3_5 pin3_6 pin3_7 col3
  have h4 : Φv (A := A) (T := T) 4 = ev A T (decP E4e) :=
    phi_eq hc _ _ _ _ _ _ _ _ _ _ _ pin4_0 pin4_1 pin4_2 pin4_3 pin4_4 pin4_5 pin4_6 pin4_7 col4
  rw [h0, h1, h2, h3, h4]
  -- right side
  rw [← ev_mulN hT hc hz, m34, ← ev_mulN hT hc hz, m345]
  -- left side: split `E0e` into 28 rows of 30
  have hl : E0e.length ≤ 30 * 28 := Nat.le_of_ble_eq_true (by decide +kernel)
  rw [sum_chunks (fun L => ev A T (decP L)) (by simp [decP, ev]) (fun a b => ev_decP_append a b)
    30 28 E0e hl, Finset.sum_mul]
  simp only [Finset.sum_range_succ, Finset.sum_range_zero, zero_add, ← ev_mulN hT hc hz]
  rw [mq0, mq1, mq2, mq3, mq4, mq5, mq6, mq7, mq8, mq9, mq10, mq11, mq12, mq13, mq14, mq15,
    mq16, mq17, mq18, mq19, mq20, mq21, mq22, mq23, mq24, mq25, mq26, mq27]
  have hf := congrArg (ev A T) fin
  rw [ev_norm hc, ev_append, ev_scaleP, ev_negP] at hf
  simp only [ev_decP_append] at hf
  simp only [ev] at hf
  rw [← sub_eq_zero, ← hf]
  noncomm_ring
end
end P6
