import QOU.Transcendental.MassTheory.MTower.ColourFidelityReal
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Attack on N18 and N25: two scope-limited results on the colour–fidelity chart

Everything is over `ℝ` because the slot functional `slotF` uses `Real.log`; no measured input.

## N18 (piece-locality): no chart-level law can supply it

`no_additive_slot_law`. The mass of a word is `Σ_k w_k (f(x_k) − f(1))` with `f = slotF`. Suppose
a connected-sum (or split-union) law on the argument `x` made `g(x) = f(x) − f(1)` additive,
`g(x y) = g(x) + g(y)` for `x, y ∈ (0, 1]`. Then no such law exists, because `0 ≤ f ≤ x` and
`f(1) > 0`: `g(t³) = 3 g(t) ≤ −3c/2` for `t = c/2`, while `g ≥ −c`. So piece-locality cannot be
obtained from multiplicativity of the chart argument; it has to be a rule on the link, a definition
of the mass of a non-prime link as the sum over its prime pieces. The register's N18 is therefore
not derivable by any law on `x_k` (scope: the colour–fidelity form with the derived slot `f`).

## N25 (orientation): totality in `q`

The chart argument is `x_k = 1/R̂_k = ω̂(W)² / ω̂(E_Z(W)†E_Z(W))`. For the production Borromean core
`(σ₀σ₁⁻¹)³ ∈ B₃` at colour `1` the Markov-state numerator `omegaNum` has a real zero at some
`q ∈ (1, 2)`, so `R̂_1` does not exist there, while the denominator `energyNum` is positive for every
`q > 0`, so `x_1` exists (and is `0`). The slot functional is unbounded in its argument
(`slotF_unbounded`), so the opposite orientation `f(R̂)` is infinite at that `q`. Hence: *if* the mass
of a fixed word is required to be finite at every `q > 1` (totality in `q`), the orientation
`x = 1/R̂` is forced and N25 is not an independent choice. Conditional on that totality principle.

The two-dimensional Hecke representation of `B₃` used is `σ₁ ↦ [[q,1],[0,-q⁻¹]]`,
`σ₂⁻¹ ↦ [[-q,0],[1,q⁻¹]]` (eigenvalues `q`, `-q⁻¹`; Hecke relation, base ring `ℝ` here only because
the file imports the archimedean slot).
-/

set_option autoImplicit false

namespace QOU.MTower.NamedChoiceAttack

open QOU.MTower.ColourFidelity

/-! ## N18 -/

