/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Core.CuspWalk
import QOU.Core.EdgeCycleDevelop

/-!
# QOU.Core.CuspWalkHolonomy — a walk round a cusp moves the cusp vertex by a scalar

Let `W c ∈ ℂ²` be the vertex of corner `c = (i, m)`, and let the face pairings carry
vertices to vertices up to scalars `d`, with the cusp weights `ψ` satisfying
`d² ψ(c') = ψ(c)` (the `cusp` field of `PlacedIdealGluing.Conditions`).

* Along a walk `CuspReach c₀ c h`, the developed vertex is a multiple of the base vertex:
  `h · W c = κ W c₀` with `ψ c = κ² ψ c₀` (`cuspReach_vertex`).
* For a closed walk, `κ² = 1`, so `h` fixes the line of `W c₀` with eigenvalue `ε = κ`
  and `ε² = 1` (`cuspReach_closed`). After normalising `W c₀` to `∞`, `h` is
  `ε · [[1, b], [0, 1]]`, a translation of the link plane.

This is P3a (`QOU.Archimedean.IdealPoincareCuspStep.cuspHolonomy_parabolic_of_conditions`)
in the walk form that the developed cusp link uses.

-- Ref: [thurston1978] Ch. 4 (completeness at a cusp: parabolic holonomy); [ratcliffe] §10.2
-/

namespace QOU.Core.CuspWalkHolonomy

open QOU.Core.IdealGluingCombinatorics QOU.Core.CuspWalk QOU.Core.PlacedTetSides
open QOU.Core.QuaternionPoincare QOU.Core.EdgeCycleDevelop

variable {n : ℕ} {G : Gluing n} {pair : Fin n → Fin 4 → SL2C}

/-- **Along a cusp walk the developed vertex is a multiple of the base vertex**, with the
cusp weights scaling by the square of the multiple. -/
theorem cuspReach_vertex (W : Fin n × Fin 4 → ℂ × ℂ) (ψ : Fin n × Fin 4 → ℂ)
    (hψ : ∀ c, ψ c ≠ 0)
    (hpv : ∀ i k m, m ≠ k → ∃ d : ℂ, linSL (pair i k) (W (i, m)) =
      d • W ((G.partner i k).1, G.perm i k m) ∧
        d ^ 2 * ψ ((G.partner i k).1, G.perm i k m) = ψ (i, m))
    {c₀ c : Fin n × Fin 4} {h : SL2C} (hr : CuspReach G pair c₀ c h) :
    ∃ κ : ℂ, linSL h (W c) = κ • W c₀ ∧ ψ c = κ ^ 2 * ψ c₀ := by
  induction hr with
  | base => exact ⟨1, by rw [linSL_one, one_smul], by ring⟩
  | @step c h k hk _ ih =>
    obtain ⟨κ, hκW, hκψ⟩ := ih
    obtain ⟨d, hdW, hdψ⟩ := hpv c.1 k c.2 (Ne.symm hk)
    have hd : d ≠ 0 := by
      rintro rfl
      exact hψ c (by rw [← hdψ]; ring)
    have hdd : d * d⁻¹ = 1 := mul_inv_cancel₀ hd
    -- `W c' = d⁻¹ • pair · W c`.
    have hW' : W ((G.partner c.1 k).1, G.perm c.1 k c.2) =
        d⁻¹ • linSL (pair c.1 k) (W c) := by
      rw [hdW, smul_smul, inv_mul_cancel₀ hd, one_smul]
    refine ⟨d⁻¹ * κ, ?_, ?_⟩
    · rw [linSL_mul, hW', linSL_smul, linSL_inv_linSL, linSL_smul, hκW, smul_smul]
    · have h1 : ψ c = d ^ 2 * ψ ((G.partner c.1 k).1, G.perm c.1 k c.2) := hdψ.symm
      linear_combination (d⁻¹ ^ 2) * hκψ - (d⁻¹ ^ 2) * h1 -
        (ψ ((G.partner c.1 k).1, G.perm c.1 k c.2)) * (d * d⁻¹ + 1) * hdd

/-- **A closed cusp walk fixes the cusp vertex up to a sign**: `h · W c₀ = ε W c₀` with
`ε² = 1`. -/
theorem cuspReach_closed (W : Fin n × Fin 4 → ℂ × ℂ) (ψ : Fin n × Fin 4 → ℂ)
    (hψ : ∀ c, ψ c ≠ 0)
    (hpv : ∀ i k m, m ≠ k → ∃ d : ℂ, linSL (pair i k) (W (i, m)) =
      d • W ((G.partner i k).1, G.perm i k m) ∧
        d ^ 2 * ψ ((G.partner i k).1, G.perm i k m) = ψ (i, m))
    {c₀ : Fin n × Fin 4} {h : SL2C} (hr : CuspReach G pair c₀ c₀ h) :
    ∃ ε : ℂ, ε ^ 2 = 1 ∧ linSL h (W c₀) = ε • W c₀ := by
  obtain ⟨κ, hκW, hκψ⟩ := cuspReach_vertex W ψ hψ hpv hr
  refine ⟨κ, ?_, hκW⟩
  have h1 : (κ ^ 2 - 1) * ψ c₀ = 0 := by linear_combination -hκψ
  rcases mul_eq_zero.mp h1 with h2 | h2
  · linear_combination h2
  · exact absurd h2 (hψ c₀)

end QOU.Core.CuspWalkHolonomy
