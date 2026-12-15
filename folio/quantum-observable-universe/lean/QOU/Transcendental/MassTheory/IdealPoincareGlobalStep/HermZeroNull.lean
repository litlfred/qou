/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Core.GeodesicHermitianMobius
import Mathlib.MeasureTheory.Measure.Haar.InnerProductSpace
import Mathlib.MeasureTheory.Measure.Lebesgue.EqHaar

/-!
# A geodesic plane of `ℍ³` is a Lebesgue-null set

The zero set of a geodesic-plane form `F_H(w) = A N(w) + 2 Re(β̄ w) + D` (horizontal `β`) that is
not identically zero is a Euclidean sphere (`A ≠ 0`) or a vertical affine plane (`A = 0`). Both
have Lebesgue measure zero (`MeasureTheory.Measure.addHaar_sphere`,
`MeasureTheory.Measure.addHaar_affineSubspace`). This is the "faces are null" input of
milestone P4h: the faces of the developed tetrahedra do not carry volume.

Archimedean step: T3 volume_hermZero_eq_zero

-- Ref: [ratcliffe] §4.4 (the planes of the upper half-space model are hemispheres and
-- vertical planes)
-/

namespace QOU.Archimedean.IdealPoincareGlobalStep

open MeasureTheory Set
open QOU.Core.QuaternionPoincare QOU.Core.GeodesicHermitianForm

/-- **A geodesic plane is a null set**: the zero set in `ℝ³` of a horizontal Hermitian form
that does not vanish identically has Lebesgue measure zero. -/
theorem volume_hermZero_eq_zero (H : HermForm ℝ) (hβ : Horiz H.β)
    (hne : ∃ p : Fin 3 → ℝ, H.eval (emb p) ≠ 0) :
    MeasureTheory.volume {p : Fin 3 → ℝ | H.eval (emb p) = 0} = 0 := by
  have hev : ∀ p : Fin 3 → ℝ, H.eval (emb p) =
      H.A * (p 0 ^ 2 + p 1 ^ 2 + p 2 ^ 2) + 2 * (H.β.re * p 0 + H.β.imI * p 1) + H.D := by
    intro p
    simp only [HermForm.eval, emb, Quaternion.normSq_def', Quaternion.re_mul, Quaternion.re_star,
      Quaternion.imI_star, Quaternion.imJ_star, Quaternion.imK_star, hβ.1, hβ.2]
    ring
  by_cases hA : H.A = 0
  · -- a vertical plane `b x + c y = -D/2`
    by_cases hbc : H.β.re = 0 ∧ H.β.imI = 0
    · obtain ⟨p, hp⟩ := hne
      have hD : H.D ≠ 0 := by rw [hev, hA, hbc.1, hbc.2] at hp; simpa using hp
      have : {p : Fin 3 → ℝ | H.eval (emb p) = 0} = ∅ := by
        ext q; simp only [mem_setOf_eq, mem_empty_iff_false, iff_false, hev, hA, hbc.1, hbc.2]
        simpa using hD
      rw [this, measure_empty]
    · let L : (Fin 3 → ℝ) →ₗ[ℝ] ℝ :=
        H.β.re • LinearMap.proj 0 + H.β.imI • LinearMap.proj 1
      have hL : LinearMap.ker L ≠ ⊤ := by
        intro htop
        apply hbc
        have h0 := LinearMap.mem_ker.mp (htop ▸ Submodule.mem_top : (Pi.single 0 1 : Fin 3 → ℝ) ∈
          LinearMap.ker L)
        have h1 := LinearMap.mem_ker.mp (htop ▸ Submodule.mem_top : (Pi.single 1 1 : Fin 3 → ℝ) ∈
          LinearMap.ker L)
        simp [L] at h0 h1
        exact ⟨h0, h1⟩
      rcases eq_empty_or_nonempty {p : Fin 3 → ℝ | H.eval (emb p) = 0} with he | ⟨p₀, hp₀⟩
      · rw [he, measure_empty]
      refine measure_mono_null (t := AffineSubspace.mk' p₀ (LinearMap.ker L)) ?_
        (Measure.addHaar_affineSubspace _ _ ?_)
      · intro q hq
        rw [SetLike.mem_coe, AffineSubspace.mem_mk', vsub_eq_sub, LinearMap.mem_ker]
        simp only [mem_setOf_eq, hev, hA] at hq hp₀
        simp only [L, LinearMap.add_apply, LinearMap.smul_apply, LinearMap.proj_apply,
          Pi.sub_apply, smul_eq_mul]
        linarith
      · intro htop
        apply hL
        have := congrArg AffineSubspace.direction htop
        rwa [AffineSubspace.direction_mk', AffineSubspace.direction_top] at this
  · -- a Euclidean sphere about `(-b/A, -c/A, 0)`
    set x : EuclideanSpace ℝ (Fin 3) := WithLp.toLp 2 ![-H.β.re / H.A, -H.β.imI / H.A, 0]
    set ρ : ℝ := (H.β.re / H.A) ^ 2 + (H.β.imI / H.A) ^ 2 - H.D / H.A
    have hsub : {p : Fin 3 → ℝ | H.eval (emb p) = 0} ⊆
        WithLp.toLp 2 ⁻¹' Metric.sphere x (Real.sqrt ρ) := by
      intro p hp
      simp only [mem_setOf_eq, hev] at hp
      simp only [mem_preimage, mem_sphere_iff_norm, EuclideanSpace.norm_eq, Fin.sum_univ_three]
      congr 1
      have e0 : (![-H.β.re / H.A, -H.β.imI / H.A, 0] : Fin 3 → ℝ) 0 = -H.β.re / H.A := rfl
      have e1 : (![-H.β.re / H.A, -H.β.imI / H.A, 0] : Fin 3 → ℝ) 1 = -H.β.imI / H.A := rfl
      have e2 : (![-H.β.re / H.A, -H.β.imI / H.A, 0] : Fin 3 → ℝ) 2 = 0 := rfl
      simp only [x, PiLp.sub_apply, PiLp.toLp_apply, Real.norm_eq_abs, sq_abs, e0, e1, e2, ρ]
      field_simp
      linear_combination H.A * hp
    refine measure_mono_null hsub ?_
    rw [(PiLp.volume_preserving_toLp (Fin 3)).measure_preimage
      Metric.isClosed_sphere.measurableSet.nullMeasurableSet]
    exact Measure.addHaar_sphere _ _ _

end QOU.Archimedean.IdealPoincareGlobalStep
