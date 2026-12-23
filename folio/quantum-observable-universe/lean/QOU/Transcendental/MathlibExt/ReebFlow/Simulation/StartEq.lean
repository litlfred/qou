import QOU.Transcendental.MathlibExt.ReebFlow.Simulation.MemSphereOfTangent

/-!
# Simulation, step 7 of 8: `start_eq`

The overview is in the first step, `QOU.Transcendental.MathlibExt.ReebFlow.Simulation.CodeInjective`.

Archimedean step: T3 start_eq
-/

set_option autoImplicit false

open Set Turing Complex

open scoped ContDiff

noncomputable section

namespace MathlibExt.SliceFlow

open MathlibExt.ReebSphere MathlibExt.ReversibleTape MathlibExt.TapeBlocks

variable {Γ Λ : Type*} [Inhabited Γ] [Inhabited Λ]

/-- **The starting point of a word** has an explicit fraction as its first coordinate, and its second
coordinate does not depend on the word. -/
theorem start_eq {κ : Control Γ Λ → ℕ} {d : Cell Γ Λ → ℕ} {m : ℕ} (hd : ∀ a, d a < m)
    (h0 : d (filler Γ Λ) = 0) {N : ℕ} (hN : 0 < N) (l : List Γ) :
    base N (pt κ d m (start (Λ := Λ) l)) =
      over (num (κ (.main default .stay)) d m l / den N d m l)
        (2 * d (default, none, false) / (2 * m - 1) / N) := by
  have hm := hd (filler Γ Λ)
  have hN' : (0 : ℝ) < N := by exact_mod_cast hN
  have hm' : (0 : ℝ) < m := by exact_mod_cast (by omega : 0 < m)
  set g : Γ → ℕ := fun a => d (a, some none, false) with hg
  have hp : (0 : ℝ) < (horner g (2 * m) l.tail).2 := by exact_mod_cast horner_pos _ (by omega) l.tail
  rw [base_eq]
  have e1 : (fun i : ℕ => (start (Λ := Λ) l).2 (-1 - i)) = fun _ => (default, none, false) := by
    funext i
    have : (-1 : ℤ) - i = Int.negSucc i := by rw [Int.negSucc_eq]; ring
    simp only [start]
    rw [if_pos (by omega), this]
    simp [Tape.mk₁, Tape.mk₂, Tape.mk', Tape.nth]
  have e2 : code d m (fun i : ℕ => (start (Λ := Λ) l).2 i) =
      (2 * d (l.headI, none, false) + (horner g (2 * m) l.tail).1 / (horner g (2 * m) l.tail).2) / (2 * m) := by
    have hT : ∀ i : ℕ, (Tape.mk₁ l).nth (i : ℤ) = l.getI i := fun i => by
      cases i with
      | zero => simp [Tape.mk₁, Tape.mk₂, Tape.mk', Tape.nth, List.getI_zero_eq_headI]
      | succ i =>
        rw [Nat.cast_succ]
        change ((ListBlank.mk l).tail.nth i) = _
        rw [← ListBlank.nth_succ]; rfl
    have := code_list (A := Cell Γ Λ) hd (fun a => (a, some none, false)) h0 l.tail
    rw [code_succ hd]
    have e3 : (fun i : ℕ => (start (Λ := Λ) l).2 ((i + 1 : ℕ) : ℤ)) =
        fun i => (l.tail.getI i, some none, false) := by
      funext i
      simp only [start, hT]
      rw [if_neg (by push_cast; omega)]
      congr 1
      cases l <;> simp
    rw [e3, this]
    simp only [start, hT]
    simp only [Nat.cast_zero, le_refl, if_true, List.getI_zero_eq_headI]
    rfl
  have e4 : (start (Λ := Λ) l).1 = Control.main default Move.stay := rfl
  rw [pt, e1, e2, code_const hd, e4]
  congr 1
  simp only [num, den, ← hg]
  push_cast
  field_simp
  ring

end MathlibExt.SliceFlow

end
