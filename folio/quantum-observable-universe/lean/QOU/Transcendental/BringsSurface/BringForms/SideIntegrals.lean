/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.BringsSurface.CurveTriangulation.ChamberPeriods
import QOU.BringsSurface.CurveTriangulation.TriangleSides
import QOU.Transcendental.BringsSurface.BringForms.ExistsIntegrals

/-!
# The integrals over the fundamental triangle and its mirror image

Let `P j` and `Q j` be the primitives of the form of the coordinate `xⱼ` along the fundamental
triangle and along its mirror image, with the value `0` at the corner of order 5. On the two sides
at this corner they agree up to the reflections. On the third side they differ by constants, and
these five constants depend linearly on two complex numbers `α` and `β`.

**Why.** On a side the mirror image of the triangle is its image under a permutation, so the two
primitives differ by a constant there. The five constants are of the two forms `p ∘ s₂ + p ∘ s₅` and
`p' ∘ s₄ + p' ∘ s₅` with `Σ pⱼ = Σ p'ⱼ = 0`, and the vectors of both forms are a plane.

Archimedean step: T2 `BringSetup.exists_side_integrals`
-/

set_option autoImplicit false

open Equiv

open scoped Manifold

open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected
    CompactSurface

open QOU.Brings.CurveChambers QOU.Brings.ChamberTable MathlibExt.FormPrimitive
    QOU.Brings.TriangleSides

namespace RiemannSurfaceField

variable {X : CompactRiemannSurface} (B : BringSetup X)

/-- A corner as a point of the triangle. -/
def cor (k : Fin 3) : Tri := ⟨corner ℝ k, corner_mem k⟩

