import MathlibExt.ReebTuring
import QOU.Transcendental.MathlibExt.ReebFlow.Machine.ExistsReebMachine

/-!
# Reeb flows on the 3-sphere simulate Turing machines

* `exists_reeb_simulation`: for every Post–Turing machine with finitely many states and symbols there is a
  contact form on the 3-sphere whose first-return map to a disc is, on the points of the configurations, one
  step of a reversible machine that simulates it, and the orbit of an input enters one open set exactly when
  the machine halts on the input.
* `start_eq`: the starting point of an input word is given by an explicit fraction.

Step 1 of 8 of `QOU.Transcendental.MathlibExt.ReebFlow.Simulation`: one archimedean step per module.

Archimedean step: T3 code_injective
-/

set_option autoImplicit false

open Set Turing Complex

open scoped ContDiff

noncomputable section

namespace MathlibExt.TapeBlocks

section digits

variable {A : Type*} {d : A → ℕ} {m : ℕ}

theorem code_injective (hdi : Function.Injective d) (hd : ∀ a, d a < m) :
    Function.Injective (code d m) := by
  have key : ∀ (i : ℕ) (u v : ℕ → A), code d m u = code d m v → u i = v i := fun i => by
    have h1 : ∀ u v : ℕ → A, code d m u = code d m v →
        u 0 = v 0 ∧ (code d m fun i => u (i + 1)) = code d m fun i => v (i + 1) := fun u v h => by
      rw [code_succ hd u, code_succ hd v] at h
      obtain ⟨h1, h2⟩ := digit_sep (one_le hd (u 0)) (code_mem hd _) (code_mem hd _) h
      exact ⟨hdi h1, h2⟩
    induction i with
    | zero => exact fun u v h => (h1 u v h).1
    | succ i ih => exact fun u v h => ih _ _ (h1 u v h).2
  exact fun u v h => funext fun i => key i u v h

end digits

end MathlibExt.TapeBlocks

end
