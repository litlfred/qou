/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.CurveSample
import QOU.Transcendental.BraidKnotOctonion.PLPerturb.DeltaEquivOfPreconnected

/-!
# Any two fine inscribed polygons of a continuous closed curve are Δ-equivalent

`FineData.deltaEquiv_of_fine`: for a continuous `γ : ℝ → E` with `FineData γ δ h`, the knots
inscribed at any two fine samples are Δ-equivalent.

Two samples of one size: the fine samples of that size form a convex, hence preconnected, set, the
inscribed vertices move continuously with the sample, and `deltaEquiv_of_preconnected` joins the
ends. Two sizes: the smaller sample extends by Δ-moves to the larger size
(`FineData.exists_deltaEquiv_add`).

Archimedean step: T3 FineData.deltaEquiv_of_fine

No `sorry`, no axiom, no empirical input.
-/

set_option autoImplicit false

namespace QOU.MathlibExt.PL

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- **Any two fine inscribed polygons of a continuous closed curve are Δ-equivalent.** -/
theorem FineData.deltaEquiv_of_fine {γ : ℝ → E} {δ h : ℝ} (hc : Continuous γ)
    (hD : FineData γ δ h) {m m' : ℕ} (hm : 2 ≤ m) (hm' : 2 ≤ m') {σ : Fin (m + 1) → ℝ}
    {σ' : Fin (m' + 1) → ℝ} (hS : IsFineSample σ h) (hS' : IsFineSample σ' h) :
    DeltaEquiv (knotOf (inscribed γ hm σ) (hD.isSimple_inscribed hm hS))
      (knotOf (inscribed γ hm' σ') (hD.isSimple_inscribed hm' hS')) := by
  -- samples of one size
  have same : ∀ {m : ℕ} (hm : 2 ≤ m) {σ σ' : Fin (m + 1) → ℝ} (hS : IsFineSample σ h)
      (hS' : IsFineSample σ' h),
      DeltaEquiv (knotOf (inscribed γ hm σ) (hD.isSimple_inscribed hm hS))
        (knotOf (inscribed γ hm σ') (hD.isSimple_inscribed hm hS')) := by
    intro m hm σ σ' hS hS'
    obtain ⟨N, rfl⟩ : ∃ N, m = N + 2 := ⟨m - 2, by omega⟩
    let X := {σ : Fin (N + 3) → ℝ | IsFineSample σ h}
    haveI : PreconnectedSpace X :=
      isPreconnected_iff_preconnectedSpace.mp (convex_setOf_isFineSample (N + 2) h).isPreconnected
    let V : X → (i : Fin 1) → Fin ((fun _ => N) i + 3) → E := fun x _ j => γ (x.1 j)
    have hV : ∀ i, Continuous fun x => V x i := fun _ =>
      continuous_pi fun j => hc.comp ((continuous_apply j).comp continuous_subtype_val)
    have hreal : ∀ x : X, PolygonalLink.Realizes (V x)
        (knotOf (inscribed γ hm x.1) (hD.isSimple_inscribed hm x.2)) :=
      fun x => ⟨rfl, fun _ => rfl⟩
    exact PolygonalLink.deltaEquiv_of_preconnected V hV (fun x => ⟨_, hreal x⟩) ⟨σ, hS⟩ ⟨σ', hS'⟩
      (hreal ⟨σ, hS⟩) (hreal ⟨σ', hS'⟩)
  wlog hle : m ≤ m' generalizing m m'
  · exact Relation.EqvGen.symm _ _ (this hm' hm hS' hS (by omega))
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hle
  obtain ⟨σ'', hS'', hΔ⟩ := hD.exists_deltaEquiv_add hm hS k
  exact Relation.EqvGen.trans _ _ _ hΔ (same _ hS'' hS')

end QOU.MathlibExt.PL
