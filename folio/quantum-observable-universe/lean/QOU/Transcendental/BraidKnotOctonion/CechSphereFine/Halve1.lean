import QOU.Transcendental.BraidKnotOctonion.CechSphereFine.Halve0
import QOU.Transcendental.BraidKnotOctonion.CechSphereBoxes
import QOU.Transcendental.BraidKnotOctonion.CechSphereBoxes.HemiCoreBijective

/-!
# `CechSphereFine`, step 16 of 18: `halve1`

Split from `QOU.Transcendental.BraidKnotOctonion.CechSphereFine` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 halve1
-/

open CategoryTheory Opposite TopologicalSpace
namespace CentralExtension.Cech
open CechGerbe
variable (G : Type) [TopologicalSpace G] [CommGroup G] [IsTopologicalGroup G] [DiscreteTopology G]
variable {G}

/-- One round in `u₁`. -/
theorem halve1 (L M : ℝ) (n : ℕ) :
    ∀ (κ : Type) [Fintype κ] [DecidableEq κ] (D : BoxData κ), Reach G D.fam → Covers D.fam →
      (∀ j, D.b j - D.a j ≤ L) → (∀ j, D.d j - D.c j ≤ M) →
      (Finset.univ.filter (fun j => 3 * M / 4 < D.d j - D.c j)).card ≤ n →
      ∃ (κ' : Type) (_ : Fintype κ') (_ : DecidableEq κ') (D' : BoxData κ'),
        Reach G D'.fam ∧ Covers D'.fam ∧
        (∀ j, D'.b j - D'.a j ≤ L) ∧ (∀ j, D'.d j - D'.c j ≤ 3 * M / 4) := by
  induction n with
  | zero =>
    intro κ _ _ D h hc hL hM hn
    refine ⟨κ, inferInstance, inferInstance, D, h, hc, hL, fun j => ?_⟩
    by_contra hj
    have : j ∈ Finset.univ.filter (fun j => 3 * M / 4 < D.d j - D.c j) := by simp; linarith
    have := Finset.card_pos.2 ⟨j, this⟩
    omega
  | succ n ih =>
    intro κ _ _ D h hc hL hM hn
    by_cases hbad : ∃ v, 3 * M / 4 < D.d v - D.c v
    · obtain ⟨v, hv⟩ := hbad
      obtain ⟨h', hc'⟩ := D.reach_split1 v h hc
      refine ih (Option κ) (D.split1 v) h' hc' (fun x => hL _) (fun x => ?_) ?_
      · have := hM v
        cases x with
        | none => simp only [BoxData.split1, Option.elim]; linarith
        | some j =>
          simp only [BoxData.split1, Option.elim]
          split_ifs with hj
          · subst hj; linarith
          · exact hM j
      · have hsub : (Finset.univ.filter
            (fun x => 3 * M / 4 < (D.split1 v).d x - (D.split1 v).c x)) ⊆
            ((Finset.univ.filter (fun j => 3 * M / 4 < D.d j - D.c j)).erase v).map
              ⟨some, Option.some_injective _⟩ := by
          intro x hx
          simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hx
          have := hM v
          cases x with
          | none => simp only [BoxData.split1, Option.elim] at hx; linarith
          | some j =>
            simp only [BoxData.split1, Option.elim] at hx
            split_ifs at hx with hj
            · subst hj; linarith
            · simp [hj, hx]
        have hlt := Finset.card_erase_of_mem
          (s := Finset.univ.filter (fun j => 3 * M / 4 < D.d j - D.c j)) (a := v) (by simpa using hv)
        have := Finset.card_le_card hsub
        rw [Finset.card_map, hlt] at this
        omega
    · push_neg at hbad
      exact ⟨κ, inferInstance, inferInstance, D, h, hc, hL, hbad⟩
end CentralExtension.Cech
