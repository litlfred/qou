/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.Data.Set.Finite.Lattice
import Mathlib.Order.Preorder.Finite
import Mathlib.Data.Set.Finite.Lemmas

/-!
# Minimum of a function with finitely many small values
-/

set_option autoImplicit false

namespace MathlibExt

/-- A function with finitely many values at most `C`, one of them taken, has a minimum. -/
theorem exists_min_of_finite {G P α : Type*} [LinearOrder α] (col : G → P)
    (σ : P → α) {C : α}
    (hf : {p | σ p ≤ C}.Finite) {g₀ : G} (h₀ : σ (col g₀) ≤ C) : ∃ g, ∀ h, σ (col g) ≤ σ (col h) := by
  have hB : (col '' {g | σ (col g) ≤ C}).Finite := hf.subset (by rintro _ ⟨g, hg, rfl⟩; exact hg)
  obtain ⟨_, ⟨g, hg, rfl⟩, hm⟩ := Set.exists_min_image _ σ hB ⟨_, g₀, h₀, rfl⟩
  exact ⟨g, fun h => (le_total (σ (col h)) C).elim (fun hh => hm _ ⟨h, hh, rfl⟩) hg.trans⟩

end MathlibExt
