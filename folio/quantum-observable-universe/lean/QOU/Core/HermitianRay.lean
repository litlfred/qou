import QOU.Core.HermitianFrame
import QOU.Core.HyperbolicVolume.HermAct

/-!
# The vertex matrices of an ideal tetrahedron

The vertex `m` of an ideal tetrahedron is the ray of a Hermitian matrix of rank one, `T.ray m`. If
`g ∈ SL₂(ℂ)` moves the line of a vertex vector to that of another, it moves the ray to the ray. So if `g`
moves the four vertices of `T₀` to those of `T`, it moves the face functions of `T` to positive multiples of
those of `T₀`.
-/

set_option autoImplicit false

namespace QOU.Core.HermitianCone

open QOU.HyperbolicVolume QOU.Core.PlacedTetSides QOU.Core.QuaternionPoincare

theorem rk_smul (c : ℂ) (v : ℂ × ℂ) : rk (c • v) = Complex.normSq c • rk v := by
  simp only [rk, Prod.smul_fst, Prod.smul_snd, smul_eq_mul, map_mul, Prod.smul_mk,
    Complex.real_smul, ← Complex.mul_conj]
  refine Prod.ext rfl (Prod.ext ?_ rfl)
  ring

namespace Frame

/-- The vertex matrix `m` of an ideal tetrahedron. -/
noncomputable def ray (T : Frame) (m : Fin 4) : ℝ × ℂ × ℝ := T.w m • rk (T.v m)

/-- A matrix that moves a vertex to a vertex moves the ray to the ray. -/
theorem hermAct_ray {T T' : Frame} {g : SL2C} {a b : Fin 4} {c : ℂ} (hc : c ≠ 0)
    (h : linSL g (T.v a) = c • T'.v b) :
    ∃ α : ℝ, 0 < α ∧ hermAct (ent (ofSL g)) (T.ray a) = α • T'.ray b := by
  refine ⟨T.w a * Complex.normSq c * (T'.w b)⁻¹, mul_pos (mul_pos (T.w_pos a)
    (Complex.normSq_pos.2 hc)) (inv_pos.2 (T'.w_pos _)), ?_⟩
  rw [ray, hermAct_smul, hermAct_rk, h, rk_smul, ray, smul_smul, smul_smul, mul_assoc _ _ (T'.w _),
    inv_mul_cancel₀ (T'.w_pos _).ne', mul_one]

/-- **A matrix that moves the vertices moves the faces.** -/
theorem l_hermAct {T₀ T : Frame} {g : SL2C}
    (h : ∀ m, ∃ c : ℂ, c ≠ 0 ∧ linSL g (T₀.v m) = c • T.v m) (k : Fin 4) :
    ∃ α : ℝ, 0 < α ∧ ∀ X, T.l k (hermAct (ent (ofSL g)) X) = α * T₀.l k X := by
  choose c hc h using h
  choose α hα h using fun m => hermAct_ray (hc m) (h m)
  refine ⟨α k, hα k, fun X => ?_⟩
  have hs : ∀ f : Fin 4 → ℝ × ℂ × ℝ, T.l k (∑ m, f m) = ∑ m, T.l k (f m) :=
    fun f => map_sum (T.l_linear k).mk' f Finset.univ
  conv_lhs => rw [← T₀.mat_l X, mat, hermAct_sum, hs]
  rw [Finset.sum_eq_single k]
  · rw [← hermAct_smul, show T₀.w k • rk (T₀.v k) = T₀.ray k from rfl, hermAct_smul, h, T.l_smul, T.l_smul, ray, T.dual,
      if_pos rfl]
    ring
  · intro m _ hm
    rw [← hermAct_smul, show T₀.w m • rk (T₀.v m) = T₀.ray m from rfl, hermAct_smul, h, T.l_smul, T.l_smul, ray, T.dual,
      if_neg hm.symm, mul_zero, mul_zero]
  · simp

end Frame

end QOU.Core.HermitianCone
