/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MathlibExt.ChernSimonsForm.HasDerivAtTotal

/-!
# The solid torus, glued from one cube

Archimedean step: T3 `solidTorus_normalPath`
-/

set_option autoImplicit false

open MeasureTheory Set QOU.Core.ChernSimonsVariation

namespace MathlibExt.ChernSimonsForm

/-- **The solid torus**: the unit cube with the top glued to the bottom. The four other sides form
the boundary torus. Its first coordinate goes around the square, its second coordinate is the
height. -/
noncomputable def solidTorus : CubedManifold Unit where
  bdry := {((), 0, true), ((), 0, false), ((), 1, true), ((), 1, false)}
  mate f := ((), f.2.1, !f.2.2)
  mate_mate f := by simp
  mate_mem := by decide
  lin _ l k := if l = k then 1 else 0
  glue _ := id
  glue_affine f y l := by simp
  glue_square _ _ := MeasurePreserving.id _
  glue_orient := by
    rintro ⟨⟨⟩, i, b⟩ h
    fin_cases i
    · cases b <;> simp at h
    · cases b <;> simp at h
    · cases b <;> simp [planeDet, Side.sgn]
  chart f := ![![f.2.sgn / 4, 0], ![0, 1]]
  area := by
    rw [Finset.sum_insert (by decide), Finset.sum_insert (by decide),
      Finset.sum_insert (by decide), Finset.sum_singleton]
    simp [planeDet, Side.sgn]
    norm_num

variable {𝔸 : Type*} [NormedRing 𝔸] [NormedAlgebra ℂ 𝔸]

/-- On the solid torus the connections `β(t) H dz` are a path of flat connections in normal form,
with trivial holonomy along the square. -/
theorem solidTorus_normalPath (H : 𝔸) {β : ℝ → ℂ} (hβ : ContDiff ℝ 2 β) :
    NormalPath solidTorus (fun _ p j => if j = 2 then β p.1 • H else 0) H 0 β where
  smooth _ j := by
    by_cases h : j = 2
    · simp only [h, ite_true]
      exact (((ContinuousLinearMap.id ℂ ℂ).smulRight H).restrictScalars ℝ).contDiff.comp
        (hβ.comp contDiff_fst)
    · simp only [h, ite_false]
      exact contDiff_const
  flat _ p i j := by
    have hz : ∀ i j, jet (fun (p : ℝ × (Fin 3 → ℝ)) (j : Fin 3) =>
        if j = 2 then β p.1 • H else 0) p i j = 0 := by
      intro i j
      rw [jet]
      by_cases h : j = 2
      · simp only [h, ite_true]
        have h1 : HasFDerivAt (fun q : ℝ × (Fin 3 → ℝ) => β q.1 • H) _ p :=
          (((hβ.differentiable (by norm_num) p.1).hasFDerivAt).comp p hasFDerivAt_fst).smul_const H
        rw [h1.fderiv]
        simp
      · simp only [h, ite_false]
        simp
    rw [curvature, hz, hz]
    by_cases hi : i = 2 <;> by_cases hj : j = 2 <;> simp [hi, hj]
  glued := by
    rintro ⟨⟨⟩, i, b⟩ h t y - k
    fin_cases k <;> simp [restr, solidTorus] <;> rfl
  normal := by
    rintro ⟨⟨⟩, i, b⟩ h t y - k
    fin_cases i
    · fin_cases k <;> simp [restr, solidTorus]
    · fin_cases k <;> simp [restr, solidTorus]
    · cases b <;> simp [solidTorus] at h

end MathlibExt.ChernSimonsForm
