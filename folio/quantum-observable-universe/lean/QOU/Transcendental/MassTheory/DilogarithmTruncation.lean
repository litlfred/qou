import QOU.MassTheory.PartialProductMonotone
import Mathlib.Analysis.SpecialFunctions.Log.Summable
import Mathlib.Topology.Order.MonotoneConvergence
import Mathlib.Tactic

/-!
# A truncated `q`-product never computes the trace of the full product

For real `q > 1` put `P K = ∏_{j<K} (1 - z / q^(j+1))⁻¹`. When `z ≠ 0` and `z < q` the
sequence is strictly monotone (increasing for `z > 0`, decreasing for `z < 0`), so its limit
differs from every `P K`. Hence `τ (Φ • x) ≠ τ (P K • x)` for every linear functional `τ` with
`τ x ≠ 0`, at every depth `K`.
-/

namespace QOU.Transcendental.MassTheory.DilogarithmTruncation

open Filter Topology QOU.MassTheory.PartialProductMonotone

/-- The truncated product `∏_{j=1}^{K} (1 - q^{-j} z)⁻¹`. -/
noncomputable def truncProd (q z : ℝ) (K : ℕ) : ℝ :=
  ∏ j ∈ Finset.range K, (1 - z / q ^ (j + 1))⁻¹

/-- The full product `Φ` exists, differs from every truncation, and no truncation depth gives
the value of a linear functional on `Φ • x` unless that functional vanishes at `x`. -/
theorem limit_exists_and_no_truncation {A : Type*} [AddCommGroup A] [Module ℝ A]
    {q z : ℝ} (hq : 1 < q) (hz : z < q) (hz0 : z ≠ 0) :
    ∃ Φ, Tendsto (truncProd q z) atTop (𝓝 Φ) ∧ (∀ K, Φ ≠ truncProd q z K) ∧
      ∀ (τ : A →ₗ[ℝ] ℝ) (x : A), τ x ≠ 0 → ∀ K, τ (Φ • x) ≠ τ (truncProd q z K • x) := by
  have h0 : (0 : ℝ) < q := zero_lt_one.trans hq
  have hpos : ∀ j : ℕ, 0 < 1 - z / q ^ (j + 1) := by
    intro j
    have h1 : q ≤ q ^ (j + 1) := by
      simpa using pow_le_pow_right₀ hq.le (Nat.le_add_left 1 j)
    have : z / q ^ (j + 1) < 1 := (div_lt_one (pow_pos h0 _)).2 (hz.trans_le h1)
    linarith
  have hs : Summable fun j : ℕ => -(z / q ^ (j + 1)) := by
    have := ((summable_geometric_of_lt_one (inv_nonneg.2 h0.le)
      (inv_lt_one_of_one_lt₀ hq)).mul_left (-(z / q)))
    refine this.congr fun j => ?_
    rw [inv_pow]; field_simp; ring
  have hl : Summable fun j : ℕ => Real.log (1 - z / q ^ (j + 1))⁻¹ := by
    refine (Real.summable_log_one_add_of_summable hs).neg.congr fun j => ?_
    rw [Real.log_inv, sub_eq_add_neg]
  obtain ⟨Φ, hΦ⟩ : ∃ Φ, Tendsto (truncProd q z) atTop (𝓝 Φ) :=
    ⟨_, (Real.multipliable_of_summable_log
      (fun j => inv_pos.2 (hpos j)) hl).hasProd.tendsto_prod_nat⟩
  have hne : ∀ K, Φ ≠ truncProd q z K := by
    intro K
    rcases lt_or_gt_of_ne hz0 with h | h
    · have m : StrictAnti (truncProd q z) := strictAnti_prod (fun j => inv_pos.2 (hpos j))
        fun j => inv_lt_one_of_one_lt₀ (by
          have := div_neg_of_neg_of_pos h (pow_pos h0 (j + 1)); linarith)
      exact ((m.antitone.le_of_tendsto hΦ (K + 1)).trans_lt (m K.lt_succ_self)).ne
    · have m : StrictMono (truncProd q z) := strictMono_prod
        fun j => (one_lt_inv₀ (hpos j)).2 (by
          have := div_pos h (pow_pos h0 (j + 1)); linarith)
      exact ((m K.lt_succ_self).trans_le (m.monotone.ge_of_tendsto hΦ (K + 1))).ne'
  refine ⟨Φ, hΦ, hne, fun τ x hx K e => hne K ?_⟩
  simp only [map_smul, smul_eq_mul] at e
  exact mul_right_cancel₀ hx e

end QOU.Transcendental.MassTheory.DilogarithmTruncation
