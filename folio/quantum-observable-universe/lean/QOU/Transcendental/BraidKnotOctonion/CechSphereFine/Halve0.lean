import QOU.Transcendental.BraidKnotOctonion.CechSphereFine.ReachSplit1
import QOU.Transcendental.BraidKnotOctonion.CechSphereBoxes
import QOU.Transcendental.BraidKnotOctonion.CechSphereBoxes.HemiCoreBijective

/-!
# `CechSphereFine`, step 15 of 18: `halve0`

Split from `QOU.Transcendental.BraidKnotOctonion.CechSphereFine` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 halve0
-/

open CategoryTheory Opposite TopologicalSpace
namespace CentralExtension.Cech
open CechGerbe
variable (G : Type) [TopologicalSpace G] [CommGroup G] [IsTopologicalGroup G] [DiscreteTopology G]
variable {G}
namespace BoxData
variable {κ : Type} [DecidableEq κ]

end BoxData

/-! ### Halving every box -/

/-- One round in `u₀`: all `u₀`-sides `≤ L` become `≤ 3L/4`, `u₁`-sides `≤ M` stay. -/
theorem halve0 (L M : ℝ) (n : ℕ) :
    ∀ (κ : Type) [Fintype κ] [DecidableEq κ] (D : BoxData κ), Reach G D.fam → Covers D.fam →
      (∀ j, D.b j - D.a j ≤ L) → (∀ j, D.d j - D.c j ≤ M) →
      (Finset.univ.filter (fun j => 3 * L / 4 < D.b j - D.a j)).card ≤ n →
      ∃ (κ' : Type) (_ : Fintype κ') (_ : DecidableEq κ') (D' : BoxData κ'),
        Reach G D'.fam ∧ Covers D'.fam ∧
        (∀ j, D'.b j - D'.a j ≤ 3 * L / 4) ∧ (∀ j, D'.d j - D'.c j ≤ M) := by
  induction n with
  | zero =>
    intro κ _ _ D h hc hL hM hn
    refine ⟨κ, inferInstance, inferInstance, D, h, hc, fun j => ?_, hM⟩
    by_contra hj
    have : j ∈ Finset.univ.filter (fun j => 3 * L / 4 < D.b j - D.a j) := by simp; linarith
    have := Finset.card_pos.2 ⟨j, this⟩
    omega
  | succ n ih =>
    intro κ _ _ D h hc hL hM hn
    by_cases hbad : ∃ v, 3 * L / 4 < D.b v - D.a v
    · obtain ⟨v, hv⟩ := hbad
      obtain ⟨h', hc'⟩ := D.reach_split0 v h hc
      refine ih (Option κ) (D.split0 v) h' hc' (fun x => ?_) (fun x => hM _) ?_
      · have := hL v
        cases x with
        | none => simp only [BoxData.split0, Option.elim]; linarith
        | some j =>
          simp only [BoxData.split0, Option.elim]
          split_ifs with hj
          · subst hj; linarith
          · exact hL j
      · have hsub : (Finset.univ.filter
            (fun x => 3 * L / 4 < (D.split0 v).b x - (D.split0 v).a x)) ⊆
            ((Finset.univ.filter (fun j => 3 * L / 4 < D.b j - D.a j)).erase v).map
              ⟨some, Option.some_injective _⟩ := by
          intro x hx
          simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hx
          have := hL v
          cases x with
          | none => simp only [BoxData.split0, Option.elim] at hx; linarith
          | some j =>
            simp only [BoxData.split0, Option.elim] at hx
            split_ifs at hx with hj
            · subst hj; linarith
            · simp [hj, hx]
        have hlt := Finset.card_erase_of_mem
          (s := Finset.univ.filter (fun j => 3 * L / 4 < D.b j - D.a j)) (a := v) (by simpa using hv)
        have := Finset.card_le_card hsub
        rw [Finset.card_map, hlt] at this
        omega
    · push_neg at hbad
      exact ⟨κ, inferInstance, inferInstance, D, h, hc, hbad, hM⟩
end CentralExtension.Cech
