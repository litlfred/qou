/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Core.EdgeCycleDevelop

/-!
# QOU.Core.CuspHolonomy — the cusp condition makes holonomies parabolic

Walk round an ideal vertex of a glued family of ideal tetrahedra: cross faces that contain
the vertex, one after another, and multiply the face pairings as in the edge cycle,
`h_{s+1} = h_s P_s⁻¹`. Each pairing sends the vertex vector `W s` to a multiple
`c_s W (s+1)` of the next one. The **cusp condition** asks for nonzero weights `ψ s` with
`c_s² ψ (s+1) = ψ s`.

* `cusp_walk`: along the walk, `h_s W s = C_s W 0` with `ψ s = C_s² ψ 0`. So a walk that
  comes back to the vertex it started from (`W N = W 0`, `ψ N = ψ 0`) has holonomy fixing the
  vertex vector up to a sign: `h_N W 0 = ±W 0`.
* `trace_eq_of_eigen`: an element of `SL(2, ℂ)` with an eigenvector of eigenvalue `ε`,
  `ε² = 1`, has trace `2ε`. So the holonomy round a cusp is parabolic or `±1`: with the
  vertex at `∞` it is a translation `z ↦ z + b`.

This is the first part of the cusp step (milestone P3) of Poincaré's polyhedron theorem.
Ring-first, over `ℂ`.

-- Ref: [thurston1978] Ch. 4 (completeness at a cusp: the holonomy of the link is
-- Euclidean translations); [ratcliffe] §11.2 (the cusp condition)
-/

namespace QOU.Core.CuspHolonomy

open QOU.Core.PlacedTetSides QOU.Core.QuaternionPoincare QOU.Core.MobiusDivisionRing
open QOU.Core.EdgeCycleDevelop

/-- **An eigenvector with eigenvalue `±1` forces trace `±2`.** -/
theorem trace_eq_of_eigen (g : SL2C) {v : ℂ × ℂ} (hv : v ≠ 0) {ε : ℂ} (hε : ε ^ 2 = 1)
    (h : linSL g v = ε • v) : g 0 0 + g 1 1 = 2 * ε := by
  obtain ⟨x, y⟩ := v
  have hd := linSL_det g
  simp only [linSL, QOU.Core.IdealFaceForm.lin, Prod.smul_mk, smul_eq_mul,
    Prod.mk.injEq] at h
  obtain ⟨h1, h2⟩ := h
  -- `(2 − ε tr) x = 0` and `(2 − ε tr) y = 0`
  have ex : (2 * ε - (g 0 0 + g 1 1)) * x = 0 := by
    linear_combination ε * (g 1 1 - ε) * h1 - ε * g 0 1 * h2 - x * ε * hd -
      x * (ε - g 0 0 - g 1 1) * hε
  have ey : (2 * ε - (g 0 0 + g 1 1)) * y = 0 := by
    linear_combination -(ε * g 1 0) * h1 + ε * (g 0 0 - ε) * h2 - y * ε * hd -
      y * (ε - g 0 0 - g 1 1) * hε
  by_contra hne
  have hne' : 2 * ε - (g 0 0 + g 1 1) ≠ 0 := fun h0 => hne (by linear_combination -h0)
  exact hv (Prod.ext ((mul_eq_zero.mp ex).resolve_left hne')
    ((mul_eq_zero.mp ey).resolve_left hne'))

/-- **Walking round a cusp.** With pairings `P s` sending `W s` to `c s • W (s+1)`, cusp
weights `c_s² ψ (s+1) = ψ s`, and holonomies `h (s+1) = h s * (P s)⁻¹`, `h 0 = 1`: the
developed vertex stays a multiple of the first one, `h s (W s) = C • W 0`, and `ψ s = C² ψ 0`. -/
theorem cusp_walk (W : ℕ → ℂ × ℂ) (ψ : ℕ → ℂ) (P hol : ℕ → SL2C) (c : ℕ → ℂ)
    (hψ : ∀ s, ψ s ≠ 0) (hP : ∀ s, linSL (P s) (W s) = c s • W (s + 1))
    (hcusp : ∀ s, c s ^ 2 * ψ (s + 1) = ψ s) (hhol0 : hol 0 = 1)
    (hhol : ∀ s, hol (s + 1) = hol s * (P s)⁻¹) :
    ∀ s, ∃ C : ℂ, ψ s = C ^ 2 * ψ 0 ∧ linSL (hol s) (W s) = C • W 0 := by
  intro s
  induction s with
  | zero => exact ⟨1, by ring, by rw [hhol0, linSL_one, one_smul]⟩
  | succ s ih =>
    obtain ⟨C, hCψ, hCW⟩ := ih
    have hc : c s ≠ 0 := fun h0 => by
      have := hcusp s
      rw [h0] at this
      exact hψ s (by rw [← this]; ring)
    refine ⟨C * (c s)⁻¹, ?_, ?_⟩
    · have h := hcusp s
      have hinv : c s * (c s)⁻¹ = 1 := mul_inv_cancel₀ hc
      calc ψ (s + 1) = (c s ^ 2 * ψ (s + 1)) * ((c s)⁻¹) ^ 2 := by
            linear_combination (-(ψ (s + 1)) * (c s * (c s)⁻¹ + 1)) * hinv
        _ = (C * (c s)⁻¹) ^ 2 * ψ 0 := by rw [h, hCψ]; ring
    · have hW : W (s + 1) = (c s)⁻¹ • linSL (P s) (W s) := by
        rw [hP, smul_smul, inv_mul_cancel₀ hc, one_smul]
      rw [hhol, hW, linSL_smul, linSL_mul, linSL_inv_linSL, hCW, smul_smul, mul_comm]

/-- **A closed walk round a cusp has parabolic holonomy**: it fixes the vertex vector up to a
sign `ε = ±1`, and its trace is `2ε`. -/
theorem cusp_holonomy_parabolic (W : ℕ → ℂ × ℂ) (ψ : ℕ → ℂ) (P hol : ℕ → SL2C) (c : ℕ → ℂ)
    (hψ : ∀ s, ψ s ≠ 0) (hP : ∀ s, linSL (P s) (W s) = c s • W (s + 1))
    (hcusp : ∀ s, c s ^ 2 * ψ (s + 1) = ψ s) (hhol0 : hol 0 = 1)
    (hhol : ∀ s, hol (s + 1) = hol s * (P s)⁻¹) (hW0 : W 0 ≠ 0) {N : ℕ}
    (hWN : W N = W 0) (hψN : ψ N = ψ 0) :
    ∃ ε : ℂ, ε ^ 2 = 1 ∧ linSL (hol N) (W 0) = ε • W 0 ∧ (hol N) 0 0 + (hol N) 1 1 = 2 * ε := by
  obtain ⟨C, hCψ, hCW⟩ := cusp_walk W ψ P hol c hψ hP hcusp hhol0 hhol N
  rw [hWN] at hCW
  have hC : C ^ 2 = 1 := by
    rw [hψN] at hCψ
    have h0 := hψ 0
    have : (C ^ 2 - 1) * ψ 0 = 0 := by linear_combination -hCψ
    exact sub_eq_zero.mp ((mul_eq_zero.mp this).resolve_right h0)
  exact ⟨C, hC, hCW, trace_eq_of_eigen _ hW0 hC hCW⟩

end QOU.Core.CuspHolonomy
