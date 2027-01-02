import QOU.Transcendental.HyperbolicVolume.Neumann.Compare.TileLabels
import QOU.Transcendental.HyperbolicVolume.Neumann.FrameField
import QOU.Core.GluingEdgePotential
import QOU.Core.NeumannGluingEquations
import QOU.Transcendental.HyperbolicVolume.Neumann.RealPart

/-!
# The labels of a hyperbolic Dehn surgery

The data that the comparison with Neumann's formula uses: labels of the tetrahedra, their vertices with the action of the group, and the change of the
logarithms under the group.

Archimedean step: T3 LabelData
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Complex QOU.Core.IdealGluingCombinatorics QOU.Core.GluingFlags Equiv TilePt ExtendedBloch
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

variable {n : ℕ} {G : Gluing n}

/-- **Labels for the shape parameters `z`** of a surgery with the group `Γ`. -/
structure LabelData (h : G.WellFormed) (Γ : Subgroup SL2C) (z : Fin n → ℂ) where
  /-- The labels. -/
  L : TileLabels G
  /-- The ideal vertices. -/
  V : Type
  [act : MulAction Γ V]
  /-- The vertices of the tetrahedra. -/
  v : Fin n → Fin 4 → V
  /-- The elements at the faces. -/
  γ : Fin n → Fin 4 → Γ
  v_cross : ∀ i k a, a ≠ k → v (G.partner i k).1 (G.perm i k a) = γ i k • v i a
  v_ne : ∀ i a b, a ≠ b → v i a ≠ v i b
  /-- The elements of the edges. -/
  g : TetFlag n → Γ
  g_zero : ∀ x, g (step h 0 x) = g x
  g_two : ∀ x, g (step h 2 x) = g x
  g_three : ∀ x, g (step h 3 x) = γ x.1 (x.2 3) * g x
  /-- The factor. -/
  w : Γ → V → ℂ
  /-- The change of the logarithms. -/
  m : Γ → V → ℂ
  exp_m : ∀ δ c, w δ c ≠ 0 ∧ exp (2 * m δ c) = w δ c ^ 2
  w_mul : ∀ δ δ' c, w (δ * δ') c = w δ (δ' • c) * w δ' c
  m_mul : ∀ δ δ' c, m (δ * δ') c = m δ (δ' • c) + m δ' c
  L_w : ∀ i k a, L.w i k a = w (γ i k) (v i a)
  L_m : ∀ i k a, L.m i k a = m (γ i k) (v i a)
  shape : ∀ i, ∀ σ : Perm (Fin 4), Perm.sign σ = 1 → exp (logParam z (edgeKey (edgeFlag (i, σ)))) *
    (labelP (L.x i) (.v (σ 1)) (.v (σ 2)) * labelP (L.x i) (.v (σ 0)) (.v (σ 3))) =
      labelP (L.x i) (.v (σ 1)) (.v (σ 3)) * labelP (L.x i) (.v (σ 0)) (.v (σ 2))
  core : ∀ (δ δ' : Γ) c, δ • c = c → δ' • c = c → w δ c ^ 2 = 1 → ‖w δ' c‖ ≠ 1 → δ = 1

attribute [instance] LabelData.act

end QOU.HyperbolicVolume.Neumann
