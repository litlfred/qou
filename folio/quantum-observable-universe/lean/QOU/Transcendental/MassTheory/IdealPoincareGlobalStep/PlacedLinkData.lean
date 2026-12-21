/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Core.PlacedTetSides
import QOU.Core.EdgeCycleDevelop
import QOU.Core.CuspLinkTriangle
import QOU.Transcendental.MassTheory.IdealPoincarePolyhedron

/-!
# The link data of a placed ideal gluing

A placed ideal gluing `D` that satisfies its conditions gives the two inputs the cusp-link
tiling needs, in the vertex vectors `vtx (i, k) = (V i k 0, V i k 1)`:

* a nowhere-zero weight `ψ` on corners, such that each face pairing carries the vertex vector
  of a corner to a nonzero multiple `d` of the partner's, with `d² ψ(partner) = ψ(corner)`;
* for each tetrahedron `i`, the vertex vectors are nonzero multiples of the standard chimney
  vectors `g_i·(1,0)`, `g_i·(e^{it}, 1)`, `g_i·(e^{i(t+2γ)}, 1)`, `g_i·(e^{i(t+2γ+2α)}, 1)`.

The pairing multiple is nonzero because the pairing is invertible and no vertex vector is zero.

Archimedean step: T3 placed_link_data

-- Ref: [thurston1978] Ch. 4 (the link of an ideal vertex)
-/

namespace QOU.Archimedean.IdealPoincare

open Complex QOU.Core.QuaternionPoincare QOU.Core.MobiusDivisionRing QOU.Core.IdealFaceForm
open QOU.Core.IdealTetSideForms QOU.Core.PlacedTetSides QOU.Core.IdealGluingCombinatorics
open QOU.Core.CuspLinkTriangle

namespace PlacedIdealGluing

variable {n : ℕ} (D : PlacedIdealGluing n)

/-- The vertex vector of the corner `c`, in `ℂ × ℂ`. -/
def vtx (c : Fin n × Fin 4) : ℂ × ℂ := (D.V c.1 c.2 0, D.V c.1 c.2 1)

