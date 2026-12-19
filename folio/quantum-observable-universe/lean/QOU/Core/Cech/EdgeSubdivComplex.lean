import Mathlib.Data.Finset.Basic
import Mathlib.Data.Finset.Image
import Mathlib.Data.Fintype.Option

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# QOU.Core.Cech.EdgeSubdivComplex — the combinatorics of subdividing an edge

For a finite simplicial complex `F` on `V` and two vertices `a ≠ b`, `sub F a b` is the complex on
`Option V` obtained by stellar subdivision of the edge `{a, b}` (the new vertex is `none`). This is
pure `Finset` combinatorics: `mem_sub` (membership), `sub_over` (every new face lies over an old
face) and `sub_not_both` (no new face contains both `a` and `b`). The geometric realisation over `ℝ`
is in `QOU.Transcendental.BraidKnotOctonion.CechEdgeSubdiv`. No `sorry`, no axiom, no empirical
input.

Archimedean step: none.
-/

namespace CentralExtension.Cech.PL

variable {V : Type} [Fintype V] [DecidableEq V]

/-- The complex after subdividing the edge `{a, b}`; the new vertex is `none`. -/
def sub (F : Finset (Finset V)) (a b : V) : Finset (Finset (Option V)) :=
  (F.filter (fun f => ¬ (a ∈ f ∧ b ∈ f))).image (fun f => f.image some) ∪
    (F.filter (fun f => a ∈ f ∧ b ∈ f)).biUnion
      (fun f => {insert none ((f.erase b).image some), insert none ((f.erase a).image some)})

variable {F : Finset (Finset V)} {a b : V}

theorem mem_sub {g : Finset (Option V)} :
    g ∈ sub F a b ↔ (∃ f ∈ F, ¬ (a ∈ f ∧ b ∈ f) ∧ g = f.image some) ∨
      (∃ f ∈ F, a ∈ f ∧ b ∈ f ∧
        (g = insert none ((f.erase b).image some) ∨ g = insert none ((f.erase a).image some))) := by
  simp only [sub, Finset.mem_union, Finset.mem_image, Finset.mem_filter, Finset.mem_biUnion,
    Finset.mem_insert, Finset.mem_singleton]
  constructor
  · rintro (⟨f, ⟨hf, h⟩, rfl⟩ | ⟨f, ⟨hf, ha, hb⟩, h⟩)
    · exact Or.inl ⟨f, hf, h, rfl⟩
    · exact Or.inr ⟨f, hf, ha, hb, h⟩
  · rintro (⟨f, hf, h, rfl⟩ | ⟨f, hf, ha, hb, h⟩)
    · exact Or.inl ⟨f, ⟨hf, h⟩, rfl⟩
    · exact Or.inr ⟨f, ⟨hf, ha, hb⟩, h⟩

/-- Every new face lies over an old face. -/
theorem sub_over {g : Finset (Option V)} (hg : g ∈ sub F a b) :
    ∃ f ∈ F, (∀ w, some w ∈ g → w ∈ f) ∧ (none ∈ g → a ∈ f ∧ b ∈ f) := by
  rcases mem_sub.1 hg with ⟨f, hf, h, rfl⟩ | ⟨f, hf, ha, hb, rfl | rfl⟩
  · exact ⟨f, hf, fun w hw => by simpa using hw, fun hn => by simp at hn⟩
  · exact ⟨f, hf, fun w hw => by
      simp only [Finset.mem_insert, Finset.mem_image, Finset.mem_erase] at hw
      rcases hw with h | ⟨u, ⟨-, hu⟩, e⟩
      · cases h
      · cases e; exact hu, fun _ => ⟨ha, hb⟩⟩
  · exact ⟨f, hf, fun w hw => by
      simp only [Finset.mem_insert, Finset.mem_image, Finset.mem_erase] at hw
      rcases hw with h | ⟨u, ⟨-, hu⟩, e⟩
      · cases h
      · cases e; exact hu, fun _ => ⟨ha, hb⟩⟩

/-- No new face contains both `a` and `b`. -/
theorem sub_not_both {g : Finset (Option V)} (hg : g ∈ sub F a b) :
    ¬ (some a ∈ g ∧ some b ∈ g) := by
  rintro ⟨ha, hb⟩
  rcases mem_sub.1 hg with ⟨f, hf, h, rfl⟩ | ⟨f, hf, -, -, rfl | rfl⟩
  · exact h ⟨by simpa using ha, by simpa using hb⟩
  · simp at hb
  · simp at ha

end CentralExtension.Cech.PL
