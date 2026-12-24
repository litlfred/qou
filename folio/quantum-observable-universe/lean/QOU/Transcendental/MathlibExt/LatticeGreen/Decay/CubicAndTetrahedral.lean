import QOU.Transcendental.MathlibExt.LatticeGreen.Decay.GreenEquation
import Mathlib.Analysis.SpecialFunctions.Gaussian.GaussianIntegral

/-!
# The Green functions of the cubic and tetrahedral lattices

The nearest-neighbour walk on `ℤ^d` and on the face-centred cubic lattice, and the bundled statement
`lattice_green_decay`.
-/

set_option autoImplicit false

open MeasureTheory Real Filter Topology Set

namespace LatticeWalk.Decay

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-! ### The cubic lattice in every dimension -/

/-- **The Green function of `ℤ^d`:** `|x|^(d-2) G(x) → Γ(d/2 - 1) / (4 π^(d/2))` for `d ≥ 3`. -/
theorem tendsto_green_cubic (hd : 3 ≤ Fintype.card ι) :
    Tendsto (fun x => √(sq (castVec x)) ^ (Fintype.card ι - 2) * (cubicWalk ℝ ι).green x) cofinite
      (𝓝 (Gamma ((Fintype.card ι : ℝ) / 2 - 1) / (4 * π ^ ((Fintype.card ι : ℝ) / 2)))) := by
  have := Walk.tendsto_green_iso hd two_pos (quad_cubicWalk (ι := ι))
  rwa [show (2 * 2 : ℝ) = 4 by norm_num] at this

/-! ### The tetrahedral (face-centred cubic) lattice -/

/-- **The Green function of the tetrahedral lattice** decays like `1 / (8 π |X|)`, where `X` is the
position in Euclidean coordinates (nearest-neighbour distance `√2`). -/
theorem tendsto_green_fcc : Tendsto
    (fun n => √((fccPos n 0 : ℝ) ^ 2 + fccPos n 1 ^ 2 + fccPos n 2 ^ 2) * (fccWalk ℝ).green n)
    cofinite (𝓝 (1 / (8 * π))) := by
  obtain ⟨s, hs⟩ : ∃ s : ℝˣ, (s : ℝ) = √8 := ⟨Units.mk0 (√8) (by positivity), rfl⟩
  have hs2 : (s : ℝ) ^ 2 = 8 := by rw [hs, sq_sqrt (by norm_num)]
  have h := ((fccFrame s hs2).tendsto_green (by simp)).const_mul √8
  have hdet : LinearMap.det (((fccFrame s hs2).A : (Fin 3 → ℝ) ≃ₗ[ℝ] (Fin 3 → ℝ)) :
      (Fin 3 → ℝ) →ₗ[ℝ] (Fin 3 → ℝ)) = 4 * √8 := (det_fccA s hs2).trans (by rw [hs])
  rw [hdet, abs_of_pos (by positivity)] at h
  convert h using 1
  · funext n
    rw [← sq_fccFrame s hs2, sqrt_mul (by norm_num), Walk.Frame.rad]
    simp [mul_assoc]
  · congr 1
    rw [Fintype.card_fin, show ((3 : ℕ) : ℝ) / 2 - 1 = 1 / 2 by norm_num, Gamma_one_half_eq,
      show ((3 : ℕ) : ℝ) / 2 = 1 + 1 / 2 by norm_num, rpow_add pi_pos, rpow_one, ← sqrt_eq_rpow]
    have h1 : √8 ≠ 0 := by positivity
    have h2 : √π ≠ 0 := by positivity
    field_simp; norm_num

/-- **Decay of lattice Green functions.** In dimension `d ≥ 3`, for a finite-range symmetric walk
whose steps generate `ℤ^d`:

1. `green` is the only solution of the Green equation that tends to zero at infinity;
2. there are coordinates in which the quadratic form is the sum of squares, and in all of them
   `|x|^(d-2) G(x)` tends to `Γ(d/2 - 1) / (2 π^(d/2) |det A|)`;
3. if the form is `c |θ|²`, then `|x|^(d-2) G(x) → Γ(d/2 - 1) / (2 c π^(d/2))` for the Euclidean
   length, in particular with `c = 2` for the nearest-neighbour walk on `ℤ^d`;
4. on the face-centred cubic lattice `|X| G → 1 / (8 π)`. -/
theorem lattice_green_decay :
    (∀ (W : Walk ℝ ι), 3 ≤ Fintype.card ι →
      (∀ f : (ι → ℤ) → ℝ, f = W.green ↔
        (∀ x, ∑ y ∈ W.w.support, W.w y * (f x - f (x + y)) = if x = 0 then 1 else 0) ∧
          Tendsto f cofinite (𝓝 0)) ∧
      Nonempty W.Frame ∧
      (∀ F : W.Frame, Tendsto (fun x => F.rad x ^ (Fintype.card ι - 2) * W.green x) cofinite
        (𝓝 (Gamma ((Fintype.card ι : ℝ) / 2 - 1) / (2 * π ^ ((Fintype.card ι : ℝ) / 2) *
          |LinearMap.det (F.A : (ι → ℝ) →ₗ[ℝ] (ι → ℝ))|)))) ∧
      ∀ c > 0, (∀ θ, W.quad θ = c * sq θ) →
        Tendsto (fun x => √(sq (castVec x)) ^ (Fintype.card ι - 2) * W.green x) cofinite
          (𝓝 (Gamma ((Fintype.card ι : ℝ) / 2 - 1) /
            (2 * c * π ^ ((Fintype.card ι : ℝ) / 2))))) ∧
    (∀ θ, (cubicWalk ℝ ι).quad θ = 2 * sq θ) ∧
    Tendsto (fun n => √((fccPos n 0 : ℝ) ^ 2 + fccPos n 1 ^ 2 + fccPos n 2 ^ 2) *
      (fccWalk ℝ).green n) cofinite (𝓝 (1 / (8 * π))) :=
  ⟨fun W hd => ⟨W.eq_green_iff hd, W.exists_frame, fun F => F.tendsto_green hd,
    fun _ hc h => Walk.tendsto_green_iso hd hc h⟩, quad_cubicWalk, tendsto_green_fcc⟩

end LatticeWalk.Decay
