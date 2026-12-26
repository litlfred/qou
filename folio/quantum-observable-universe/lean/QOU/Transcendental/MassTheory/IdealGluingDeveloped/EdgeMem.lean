import QOU.Core.EdgeWedge
import QOU.Core.CuspScaling
import QOU.Transcendental.MassTheory.IdealTetSimplex.FaceFormsDual
import QOU.Transcendental.MassTheory.IdealGluingDeveloped.Defs

/-!
# The edges of a placed tetrahedron: `edge_mem_closedTet`

One archimedean statement per module; the overview is in
`QOU.Transcendental.MassTheory.IdealGluingDeveloped`.

Archimedean step: T3 `edge_mem_closedTet`
-/

set_option autoImplicit false

namespace QOU.Archimedean.IdealPoincareGlobalStep

open Topology QOU.Core.IdealGluingCombinatorics QOU.Core.IdealGluingCycles QOU.Core.PlacedTetSides
open QOU.Core.QuaternionPoincare QOU.Core.GeodesicHermitianForm QOU.Core.GeodesicHermitianMobius
open QOU.Core.IdealTetHermitianFaces QOU.Core.DevelopedTets QOU.Core.TetHolonomy
open QOU.Core.TetTileGroup
open QOU.Archimedean.IdealPoincare QOU.Archimedean.IdealPoincare.PlacedIdealGluing

open QOU.Core.PlacedTetSides QOU.Core.CuspScaling QOU.Core.CuspWalk QOU.Core.EdgeCycleDevelop

open QOU.Core.IdealTetSideForms QOU.Core.EdgeWedge

/-- **The edges of a closed ideal tetrahedron lie in it.** If `Q` moves `∞` to the vertex `m` and `a` to
the vertex `l`, then `Q` moves the line above `a` into the tetrahedron. -/
theorem edge_mem_closedTet {n : ℕ} [NeZero n] (D : PlacedIdealGluing n) (hC : D.EdgeConditions)
    {i : Fin n} {m l : Fin 4} {Q : SL2C} {a μ ν : ℂ}
    (h1 : linSL Q (1, 0) = μ • D.vtx (i, m)) (h2 : linSL Q (a, 1) = ν • D.vtx (i, l)) {t : ℝ}
    (ht : 0 < t) (k : Fin 4) : 0 ≤ faceVal D (poincareExt (Q : SL2C) ![a.re, a.im, t]) (i, 1) k := by
  have hβ : Horiz (D.stdForms i k).β := horiz_tetForms_β _ _ _ k
  have hy : (![a.re, a.im, t] : Fin 3 → ℝ) ∈ upperHalf := ht
  have h3 := nonneg_pullSL_mul (D.stdForms i k) hβ Q⁻¹ (D.g i) hy
  rw [inv_inv] at h3
  rw [faceVal, one_mul, ← h3]
  have hβ' := horiz_pullSL_β (D.stdForms i k) hβ (Q⁻¹ * D.g i)⁻¹
  have hq : ∀ x, qb (pullSL (D.stdForms i k) (Q⁻¹ * D.g i)⁻¹) x =
      qb (pullSL (D.stdForms i k) (D.g i)⁻¹) (linSL Q x) := fun x => by
    rw [qb_pullSL _ hβ, qb_pullSL _ hβ, mul_inv_rev, inv_inv, linSL_mul]
  have hge : ∀ v, 0 ≤ qb (pullSL (D.stdForms i k) (D.g i)⁻¹) (D.vtx (i, v)) := fun v => by
    obtain ⟨h4, h5⟩ := face_forms_dual D hC i k
    by_cases hv : v = k
    · rw [hv]; exact h5.le
    · exact (h4 v hv).ge
  have hge' : ∀ v (c : ℂ), 0 ≤ qb (pullSL (D.stdForms i k) (D.g i)⁻¹) (c • D.vtx (i, v)) :=
    fun v c => by
      rw [qb_smul _ (horiz_pullSL_β _ hβ _)]
      exact mul_nonneg (Complex.normSq_nonneg c) (hge v)
  have hA := hq (1, 0)
  have hD := hq (a, 1)
  rw [h1] at hA
  rw [h2] at hD
  have hA' := hge' m μ
  have hD' := hge' l ν
  rw [← hA, qb_inf] at hA'
  rw [← hD] at hD'
  have e : (pullSL (D.stdForms i k) (Q⁻¹ * D.g i)⁻¹).eval (emb ![a.re, a.im, t]) =
      qb (pullSL (D.stdForms i k) (Q⁻¹ * D.g i)⁻¹) (a, 1) +
        (pullSL (D.stdForms i k) (Q⁻¹ * D.g i)⁻¹).A * t ^ 2 := by
    rw [eval_emb_eq_qb_add _ hβ']
    rfl
  rw [e]
  exact add_nonneg hD' (mul_nonneg hA' (sq_nonneg t))

end QOU.Archimedean.IdealPoincareGlobalStep
