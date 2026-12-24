import QOU.Transcendental.InformationTheory.BraidDensity.Placement.NormSqExtend

/-!
# encode apply

One step of `Placement.lean`.

Archimedean step: T3 `encode_apply`
-/

namespace QOU.InformationTheory

open Finset

variable {ι κ β Y R : Type*} [Fintype ι] [Fintype κ] [Fintype β] [Fintype Y] [Fintype R]

/-- The basis vectors named by an injective map, as an isometry. -/
noncomputable def encode {f : κ → ι} (hf : Function.Injective f) :
    EuclideanSpace ℂ κ →ₗᵢ[ℂ] EuclideanSpace ℂ ι where
  toFun := extendV f
  map_add' v w := by
    funext i
    show Function.extend f (fun u => v u + w u) 0 i = Function.extend f v 0 i + Function.extend f w 0 i
    by_cases h : ∃ u, f u = i
    · obtain ⟨u, rfl⟩ := h; simp only [hf.extend_apply]
    · simp only [Function.extend_apply' _ _ _ h, Pi.zero_apply, add_zero]
  map_smul' z v := by
    funext i
    show Function.extend f (fun u => z * v u) 0 i = z * Function.extend f v 0 i
    by_cases h : ∃ u, f u = i
    · obtain ⟨u, rfl⟩ := h; simp only [hf.extend_apply]
    · simp only [Function.extend_apply' _ _ _ h, Pi.zero_apply, mul_zero]
  norm_map' v := (sq_eq_sq₀ (norm_nonneg _) (norm_nonneg _)).1 (norm_sq_extend hf v)

theorem encode_apply {f : κ → ι} (hf : Function.Injective f) (v : EuclideanSpace ℂ κ) (u : κ) :
    encode hf v (f u) = v u := hf.extend_apply _ _ _

end QOU.InformationTheory
