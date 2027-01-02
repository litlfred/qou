import QOU.Transcendental.HyperbolicVolume.Neumann.Compare.SurgeryDeveloped
import QOU.Transcendental.HyperbolicVolume.Neumann.Compare.TilingIntegral
import QOU.Transcendental.HyperbolicVolume.Neumann.Cycle.ExistsLabelData

/-!
# The complex volume of a surgery is a sum of Rogers dilogarithms

This is the case of `DevelopedGluing.exists_labelData` in which the tetrahedra have positive orientation and form a fundamental domain.

Archimedean step: T3 Surgery.exists_labelData
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Complex MeasureTheory Set QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing QOU.Core.GluingFlags Equiv TilePt ExtendedBloch
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume
open QOU.Archimedean.ThurstonVolumeAdditivity QOU.Archimedean.IdealPoincare

attribute [local instance] mobiusAction

variable {n : ℕ} {G : Gluing n} {h : G.WellFormed} {ι : Type*} {B : Cusps h ι}

/-- **The complex volume of a surgery is `i` times a sum of Rogers dilogarithms**, modulo `π² i`. The sum is over the flags of the triangulation, for
labels that belong to the surgery. At every vertex the changes `m δ c` of the logarithms are integral multiples of one number `ω`. -/
theorem Surgery.exists_labelData (M : Surgery B) {x : ℂ} (hx : IsComplexVolume M.Γ x) : ∃ (E : LabelData h M.Γ M.tiling.shape) (X : ℂ) (k : ℤ),
    x = I * X + k * (Real.pi ^ 2 * I) ∧ cls X = ∑ i, ∑ σ : Perm (Fin 4),
      (Perm.sign σ : ℤ) • rogQuad (labelP (E.L.x i)) (E.L.c i) (v (σ 0)) (e s(σ 0, σ 1)) (f (σ 3)) o ∧
      ∀ c, ∃ ω : ℂ, ∀ δ : M.Γ, δ • c = c → ∃ a : ℤ, E.m δ c = a * ω := by
  haveI := M.countable
  have hvol : hypVolume (⋃ i, placedTet (M.tiling.place i) (M.tiling.base i) (M.tiling.shape i)) ≠ ⊤ := by
    rw [← quotientVolume_eq M.Γ M.tiling.isFundamentalDomain, quotientVolume_eq_sum_D M.Γ M.tiling]
    exact ENNReal.ofReal_ne_top
  obtain ⟨ψ, hψ⟩ := exists_hom_toSL2C M.Γ
  obtain ⟨T, hU, hs⟩ := M.exists_developed
  have key := T.exists_labelData h (iUnion_subset fun i => placedTet_subset _ _ _) M.tiling.isFundamentalDomain hvol
    (fun γ p hp e => Subtype.ext (M.free γ γ.2 p hp e)) hψ (d := 1) (fun κ hi _ _ _ => by
      rw [hU, Int.cast_one, one_mul]
      exact sum_wint_tiling M.tiling hi) hx
  rw [hs, Int.cast_one, one_mul] at key
  exact key

end QOU.HyperbolicVolume.Neumann
