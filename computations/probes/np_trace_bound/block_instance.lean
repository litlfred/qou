import QOU.Nuclear.NPTraceReadingBound
import QOU.Nuclear.NPHookProjection

/-! Non-vacuity of `BlockCharacters`: the three blocks of `H₃(q)`, with the two-dimensional block
given by the matrices of `NPHookProjection`, over any commutative ring. -/

open Matrix QOU.Nuclear.NPHookProjection QOU.Nuclear.NPTraceReadingBound

variable {R : Type*} [CommRing R]

abbrev Blocks (R : Type*) := R × R × Matrix (Fin 2) (Fin 2) R
def s0 (q qi : R) : Blocks R := (q, -qi, a q qi)
def s1 (q qi : R) : Blocks R := (q, -qi, b q qi)

theorem blocks_pair {q qi : R} (hq : q * qi = 1) : HeckePair (q - qi) (s0 q qi) (s1 q qi) := by
  constructor
  all_goals
    refine Prod.ext ?_ (Prod.ext ?_ ?_)
    · simp [s0, s1]; try linear_combination hq
    · simp [s0, s1]; try linear_combination hq
    · ext i j
      fin_cases i <;> fin_cases j <;> simp [s0, s1, a, b] <;> grind

theorem blocks_characters {q qi : R} (hq : q * qi = 1) :
    BlockCharacters q qi (s0 q qi) (s1 q qi) (fun x => x.1) (fun x => x.2.1)
      (fun x => trace x.2.2) where
  t₃ := ⟨fun _ _ => rfl, fun _ _ => rfl, fun _ _ _ _ => mul_comm _ _⟩
  t₁ := ⟨fun _ _ => rfl, fun _ _ => rfl, fun _ _ _ _ => mul_comm _ _⟩
  t₂ := ⟨fun _ _ => trace_add _ _, fun _ _ => trace_smul _ _, fun _ _ _ _ => trace_mul_comm _ _⟩
  one₃ := rfl
  one₁ := rfl
  one₂ := by simp [trace_one]
  gen₃ := rfl
  gen₁ := rfl
  gen₂ := by simp [s0, a, trace_fin_two]; ring
  prod₃ := by simp [s0, s1]; ring
  prod₁ := by simp [s0, s1]; ring
  prod₂ := by simp [s0, s1, a, b, trace_fin_two]; linear_combination (-2 : R) * hq

#print axioms blocks_characters
