import QOU.MassTheory.GammaGammaStageLadderAlg
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Chebyshev

/-!
# The stage ladder in `q`: the angle form

The algebraic assertions of the 2026-11-28 nucleon-threshold audit (pure photon, Turk's-head
components, the Chebyshev form `tr M^k = C_k(t)`, the photon algebra, R1 is not Rydberg and
the closed-form edges) are in `QOU.MassTheory.GammaGammaStageLadderAlg`. This file keeps the
statements that need an angle `θ` with `t = 2 cos θ`.

Archimedean step: T2 trace_pow_eq_two_cos (`C_k(2 cos θ) = 2 cos kθ`, Mathlib's
`Polynomial.Chebyshev.C_two_mul_real_cos`; everything before it is the ring identity
`trace_pow_eq_chebyshev`).

1. **Cosine form.** If `t = 2 cos θ` then `tr M^k = 2 cos kθ`. So reading 3 for `V^k` is
   `cos kθ ≥ 0`.
2. **Onset.** With `θ = 2π/3 + δ`, a power `k ≡ 2 (mod 3)` is unconfined while
   `0 ≤ kδ < π/6` and on the boundary at `kδ = π/6`.
3. **No clean band.** For every `δ ∈ (0, π/3]` some `k ≡ 2 (mod 3)` has `cos kθ ≥ 0`.
4. **Closed-form onset.** At `θ = 2π/3 + π/(6k)` the power `V^k` sits on the boundary;
   at `k = 2` this is `h² = √2 − 1`.

What is *not* proved here: the bonded-pair edge `q_D` (measured only, no closed form),
any identification of a stage with a quark–gluon condensate, and any `q(t)`.
-/

namespace QOU.Mass.GammaGammaStageLadder

open QOU.Mass.GammaGammaWordSelection
open QOU.Mass.GammaGammaSelectorH3
open QOU.Mass.GammaGammaVertexOrder
open QOU.Mass.GammaGammaFrobeniusSelection
open QOU.Mass.GammaGammaNucleonThreshold

/-! ### 1. Cosine form -/

theorem trace_pow_eq_two_cos (M : Matrix (Fin 2) (Fin 2) ℝ) (θ : ℝ)
    (hM : M * M = (2 * Real.cos θ) • M - 1) (htr : M.trace = 2 * Real.cos θ) (k : ℕ) :
    (M ^ k).trace = 2 * Real.cos (k * θ) := by
  rw [trace_pow_eq_chebyshev M _ hM htr k, Polynomial.Chebyshev.C_two_mul_real_cos]
  norm_cast

/-- Reading 3 for `V^k` on the Hoefsmit block is `cos kθ ≥ 0`, for any `θ` with
`2 cos θ = −1 − h²`. -/
theorem vertexPow_feasible_iff_cos {q b θ : ℝ} (hq1 : 1 < q) (hbr : HoefsmitRoot q b)
    (hθ : 2 * Real.cos θ = -1 - hOf q ^ 2) (y : H3Block → ℝ) (hy : 0 < y .std) (k : ℕ) :
    FrobeniusFeasible (hoefsmitH3 q b) y (vertexPow k) ↔ 0 ≤ Real.cos (k * θ) := by
  rw [vertexPow_feasible_iff_chebyshev hq1 hbr y hy k, ← hθ,
    Polynomial.Chebyshev.C_two_mul_real_cos]
  push_cast
  constructor <;> intro h <;> linarith

/-! ### 2. Onset of a length-`k` knot, `k ≡ 2 (mod 3)` -/

theorem cos_angle_mod_two {m : ℕ} (δ : ℝ) :
    Real.cos (((3 * m + 2 : ℕ) : ℝ) * (2 * Real.pi / 3 + δ)) =
      -Real.cos (Real.pi / 3 + ((3 * m + 2 : ℕ) : ℝ) * δ) := by
  have e : ((3 * m + 2 : ℕ) : ℝ) * (2 * Real.pi / 3 + δ) =
      (Real.pi / 3 + ((3 * m + 2 : ℕ) : ℝ) * δ) + Real.pi + (m : ℝ) * (2 * Real.pi) := by
    push_cast; ring
  rw [e, Real.cos_add_nat_mul_two_pi, Real.cos_add_pi]

theorem knot_unconfined_before_onset {m : ℕ} {δ : ℝ}
    (h0 : 0 ≤ ((3 * m + 2 : ℕ) : ℝ) * δ) (h1 : ((3 * m + 2 : ℕ) : ℝ) * δ < Real.pi / 6) :
    Real.cos (((3 * m + 2 : ℕ) : ℝ) * (2 * Real.pi / 3 + δ)) < 0 := by
  rw [cos_angle_mod_two]
  have : 0 < Real.cos (Real.pi / 3 + ((3 * m + 2 : ℕ) : ℝ) * δ) := by
    apply Real.cos_pos_of_mem_Ioo
    constructor <;> nlinarith [Real.pi_pos]
  linarith

