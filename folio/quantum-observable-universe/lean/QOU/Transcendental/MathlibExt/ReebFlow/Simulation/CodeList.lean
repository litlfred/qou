import QOU.Transcendental.MathlibExt.ReebFlow.Simulation.CodeConst

/-!
# Simulation, step 3 of 8: `code_list`

The overview is in the first step, `QOU.Transcendental.MathlibExt.ReebFlow.Simulation.CodeInjective`.

Archimedean step: T3 code_list
-/

set_option autoImplicit false

open Set Turing Complex

open scoped ContDiff

noncomputable section

namespace MathlibExt.TapeBlocks

section digits

variable {A : Type*} {d : A → ℕ} {m : ℕ}

/-- A tape that carries a word and is blank after it has a fraction as its number. -/
theorem code_list {Γ : Type*} [Inhabited Γ] (hd : ∀ a, d a < m) (f : Γ → A) (h0 : d (f default) = 0)
    (l : List Γ) : code d m (fun i => f (l.getI i)) =
      (horner (d ∘ f) (2 * m) l).1 / (horner (d ∘ f) (2 * m) l).2 := by
  have hm := hd (f default)
  induction l with
  | nil =>
    have : (fun i : ℕ => f (([] : List Γ).getI i)) = fun _ => f default := by funext i; simp
    rw [this, code_const hd, h0]; simp [horner]
  | cons a l ih =>
    have hp : (0 : ℝ) < (horner (d ∘ f) (2 * m) l).2 := by exact_mod_cast horner_pos _ (by omega) l
    have hm' : (0 : ℝ) < m := by exact_mod_cast (by omega : 0 < m)
    rw [code_succ hd]
    simp only [List.getI_cons_succ, List.getI_cons_zero, ih]
    change _ = ((2 * d (f a) * (horner (d ∘ f) (2 * m) l).2 + (horner (d ∘ f) (2 * m) l).1 : ℕ) : ℝ) /
      ((2 * m * (horner (d ∘ f) (2 * m) l).2 : ℕ) : ℝ)
    push_cast
    field_simp

end digits

end MathlibExt.TapeBlocks

end
