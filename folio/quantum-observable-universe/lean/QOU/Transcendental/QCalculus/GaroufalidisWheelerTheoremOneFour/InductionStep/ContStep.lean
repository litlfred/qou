/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.InductionStep.AnShiftPoint

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `cont_step`

Continuation of the cocycle of every matrix with lower left entry `c ≥ 0`, by induction on `c`.

Archimedean step: T3 `cont_step`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev Module.End

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

open QOU.QCalculus.GaroufalidisWheelerSlash (jfac nfac actT entries_det jfac_mul actT_mul)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b InLattice Resonant)

open scoped MatrixGroups

variable {n : ℕ}

/-- the induction step: from `γ` to `γ S T^k` -/
theorem cont_step {γ : SL(2, ℤ)} {F F' : ℂ → Param n → ℂ → Module.End ℂ (Fin (n + 1) → ℂ)} (h : CocycleCont γ F F') (k : ℤ)
    (hs : ∀ τ : ℂ, jfac (γ * invShift k) τ ∈ slitPlane → τ + k ∈ slitPlane ∧ jfac γ (-1 / (τ + k)) ∈ slitPlane) :
    CocycleCont (γ * invShift k) (fun z p τ => F (z / (τ + k)) ((τ + k)⁻¹ • p) (-1 / (τ + k)) * contCocycleS z p (τ + k))
      (fun z p τ => contCocycleSInv z p (τ + k) * F' (z / (τ + k)) ((τ + k)⁻¹ • p) (-1 / (τ + k))) := by
  have act : ∀ {z p τ}, jfac (γ * invShift k) τ ∈ slitPlane → RegularPoint (n := n) z p τ → RegularPoint (z / (τ + k)) ((τ + k)⁻¹ • p) (-1 / (τ + k)) := fun {z p τ} hj hr => by
    have := hr.act (invShift k) (by rw [jfac_invShift]; exact slitPlane_ne_zero (hs τ hj).1)
    rwa [jfac_invShift, actT_invShift] at this
  have ract : ∀ {p : Param n} {τ}, jfac (γ * invShift k) τ ∈ slitPlane → τ ∉ Resonant p → -1 / (τ + k) ∉ Resonant ((τ + k)⁻¹ • p) := fun {p τ} hj hr => by
    have := res_act (invShift k) (by rw [jfac_invShift]; exact slitPlane_ne_zero (hs τ hj).1) hr
    rwa [jfac_invShift, actT_invShift] at this
  have hmap : ∀ z p τ, jfac (γ * invShift k) τ ∈ slitPlane → AnalyticAt ℂ (fun x : PointSpace n => invertPoint (shiftPoint k x)) (z, p, τ) := fun z p τ hj =>
    AnalyticAt.comp_of_eq (an_invertPoint (x := (z, p, τ + k)) (slitPlane_ne_zero (hs τ hj).1)) (an_shiftPoint k (z, p, τ)) rfl
  have eqO : ∀ z p τ, 0 < τ.im → RegularPoint (n := n) z p τ → PrefactorRegular z p τ →
      wronskCocycle (γ * invShift k) z p τ = wronskCocycle γ (z / (τ + k)) ((τ + k)⁻¹ • p) (-1 / (τ + k)) * cocycleS z p (τ + k) ∧ 0 < (τ + k).im ∧ 0 < (-1 / (τ + k)).im ∧
        RegularPoint (z / (τ + k)) ((τ + k)⁻¹ • p) (-1 / (τ + k)) ∧ PrefactorRegular (z / (τ + k)) ((τ + k)⁻¹ • p) (-1 / (τ + k)) ∧ PrefactorNonzero z p (τ + k) := fun z p τ hτ hr hE => by
    have hτ' : 0 < (τ + k).im := by simpa using hτ
    have hj : jfac (invShift k) τ ≠ 0 := jfac_ne _ hτ
    have r1 := hr.act (invShift k) hj
    have r2 := hE.act (invShift k) hj
    have hi := actT_im (invShift k) hτ
    have h2 := wronskCocycle_mul γ (invShift k) (z := z) (p := p) hj (wronskCont_det hi r1.rp (r2.en hi r1.rp))
    rw [wronskCocycle_invShift] at h2
    rw [jfac_invShift, actT_invShift] at h2 r1 r2
    rw [actT_invShift] at hi
    exact ⟨h2, hτ', hi, r1, r2, PrefactorRegular.en hτ' (hr.add k).rp fun j h1 => hE j (lat_add k h1)⟩
  refine ⟨fun z p τ hj hr => ?_, fun z p τ hj hr => ?_, fun z p τ hj hr => ?_, fun z p τ hj hr => ?_, fun z p τ hτ hr hE => ?_, fun z p τ hτ hr hE => ?_⟩
  · obtain ⟨h1, h2⟩ := hs τ hj
    exact ana_mul (M := fun x : PointSpace n => F (x.1 / (x.2.2 + k)) ((x.2.2 + k)⁻¹ • x.2.1) (-1 / (x.2.2 + k)))
      (fun i j => (h.an _ _ _ h2 (act hj hr) i j).comp (φ := fun x : PointSpace n => invertPoint (shiftPoint k x)) (hmap z p τ hj) rfl)
      fun i j => (contCocycleS_ana (x := (z, p, τ + k)) h1 (hr.add k).rp i j).comp (φ := shiftPoint k) (an_shiftPoint k _) rfl
  · obtain ⟨h1, h2⟩ := hs τ hj
    exact ana_mul (N := fun x : PointSpace n => F' (x.1 / (x.2.2 + k)) ((x.2.2 + k)⁻¹ • x.2.1) (-1 / (x.2.2 + k)))
      (fun i j => (contCocycleSInv_ana (x := (z, p, τ + k)) h1 (hr.add k).rp i j).comp (φ := shiftPoint k) (an_shiftPoint k _) rfl)
      fun i j => (h.an' _ _ _ h2 (act hj hr) i j).comp (φ := fun x : PointSpace n => invertPoint (shiftPoint k x)) (hmap z p τ hj) rfl
  · obtain ⟨h1, h2⟩ := hs τ hj
    refine mero_mul (M := fun y => F (y / (τ + k)) ((τ + k)⁻¹ • p) (-1 / (τ + k))) (fun i j => ?_) fun i j => contCocycleS_mero h1 (OffResonant.of (res_add k hr)) z i j
    have := mero_shift (x := z) (c := 0) (slitPlane_ne_zero h1) (h.me ((z + 0) / (τ + k)) _ _ h2 (ract hj hr) i j)
    simpa only [add_zero] using this
  · obtain ⟨h1, h2⟩ := hs τ hj
    refine mero_mul (N := fun y => F' (y / (τ + k)) ((τ + k)⁻¹ • p) (-1 / (τ + k))) (fun i j => contCocycleSInv_mero h1 (OffResonant.of (res_add k hr)) z i j) fun i j => ?_
    have := mero_shift (x := z) (c := 0) (slitPlane_ne_zero h1) (h.me' ((z + 0) / (τ + k)) _ _ h2 (ract hj hr) i j)
    simpa only [add_zero] using this
  · obtain ⟨h1, h2, h3, h4, h5, h6⟩ := eqO z p τ hτ hr hE
    rw [h1, h.eq _ _ _ h3 h4 h5, contCocycleS_eq h2 (hr.add k).rp h6]
  · obtain ⟨h1, h2, h3, h4, h5, h6⟩ := eqO z p τ hτ hr hE
    rw [h1, h.eq' _ _ _ h3 h4 h5, contCocycleSInv_eq h2 (hr.add k).rp h6, inverse_mul_rev (wronskCocycle_unit γ h3 h4 h5) (wronskCocycle_invShift k z p τ ▸ wronskCocycle_unit (invShift k) hτ hr hE), inv_cocycleS h2 (hr.add k).rp h6]

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
