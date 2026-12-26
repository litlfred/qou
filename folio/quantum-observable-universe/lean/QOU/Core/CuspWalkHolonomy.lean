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

/-- **A walk round a cusp fixes the cusp**: the holonomy `h` of a cusp walk from `c₀` to `c` sends the
vertex vector of `c` to a nonzero multiple of that of `c₀`. -/
theorem cuspReach_vertex_ne (W : Fin n × Fin 4 → ℂ × ℂ)
    (hpv : ∀ i k m, m ≠ k → ∃ d : ℂ, d ≠ 0 ∧ linSL (pair i k) (W (i, m)) =
      d • W ((G.partner i k).1, G.perm i k m))
    {c₀ c : Fin n × Fin 4} {h : SL2C} (hr : CuspReach G pair c₀ c h) :
    ∃ κ : ℂ, κ ≠ 0 ∧ linSL h (W c) = κ • W c₀ := by
  induction hr with
  | base => exact ⟨1, one_ne_zero, by rw [linSL_one, one_smul]⟩
  | @step c h k hk _ ih =>
    obtain ⟨κ, hκ, hκW⟩ := ih
    obtain ⟨d, hd, hdW⟩ := hpv c.1 k c.2 (Ne.symm hk)
    have hW' : W ((G.partner c.1 k).1, G.perm c.1 k c.2) = d⁻¹ • linSL (pair c.1 k) (W c) := by
      rw [hdW, smul_smul, inv_mul_cancel₀ hd, one_smul]
    exact ⟨d⁻¹ * κ, mul_ne_zero (inv_ne_zero hd) hκ, by
      rw [linSL_mul, hW', linSL_smul, linSL_inv_linSL, linSL_smul, hκW, smul_smul]⟩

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

/-- **In coordinates with the cusp at `∞`, a closed holonomy is `ε · [[1, b], [0, 1]]`.** If
`g₀` sends the cusp vertex `W c₀` to a multiple of `(1, 0)` and `h` fixes `W c₀` with
eigenvalue `ε`, `ε² = 1`, then `g₀ h g₀⁻¹` has entries `ε, ·, 0, ε`; it acts on the link plane
by the translation `z ↦ z + ε b`. -/
theorem conj_closed_entries {g₀ h : SL2C} {w : ℂ × ℂ} {μ ε : ℂ} (hμ : μ ≠ 0)
    (hg₀ : linSL g₀ w = μ • ((1 : ℂ), (0 : ℂ))) (hε : ε ^ 2 = 1) (hh : linSL h w = ε • w) :
    (g₀ * h * g₀⁻¹) 0 0 = ε ∧ (g₀ * h * g₀⁻¹) 1 0 = 0 ∧ (g₀ * h * g₀⁻¹) 1 1 = ε := by
  set g := g₀ * h * g₀⁻¹ with hg
  have hw : w = μ • linSL g₀⁻¹ ((1 : ℂ), (0 : ℂ)) := by
    rw [← linSL_smul, ← hg₀, linSL_inv_linSL]
  have hμμ : μ * μ⁻¹ = 1 := mul_inv_cancel₀ hμ
  have hcol : linSL g ((1 : ℂ), (0 : ℂ)) = ε • ((1 : ℂ), (0 : ℂ)) := by
    have h1 : linSL g₀⁻¹ ((1 : ℂ), (0 : ℂ)) = μ⁻¹ • w := by
      rw [hw, smul_smul, inv_mul_cancel₀ hμ, one_smul]
    rw [hg, linSL_mul, linSL_mul, h1, linSL_smul, hh, smul_smul, linSL_smul, hg₀, smul_smul]
    congr 1
    linear_combination ε * hμμ
  have h00 : g 0 0 = ε := by
    have := congrArg Prod.fst hcol
    simpa [linSL, QOU.Core.IdealFaceForm.lin] using this
  have h10 : g 1 0 = 0 := by
    have := congrArg Prod.snd hcol
    simpa [linSL, QOU.Core.IdealFaceForm.lin] using this
  have hdet := linSL_det g
  refine ⟨h00, h10, ?_⟩
  rw [h00, h10] at hdet
  linear_combination ε * hdet - g 1 1 * hε

end QOU.Core.CuspWalkHolonomy
