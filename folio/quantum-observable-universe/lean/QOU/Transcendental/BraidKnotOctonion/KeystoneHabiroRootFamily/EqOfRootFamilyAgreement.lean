import QOU.Transcendental.BraidKnotOctonion.KeystoneHabiroRootFamily.FoldPointsCard
import BraidKnotOctonion.KeystoneGaugeRowRigidity
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

/-!
# `KeystoneHabiroRootFamily`, step 4 of 4: `eq_of_root_family_agreement`

Split from `QOU.Transcendental.BraidKnotOctonion.KeystoneHabiroRootFamily` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 eq_of_root_family_agreement
-/


namespace QOU.BraidKnot.KeystoneHabiroRootFamily

open Polynomial Real


/-- **The root family triggers rigidity.** If the gauge-row polynomial `bwPoly` and
the value-map polynomial `valPoly` agree at every level-`N` fold value and both have
degree `< N − 1`, then they are equal — hence agree at the substrate `t₀`.  The
antecedent is the concrete *root-of-unity agreement* (the WRT invariant equals the
modular datum at each fibre root); by `KeystoneGaugeRowRigidity` this pins the
continuation. -/
theorem eq_of_root_family_agreement
    (bwPoly valPoly : ℝ[X]) (N : ℕ) (hN : 0 < N)
    (hdeg_bw : bwPoly.natDegree < N - 1) (hdeg_val : valPoly.natDegree < N - 1)
    (hagree : ∀ k ∈ Finset.Icc 1 (N - 1),
      bwPoly.eval (foldValue N k) = valPoly.eval (foldValue N k)) :
    bwPoly = valPoly := by
  set S := (Finset.Icc 1 (N - 1)).image (foldValue N) with hS
  have hcard : S.card = N - 1 := foldPoints_card N hN
  refine KeystoneGaugeRowRigidity.eq_of_eval_agree_card bwPoly valPoly S
    (hcard ▸ hdeg_bw) (hcard ▸ hdeg_val) ?_
  intro x hx
  rw [hS, Finset.mem_image] at hx
  obtain ⟨k, hk, rfl⟩ := hx
  exact hagree k hk


end QOU.BraidKnot.KeystoneHabiroRootFamily
