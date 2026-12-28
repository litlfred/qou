import QOU.Transcendental.HyperbolicVolume.Neumann.Ideal.NbhdSpace
import QOU.Transcendental.HyperbolicVolume.Neumann.Ideal.SmulUpper
import QOU.Transcendental.HyperbolicVolume.Neumann.Ideal.IdealCoord

/-!
# The neighbourhood of an ideal point is invariant under the stabilizer

Archimedean step: T1 smul_mem_idealNbhd
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Set
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.DevelopedTets
open QOU.Core.SlTwoEntries QOU.HyperbolicVolume

attribute [local instance] mobiusAction

/-- **The stabilizer preserves the neighbourhood**: a tube around the axis, or a horoball at a cusp. -/
theorem smul_mem_idealNbhd {Γ : Subgroup SL2C} {H : SL2} {κ s : ℝ} (hκ : 0 ≤ κ) (hs : 0 ≤ s)
    (hH : IsAxisCoord Γ (toSL2C H) ∧ s = 0 ∨ IsCuspCoord Γ (toSL2C H) ∧ κ = 0) {δ : SL2C} (hδ : δ ∈ Γ) (h0 : (toSL2C H * δ * (toSL2C H)⁻¹) 1 0 = 0)
    {p : Fin 3 → ℝ} (hp : p ∈ idealNbhd H (horoTube κ s)) : δ • p ∈ idealNbhd H (horoTube κ s) := by
  obtain ⟨hm, -, -⟩ := idealNbhd_space hκ hs H
  obtain ⟨hpu, hp1⟩ := (hm p).1 hp
  have hsu : ∀ g : SL2C, ∀ p ∈ upperHalfSpace, g • p ∈ upperHalfSpace := fun g p hp => (mobiusSMul_mem_iff g p).2 hp
  refine (hm _).2 ⟨hsu _ _ hpu, ?_⟩
  set g := toSL2C H * δ * (toSL2C H)⁻¹ with hg
  have e : toSL2C H • δ • p = g • toSL2C H • p := by rw [hg, smul_smul, smul_smul]; congr 1; group
  obtain ⟨h1, h2⟩ := smul_of_upper h0 (hsu (toSL2C H) p hpu)
  rw [e]
  have h3 := congrArg Complex.normSq h1
  rw [Complex.normSq_mk] at h3
  rcases hH with ⟨hH, rfl⟩ | ⟨hH, rfl⟩
  · rw [show g 0 1 = 0 from hH.diag δ hδ h0, add_zero, map_mul, map_mul, Complex.normSq_mk ((toSL2C H • p) 0)] at h3
    have hpos : 0 < Complex.normSq (g 0 0) := Complex.normSq_pos.2 fun h => by
      have := sl_det g
      rw [h, h0] at this
      simp at this
    rw [h2, show κ * ((g • toSL2C H • p) 0 ^ 2 + (g • toSL2C H • p) 1 ^ 2) + 0 = Complex.normSq (g 0 0) ^ 2 * (κ * ((toSL2C H • p) 0 ^ 2 + (toSL2C H • p) 1 ^ 2) + 0) by
      linear_combination κ * h3, mul_pow]
    exact mul_lt_mul_of_pos_left hp1 (by positivity)
  · rw [h2, hH.norm δ hδ h0, one_mul, zero_mul]
    rwa [zero_mul] at hp1

end QOU.HyperbolicVolume.Neumann
