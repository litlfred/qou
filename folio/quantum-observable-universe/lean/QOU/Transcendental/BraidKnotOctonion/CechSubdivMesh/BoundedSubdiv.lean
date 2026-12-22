import QOU.Transcendental.BraidKnotOctonion.CechSubdivMesh

/-!
# `CechSubdivMesh`, step 2 of 6: `bounded_subdiv`

Split from `QOU.Transcendental.BraidKnotOctonion.CechSubdivMesh` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 bounded_subdiv
-/

open CategoryTheory TopologicalSpace
open CentralExtension.CechGerbe

set_option linter.unusedSectionVars false

namespace CentralExtension.Cech.PL

variable {n : ℕ}
variable {Ω : Set (Fin n → ℝ)}

namespace GTri

variable (S : GTri Ω)

theorem bounded_subdiv {M : ℝ} (hB : S.Bounded M) {a b : S.T.V} (hab : a ≠ b)
    (hl : (a, b) ∈ S.longs (9 * M / 10)) :
    (S.subdiv hab).Bounded M ∧
      ((S.subdiv hab).longs (9 * M / 10)).card < (S.longs (9 * M / 10)).card := by
  obtain ⟨⟨f₀, hf₀, ha₀, hb₀⟩, hl'⟩ := (S.mem_longs).1 hl
  -- pairs of the new complex
  have key : ∀ g ∈ (S.subdiv hab).T.F, ∀ x ∈ g, ∀ y ∈ g,
      e2 ((S.subdiv hab).P x - (S.subdiv hab).P y) ≤ M ∧
      (9 * M / 10 < e2 ((S.subdiv hab).P x - (S.subdiv hab).P y) →
        ∃ u v, x = some u ∧ y = some v ∧ (u, v) ∈ S.longs (9 * M / 10) ∧ (u, v) ≠ (a, b)) := by
    intro g hg x hx y hy
    obtain ⟨f, hf, hsome, hnone⟩ := sub_over hg
    have hM : ∀ {u}, u ∈ f → 0 ≤ M := fun hu => (e2_nonneg _).trans (hB f hf _ hu _ hu)
    cases x with
    | none =>
      obtain ⟨ha, hb⟩ := hnone hx
      have hlab : 9 * M / 10 < e2 (S.P a - S.P b) := by
        have := hl'; exact this
      cases y with
      | none =>
        simp only [sub_self]
        have : e2 (0 : Fin n → ℝ) = 0 := by simp [e2]
        rw [this]
        exact ⟨hM ha, fun h => by linarith [hM ha]⟩
      | some v =>
        have := S.e2_mid hB hf ha hb hlab (hsome v hy)
        rw [subdiv_P_none, subdiv_P_some]
        exact ⟨by linarith [hM ha], fun h => by linarith⟩
    | some u =>
      cases y with
      | none =>
        obtain ⟨ha, hb⟩ := hnone hy
        have := S.e2_mid hB hf ha hb hl' (hsome u hx)
        rw [subdiv_P_none, subdiv_P_some, e2_sub_comm]
        exact ⟨by linarith [hM ha], fun h => by linarith⟩
      | some v =>
        rw [subdiv_P_some, subdiv_P_some]
        refine ⟨hB f hf u (hsome u hx) v (hsome v hy), fun h => ⟨u, v, rfl, rfl,
          (S.mem_longs).2 ⟨⟨f, hf, hsome u hx, hsome v hy⟩, h⟩, fun e => ?_⟩⟩
        simp only [Prod.mk.injEq] at e
        obtain ⟨rfl, rfl⟩ := e
        exact sub_not_both hg ⟨hx, hy⟩
  refine ⟨fun g hg x hx y hy => (key g hg x hx y hy).1, ?_⟩
  have hsub : (S.subdiv hab).longs (9 * M / 10) ⊆
      ((S.longs (9 * M / 10)).erase (a, b)).image (fun uv => (some uv.1, some uv.2)) := by
    intro xy hxy
    obtain ⟨⟨g, hg, hx, hy⟩, hlong⟩ := ((S.subdiv hab).mem_longs (x := xy.1) (y := xy.2)).1 hxy
    obtain ⟨u, v, e1, e2', hm, hne⟩ := (key g hg _ hx _ hy).2 hlong
    exact Finset.mem_image.2 ⟨(u, v), Finset.mem_erase.2 ⟨hne, hm⟩, by
      rw [Prod.ext_iff]; exact ⟨e1.symm, e2'.symm⟩⟩
  calc ((S.subdiv hab).longs (9 * M / 10)).card
      ≤ (((S.longs (9 * M / 10)).erase (a, b)).image _).card := Finset.card_le_card hsub
    _ ≤ ((S.longs (9 * M / 10)).erase (a, b)).card := Finset.card_image_le
    _ < (S.longs (9 * M / 10)).card := Finset.card_erase_lt_of_mem hl

end GTri

end CentralExtension.Cech.PL
