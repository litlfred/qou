/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.ColemanPolylog.NonarchimedeanRing

/-!
# Splitting a double sum along the diagonal

Archimedean step: T3 `hasSum_split`

Both parts are images of `ℕ × ℕ` under injections with disjoint ranges.

-- Ref: [besser-dejeu2008] library/s0025-5718-07-02027-3, §2
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.ColemanPolylog

open Finset Filter Topology

variable {K : Type*} [NontriviallyNormedField K] [IsUltrametricDist K] [CompleteSpace K]

/-- A sum over pairs `(i, j)` is the sum over `i ≥ j` plus the sum over `i < j`, each ordered by the
difference. -/
theorem hasSum_split {F : ℕ × ℕ → K} {v : K} (hS : HasSum F v) :
    ∃ v₁ v₂, v = v₁ + v₂ ∧ HasSum (fun q : ℕ × ℕ => F (q.2 + q.1, q.2)) v₁ ∧
      HasSum (fun q : ℕ × ℕ => F (q.2, q.2 + q.1 + 1)) v₂ := by
  let i₁ : ℕ × ℕ → ℕ × ℕ := fun q => (q.2 + q.1, q.2)
  let i₂ : ℕ × ℕ → ℕ × ℕ := fun q => (q.2, q.2 + q.1 + 1)
  have hi₁ : Function.Injective i₁ := by
    rintro ⟨a, b⟩ ⟨c, d⟩ h; simp only [i₁, Prod.mk.injEq] at h ⊢; omega
  have hi₂ : Function.Injective i₂ := by
    rintro ⟨a, b⟩ ⟨c, d⟩ h; simp only [i₂, Prod.mk.injEq] at h ⊢; omega
  have h1 : HasSum (fun q => F (i₁ q)) (∑' q, F (i₁ q)) :=
    (hS.summable.comp_injective hi₁).hasSum
  have h2 : HasSum (fun q => F (i₂ q)) (∑' q, F (i₂ q)) :=
    (hS.summable.comp_injective hi₂).hasSum
  have hcompl : IsCompl (Set.range i₁) (Set.range i₂) := by
    refine ⟨Set.disjoint_left.2 ?_, ?_⟩
    · rintro _ ⟨⟨a, b⟩, rfl⟩ ⟨⟨c, d⟩, h⟩
      simp only [i₁, i₂, Prod.mk.injEq] at h; omega
    · rw [codisjoint_iff_le_sup]
      rintro ⟨m, n⟩ -
      by_cases hmn : n ≤ m
      · exact Or.inl ⟨(m - n, n), Prod.ext (show n + (m - n) = m by omega) rfl⟩
      · exact Or.inr ⟨(n - m - 1, m), Prod.ext rfl (show m + (n - m - 1) + 1 = n by omega)⟩
  have h3 := (hi₁.hasSum_range_iff.2 h1).add_isCompl hcompl (hi₂.hasSum_range_iff.2 h2)
  exact ⟨_, _, hS.unique h3, h1, h2⟩

end MathlibExt.ColemanPolylog