theorem BringSetup.exists_side_integrals {Λ : AddSubgroup ℂ} (hΛ : IsDiscreteGroup Λ) {u : X.X → ℂ}
    (hu : IsTorusMap Λ (form B.F B.r coeffB) u) :
    ∃ (P Q : Fin 5 → Tri → ℂ) (α β : ℂ),
      (∀ j, IsPrimAlong (form B.F B.r (Pi.single j 1)) (fun t : Tri => B.s t) (P j)) ∧
      (∀ j, IsPrimAlong (form B.F B.r (Pi.single j 1)) (fun t : Tri => B.S.kappa (B.s t)) (Q j)) ∧
      (∀ j, P j (cor 0) = 0 ∧ Q j (cor 0) = 0) ∧
      (∀ t : Tri, t.1 1 = 0 → ∀ j, Q j t = P (s4 j) t) ∧
      (∀ t : Tri, t.1 2 = 0 → ∀ j, Q j t = P (s2 j) t) ∧
      ∀ t : Tri, t.1 0 = 0 → ∀ j, Q j t + P (s5 j) t = α * (cA j / 3) + β * (cB j / 15) := by
  have hk : Continuous fun t : Tri => B.S.kappa (B.s t) :=
    (B.model.continuous_symmetries B.S).2.comp B.cont
  obtain ⟨P, hP, hP0⟩ := B.exists_integrals hΛ hu B.cont (cor 0)
  obtain ⟨Q, hQ, hQ0⟩ := B.exists_integrals hΛ hu hk (cor 0)
  haveI : PreconnectedSpace Tri :=
    isPreconnected_iff_preconnectedSpace.1 (convex_stdSimplex ℝ (Fin 3)).isPreconnected
  have hsum := B.sum_integrals B.cont hP hP0
  -- the two primitives on a side
  have side : ∀ e : Fin 3, ∀ j : Fin 5, ∀ t t' : Tri, t.1 e = 0 → t'.1 e = 0 →
      Q j t - ((Perm.sign (QOU.Brings.ChamberTable.std e) : ℤ) : ℂ) *
          P (QOU.Brings.ChamberTable.std e j) t =
        Q j t' - ((Perm.sign (QOU.Brings.ChamberTable.std e) : ℤ) : ℂ) *
            P (QOU.Brings.ChamberTable.std e j) t' := fun e j t t' ht ht' => by
    let D := {t : Tri // t.1 e = 0}
    haveI : PreconnectedSpace D := by
      have h1 : Convex ℝ {t : Fin 3 → ℝ | t ∈ Tri ∧ t e = 0} := by
        rintro x ⟨hx, hx0⟩ y ⟨hy, hy0⟩ a b ha hb hab
        exact ⟨convex_stdSimplex ℝ _ hx hy ha hb hab, by simp [hx0, hy0]⟩
      have h2 := isPreconnected_iff_preconnectedSpace.1 h1.isPreconnected
      let φ : {t : Fin 3 → ℝ | t ∈ Tri ∧ t e = 0} → D := fun t => ⟨⟨t.1, t.2.1⟩, t.2.2⟩
      have hφ : Continuous φ := by fun_prop
      have h3 : Function.Surjective φ := fun t => ⟨⟨t.1.1, t.1.2, t.2⟩, rfl⟩
      exact ⟨h3.range_eq ▸ isPreconnected_range hφ⟩
    have hv : Continuous (Subtype.val : D → Tri) := continuous_subtype_val
    have h1 := (hQ j).comp hv
    have h2 := (B.isPrimAlong_act hP (QOU.Brings.ChamberTable.std e) (Pi.single j 1)).comp hv
    have h3 : (fun z : Tri => B.S.act (QOU.Brings.ChamberTable.std e) (B.s z)) ∘ (Subtype.val : D →
        Tri) =
        (fun t : Tri => B.S.kappa (B.s t)) ∘ (Subtype.val : D → Tri) :=
      funext fun z : D => (B.std e z.1 z.1.2 z.2).symm
    rw [h3] at h2
    have h4 := h1.sub_eq (hk.comp hv) h2 ⟨t, ht⟩ ⟨t', ht'⟩
    have h5 : ∀ t : Tri, ∑ i, (Pi.single j 1 : Fin 5 → ℂ) (QOU.Brings.ChamberTable.std e i) *
        P i t = P (QOU.Brings.ChamberTable.std e j) t := by
      intro t
      rw [Finset.sum_eq_single (QOU.Brings.ChamberTable.std e j)]
      · rw [← Perm.mul_apply, std_sq, Perm.one_apply, Pi.single_eq_same, one_mul]
      · intro i _ hi
        rw [Pi.single_eq_of_ne, zero_mul]
        rintro rfl
        exact hi (by rw [← Perm.mul_apply, std_sq, Perm.one_apply])
      · simp
    simpa only [Function.comp_apply, h5] using h4
  have c0 : ∀ k e : Fin 3, e ≠ k → (cor k).1 e = 0 := fun k e h => corner_ne h
  have sg0 : ((Perm.sign (QOU.Brings.ChamberTable.std 0) : ℤ) : ℂ) = -1 := by
    rw [show Perm.sign (QOU.Brings.ChamberTable.std 0) = -1 by decide]; simp
  have sg1 : ((Perm.sign (QOU.Brings.ChamberTable.std 1) : ℤ) : ℂ) = 1 := by
    rw [show Perm.sign (QOU.Brings.ChamberTable.std 1) = 1 by decide]; simp
  have sg2 : ((Perm.sign (QOU.Brings.ChamberTable.std 2) : ℤ) : ℂ) = 1 := by
    rw [show Perm.sign (QOU.Brings.ChamberTable.std 2) = 1 by decide]; simp
  have h1 : ∀ t : Tri, t.1 1 = 0 → ∀ j, Q j t = P (s4 j) t := fun t ht j => by
    have h := side 1 j t (cor 0) ht (c0 0 1 (by decide))
    rw [hQ0, hP0, sg1] at h
    have h' : Q j t - 1 * P (s4 j) t = 0 - 1 * 0 := h
    linear_combination h'
  have h2 : ∀ t : Tri, t.1 2 = 0 → ∀ j, Q j t = P (s2 j) t := fun t ht j => by
    have h := side 2 j t (cor 0) ht (c0 0 2 (by decide))
    rw [hQ0, hP0, sg2] at h
    have h' : Q j t - 1 * P (s2 j) t = 0 - 1 * 0 := h
    linear_combination h'
  have h3 : ∀ t : Tri, t.1 0 = 0 → ∀ j, Q j t + P (s5 j) t = P (s2 j) (cor 1) + P (s5 j) (cor 1) :=
    fun t ht j => by
      have h := side 0 j t (cor 1) ht (c0 1 0 (by decide))
      rw [sg0, h2 _ (c0 1 2 (by decide))] at h
      have h' : Q j t - -1 * P (s5 j) t = P (s2 j) (cor 1) - -1 * P (s5 j) (cor 1) := h
      linear_combination h'
  have h4 : ∀ j, P (s2 j) (cor 1) + P (s5 j) (cor 1) = P (s4 j) (cor 2) + P (s5 j) (cor 2) :=
    fun j => by
      rw [← h3 (cor 2) (c0 2 0 (by decide)), h1 _ (c0 2 1 (by decide))]
  have e1 := hsum (cor 1)
  have e2 := hsum (cor 2)
  rw [Fin.sum_univ_five] at e1 e2
  have k0 := h4 0
  have k1 := h4 1
  have k2 := h4 2
  have k3 := h4 3
  have k4 := h4 4
  rw [show s2 0 = 3 by decide, show s5 0 = 0 by decide, show s4 0 = 0 by decide] at k0
  rw [show s2 1 = 1 by decide, show s5 1 = 1 by decide, show s4 1 = 2 by decide] at k1
  rw [show s2 2 = 4 by decide, show s5 2 = 2 by decide, show s4 2 = 1 by decide] at k2
  rw [show s2 3 = 0 by decide, show s5 3 = 4 by decide, show s4 3 = 4 by decide] at k3
  rw [show s2 4 = 2 by decide, show s5 4 = 3 by decide, show s4 4 = 3 by decide] at k4
  refine ⟨P, Q, P 1 (cor 1) + 2 * (P 0 (cor 1) + P 4 (cor 1)),
    5 * (P 0 (cor 1) + P 4 (cor 1)) - 5 * P 1 (cor 1),
    hP, hQ, fun j => ⟨hP0 j, hQ0 j⟩, h1, h2, fun t ht j => ?_⟩
  rw [h3 t ht j]
  fin_cases j
  · show P (s2 0) (cor 1) + P (s5 0) (cor 1) = _ * (((-3 : ℤ) : ℂ) / 3) + _ * (((6 : ℤ) : ℂ) / 15)
    rw [show s2 0 = 3 by decide, show s5 0 = 0 by decide]
    push_cast
    linear_combination k1 - k2 + e1
  · show P (s2 1) (cor 1) + P (s5 1) (cor 1) = _ * (((2 : ℤ) : ℂ) / 3) + _ * (((-4 : ℤ) : ℂ) / 15)
    rw [show s2 1 = 1 by decide, show s5 1 = 1 by decide]
    push_cast
    linear_combination 0 * e1
  · show P (s2 2) (cor 1) + P (s5 2) (cor 1) = _ * (((2 : ℤ) : ℂ) / 3) + _ * (((-4 : ℤ) : ℂ) / 15)
    rw [show s2 2 = 4 by decide, show s5 2 = 2 by decide]
    push_cast
    linear_combination k2 - k1
  · show P (s2 3) (cor 1) + P (s5 3) (cor 1) = _ * (((1 : ℤ) : ℂ) / 3) + _ * (((1 : ℤ) : ℂ) / 15)
    rw [show s2 3 = 0 by decide, show s5 3 = 4 by decide]
    push_cast
    linear_combination 0 * e1
  · show P (s2 4) (cor 1) + P (s5 4) (cor 1) = _ * (((-2 : ℤ) : ℂ) / 3) + _ * (((1 : ℤ) : ℂ) / 15)
    rw [show s2 4 = 2 by decide, show s5 4 = 3 by decide]
    push_cast
    linear_combination e1

end RiemannSurfaceField
