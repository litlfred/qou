/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.BothHalfPlanes.ContBOne

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `contB_step`

The continued cocycle of every matrix, on both half planes.

Archimedean step: T3 `contB_step`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev Module.End

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one jfac nfac actT cocycle slash cutPlane entries_det jfac_mul actT_mul latticeTranslates)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b Bconst InLattice Resonant kappaU img IsModularOffResonant BothLoci)

open QOU.QCalculus.GaroufalidisWheelerFigureEight (th)

open MathlibExt.QPochhammerTheta (jacobiTheta)

open scoped MatrixGroups

variable {n : ℕ}

theorem contB_step {γ : SL(2, ℤ)} {F F' : ℂ → Param n → ℂ → Module.End ℂ (Fin (n + 1) → ℂ)} (h : ContBoth γ F F') (k : ℤ)
    (hs : ∀ τ : ℂ, jfac (γ * invShift k) τ ∈ slitPlane → τ + k ∈ slitPlane ∧ jfac γ (-1 / (τ + k)) ∈ slitPlane) :
    ContBoth (γ * invShift k) (fun z p τ => F (z / (τ + k)) ((τ + k)⁻¹ • p) (-1 / (τ + k)) * contCocycleS z p (τ + k))
      (fun z p τ => contCocycleSInv z p (τ + k) * F' (z / (τ + k)) ((τ + k)⁻¹ • p) (-1 / (τ + k))) := by
  have eqO : ∀ z p τ, τ.im < 0 → RegularPoint (n := n) z p τ → PrefactorRegular z p τ →
      lowerCocycle (γ * invShift k) z p τ = lowerCocycle γ (z / (τ + k)) ((τ + k)⁻¹ • p) (-1 / (τ + k)) * lowerCocycle (invShift k) z p τ ∧ (-1 / (τ + k)).im < 0 ∧
        RegularPoint (z / (τ + k)) ((τ + k)⁻¹ • p) (-1 / (τ + k)) ∧ PrefactorRegular (z / (τ + k)) ((τ + k)⁻¹ • p) (-1 / (τ + k)) := fun z p τ hτ hr hE => by
    have hj : jfac (invShift k) τ ≠ 0 := jfac_ne_low _ hτ
    have r1 := hr.act (invShift k) hj
    have r2 := hE.act (invShift k) hj
    have hi := actT_im_low (invShift k) hτ
    have h2 := lowerCocycle_mul γ (invShift k) (z := z) (p := p) hj (lowerWronsk_unit hi r1.rp r2)
    rw [jfac_invShift, actT_invShift] at h2 r1 r2
    rw [actT_invShift] at hi
    exact ⟨h2, hi, r1, r2⟩
  refine ⟨cont_step h.1 k hs, fun z p τ hτ hr hE => ?_, fun z p τ hτ hr hE => ?_⟩
  · obtain ⟨h1, h3, h4, h5⟩ := eqO z p τ hτ hr hE
    rw [h1, h.lo _ _ _ h3 h4 h5, (S_low k hτ hr hE).1]
  · obtain ⟨h1, h3, h4, h5⟩ := eqO z p τ hτ hr hE
    rw [h1, h.lo' _ _ _ h3 h4 h5, (S_low k hτ hr hE).2, inverse_mul_rev (lowerCocycle_unit γ h3 h4 h5) (lowerCocycle_unit (invShift k) hτ hr hE)]

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