/-- **The link data of a placed ideal gluing.** -/
theorem placed_link_data [NeZero n] (hC : D.Conditions) :
    (∃ ψ : Fin n × Fin 4 → ℂ, (∀ c, ψ c ≠ 0) ∧ ∀ i k x, x ≠ k → ∃ d : ℂ, d ≠ 0 ∧
      linSL (D.pair i k) (D.vtx (i, x)) = d • D.vtx ((D.partner i k).1, D.perm i k x) ∧
      d ^ 2 * ψ ((D.partner i k).1, D.perm i k x) = ψ (i, x)) ∧
    (∀ i, ∃ κ : Fin 4 → ℂ, (∀ k, κ k ≠ 0) ∧ ∀ k, D.vtx (i, k) =
      (![κ 0 • linSL (D.g i) (1, 0), κ 1 • linSL (D.g i) (Complex.exp (↑(D.t i) * I), 1),
        κ 2 • linSL (D.g i) (Complex.exp (↑(D.t i + 2 * D.γ i) * I), 1),
        κ 3 • linSL (D.g i) (Complex.exp (↑(D.t i + 2 * D.γ i + 2 * D.α i) * I), 1)] :
          Fin 4 → ℂ × ℂ) k) ∧
    ∀ i a b, a ≠ b → vdet (D.vtx (i, a)) (D.vtx (i, b)) ≠ 0 := by
  -- the vertex vectors in standard form
  have hform : ∀ i, ∃ κ : Fin 4 → ℂ, (∀ k, κ k ≠ 0) ∧ ∀ k, D.vtx (i, k) =
      (![κ 0 • linSL (D.g i) (1, 0), κ 1 • linSL (D.g i) (Complex.exp (↑(D.t i) * I), 1),
        κ 2 • linSL (D.g i) (Complex.exp (↑(D.t i + 2 * D.γ i) * I), 1),
        κ 3 • linSL (D.g i) (Complex.exp (↑(D.t i + 2 * D.γ i + 2 * D.α i) * I), 1)] :
          Fin 4 → ℂ × ℂ) k := by
    intro i
    obtain ⟨κ0, h0, e0⟩ := hC.vertex_spec i 0
    obtain ⟨κ1, h1, e1⟩ := hC.vertex_spec i 1
    obtain ⟨κ2, h2, e2⟩ := hC.vertex_spec i 2
    obtain ⟨κ3, h3, e3⟩ := hC.vertex_spec i 3
    refine ⟨![κ0, κ1, κ2, κ3], fun k => by fin_cases k <;> assumption, fun k => ?_⟩
    have hm : k = 0 ∨ k = 1 ∨ k = 2 ∨ k = 3 := by fin_cases k <;> simp
    rcases hm with rfl | rfl | rfl | rfl
    · simp only [vtx]; rw [e0]
      simp [stdVertex, stdVertexOf, sl_mulVec_zero, sl_mulVec_one, linSL, lin, mul_comm]
    · simp only [vtx]; rw [e1]
      simp [stdVertex, stdVertexOf, sl_mulVec_zero, sl_mulVec_one, linSL, lin, mul_comm]
    · simp only [vtx]; rw [e2]
      simp [stdVertex, stdVertexOf, sl_mulVec_zero, sl_mulVec_one, linSL, lin, mul_comm]
    · simp only [vtx]; rw [e3]
      simp [stdVertex, stdVertexOf, sl_mulVec_zero, sl_mulVec_one, linSL, lin, mul_comm]
  -- the four vertex lines of each tetrahedron are distinct
  have hdet : ∀ i a b, a ≠ b → vdet (D.vtx (i, a)) (D.vtx (i, b)) ≠ 0 := by
    intro i a b hab
    obtain ⟨κ, hκ, hv⟩ := hform i
    have hα := hC.α_pos i
    have hγ := hC.γ_pos i
    have hβ := hC.β_pos i
    have hs := hC.angle_sum i
    have hE : ∀ x y : ℝ, 0 < y - x → y - x < 2 * Real.pi →
        Complex.exp (↑y * I) - Complex.exp (↑x * I) ≠ 0 := by
      intro x y h1 h2 h0
      obtain ⟨k, hk⟩ := Complex.exp_eq_exp_iff_exists_int.mp (sub_eq_zero.mp h0)
      have hk' : y - x = k * (2 * Real.pi) := by
        have := congrArg Complex.im hk
        simp at this
        linarith
      have hpi := Real.pi_pos
      rcases lt_trichotomy k 0 with hk0 | hk0 | hk0
      · have : (k : ℝ) ≤ -1 := by exact_mod_cast Int.le_sub_one_of_lt hk0
        nlinarith
      · rw [hk0] at hk'; simp at hk'; linarith
      · have : (1 : ℝ) ≤ k := by exact_mod_cast hk0
        nlinarith
    have h12 := sub_ne_zero.mp (hE (D.t i) (D.t i + 2 * D.γ i) (by linarith) (by linarith))
    have h13 := sub_ne_zero.mp
      (hE (D.t i) (D.t i + 2 * D.γ i + 2 * D.α i) (by linarith) (by linarith))
    have h23 := sub_ne_zero.mp
      (hE (D.t i + 2 * D.γ i) (D.t i + 2 * D.γ i + 2 * D.α i) (by linarith) (by linarith))
    push_cast at h12 h13 h23
    let v : Fin 4 → ℂ × ℂ := ![(1, 0), (Complex.exp (↑(D.t i) * I), 1),
      (Complex.exp (↑(D.t i + 2 * D.γ i) * I), 1),
      (Complex.exp (↑(D.t i + 2 * D.γ i + 2 * D.α i) * I), 1)]
    have hWv : ∀ k, D.vtx (i, k) = κ k • linSL (D.g i) (v k) := by
      intro k; rw [hv k]; fin_cases k <;> rfl
    have hvv : ∀ a b : Fin 4, a ≠ b → vdet (v a) (v b) ≠ 0 := by
      intro a b hab
      fin_cases a <;> fin_cases b <;> simp at hab <;> simp [v, vdet, sub_eq_zero] <;>
        first | exact h12 | exact h12.symm | exact h13 | exact h13.symm | exact h23 | exact h23.symm
    rw [hWv, hWv, vdet_smul, vdet_linSL]
    exact mul_ne_zero (mul_ne_zero (hκ a) (hκ b)) (hvv a b hab)
  refine ⟨?_, hform, hdet⟩
  obtain ⟨ψ, hψ0, hψ⟩ := hC.cusp
  refine ⟨fun c => ψ c.1 c.2, fun c => hψ0 c.1 c.2, fun i k x hx => ?_⟩
  obtain ⟨c, hc⟩ := hC.pair_vertex i k x hx
  have hlin : linSL (D.pair i k) (D.vtx (i, x)) = c • D.vtx ((D.partner i k).1, D.perm i k x) := by
    have e0 := congrFun hc 0
    have e1 := congrFun hc 1
    rw [sl_mulVec_zero] at e0
    rw [sl_mulVec_one] at e1
    simp only [Pi.smul_apply, smul_eq_mul] at e0 e1
    simp only [vtx, linSL, lin, Prod.smul_mk, smul_eq_mul, e0, e1]
  refine ⟨c, ?_, hlin, hψ i k x c hx hc⟩
  -- `c ≠ 0`: the pairing is invertible and the vertex vector is not zero
  rintro rfl
  rw [zero_smul] at hlin
  have hz := linSL_eq_zero _ hlin
  obtain ⟨κ, hκ, hv⟩ := hform i
  rw [hv x] at hz
  fin_cases x <;> simp [hκ] at hz <;>
    (have := linSL_eq_zero _ hz; simp at this)

end PlacedIdealGluing

end QOU.Archimedean.IdealPoincare
