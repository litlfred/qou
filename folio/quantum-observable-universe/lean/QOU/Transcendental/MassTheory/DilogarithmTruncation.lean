import Mathlib.Tactic
import Mathlib.Topology.Order.MonotoneConvergence
import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Analysis.SpecialFunctions.Log.Summable

/-!
# A truncated `q`-product never computes the trace of the full product

For real `q > 1` put `P K = ∏_{j<K} (1 - z / q^(j+1))⁻¹`. When `z ≠ 0` and `z < q` the
sequence is strictly monotone (increasing for `z > 0`, decreasing for `z < 0`), so its limit
differs from every `P K`. Hence `τ (Φ • x) ≠ τ (P K • x)` for every linear functional `τ` with
`τ x ≠ 0`, at every depth `K`.
-/

namespace QOU.Transcendental.MassTheory.DilogarithmTruncation

open Filter Topology

/-- The truncated product `∏_{j=1}^{K} (1 - q^{-j} z)⁻¹`. -/
noncomputable def truncProd (q z : ℝ) (K : ℕ) : ℝ :=
  ∏ j ∈ Finset.range K, (1 - z / q ^ (j + 1))⁻¹

variable {q z : ℝ}

theorem factor_pos (hq : 1 < q) (hz : z < q) (j : ℕ) : 0 < 1 - z / q ^ (j + 1) := by
  have h0 : (0 : ℝ) < q := zero_lt_one.trans hq
  have h1 : q ≤ q ^ (j + 1) := by
    simpa using pow_le_pow_right₀ hq.le (Nat.le_add_left 1 j)
  have : z / q ^ (j + 1) < 1 := (div_lt_one (pow_pos h0 _)).2 (hz.trans_le h1)
  linarith

theorem truncProd_pos (hq : 1 < q) (hz : z < q) (K : ℕ) : 0 < truncProd q z K :=
  Finset.prod_pos fun j _ => inv_pos.2 (factor_pos hq hz j)

theorem truncProd_succ (K : ℕ) :
    truncProd q z (K + 1) = truncProd q z K * (1 - z / q ^ (K + 1))⁻¹ :=
  Finset.prod_range_succ _ _

theorem strictMono_truncProd (hq : 1 < q) (hz : z < q) (h : 0 < z) :
    StrictMono (truncProd q z) := by
  refine strictMono_nat_of_lt_succ fun K => ?_
  rw [truncProd_succ]
  refine lt_mul_of_one_lt_right (truncProd_pos hq hz K) ?_
  refine (one_lt_inv₀ (factor_pos hq hz K)).2 ?_
  have : 0 < z / q ^ (K + 1) := div_pos h (pow_pos (zero_lt_one.trans hq) _)
  linarith

theorem strictAnti_truncProd (hq : 1 < q) (hz : z < q) (h : z < 0) :
    StrictAnti (truncProd q z) := by
  refine strictAnti_nat_of_succ_lt fun K => ?_
  rw [truncProd_succ]
  refine mul_lt_of_lt_one_right (truncProd_pos hq hz K) ?_
  refine inv_lt_one_of_one_lt₀ ?_
  have : z / q ^ (K + 1) < 0 := div_neg_of_neg_of_pos h (pow_pos (zero_lt_one.trans hq) _)
  linarith

/-- The full product exists: the truncations converge. -/
theorem exists_tendsto_truncProd (hq : 1 < q) (hz : z < q) :
    ∃ Φ, Tendsto (truncProd q z) atTop (𝓝 Φ) := by
  have h0 : (0 : ℝ) < q := zero_lt_one.trans hq
  have hs : Summable fun j : ℕ => -(z / q ^ (j + 1)) := by
    have := ((summable_geometric_of_lt_one (inv_nonneg.2 h0.le)
      (inv_lt_one_of_one_lt₀ hq)).mul_left (-(z / q)))
    refine this.congr fun j => ?_
    rw [inv_pow]; field_simp; ring
  have hl : Summable fun j : ℕ => Real.log (1 - z / q ^ (j + 1))⁻¹ := by
    refine (Real.summable_log_one_add_of_summable hs).neg.congr fun j => ?_
    rw [Real.log_inv, sub_eq_add_neg]
  exact ⟨_, (Real.multipliable_of_summable_log
    (fun j => inv_pos.2 (factor_pos hq hz j)) hl).hasProd.tendsto_prod_nat⟩

/-- The full product differs from every truncation. -/
theorem limit_ne_truncProd (hq : 1 < q) (hz : z < q) (h0 : z ≠ 0) {Φ : ℝ}
    (hΦ : Tendsto (truncProd q z) atTop (𝓝 Φ)) (K : ℕ) : Φ ≠ truncProd q z K := by
  rcases lt_or_gt_of_ne h0 with h | h
  · have m := strictAnti_truncProd hq hz h
    exact ((m.antitone.le_of_tendsto hΦ (K + 1)).trans_lt (m K.lt_succ_self)).ne
  · have m := strictMono_truncProd hq hz h
    exact ((m K.lt_succ_self).trans_le (m.monotone.ge_of_tendsto hΦ (K + 1))).ne'

/-- No truncation depth gives the trace of the full product. -/
theorem trace_ne_trace_truncProd {A : Type*} [AddCommGroup A] [Module ℝ A] (τ : A →ₗ[ℝ] ℝ)
    {x : A} (hx : τ x ≠ 0) (hq : 1 < q) (hz : z < q) (h0 : z ≠ 0) {Φ : ℝ}
    (hΦ : Tendsto (truncProd q z) atTop (𝓝 Φ)) (K : ℕ) :
    τ (Φ • x) ≠ τ (truncProd q z K • x) := by
  simp only [map_smul, smul_eq_mul]
  exact fun e => limit_ne_truncProd hq hz h0 hΦ K (mul_right_cancel₀ hx e)

end QOU.Transcendental.MassTheory.DilogarithmTruncation
