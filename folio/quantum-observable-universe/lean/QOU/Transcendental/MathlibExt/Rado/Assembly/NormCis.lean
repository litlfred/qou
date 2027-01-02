/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Glue
import QOU.Transcendental.MathlibExt.Rado.Fan
import Mathlib.Analysis.SpecialFunctions.Complex.Log

/-!
# From a cell structure to a triangulation: `norm_cis`

One step of `QOU.Transcendental.MathlibExt.Rado.Assembly`.

Archimedean step: T3 `norm_cis`
-/

namespace MathlibExt.Rado

open Set Metric

/-- The point at angle `θ` on the unit circle. -/
noncomputable def cis (θ : ℝ) : ℂ := Complex.exp (θ * Complex.I)

/-- A segment run forwards (`true`) or backwards (`false`). -/
def orient {S X : Type*} (π : S → ℝ → X) (b : S × Bool) (s : ℝ) : X :=
  if b.2 then π b.1 s else π b.1 (1 - s)

/-- A finite cell structure on `X`: segments and closed cells, as described in the module
docstring. -/
structure CellStructure (X : Type) [TopologicalSpace X] where
  /-- The segments. -/
  S : Type
  [fintypeS : Fintype S]
  /-- The parametrisation of a segment. -/
  π : S → ℝ → X
  cont : ∀ σ, ContinuousOn (π σ) (Icc 0 1)
  injOn : ∀ σ, InjOn (π σ) (Icc 0 1)
  /-- Two segments meet only at their ends. -/
  meet : ∀ σ σ' s s', s ∈ Icc (0 : ℝ) 1 → s' ∈ Icc (0 : ℝ) 1 → π σ s = π σ' s' →
    (σ = σ' ∧ s = s') ∨ ((s = 0 ∨ s = 1) ∧ (s' = 0 ∨ s' = 1))
  /-- At most one segment joins two points. -/
  nomulti : ∀ σ σ', ({π σ 0, π σ 1} : Set X) = {π σ' 0, π σ' 1} → σ = σ'
  /-- The cells. -/
  F : Type
  [fintypeF : Fintype F]
  /-- The number of boundary sectors of a cell. -/
  m : F → ℕ
  three_le : ∀ f, 3 ≤ m f
  /-- The segment along each boundary sector, with its direction. -/
  bd : ∀ f, Fin (m f) → S × Bool
  /-- The closed cell. -/
  Φ : F → ℂ → X
  Φ_cont : ∀ f, ContinuousOn (Φ f) (closedBall 0 1)
  Φ_inj : ∀ f, InjOn (Φ f) (closedBall 0 1)
  Φ_bd : ∀ f (i : Fin (m f)) (s : ℝ), s ∈ Icc (0 : ℝ) 1 →
    Φ f (cis (((i : ℕ) + s) * Fan.α (m f))) = orient π (bd f i) s
  /-- An open cell meets no other closed cell. -/
  open_disj : ∀ f g z w, ‖z‖ < 1 → ‖w‖ ≤ 1 → Φ f z = Φ g w → f = g
  /-- An open cell meets no segment. -/
  open_seg : ∀ f z σ s, ‖z‖ < 1 → s ∈ Icc (0 : ℝ) 1 → Φ f z ≠ π σ s
  /-- The closed cells cover. -/
  cover : ∀ x, ∃ f, ∃ z, ‖z‖ ≤ 1 ∧ Φ f z = x

namespace CellStructure

attribute [instance] fintypeS fintypeF

variable {X : Type} [TopologicalSpace X] (C : CellStructure X)

theorem norm_cis (θ : ℝ) : ‖cis θ‖ = 1 := Complex.norm_exp_ofReal_mul_I θ

end CellStructure

end MathlibExt.Rado
