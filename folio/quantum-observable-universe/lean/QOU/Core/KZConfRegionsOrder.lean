import Mathlib.Data.Fin.Basic
import Mathlib.GroupTheory.Perm.Basic
import Mathlib.Tactic

/-!
# QOU.Core.KZConfRegionsOrder — the adjacent transpositions of the configuration regions

**Algebraic part, moved out of `QOU.Transcendental.MassTheory.KZHolonomy.ConfRegions` and
`QOU.Transcendental.MassTheory.KZHolonomy.ArtinGeneration`** (per-theorem strangler,
`skills/local/qou-lean-rules.md` §7e). Every declaration keeps its old name and namespace
(`KZHolonomy`). The configuration geometry over `ℂ` (real-part orders, slits, balls, norms) stays
in the transcendental modules; what is here is about permutations of `Fin (m + 1)` only.

* `swap_lt_swap`: the adjacent transposition `s_j` preserves every strict inequality `k < l` of
  `Fin (m + 1)` except `(j, j + 1)` itself.
* `mul_swap_swap`: `τ s s = τ` for any transposition `s` (stated for any permutation group).

No `sorry`, no axiom, no empirical input.
-/

set_option autoImplicit false

namespace KZHolonomy

variable {m : ℕ}

/-- The adjacent transposition preserves every strict inequality except its own. -/
lemma swap_lt_swap (j : Fin m) {k l : Fin (m + 1)} (hkl : k < l)
    (hns : ¬ (k = j.castSucc ∧ l = j.succ)) :
    Equiv.swap j.castSucc j.succ k < Equiv.swap j.castSucc j.succ l := by
  have hcs : ((j.castSucc : Fin (m + 1)) : ℕ) = j := rfl
  have hsu : ((j.succ : Fin (m + 1)) : ℕ) = j + 1 := rfl
  rw [Equiv.swap_apply_def, Equiv.swap_apply_def]
  have hkl' : (k : ℕ) < l := hkl
  have hns' : ¬ ((k : ℕ) = j ∧ (l : ℕ) = j + 1) := fun ⟨h1, h2⟩ =>
    hns ⟨Fin.ext (h1.trans hcs.symm), Fin.ext (h2.trans hsu.symm)⟩
  split_ifs with h1 h2 h3 h4 h5 h6 h7 h8 <;>
    simp only [Fin.lt_iff_val_lt_val, Fin.ext_iff, hcs, hsu] at * <;> omega

/-- `τ s s = τ` for a transposition `s` (the `Fin (m + 1)`, `s = s_j` statement of
`ArtinGeneration`, for any permutation group). -/
lemma mul_swap_swap {α : Type*} [DecidableEq α] (τ : Equiv.Perm α) (a b : α) :
    τ * Equiv.swap a b * Equiv.swap a b = τ := by
  rw [mul_assoc, Equiv.swap_mul_self, mul_one]

end KZHolonomy
