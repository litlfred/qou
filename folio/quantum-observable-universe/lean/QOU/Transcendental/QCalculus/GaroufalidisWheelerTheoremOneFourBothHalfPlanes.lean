/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.BothHalfPlanes.ULowEqPrime

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `modular_both`

One function extends the cocycle of the solutions with `|q| < 1` and that of the solutions with `|q| > 1`.

-- Ref: [garoufalidis-wheeler-modular] Theorem 1.4 and §3.2.

Archimedean step: T3 `modular_both`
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

/-- **The cocycle of `U` on both half planes** (the modularity clause of Theorem 1.4). For `|q| > 1` the source uses the same solutions, with the conventions
`(x; q⁻¹)_∞ = 1/(q x; q)_∞` and `(q⁻¹; q⁻¹)_∞ = 1/(q; q)_∞`. The function that extends the cocycle of `U` from `Im τ > 0` to the
cut plane is, for `Im τ < 0`, the cocycle of these solutions, for the weights `(0, -1, …, -1)`: the factor `(q; q)³_∞/θ`
in the constants, of weight one for `|q| < 1`, has weight minus one with these conventions.

The theorem in the source also says that the cocycles of `U` and `V` are equal. For `|q| > 1` that is not part of this
statement. -/
theorem modular_both (γ : SL(2, ℤ)) (p : Param n) :
    ∃ S : Finset ℂ, ∃ F : ℂ → ℂ → Fin (n + 1) → Fin (n + 1) → ℂ,
      (∀ z τ, BothLoci γ z p τ → τ ∉ Resonant p → z ∉ latticeTranslates S τ →
        ∀ i j, F z τ i j = cocycle kappaU QOU.QCalculus.GaroufalidisWheelerHypergeometric.U γ z p τ i j) ∧
      (∀ z τ, ULowLocus z p τ → ULowLocus (img γ z p τ).1 (img γ z p τ).2.1 (img γ z p τ).2.2 → τ ∉ Resonant p → z ∉ latticeTranslates S τ →
        ∀ i j, F z τ i j = cocycle (fun i => -kappaU i) ULow γ z p τ i j) ∧
      (∀ τ ∈ cutPlane γ, τ ∉ Resonant p → ∀ z, z ∉ latticeTranslates S τ → ∀ i j, AnalyticAt ℂ (fun x : ℂ × ℂ => F x.1 x.2 i j) (z, τ)) ∧
      ∀ τ ∈ cutPlane γ, τ ∉ Resonant p → ∀ i j, MeromorphicOn (fun z => F z τ i j) Set.univ := by
  obtain ⟨F, integrand, hM, hF, hL⟩ := half_cut (n := n) γ
  refine ⟨{0, -formShift p}, fun z τ => entry (F z p τ), fun z τ hB hr hz i j => ?_, fun z τ hU hU' hr hz i j => ?_, fun τ hτ hr z hz i j => ?_,
    fun τ hτ hr i j z _ => hM z p τ hτ hr i j⟩
  · show entry (F z p τ) i j = _
    rw [wronskCocycle_eq hB (PrefactorRegular_of hB.1) (off_lat hr hz), hF z p τ hB.1.1 (off_lat hr hz) (PrefactorRegular_of hB.1)]
  · have h1 := off_lat hr hz
    have hE := PrefactorRegular_of_low hU
    have hj := jfac_ne_low γ hU.1
    show entry (F z p τ) i j = _
    rw [hL z p τ hU.1 h1 hE]
    have h2 := cocycle_entry (fun i => -kappaU i) (U := ULow) (γ := γ) (ULow_eq' hU h1) (ULow_eq' hU' (h1.act γ hj)) (lowerWronsk_unit hU.1 h1.rp hE) i j
    rw [h2, lowerCocycle]; simp only [neg_neg]
  · exact ana_two ((integrand z p τ hτ (off_lat hr hz) i j).comp (φ := fun x : ℂ × ℂ => (x.1, p, x.2))
      (analyticAt_fst.prod (analyticAt_const.prod analyticAt_snd)) rfl)

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