theorem slotF_one_pos {q : ℝ} (hq : 1 < q) : 0 < slotF q 1 := by
  have hq0 : 0 < q := by linarith
  have hh : 0 < q - q⁻¹ := by
    have : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
    linarith
  have hs := slotF_summable hq (zero_le_one' ℝ)
  have h0 : Real.log (1 + 1 * (q ^ (2 * 0 + 1))⁻¹) ≤
      ∑' m : ℕ, Real.log (1 + 1 * (q ^ (2 * m + 1))⁻¹) :=
    hs.le_tsum 0 (fun j _ => Real.log_nonneg (by
      have : 0 ≤ 1 * (q ^ (2 * j + 1))⁻¹ := by positivity
      linarith))
  have hlog : 0 < Real.log (1 + 1 * (q ^ (2 * 0 + 1))⁻¹) := by
    apply Real.log_pos
    have : 0 < 1 * (q ^ (2 * 0 + 1))⁻¹ := by positivity
    linarith
  unfold slotF
  exact mul_pos hh (lt_of_lt_of_le hlog h0)

/-- No law making `g = f − f(1)` additive on products in `(0, 1]` exists for the slot functional. -/
theorem no_additive_slot_law {q : ℝ} (hq : 1 < q) :
    ¬ ∀ x y : ℝ, 0 < x → x ≤ 1 → 0 < y → y ≤ 1 →
      slotF q (x * y) - slotF q 1 = (slotF q x - slotF q 1) + (slotF q y - slotF q 1) := by
  intro H
  have hc : 0 < slotF q 1 := slotF_one_pos hq
  have hc1 : slotF q 1 ≤ 1 := slotF_le_self hq (zero_le_one' ℝ)
  have ht0 : 0 < slotF q 1 / 2 := by positivity
  have ht1 : slotF q 1 / 2 ≤ 1 := by linarith
  have hft : slotF q (slotF q 1 / 2) ≤ slotF q 1 / 2 := slotF_le_self hq ht0.le
  have h2 := H _ _ ht0 ht1 ht0 ht1
  have ht2 : 0 < slotF q 1 / 2 * (slotF q 1 / 2) := by positivity
  have ht21 : slotF q 1 / 2 * (slotF q 1 / 2) ≤ 1 := by nlinarith
  have h3 := H _ _ ht2 ht21 ht0 ht1
  have hnn : 0 ≤ slotF q (slotF q 1 / 2 * (slotF q 1 / 2) * (slotF q 1 / 2)) :=
    slotF_nonneg hq (by positivity)
  linarith

/-! ## N25 -/

/-- `σ₁` in the two-dimensional Hecke representation. -/
noncomputable def hs1 (q : ℝ) : Matrix (Fin 2) (Fin 2) ℝ := !![q, 1; 0, -q⁻¹]

/-- `σ₂⁻¹` in the same representation. -/
noncomputable def hs2inv (q : ℝ) : Matrix (Fin 2) (Fin 2) ℝ := !![-q, 0; 1, q⁻¹]

/-- The factor `σ₀σ₁⁻¹` of the Borromean core `(σ₀σ₁⁻¹)³`. -/
noncomputable def borA (q : ℝ) : Matrix (Fin 2) (Fin 2) ℝ := hs1 q * hs2inv q

/-- The character of the two-dimensional block on the Borromean core. -/
noncomputable def borTrace (q : ℝ) : ℝ := ((borA q) ^ 3).trace

theorem borTrace_eq {q : ℝ} (hq : q ≠ 0) :
    borTrace q = (1 - q ^ 2 - (q ^ 2)⁻¹) ^ 3 - 3 * (1 - q ^ 2 - (q ^ 2)⁻¹) := by
  simp only [borTrace, borA, hs1, hs2inv, pow_succ, pow_zero, one_mul, Matrix.trace_fin_two,
    Matrix.mul_fin_two]
  simp
  field_simp
  ring

/-- `[2]_q` and `[4]_q`. -/
noncomputable def qi2 (q : ℝ) : ℝ := q + q⁻¹
noncomputable def qi4 (q : ℝ) : ℝ := q ^ 3 + q + q⁻¹ + (q ^ 3)⁻¹

/-- Numerator of the colour-1 Markov state on the Borromean core: `[4]·t₃ + [2]·t₁`, with
`t₃ = q^0 = 1` (exponent sum of `(σ₀σ₁⁻¹)³` is `0`) and `t₁ = borTrace`. -/
noncomputable def omegaNum (q : ℝ) : ℝ := qi4 q + qi2 q * borTrace q

/-- Numerator of `ω̂(E_Z(W)†E_Z(W))`: `[4]·t₃² + [2]·t₁²/2`. -/
noncomputable def energyNum (q : ℝ) : ℝ := qi4 q + qi2 q * borTrace q ^ 2 / 2

/-- The sextic in `q²`, palindromic, whose real root `ρ ≈ 2.7515` is the zero. -/
noncomputable def P12 (q : ℝ) : ℝ :=
  q ^ 12 - 3 * q ^ 10 + 2 * q ^ 8 - 4 * q ^ 6 + 2 * q ^ 4 - 3 * q ^ 2 + 1

theorem omegaNum_eq {q : ℝ} (hq : q ≠ 0) :
    omegaNum q = -(P12 q) * (q ^ 2 + 1) / q ^ 7 := by
  rw [omegaNum, borTrace_eq hq, qi4, qi2, P12]
  field_simp
  ring

theorem energyNum_pos {q : ℝ} (hq : 0 < q) : 0 < energyNum q := by
  unfold energyNum qi4 qi2
  positivity

/-- The Markov-state numerator of the Borromean core has a real zero at some `q > 1`. -/
theorem exists_omegaNum_zero : ∃ q : ℝ, 1 < q ∧ omegaNum q = 0 := by
  have hc : ContinuousOn P12 (Set.Icc 1 2) := by
    unfold P12; fun_prop
  have h1 : P12 1 < 0 := by norm_num [P12]
  have h2 : 0 < P12 2 := by norm_num [P12]
  obtain ⟨q, hq, hz⟩ := intermediate_value_Icc (by norm_num : (1 : ℝ) ≤ 2) hc
    (show (0 : ℝ) ∈ Set.Icc (P12 1) (P12 2) from ⟨h1.le, h2.le⟩)
  have hq1 : 1 < q := by
    rcases hq.1.eq_or_lt with h | h
    · rw [← h] at hz; linarith
    · exact h
  refine ⟨q, hq1, ?_⟩
  rw [omegaNum_eq (by linarith), hz]
  simp

/-- At that `q` the fidelity ratio `R̂ = energyNum / omegaNum²` does not exist, while its inverse
`x = omegaNum² / energyNum` does and equals `0`. -/
theorem fidelity_ratio_undefined_x_defined :
    ∃ q : ℝ, 1 < q ∧ (¬ ∃ R : ℝ, energyNum q = R * omegaNum q ^ 2) ∧
      omegaNum q ^ 2 / energyNum q = 0 := by
  obtain ⟨q, hq, hz⟩ := exists_omegaNum_zero
  refine ⟨q, hq, ?_, by simp [hz]⟩
  rintro ⟨R, hR⟩
  have := energyNum_pos (by linarith : 0 < q)
  rw [hz] at hR
  simp at hR
  linarith

/-- The slot functional is unbounded in its argument: the orientation `f(R̂)` diverges as `R̂ → ∞`. -/
theorem slotF_unbounded {q : ℝ} (hq : 1 < q) (B : ℝ) :
    ∃ X : ℝ, 0 ≤ X ∧ ∀ x : ℝ, X ≤ x → B ≤ slotF q x := by
  have hq0 : 0 < q := by linarith
  have hh : 0 < q - q⁻¹ := by
    have : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
    linarith
  set b := max (B / (q - q⁻¹)) 0 with hb
  refine ⟨q * Real.exp b, by positivity, fun x hx => ?_⟩
  have hx0 : 0 ≤ x := le_trans (by positivity) hx
  have hs := slotF_summable hq hx0
  have h0 : Real.log (1 + x * (q ^ (2 * 0 + 1))⁻¹) ≤
      ∑' m : ℕ, Real.log (1 + x * (q ^ (2 * m + 1))⁻¹) :=
    hs.le_tsum 0 (fun j _ => Real.log_nonneg (by
      have : 0 ≤ x * (q ^ (2 * j + 1))⁻¹ := by positivity
      linarith))
  have hexp : Real.exp b ≤ 1 + x * (q ^ (2 * 0 + 1))⁻¹ := by
    have : Real.exp b ≤ x * (q ^ (2 * 0 + 1))⁻¹ := by
      have h' : q * Real.exp b ≤ x := hx
      simp only [Nat.mul_zero, Nat.zero_add, pow_one]
      rw [le_mul_inv_iff₀ hq0]
      linarith
    linarith
  have hlog : b ≤ Real.log (1 + x * (q ^ (2 * 0 + 1))⁻¹) := by
    rw [Real.le_log_iff_exp_le (by positivity)]
    exact hexp
  have hB : B / (q - q⁻¹) ≤ ∑' m : ℕ, Real.log (1 + x * (q ^ (2 * m + 1))⁻¹) :=
    le_trans (le_trans (le_max_left _ _) hlog) h0
  unfold slotF
  rw [div_le_iff₀ hh] at hB
  linarith

end QOU.MTower.NamedChoiceAttack
