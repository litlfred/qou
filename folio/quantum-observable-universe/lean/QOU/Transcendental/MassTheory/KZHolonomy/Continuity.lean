import QOU.Transcendental.MassTheory.KZHolonomy.Continuity.ContinuousKzBraidRepSigmaInv

/-!
# Continuity of the KZ holonomy in the coupling `κ`

For a complete normed `ℂ`-algebra `A` and a coefficient `B : ℝ → A` continuous on `[0,1]`,
the endpoint value `U κ 1` of the fundamental solution of `U' = (κ • B) U`, `U 0 = 1`, depends
continuously on `κ ∈ ℂ` (`continuous_fundSol_param`).

The proof is a Grönwall estimate.  The difference `G = U κ' - U κ` satisfies
`G' - (κ • B) G = (κ' - κ) • B U κ'`, whose norm is `≤ ‖κ' - κ‖ · M · N`, where `M` bounds
`‖B‖` on `[0,1]` (compactness) and `N` bounds `‖U κ'‖` uniformly for `‖κ' - κ‖ ≤ 1`
(again Grönwall, against the zero solution).  Hence `‖U κ' 1 - U κ 1‖ = O(‖κ' - κ‖)`.

Applied to the KZ connection along the generator paths, this gives continuity in `κ` of the
image of every braid generator under `kzBraidRep` (`continuous_kzBraidRep_σ`), and then of
every braid (`continuous_kzBraidRep`), using continuity of `Ring.inverse` at units for the
inverses of generators.

The earlier steps of this file are a chain of modules under `Continuity/`, one
archimedean step each (issue #12834).

Archimedean step: T1 continuous_kzBraidRep
-/

open Set Filter Topology
namespace KZHolonomy
section Braid
open QOU.MathlibExt.Braid
variable {m : ℕ} {A : Type*} [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A]
variable (ρ : Equiv.Perm (Fin (m + 1)) →* A) (c : ℂ)

/-- **Continuity of the KZ holonomy in `κ`.**  For every braid `b`, the image of `b` under
`kzBraidRep ρ κ c` depends continuously on the coupling `κ`. -/
theorem continuous_kzBraidRep (b : BraidGroup m) :
    Continuous (fun κ : ℂ => (kzBraidRep ρ κ c b : A)) := by
  let H : Subgroup (BraidGroup m) :=
    { carrier := {b | Continuous (fun κ : ℂ => (kzBraidRep ρ κ c b : A)) ∧
        Continuous (fun κ : ℂ => (((kzBraidRep ρ κ c b)⁻¹ : Aˣ) : A))}
      mul_mem' := by
        intro a b ha hb
        simp only [Set.mem_setOf_eq] at ha hb ⊢
        refine ⟨?_, ?_⟩
        · simp only [map_mul, Units.val_mul]; exact ha.1.mul hb.1
        · simp only [map_mul, mul_inv_rev, Units.val_mul]; exact hb.2.mul ha.2
      one_mem' := by
        simp only [Set.mem_setOf_eq, map_one, inv_one, Units.val_one]
        exact ⟨continuous_const, continuous_const⟩
      inv_mem' := by
        intro a ha
        simp only [Set.mem_setOf_eq, map_inv, inv_inv] at ha ⊢
        exact ⟨ha.2, ha.1⟩ }
  have hgen : ∀ j : Fin m, PresentedGroup.of j ∈ H := fun j =>
    ⟨continuous_kzBraidRep_σ ρ c j, continuous_kzBraidRep_σ_inv ρ c j⟩
  exact (PresentedGroup.generated_by _ H hgen b).1

end Braid

end KZHolonomy
