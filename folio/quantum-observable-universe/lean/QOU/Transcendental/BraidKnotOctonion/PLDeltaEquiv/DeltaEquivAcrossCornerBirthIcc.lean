import QOU.Transcendental.BraidKnotOctonion.PLDeltaEquiv.EventuallyDeltaEquivCornerDeath
import QOU.Transcendental.BraidKnotOctonion.PLPerturb
import QOU.Transcendental.BraidKnotOctonion.PLPerturb.DeltaEquivOfPreconnected
import BraidKnotOctonion.PLSubdivide

/-!
# `PLDeltaEquiv`, step 8 of 10: `deltaEquiv_across_cornerBirth_Icc`

Split from `QOU.Transcendental.BraidKnotOctonion.PLDeltaEquiv` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 deltaEquiv_across_cornerBirth_Icc
-/

set_option autoImplicit false


namespace QOU.MathlibExt.PL

open Set Filter Topology

section Normed

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

namespace PolygonalLink



/-! ### 3. Interval gluing across general-position corner events -/

/-- **Gluing across a single-corner birth at an event time `t₁ ∈ [t₀, t₂]`.**
On `[t₀, t₁]` the link evolves with fixed vertex counts `N`; at `t₁` a new corner is inserted at
`c₀` in the open closing edge of component `m`; on `[t₁, t₂]` the `(N_m + 1)`-vertex link evolves
continuously in general position. Any link `L₀` at `t₀` and `L₂` at `t₂` are `DeltaEquiv`. -/
theorem deltaEquiv_across_cornerBirth_Icc {t₀ t₁ t₂ : ℝ} (ht₀₁ : t₀ ≤ t₁) (ht₁₂ : t₁ ≤ t₂)
    {k : ℕ} {N : Fin k → ℕ}
    (V_lo : Icc t₀ t₁ → (i : Fin k) → Fin (N i + 3) → E)
    (hV_lo : ∀ i, Continuous fun t => V_lo t i)
    (hreal_lo : ∀ t, ∃ L, Realizes (V_lo t) L)
    (m : Fin k) {c₀ : E}
    (hc₀ : c₀ ∈ openSegment ℝ
      (V_lo ⟨t₁, ht₀₁, le_rfl⟩ m (Fin.last (N m + 2))) (V_lo ⟨t₁, ht₀₁, le_rfl⟩ m 0))
    (V_hi : Icc t₁ t₂ → (i : Fin k) → Fin (bumpCount N m i + 3) → E)
    (hV_hi : ∀ i, Continuous fun t => V_hi t i)
    (hreal_hi : ∀ t, ∃ L, Realizes (V_hi t) L)
    (hglue : V_hi ⟨t₁, le_rfl, ht₁₂⟩ = insertCornerConfig (V_lo ⟨t₁, ht₀₁, le_rfl⟩) m c₀)
    {L₀ L₂ : PolygonalLink ℝ E}
    (hL₀ : Realizes (V_lo ⟨t₀, le_rfl, ht₀₁⟩) L₀)
    (hL₂ : Realizes (V_hi ⟨t₂, ht₁₂, le_rfl⟩) L₂) :
    DeltaEquiv L₀ L₂ := by
  haveI : PreconnectedSpace (Icc t₀ t₁) := Subtype.preconnectedSpace isPreconnected_Icc
  haveI : PreconnectedSpace (Icc t₁ t₂) := Subtype.preconnectedSpace isPreconnected_Icc
  obtain ⟨L₁_lo, hL₁_lo⟩ := hreal_lo ⟨t₁, ht₀₁, le_rfl⟩
  have hd₁ : DeltaEquiv L₀ L₁_lo :=
    deltaEquiv_of_preconnected V_lo hV_lo hreal_lo
      ⟨t₀, le_rfl, ht₀₁⟩ ⟨t₁, ht₀₁, le_rfl⟩ hL₀ hL₁_lo
  obtain ⟨L₁_hi, hmove, hL₁_hi⟩ := realizes_insertCornerConfig hL₁_lo m hc₀
  have hL₁_hi' : Realizes (V_hi ⟨t₁, le_rfl, ht₁₂⟩) L₁_hi := hglue.symm ▸ hL₁_hi
  have hd₂ : DeltaEquiv L₁_hi L₂ :=
    deltaEquiv_of_preconnected V_hi hV_hi hreal_hi
      ⟨t₁, le_rfl, ht₁₂⟩ ⟨t₂, ht₁₂, le_rfl⟩ hL₁_hi' hL₂
  exact Relation.EqvGen.trans _ _ _ hd₁
    (Relation.EqvGen.trans _ _ _ (Relation.EqvGen.rel _ _ hmove) hd₂)

/-- Elementary step of a general-position piecewise-linear link evolution (`#9114`):
either a continuous fixed-vertex-count interval evolution or a single elementary `Δ`-move
(birth/relabelling) or its reverse (corner death). -/
inductive GeneralPositionStep : PolygonalLink ℝ E → PolygonalLink ℝ E → Prop
  | fixedCountIcc {a b : ℝ} (hab : a ≤ b) {k : ℕ} {N : Fin k → ℕ}
      (V : Icc a b → (i : Fin k) → Fin (N i + 3) → E)
      (hV : ∀ i, Continuous fun t => V t i)
      (hreal : ∀ t, ∃ L, Realizes (V t) L)
      {L L' : PolygonalLink ℝ E}
      (hL : Realizes (V ⟨a, le_rfl, hab⟩) L)
      (hL' : Realizes (V ⟨b, hab, le_rfl⟩) L') : GeneralPositionStep L L'
  | singleMove {L L' : PolygonalLink ℝ E} (h : Move L L') : GeneralPositionStep L L'
  | singleMoveRev {L L' : PolygonalLink ℝ E} (h : Move L' L) : GeneralPositionStep L L'


end PolygonalLink
end Normed
end QOU.MathlibExt.PL
