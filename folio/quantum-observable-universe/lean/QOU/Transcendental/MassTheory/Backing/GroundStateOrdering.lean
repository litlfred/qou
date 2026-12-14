import QOU.MassTheory.Backing.GroundStateOrdering
import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-!
# The interleaved, tail-packed arrangement does not minimise `Φ_q` (real place)

Backs `prop:ground-state-ordering`.  The quantum dilogarithm volume of an arrangement is
`Φ_q = Σ_i log |V̂_i|` over the readouts `V̂_i` of the transfer-matrix chain
(`QOU.MassTheory.Backing.GroundStateOrdering`, where all the arithmetic is done on
`exp Φ_q = ∏_i |V̂_i|`). The one archimedean input is `Real.log`, monotone and turning the
product of the (non-zero) readouts into the sum.

Proved here, for `A = 5`, `Z = 1`, `N = 4`:
* the prescribed ordering `ordering[k] = proton ⟺ k odd ∧ k < 2Z` is `n p n n n`;
* at the canonical `z = q³/(q²+1)` and `1 < q ≤ 6/5`, `Φ_q(p n n n n) < Φ_q(n p n n n)`;
* for every `q > 1` and every `z` with `-q⁻¹ < z < q`, with the sorted position-`1`
  readout non-negative and the shared readouts at positions `2, 3` non-zero,
  `∏ |V̂_i| (p n n n n) < ∏ |V̂_i| (n p n n n)` (i.e. `Φ_q` with `log 0 = -∞`);
* at `q = 1` the two volumes are equal (for every `z`).

Archimedean step: T2 `ground_state_ordering` (`Real.log` of the readouts, the logarithm
tower summed at a point).

-- Ref: [leitner2026] quantum-observable-universe/mass-theory/ground-state-ordering.md
-/

namespace QOU.Transcendental.MassTheory.Backing.GroundStateOrdering

open QOU.MassTheory.Backing.GroundStateOrdering

/-- The quantum dilogarithm volume `Φ_q = Σ_i log |V̂_i|`. -/
noncomputable def Phi (q z : ℝ) (l : List Bool) : ℝ :=
  ((readouts q z l).map fun v => Real.log |v|).sum

/-- **Proposition (`prop:ground-state-ordering`), bundled.**  The interleaved,
tail-packed arrangement at `A = 5`, `Z = 1` is `n p n n n`; it is not a `Φ_q`-minimiser for
`1 < q ≤ 6/5` at `z = q³/(q²+1)`, the sorted `p n n n n` being strictly smaller; the
general-window clause holds; and at `q = 1` the two volumes are equal. -/
theorem ground_state_ordering :
    ordering 5 1 = [false, true, false, false, false]
    ∧ (∀ q : ℝ, 1 < q → q ≤ 6 / 5 → Phi q (zD q) sorted5 < Phi q (zD q) (ordering 5 1))
    ∧ (∀ q z : ℝ, 1 < q → -q⁻¹ < z → z < q →
        0 ≤ readout q z false [false, false, false] →
        readout q z false [false, false] ≠ 0 → readout q z false [false] ≠ 0 →
        absProd q z sorted5 < absProd q z (ordering 5 1))
    ∧ (∀ z : ℝ, Phi 1 z sorted5 = Phi 1 z (ordering 5 1)) := by
  refine ⟨ordering_5_1, ?_, fun _ _ hq hz1 hz2 hU h2 h3 =>
    sorted_lt_interleaved_general hq hz1 hz2 hU h2 h3, ?_⟩
  · intro q hq hq5
    obtain ⟨hpos, hmain⟩ := sorted_lt_interleaved_canonical_absProd hq hq5
    -- `Φ = log ∏ |V̂_i|` once every factor is non-zero
    have hlog : ∀ l : List ℝ, (∀ v ∈ l, v ≠ 0) →
        (l.map fun v => Real.log |v|).sum = Real.log ((l.map fun v => |v|).prod) := by
      intro l hl
      induction l with
      | nil => simp
      | cons a t ih =>
        simp only [List.map_cons, List.sum_cons, List.prod_cons]
        rw [ih (fun v hv => hl v (List.mem_cons_of_mem a hv)),
          Real.log_mul (abs_ne_zero.mpr (hl a (List.mem_cons_self)))]
        exact List.prod_ne_zero (by
          simp only [List.mem_map, not_exists, not_and]
          intro x hx h0; exact hl x (List.mem_cons_of_mem a hx) (abs_eq_zero.mp h0))
    -- a positive product of absolute values has no zero factor
    have hne : ∀ l : List ℝ, 0 < (l.map fun v => |v|).prod → ∀ v ∈ l, v ≠ 0 := by
      intro l hl v hv h0
      have : (l.map fun v => |v|).prod = 0 :=
        List.prod_eq_zero (List.mem_map.mpr ⟨v, hv, by rw [h0, abs_zero]⟩)
      linarith
    have hipos : 0 < absProd q (zD q) (ordering 5 1) := hpos.trans hmain
    unfold absProd at hpos hipos hmain
    unfold Phi
    rw [hlog _ (hne _ hpos), hlog _ (hne _ hipos)]
    exact Real.log_lt_log hpos hmain
  · intro z
    rw [ordering_5_1]
    simp [Phi, sorted5, readouts, readout, chainM, dcoef, T]

end QOU.Transcendental.MassTheory.Backing.GroundStateOrdering
