import QOU.Transcendental.MassTheory.IdealGluingQuotient.PlacedFree
/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Core.BorromeanGluingPresentation
import QOU.Transcendental.MassTheory.IdealPoincareGlobalStep.PlacedPresentationInjective
import QOU.Transcendental.MassTheory.KnotComplementPoincare.BorromeanConditions

/-!
# The holonomy of the Borromean rings is faithful

The group of the closed braid `(σ₀σ₁⁻¹)³` satisfies the side and cycle relations of the two ideal
octahedra (`QOU.Core.BorromeanGluing.bWord_hol`). By the presentation part of Poincaré's theorem
(`placed_presentation_injective`) a closed walk of face crossings with holonomy `1` in `SL(2, ℂ)` has
holonomy `1` in the group, and every element of the group is the holonomy of a closed walk
(`bReach_all`). So the representation over `ℤ[i]` is injective.

Archimedean step: T3 borromeanHolonomyOver_injective_free

-- Ref: [thurston1978] Ch. 6; [ratcliffe] §11.2
-/

namespace QOU.Archimedean.KnotComplementPoincare

open QOU.Core.BorromeanGluing QOU.Core.IdealGluingCombinatorics QOU.Core.IdealGluingCycles
open HeckeTemperleyLieb.BorromeanBrunnianMarkovClosure
open QOU.Core.QuaternionPoincare
open QOU.Archimedean.IdealPoincare QOU.Archimedean.IdealPoincareGlobalStep

/-- **The representation of the Borromean group in `SL(2, ℂ)` is injective**, and so is the
representation in `SL(2, ℤ[i])`. Every element except `1` moves every point of `ℍ³`. -/
theorem borromeanHolonomyOver_injective_free :
    Function.Injective (borromeanHolonomyOver GaussianInt.toComplex) ∧
      Function.Injective borromeanHolonomy ∧
      ∀ g, g ≠ 1 → ∀ y ∈ upperHalf, 0 < dist (poincareExt (borromeanHolonomyOver GaussianInt.toComplex g) y) y := by
  suffices h : Function.Injective (borromeanHolonomyOver GaussianInt.toComplex) ∧
      (borromeanHolonomyOver GaussianInt.toComplex).range = DBor.pairGroup from
    ⟨h.1, fun x y e => h.1 (by rw [borromeanHolonomyOver, MonoidHom.comp_apply, e]; rfl),
      fun g hg y hy => dist_pos.2 fun h' => hg (h.1
        ((placed_free DBor DBor_conditions (h.2 ▸ ⟨g, rfl⟩) hy h').trans (map_one _).symm))⟩
  let x : Fin 3 → BorromeanGroup := PresentedGroup.of
  have hx3 : ![x 0, x 1, x 2] = x := by funext i; fin_cases i <;> rfl
  -- the generators satisfy the relations of the closed braid
  have hrel : artinWord borromeanSignedWord ![x 0, x 1, x 2] = ![x 0, x 1, x 2] := by
    rw [hx3]
    funext i
    have h1 := congrFun (artinWord_map (PresentedGroup.mk (closureRelators borromeanSignedWord))
      borromeanSignedWord FreeGroup.of) i
    have h2 := PresentedGroup.one_of_mem (rels := closureRelators borromeanSignedWord) ⟨i, rfl⟩
    rw [map_mul, map_inv, mul_inv_eq_one] at h2
    exact h1.trans h2
  obtain ⟨hc1, hc2⟩ := artin_commute hrel
  have hgen : Subgroup.closure {x 0, x 1, x 2} = ⊤ := by
    rw [← PresentedGroup.closure_range_of]
    congr 1
    ext g
    simp only [Set.mem_insert_iff, Set.mem_singleton_iff, Set.mem_range, Fin.exists_fin_succ,
      Fin.exists_fin_zero, eq_comm, or_false]
    rfl
  let φ := borromeanHolonomyOver GaussianInt.toComplex
  have hφ : ∀ i k, φ (bWord (x 0) (x 1) (x 2) i k) = DBor.pair i k := by
    intro i k
    have h : ∀ j, borromeanHolonomy (x j) = ![bA, bB, bC] j := fun j => PresentedGroup.toGroup.of _
    change slMap _ (borromeanHolonomy _) = slMap _ (bWord bA bB bC i k)
    rw [← bWord_map borromeanHolonomy, h, h, h]; rfl
  have hcyc := cycleCond_of_reps (ang := fun _ => (0 : ℤ)) (θ := 0)
    (p := fun y : Fin 8 × Fin 4 => bWord (x 0) (x 1) (x 2) y.1 y.2)
    bGluing_wellFormed bReps bPeriod 8 bGluing_cover (fun r => by
      obtain ⟨hpos, hper, hmin, -⟩ := bCycle r
      exact ⟨hpos, hper, fun m h0 hN => hmin ⟨m, hN.trans_le (bPeriod_le r)⟩ h0 hN,
        by simp [cycleSum], bWord_hol hc1 hc2 r⟩)
  refine placed_presentation_injective DBor DBor_conditions φ (bWord (x 0) (x 1) (x 2)) hφ
    (bWord_partner _ _ _) (fun f hf => ?_) (bReach_all hgen)
  obtain ⟨N, h1, h2, h3, -, h5⟩ := hcyc f hf
  exact ⟨N, h1, h2, h3, h5⟩

end QOU.Archimedean.KnotComplementPoincare