theorem knot_boundary_at_onset {m : ℕ} {δ : ℝ}
    (h : ((3 * m + 2 : ℕ) : ℝ) * δ = Real.pi / 6) :
    Real.cos (((3 * m + 2 : ℕ) : ℝ) * (2 * Real.pi / 3 + δ)) = 0 := by
  rw [cos_angle_mod_two, h]
  have : Real.pi / 3 + Real.pi / 6 = Real.pi / 2 := by ring
  rw [this, Real.cos_pi_div_two, neg_zero]

/-- Confined (`cos ≥ 0`) whenever `π/6 ≤ kδ ≤ 7π/6`. -/
theorem knot_confined_of_mem {m : ℕ} {δ : ℝ}
    (h0 : Real.pi / 6 ≤ ((3 * m + 2 : ℕ) : ℝ) * δ)
    (h1 : ((3 * m + 2 : ℕ) : ℝ) * δ ≤ 7 * Real.pi / 6) :
    0 ≤ Real.cos (((3 * m + 2 : ℕ) : ℝ) * (2 * Real.pi / 3 + δ)) := by
  rw [cos_angle_mod_two]
  have : Real.cos (Real.pi / 3 + ((3 * m + 2 : ℕ) : ℝ) * δ) ≤ 0 := by
    apply Real.cos_nonpos_of_pi_div_two_le_of_le <;> linarith
  linarith

/-! ### 3. No clean period-3 band for any `δ > 0` -/

theorem exists_confined_knot {δ : ℝ} (hδ : 0 < δ) (hδ' : δ ≤ Real.pi / 3) :
    ∃ m : ℕ, 0 ≤ Real.cos (((3 * m + 2 : ℕ) : ℝ) * (2 * Real.pi / 3 + δ)) := by
  by_cases hsmall : Real.pi / 6 ≤ 2 * δ
  · refine ⟨0, knot_confined_of_mem ?_ ?_⟩ <;> push_cast <;> nlinarith [Real.pi_pos]
  · push_neg at hsmall
    set x : ℝ := (Real.pi / 6 - 2 * δ) / (3 * δ)
    have hx : 0 < x := div_pos (by linarith) (by linarith)
    set m := ⌈x⌉₊
    have hm1 : x ≤ m := Nat.le_ceil x
    have hm2 : (m : ℝ) < x + 1 := Nat.ceil_lt_add_one hx.le
    have hxd : x * (3 * δ) = Real.pi / 6 - 2 * δ := div_mul_cancel₀ _ (by linarith)
    refine ⟨m, knot_confined_of_mem ?_ ?_⟩ <;> push_cast <;> nlinarith [Real.pi_pos]

/-! ### 4. Closed-form onsets -/

/-- The general onset: for `k = 3m + 2`, at `θ = 2π/3 + π/(6k)` the power `V^k` sits on the
boundary of reading 3, so its onset is `h² = −1 − 2 cos(2π/3 + π/(6k))`. -/
theorem onset_closed_form {q b : ℝ} (hq1 : 1 < q) (hbr : HoefsmitRoot q b) (m : ℕ)
    (hx : hOf q ^ 2 = -1 - 2 * Real.cos (2 * Real.pi / 3 + Real.pi / (6 * (3 * m + 2 : ℕ))))
    (y : H3Block → ℝ) (hy : 0 < y .std) :
    FrobeniusFeasible (hoefsmitH3 q b) y (vertexPow (3 * m + 2)) := by
  set δ : ℝ := Real.pi / (6 * (3 * m + 2 : ℕ))
  have hθ : 2 * Real.cos (2 * Real.pi / 3 + δ) = -1 - hOf q ^ 2 := by rw [hx]; ring
  rw [vertexPow_feasible_iff_cos hq1 hbr hθ y hy]
  have hk : ((3 * m + 2 : ℕ) : ℝ) * δ = Real.pi / 6 := by
    have : ((3 * m + 2 : ℕ) : ℝ) ≠ 0 := by positivity
    simp only [δ]; field_simp
  rw [knot_boundary_at_onset hk]

/-- At `k = 2` the closed form is `√2 − 1`: `−1 − 2 cos(3π/4) = √2 − 1`. -/
theorem onset_two_eq : -1 - 2 * Real.cos (2 * Real.pi / 3 + Real.pi / (6 * 2)) =
    Real.sqrt 2 - 1 := by
  have : 2 * Real.pi / 3 + Real.pi / (6 * 2) = Real.pi - Real.pi / 4 := by ring
  rw [this, Real.cos_pi_sub, Real.cos_pi_div_four]
  ring

end QOU.Mass.GammaGammaStageLadder
