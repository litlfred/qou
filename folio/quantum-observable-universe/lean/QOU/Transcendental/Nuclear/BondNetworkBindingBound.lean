import QOU.Nuclear.BondNetworkTrace
import Mathlib.Analysis.SpecialFunctions.Log.Base

/-!
# Upper bound on the binding of the classical saturated bond network

The readout is `L = -log₂(Z / Z_free)`, in units of one bond, for any cell that is nonnegative on both
spins (`-1 ≤ t ≤ 1`; the nucleon cell has `t = 1`). The logarithm needs the real numbers;
the inequality behind it (`BondNetwork.traceT_lower`) holds over every ordered commutative ring.
-/

namespace QOU.Nuclear.BondNetwork

/-- **Binding per nucleon is bounded for every network.** At `q = 1`, with at most one bond on each
strand, no bond inside a nucleon and a nonnegative cell, `L ≤ E + ⌊E/3⌋ log₂(3/2)` for `E` bonds. -/
theorem readout_le {V E F : Type*} [Fintype V] [DecidableEq V] [Fintype E] [DecidableEq E]
    [Fintype F] [DecidableEq F] {t : ℝ} (ht : |t| ≤ 1) (φ : (E × Bool) ⊕ F ≃ V × Fin 3)
    (hloop : ∀ e, endA φ e ≠ endB φ e) :
    -Real.logb 2 (ZT t φ / 24 ^ Fintype.card V)
      ≤ Fintype.card E + (Fintype.card E / 3 : ℕ) * Real.logb 2 (3 / 2) := by
  have h : (2 : ℝ) ^ (Fintype.card E / 3) * 24 ^ Fintype.card V
      ≤ 3 ^ (Fintype.card E / 3) * (2 ^ Fintype.card E * ZT t φ) :=
    traceT_lower ht φ hloop
  set k := Fintype.card E / 3
  have h24 : (0 : ℝ) < 24 ^ Fintype.card V := by positivity
  have key : ((2 : ℝ) ^ Fintype.card E * (3 / 2) ^ k)⁻¹ ≤ ZT t φ / 24 ^ Fintype.card V := by
    rw [le_div_iff₀ h24, inv_mul_le_iff₀ (by positivity), div_pow, mul_assoc, div_mul_eq_mul_div,
      mul_div_assoc', le_div_iff₀ (by positivity)]
    calc 24 ^ Fintype.card V * (2 : ℝ) ^ k = 2 ^ k * 24 ^ Fintype.card V := by ring
      _ ≤ _ := h
      _ = _ := by ring
  have hl := Real.logb_le_logb_of_le (b := 2) (by norm_num) (by positivity) key
  rw [Real.logb_inv, Real.logb_mul (by positivity) (by positivity), Real.logb_pow, Real.logb_pow,
    Real.logb_self_eq_one (by norm_num)] at hl
  linarith

end QOU.Nuclear.BondNetwork
