import MathlibExt.IntegerLattice
import QOU.Transcendental.MathlibExt.NumberFieldSiegelCover
import QOU.Transcendental.MathlibExt.SiegelFrames
import QOU.Transcendental.MathlibExt.SiegelIntegral

/-!
# The comparison theorem in the stable range, step 1 of 3: `siegelCover`

The overview is in `QOU.Transcendental.MathlibExt.NumberFieldReductionTheory`.

Archimedean step: T3 `GeneralLinear.siegelCover`
-/

namespace MathlibExt.GeneralLinear

open Set NumberField NumberField.mixedEmbedding MeasureTheory SquareIntegrableForms Module
open scoped nonZeroDivisors

variable (K : Type) [Field K] [NumberField K] (N : ℕ)

variable {K N}

variable (K N) in
/-- **The covering property.** -/
theorem siegelCover : SiegelCover K N := by
  obtain ⟨ρ, t, c, hρ, F, hF, h⟩ := exists_siegel_cover_log (K := K) N
  obtain ⟨c', hc'⟩ := exists_isSiegel (K := K) N (t := t) (c := c) (one_pos.trans_le hρ)
  refine ⟨c', (hF.image unitOf).toFinset, fun x => ?_⟩
  obtain ⟨X, hX, γ, hγ, hS, -⟩ := h (mixedEquiv x⁻¹)
  refine ⟨unitOf γ, unitOf_mem hγ, unitOf X, (Set.Finite.mem_toFinset _).2 ⟨X, hX, rfl⟩, ?_⟩
  have h₁ := hc' x⁻¹ (unitOf γ * unitOf X) hS
  rwa [mul_inv_rev, inv_inv, map_mul, mul_inv_rev, ← map_inv, ← map_inv, mul_assoc] at h₁

end MathlibExt.GeneralLinear
