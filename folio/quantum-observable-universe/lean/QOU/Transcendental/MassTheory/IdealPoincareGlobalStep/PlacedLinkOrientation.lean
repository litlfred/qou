/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Core.CuspLinkTiles
import QOU.Transcendental.MassTheory.IdealPoincareGlobalStep.PlacedLinkTurns

/-!
# Every link triangle of a placed chimney is positively oriented

Take the vertex vectors `W_k` of a placed chimney (placement `g ∈ SL(2, ℂ)`, angles
`α, β, γ > 0` with sum `π`, nonzero scalars `κ_k`), and send the vertex `W_m` to `∞` by any
`g'` (`g' W_m = (μ, 0)`, `μ ≠ 0`). The shadows of the other three vertices, in the order
`QOU.Core.CuspLinkTiles.linkCorners m`, form a positively oriented triangle:
`cross (s_b − s_a) (s_c − s_a) > 0`.

So every tile of the developed cusp link (`QOU.Core.CuspLinkTiles.linkTile`) is a
nondegenerate triangle on the left of its corner order, which is what the local stars
(`tri_edge_star`, `tri_vertex_star`, `tri_interior_star`) assume.

Proof: the four vertex lines are distinct (the points `e^{iθ}` are distinct on the circle);
`placed_link_turns` and the double transpositions of `QOU.Core.CuspLinkTurn` give the turn
`ρ e^{iα}` at the first corner of the link of every vertex; `Turn.shadow_sub` turns it into
`s_c − s_a = ρ e^{iα} (s_b − s_a)`, and `ρ sin α > 0`.

Archimedean step: T3 placed_link_tile_oriented

-- Ref: [thurston1978] Ch. 4 (the link of an ideal vertex is a Euclidean triangle)
-/

namespace QOU.Archimedean.IdealPoincareGlobalStep

open Complex QOU.Core.PlacedTetSides QOU.Core.QuaternionPoincare QOU.Core.CuspLinkTurn
open QOU.Core.CuspLinkTriangle QOU.Core.CuspLinkShadow QOU.Core.PlaneTriangle
open QOU.Core.CuspLinkTiles

/-- **Every link triangle of a placed chimney is positively oriented.** -/
theorem placed_link_tile_oriented (g g' : SL2C) (t α β γ : ℝ) (hα : 0 < α) (hβ : 0 < β)
    (hγ : 0 < γ) (hs : α + β + γ = Real.pi) (κ : Fin 4 → ℂ) (hκ : ∀ k, κ k ≠ 0) (m : Fin 4)
    (μ : ℂ) (hμ : μ ≠ 0) :
    let E : ℝ → ℂ × ℂ := fun θ => (Complex.exp (↑θ * I), 1)
    let W : Fin 4 → ℂ × ℂ := ![κ 0 • linSL g (1, 0), κ 1 • linSL g (E t),
      κ 2 • linSL g (E (t + 2 * γ)), κ 3 • linSL g (E (t + 2 * γ + 2 * α))]
    let s : Fin 4 → ℂ := fun k => shadow (linSL g' (W k))
    linSL g' (W m) = (μ, 0) →
      0 < cross (s (linkCorners m).2.1 - s (linkCorners m).1)
        (s (linkCorners m).2.2 - s (linkCorners m).1) := by
  intro E W s hm
  -- The four vertex lines are distinct.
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
  have h12 := sub_ne_zero.mp (hE t (t + 2 * γ) (by linarith) (by linarith))
  have h13 := sub_ne_zero.mp (hE t (t + 2 * γ + 2 * α) (by linarith) (by linarith))
  have h23 := sub_ne_zero.mp (hE (t + 2 * γ) (t + 2 * γ + 2 * α) (by linarith) (by linarith))
  push_cast at h12 h13 h23
  let v : Fin 4 → ℂ × ℂ := ![(1, 0), E t, E (t + 2 * γ), E (t + 2 * γ + 2 * α)]
  have hWv : ∀ i, W i = κ i • linSL g (v i) := by intro i; fin_cases i <;> rfl
  have hv : ∀ i j : Fin 4, i ≠ j → vdet (v i) (v j) ≠ 0 := by
    intro i j hij
    fin_cases i <;> fin_cases j <;> simp at hij <;> simp [v, E, vdet, sub_eq_zero] <;>
      first | exact h12 | exact h12.symm | exact h13 | exact h13.symm | exact h23 | exact h23.symm
  have hW : ∀ i j : Fin 4, i ≠ j → vdet (W i) (W j) ≠ 0 := by
    intro i j hij
    rw [hWv, hWv, vdet_smul, vdet_linSL]
    exact mul_ne_zero (mul_ne_zero (hκ i) (hκ j)) (hv i j hij)
  obtain ⟨⟨ρ, hρ, hT0⟩, -, -⟩ := placed_link_turns g t α β γ hα hβ hγ hs κ
  set K : ℂ := ↑ρ * Complex.exp (↑α * I) with hKdef
  have hT : Turn K (W m) (W (linkCorners m).1) (W (linkCorners m).2.1) (W (linkCorners m).2.2) := by
    fin_cases m
    · exact hT0
    · exact hT0.swap_ma
    · exact hT0.swap_mb
    · exact hT0.swap_ma.swap_mb
  have hd : m ≠ (linkCorners m).1 ∧ m ≠ (linkCorners m).2.1 ∧ m ≠ (linkCorners m).2.2 ∧
      (linkCorners m).2.1 ≠ (linkCorners m).1 := by
    fin_cases m <;> decide
  obtain ⟨d1, d2, d3, d4⟩ := hd
  have hturn := hT.shadow_sub hm (hW _ _ d1) (hW _ _ d2) (hW _ _ d3) (hW _ _ d4)
  have hside := shadow_sub_mul hm (hW _ _ d1) (hW _ _ d2)
  have hba : s (linkCorners m).2.1 ≠ s (linkCorners m).1 := by
    intro h0
    change shadow (linSL g' (W (linkCorners m).2.1)) = shadow (linSL g' (W (linkCorners m).1))
      at h0
    rw [h0, sub_self, zero_mul] at hside
    exact mul_ne_zero (pow_ne_zero 2 hμ) (hW _ _ d4) hside.symm
  have hK : 0 < K.im := by
    rw [hKdef, Complex.im_ofReal_mul, Complex.exp_ofReal_mul_I_im]
    exact mul_pos hρ (Real.sin_pos_of_pos_of_lt_pi hα (by linarith))
  exact cross_pos_of_turn hK hba hturn

end QOU.Archimedean.IdealPoincareGlobalStep
