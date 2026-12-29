/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Fan.PsiSome

/-!
# `MathlibExt.Rado.Fan` — the fan triangulation of the closed disc: `ψ_mem_simplex`

One step of `QOU.Transcendental.MathlibExt.Rado.Fan`.

Archimedean step: T3 `ψ_mem_simplex`
-/

namespace MathlibExt.Rado

open Set Finset

namespace Fan

variable (m : ℕ)

variable {m}

variable (m)

variable {m}

theorem ψ_mem_simplex (hm : 3 ≤ m) {z : ℂ} (hz : ‖z‖ ≤ 1) {k : Fin m} {s : ℝ} (h0 : 0 ≤ s)
    (h1 : s ≤ 1)
    (harg : (Complex.arg z : Real.Angle) = ((((k : ℕ) + s) * α m : ℝ) : Real.Angle)) :
    ψ m z ∈ simplex (face m (by omega) k) := by
  rw [mem_simplex_iff]
  refine ⟨fun o => ?_, fun o ho => ?_, ?_⟩
  · cases o with
    | none => rw [ψ_none]; linarith
    | some v =>
      rw [ψ_some hm h0 h1 harg]
      refine mul_nonneg (norm_nonneg _) (add_nonneg ?_ ?_) <;> split_ifs <;> linarith
  · cases o with
    | none => exact absurd (by simp [face]) ho
    | some v =>
      rw [ψ_some hm h0 h1 harg]
      have hvk : v ≠ k := fun h => ho (by simp [face, h])
      have hvs : v ≠ succ (by omega) k := fun h => ho (by simp [face, h])
      rw [if_neg hvk, if_neg hvs]; ring
  · rw [Fintype.sum_option, ψ_none]
    simp_rw [ψ_some hm h0 h1 harg]
    rw [← Finset.mul_sum, Finset.sum_add_distrib, Finset.sum_ite_eq', Finset.sum_ite_eq']
    simp only [Finset.mem_univ, if_true]
    ring

end Fan

end MathlibExt.Rado
