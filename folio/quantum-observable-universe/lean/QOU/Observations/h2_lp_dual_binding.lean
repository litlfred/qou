import Mathlib.Algebra.Order.Ring.Abs

/-!
# QOU.Molecular.h2_lp_dual_binding

**Conditional form.** The paper's statement `prop:h2-lp-dual-binding` is
`QOU.Molecular.SelectionStatements.h2_interleaved_least`, which needs no selection hypothesis. This file
keeps the consequences of an assumed selection:
*The LP dual of the H₂ molecular braid selects the interleaved ordering `[𝔭₁, e₂, 𝔭₂, e₁]`
as the ground state, with molecular volume `Φ₁^{H₂} = Σ_{i=0..2} logMag |V̂ᵢ^{H₂}|` and
non-negative binding shadow price `y_cov* = Φ₁^sep − Φ₁^{H₂} ≥ 0`.*

Stated over any ordered commutative ring `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`
(`0` `ℝ` imports). The real-logarithm instantiation (`R := ℝ`, `logMag := Real.log`) lives in
`QOU.Transcendental.Observations.h2_lp_dual_bindingReal`.
-/

set_option autoImplicit false

namespace QOU.Molecular

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- Data of the H₂ LP-dual-binding claim over an ordered commutative ring `R`.
All fields are inputs; none is the conclusion. -/
class H2LpDualBindingContext (R : Type*) [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] where
  /-- Logarithmic magnitude functional (`Real.log` in the archimedean specialization). -/
  logMag : R → R
  /-- Traced volume `V̂ᵢ^{H₂}` of the three crossings (indices `0..2`). -/
  V_hat_H2 : Fin 3 → R
  /-- The molecular `Φ₁` for H₂, defined as the sum of the log-magnitudes of the traced volumes. -/
  Phi1_H2 : R
  /-- `Φ₁^{H₂}` is the sum of the three log-magnitudes (definitional input). -/
  Phi1_H2_def :
    Phi1_H2 = logMag |V_hat_H2 0| + (logMag |V_hat_H2 1| + logMag |V_hat_H2 2|)
  /-- `Φ₁` of every strand ordering `π ∈ S₄`. -/
  Phi1_of_ordering : (Fin 4 → Fin 4) → R
  /-- The interleaved ground-state ordering `[𝔭₁, e₂, 𝔭₂, e₁]`. -/
  interleaved : Fin 4 → Fin 4
  /-- Its `Φ₁` is the molecular volume `Φ₁^{H₂}` (definitional link). -/
  interleaved_is_H2 : Phi1_of_ordering interleaved = Phi1_H2
  /-- The separated (two-isolated-atoms) ordering. -/
  separated : Fin 4 → Fin 4
  /-- The separated-atom reference value `Φ₁^sep` (definitional link). -/
  Phi1_sep : R
  /-- `Φ₁` of the separated ordering equals `Φ₁^sep` (definitional link). -/
  separated_is_sep : Phi1_of_ordering separated = Phi1_sep

/-- §3b-cond conjecture class carrying the ground-state minimisation hypothesis over `S₄`. -/
class H2GroundStateSelection (ctx : H2LpDualBindingContext R) : Prop where
  /-- The interleaved ordering achieves the minimum `Φ₁` over all `S₄` orderings. -/
  ground_state_minimises :
    ∀ π : Fin 4 → Fin 4,
      ctx.Phi1_of_ordering ctx.interleaved ≤ ctx.Phi1_of_ordering π

/-- **H₂ molecular-volume decomposition** — derived sorry-free. -/
-- Ref: [leitner2026] quantum-observable-universe/molecular-construction/h2-lp-dual-binding.md
theorem h2_molecular_volume_decomposition [ctx : H2LpDualBindingContext R] :
    ctx.Phi1_H2 = ctx.logMag |ctx.V_hat_H2 0| + ctx.logMag |ctx.V_hat_H2 1| +
                  ctx.logMag |ctx.V_hat_H2 2| := by
  rw [ctx.Phi1_H2_def, ← add_assoc]

/-- **Theorem (conditional on `H2GroundStateSelection`)** — H₂ binding shadow price non-negative:
`0 ≤ Φ₁^sep − Φ₁^{H₂}`. -/
-- Ref: [bertsimas1997] https://www.isbns.net/isbn/9781886529199 (LP duality, ground-state shadow price)
-- Ref: [leitner2026] quantum-observable-universe/molecular-construction/h2-lp-dual-binding.md
theorem h2_binding_nonneg (ctx : H2LpDualBindingContext R)
    [hc : H2GroundStateSelection ctx] :
    0 ≤ ctx.Phi1_sep - ctx.Phi1_H2 := by
  have hmin := hc.ground_state_minimises ctx.separated
  rw [ctx.interleaved_is_H2, ctx.separated_is_sep] at hmin
  exact sub_nonneg.mpr hmin

/-- **Theorem (conditional on `H2GroundStateSelection`)** — resolving declaration for
`lean.ref` `qou:QOU.Molecular.h2_lp_dual_binding`. -/
-- Ref: [bertsimas1997] https://www.isbns.net/isbn/9781886529199 (LP duality, ground-state selection)
-- Ref: [leitner2026] quantum-observable-universe/molecular-construction/h2-lp-dual-binding.md
theorem h2_lp_dual_binding (ctx : H2LpDualBindingContext R)
    [hc : H2GroundStateSelection ctx] :
    (ctx.Phi1_H2 = ctx.logMag |ctx.V_hat_H2 0| + ctx.logMag |ctx.V_hat_H2 1| +
                   ctx.logMag |ctx.V_hat_H2 2|) ∧
    0 ≤ ctx.Phi1_sep - ctx.Phi1_H2 :=
  ⟨h2_molecular_volume_decomposition, h2_binding_nonneg ctx⟩

end QOU.Molecular
