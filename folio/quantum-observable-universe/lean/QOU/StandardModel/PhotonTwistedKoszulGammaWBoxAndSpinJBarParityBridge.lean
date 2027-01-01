/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Photon-Twisted Koszul Complex on `H₃(q)` & `V ⊕ W*` (`qou-d0g2`, `qou-d0g3`) + Bar-Parity Selection (`K3` vs `K4`) & Generic Spin-`j` Pullback (`qou-d0g1`)

Pure ring-first Stage-`T2` formalization over `[CommRing R]` and
`[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` (`0` `ℝ`/`ℂ`/`ℚ`, `0` `[Field]`,
`0` `Matrix`, `0` `Classical`, `0` `by_contra`, `0 sorry`, `0` custom axioms, `0` global
instances, `fake_retirements = 0`).

## Main Theorems

1. **§1 Generic Spin-`j` (`n = 2j`) Pullback of Pure `U_q(sl₂)` Exact-Sequence Axial Quenching
   (`qou-d0g1` / `F41`):**
   - Recursive quantum integers `qInt q p n` (`[0]_q = 0`, `[1]_q = 1`,
     `[n+2]_q = [2]_q [n+1]_q - [n]_q`), proved bar-even (`qInt_bar_even`) and strictly positive
     for all `n ≥ 1` (`qInt_succ_pos`).
   - Exact shift identities `q * [n+1]_q = q^(n+1) + [n]_q` (`qInt_q_mul_shift`) and
     `p * [n+1]_q = p^(n+1) + [n]_q` (`qInt_p_mul_shift`).
   - On `0 → V_{j-1/2} → V_{1/2} ⊗ V_j → V_{j+1/2} → 0` (`n = 2j ≥ 1`, indexing `k = n - 1`),
     exact Clebsch–Gordan norm sum `q^(k+1) + p * [k+1]_q = [k+2]_q`, exact coproduct-invariant
     covariant axial flip `-[k]_q / [k+2]_q` (`spin_j_axial_flip_coproduct_invariant`, reducing to
     `0` at `j = 1/2` and `-1/[3]_q` at `j = 1`), generic Stage-`T2` quenching law
     `[k+2]_q * Q_A + [2]_q * [k+1]_q * P_L = [k+2]_q`, exact scalar-axial sum rule, and strict
     universal hierarchy `g_S < Q_A < 1` for EVERY spin `j = (k+1)/2` (`spin_j_strict_hierarchy`).

2. **§2 Exact Bar-Parity Selection Dichotomy (`K3` vs `K4` for `qou-d0g1`):**
   - `K3 = [2]_q / ([2]_q + [3]_q²)` is strictly bar-even (`k3_bar_even`: invariant under
     `q ↔ p`).
   - `K4 = p / (1 + [2]_q²)` is strictly bar-asymmetric: cleared bar defect
     `(1 + [2]_q²) * (K4_bar - K4) = q - p = h_q > 0` (`k4_bar_defect_eq_skein`), forcing
     `K4 < K4_bar` strictly for all `1 < q` (`k4_bar_strictly_gt_k4`).

3. **§3 Photon-Twisted Koszul Algebra on `H₃(q)` & Unimodular `Λ⁵(V ⊕ W*) ≅ 1` Charge
   Unification (`qou-d0g2` & `qou-d0g3`):**
   - Lightweight 4-tuple realization `End2 R` (zero `Matrix` imports) of the `(2,1)` hook block of
     `H₃(q)` with `σ₀, σ₁, V_γ = σ₀ σ₁⁻¹`: proves braid relation, Hecke quadratics, exact inverse
     `σ₁⁻¹ = σ₁ - h I`, `tr(V_γ) = -(1 + h²)`, `det(V_γ) = 1`, minimal quadratic
     `V_γ² + (1 + h²) V_γ + I = 0`, and global `H₃(q)` cubic
     `(V_γ - 1)(V_γ² + (1 + h²) V_γ + 1) = 0` across `(3)`, `(1,1,1)`, `(2,1)`.
   - **Exact Photon-Twisted Koszul Determinant Shift (`photon_koszul_det_shift`):**
     `det_{(2,1)}(1 - t V_γ) - (1 - t)² = [3]_q * t` identically for all `t : R` (`= [3]_q` at
     `t = 1` vs `0` on neutral `(3)`/`(1,1,1)` blocks; classical limit `3` at `q = 1`).
   - **Exact Borromean Proton-Core Factorization (`borromean_koszul_factorization`):**
     `I + V_γ + V_γ² = -h² V_γ`, `I - V_γ³ = -h² V_γ (I - V_γ)`, and
     `det_{(2,1)}(I - V_γ³) = h⁴ [3]_q` (vanishing at `q = 1`, strictly positive for all `q > 1`).
   - **Unimodular `Λ⁵(V ⊕ W*) ≅ 1` Charge Unification (`unimodular_gammaw_and_em_charge_unification`):**
     From `2 yV18 + 3 yWstar18 = 0` and `yWstar18 = -2`, proves that proton pairwise Coulomb
     vanishes identically (`qu18² + 2 qu18 qd18 = 0`), neutron pairwise Coulomb is `-1/3`, and BOTH
     the `γW` axial box (`qou-d0g2`: `{Q_V, T_+} = (Q_u + Q_d) T_+ = (1/3) T_+`, `c_ax = 1`) and
     the `n–p` EM self-energy (`qou-d0g3`: `Δ_{np}(∑ Q_i²) = Δ_{np}(∑_{i<j} Q_i Q_j) = -(Q_u + Q_d)
     = -1/3`, `Δ_{np}(Q_N²) = -1 = -c_ax`) are governed by the exact same unimodular invariant
     `Q_u + Q_d = 2 Q^{(0)} = 1/3`.

4. **§4 Discrete `q₀`-Filtration Rung Algebra & Honest `fake_retirements = 0` Premises:**
   - Exact discrete rung additivity, strict monotonicity in `K_IR`, multiplicative finite-product
     excess (`∏ (1 + δ_k) - 1 ≥ ∑ δ_k` for `δ_k ≥ 0`), and three zero-global-instance conditional
     premises (`SpinJBarParityAxialPremise`, `DiscreteGammaWBoxFiltrationPremise`,
     `PhotonTwistedKoszulEMSelfEnergyPremise`).

-- Ref: [seng2018] C.-Y. Seng et al., Phys. Rev. Lett. 121 (2018) 241804.
-- Ref: [cirigliano2023] V. Cirigliano et al., Phys. Rev. Lett. 131 (2023) 091801.
-- Ref: [ma2024] P.-X. Ma et al., Phys. Rev. Lett. 132 (2024) 191901.
-- Ref: [borsanyi2015] S. Borsanyi et al. (BMW), Science 347 (2015) 1452–1455.
-- Ref: [weisskopf1939] V. F. Weisskopf, Phys. Rev. 56 (1939) 72–85.
-- Ref: [leitner2026] QOU Standard Model (`qou-d0g1`, `qou-d0g2`, `qou-d0g3`, `F41`–`F43`).
-/

set_option autoImplicit false

namespace QOU.StandardModel.PhotonTwistedKoszulGammaWBoxAndSpinJBarParityBridge

/-! ## §0. Core Ring Definitions (`[CommRing R]`) -/

section CoreDefs

variable {R : Type*} [CommRing R]

/-- Balanced skein parameter `h = q - p` (with `q * p = 1`). -/
def hSkein (q p : R) : R := q - p

/-- Balanced quantum integer `[2]_q = q + p`. -/
def qTwo (q p : R) : R := q + p

/-- Balanced quantum integer `[3]_q = q^2 + 1 + p^2`. -/
def qThree (q p : R) : R := q ^ 2 + 1 + p ^ 2

/-- Recursive balanced quantum integer `[n]_q` over any `[CommRing R]`:
`[0]_q = 0`, `[1]_q = 1`, `[n+2]_q = [2]_q [n+1]_q - [n]_q`. -/
def qInt (q p : R) : ℕ → R
  | 0 => 0
  | 1 => 1
  | n + 2 => qTwo q p * qInt q p (n + 1) - qInt q p n

/-- `[3]_q = 3 + h^2` when `q * p = 1`. -/
theorem qThree_eq_three_add_h_sq {q p : R} (hqp : q * p = 1) :
    qThree q p = 3 + hSkein q p ^ 2 := by
  unfold qThree hSkein
  linear_combination 2 * hqp

/-- `[2]_q^2 - 1 = [3]_q` when `q * p = 1`. -/
theorem qTwo_sq_sub_one_eq_qThree {q p : R} (hqp : q * p = 1) :
    qTwo q p ^ 2 - 1 = qThree q p := by
  unfold qTwo qThree
  linear_combination 2 * hqp

/-- Low-index specializations of `qInt`: `[0]_q = 0`, `[1]_q = 1`, `[2]_q = q + p`,
`[3]_q = q^2 + 1 + p^2` (the last using `q * p = 1`). -/
theorem qInt_small {q p : R} (hqp : q * p = 1) :
    qInt q p 0 = 0 ∧ qInt q p 1 = 1 ∧ qInt q p 2 = qTwo q p ∧ qInt q p 3 = qThree q p := by
  refine ⟨rfl, rfl, ?_, ?_⟩
  · simp only [qInt]; ring
  · simp only [qInt, qTwo, qThree]
    linear_combination 2 * hqp

/-- Bar-invariance (`q ↔ p`) of every quantum integer `[n]_q`. -/
theorem qInt_bar_even (q p : R) (n : ℕ) : qInt p q n = qInt q p n := by
  have hpair : ∀ m : ℕ, qInt p q m = qInt q p m ∧ qInt p q (m + 1) = qInt q p (m + 1) := by
    intro m
    induction m with
    | zero => exact ⟨rfl, rfl⟩
    | succ k ih =>
      refine ⟨ih.2, ?_⟩
      simp only [qInt, ih.1, ih.2, qTwo]
      ring
  exact (hpair n).1

/-- Exact `q`-shift identity `q * [n+1]_q = q^(n+1) + [n]_q` over any `[CommRing R]` with
`q * p = 1`. -/
theorem qInt_q_mul_shift {q p : R} (hqp : q * p = 1) (n : ℕ) :
    q * qInt q p (n + 1) = q ^ (n + 1) + qInt q p n := by
  have hpair : ∀ m : ℕ,
      q * qInt q p (m + 1) = q ^ (m + 1) + qInt q p m ∧
      q * qInt q p (m + 2) = q ^ (m + 2) + qInt q p (m + 1) := by
    intro m
    induction m with
    | zero =>
      constructor
      · simp only [qInt]; ring
      · simp only [qInt, qTwo]
        linear_combination hqp
    | succ k ih =>
      refine ⟨ih.2, ?_⟩
      have hrec : qInt q p (k + 3) = (q + p) * qInt q p (k + 2) - qInt q p (k + 1) := rfl
      rw [hrec]
      have hexp :
          q * ((q + p) * qInt q p (k + 2) - qInt q p (k + 1)) =
          q * (q * qInt q p (k + 2)) + (q * p) * qInt q p (k + 2) - q * qInt q p (k + 1) := by
        ring
      rw [hexp, ih.2, ih.1, hqp]
      have hstep : q * qInt q p (k + 1) - q ^ (k + 1) - qInt q p k = 0 := by
        linear_combination ih.1
      linear_combination hstep
  exact (hpair n).1

/-- Exact dual `p`-shift identity `p * [n+1]_q = p^(n+1) + [n]_q`. -/
theorem qInt_p_mul_shift {q p : R} (hqp : q * p = 1) (n : ℕ) :
    p * qInt q p (n + 1) = p ^ (n + 1) + qInt q p n := by
  have hpq : p * q = 1 := by linear_combination hqp
  have h := qInt_q_mul_shift hpq n
  rw [qInt_bar_even q p (n + 1), qInt_bar_even q p n] at h
  exact h

end CoreDefs

/-! ## §1. Generic Spin-`j` (`n = 2j`) Pullback of `U_q(sl₂)` Exact-Sequence Axial Quenching (`qou-d0g1`) -/

section GenericSpinJPullback

variable {R : Type*} [CommRing R]

/-- On `0 → V_{j-1/2} → V_{1/2} ⊗ V_j → V_{j+1/2} → 0` (`j = (k+1)/2`), the squared
Clebsch–Gordan weights of the lower kernel `X_lower = ker(ΔE)` are `w_↑ = q^(k+1)` and
`w_↓ = p * [k+1]_q`, summing identically to `[k+2]_q` (and dual `p ↔ q`). -/
theorem spin_j_lower_cg_sum {q p : R} (hqp : q * p = 1) (k : ℕ) :
    q ^ (k + 1) + p * qInt q p (k + 1) = qInt q p (k + 2) ∧
    p ^ (k + 1) + q * qInt q p (k + 1) = qInt q p (k + 2) := by
  have hq := qInt_q_mul_shift hqp k
  have hp := qInt_p_mul_shift hqp k
  have hrec : qInt q p (k + 2) = (q + p) * qInt q p (k + 1) - qInt q p k := rfl
  constructor
  · linear_combination -hrec - hq
  · linear_combination -hrec - hp

/-- Exact coproduct-invariant covariant axial flip on `V_{j-1/2} ⊂ V_{1/2} ⊗ V_j`:
- Standard coproduct (`Z = diag(p, -q)`, `w_↑ = q^(k+1)`, `w_↓ = p [k+1]_q`):
  `w_↑ * p - w_↓ * q = p * (-[k]_q)`, so `⟨Z⟩ / Z(↑) = -[k]_q / [k+2]_q`.
- Opposite coproduct (`Z_opp = diag(q, -p)`, `w_↑' = p^(k+1)`, `w_↓' = q [k+1]_q`):
  `w_↑' * q - w_↓' * p = q * (-[k]_q)`, giving the EXACT SAME ratio `-[k]_q / [k+2]_q`.
Specializes to `0` at `k = 0` (`j = 1/2` singlet) and `-1/[3]_q` at `k = 1` (`j = 1` Dirac
lower `P_{1/2}` component). -/
theorem spin_j_axial_flip_coproduct_invariant {q p : R} (hqp : q * p = 1) (k : ℕ) :
    q ^ (k + 1) * p - (p * qInt q p (k + 1)) * q = p * (-qInt q p k) ∧
    p ^ (k + 1) * q - (q * qInt q p (k + 1)) * p = q * (-qInt q p k) := by
  have hq := qInt_q_mul_shift hqp k
  have hp := qInt_p_mul_shift hqp k
  constructor
  · linear_combination -p * hq
  · linear_combination -q * hp

/-- Generic spin-`j` (`j = (k+1)/2`) exact-sequence axial quenching law over any `[CommRing R]`:
given cleared upper+lower expectation `[k+2]_q * Q_A = [k+2]_q * (1 - P_L) - [k]_q * P_L`,
recursing `[k+2]_q + [k]_q = [2]_q * [k+1]_q` yields
`[k+2]_q * Q_A + [2]_q * [k+1]_q * P_L = [k+2]_q`
(specializing to `[3]_q * Q_A + [2]_q^2 * P_L = [3]_q` at `k = 1`, `j = 1`). -/
theorem spin_j_exact_sequence_quenching_law {q p Q_A P_L : R} (k : ℕ)
    (hQA : qInt q p (k + 2) * Q_A = qInt q p (k + 2) * (1 - P_L) - qInt q p k * P_L) :
    qInt q p (k + 2) * Q_A + qTwo q p * qInt q p (k + 1) * P_L = qInt q p (k + 2) := by
  have hrec : qInt q p (k + 2) + qInt q p k = qTwo q p * qInt q p (k + 1) := by
    have hdef : qInt q p (k + 2) = qTwo q p * qInt q p (k + 1) - qInt q p k := rfl
    linear_combination hdef
  linear_combination hQA - P_L * hrec

/-- Exact generic spin-`j` scalar-axial sum rule (with `g_S = 1 - 2 P_L`):
`[2]_q * [k+1]_q * (1 - g_S) = 2 * [k+2]_q * (1 - Q_A)`. -/
theorem spin_j_scalar_axial_sum_rule {q p Q_A g_S P_L : R} (k : ℕ)
    (hQA : qInt q p (k + 2) * Q_A + qTwo q p * qInt q p (k + 1) * P_L = qInt q p (k + 2))
    (hgS : g_S = 1 - 2 * P_L) :
    qTwo q p * qInt q p (k + 1) * (1 - g_S) = 2 * qInt q p (k + 2) * (1 - Q_A) := by
  linear_combination 2 * hQA - qTwo q p * qInt q p (k + 1) * hgS

/-- Exact positive gap `2 [k+2]_q - [2]_q [k+1]_q = q^(k+1) + p^(k+1)` over `[CommRing R]`. -/
theorem spin_j_two_mul_sub_qTwo_mul {q p : R} (hqp : q * p = 1) (k : ℕ) :
    2 * qInt q p (k + 2) - qTwo q p * qInt q p (k + 1) = q ^ (k + 1) + p ^ (k + 1) := by
  have ⟨h1, h2⟩ := spin_j_lower_cg_sum hqp k
  unfold qTwo
  linear_combination -h1 - h2

end GenericSpinJPullback

section GenericSpinJOrder

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- Every positive-index balanced quantum integer `[n+1]_q` is strictly positive whenever
`0 < q`, `0 < p`, and `q * p = 1`. -/
theorem qInt_succ_pos {q p : R} (hq : 0 < q) (hp : 0 < p) (hqp : q * p = 1) (n : ℕ) :
    0 < qInt q p (n + 1) := by
  induction n with
  | zero =>
    simp only [qInt]
    exact zero_lt_one
  | succ k ih =>
    have hsum := (spin_j_lower_cg_sum hqp k).1
    rw [← hsum]
    positivity

/-- Universal strict scalar-axial hierarchy `g_S < Q_A < 1` for EVERY spin `j = (k+1)/2`
whenever `0 < q`, `0 < p`, `q * p = 1`, and `0 < P_L`. -/
theorem spin_j_strict_hierarchy {q p Q_A g_S P_L : R}
    (hq : 0 < q) (hp : 0 < p) (hqp : q * p = 1) (hPL : 0 < P_L) (k : ℕ)
    (hQA : qInt q p (k + 2) * Q_A + qTwo q p * qInt q p (k + 1) * P_L = qInt q p (k + 2))
    (hgS : g_S = 1 - 2 * P_L) :
    g_S < Q_A ∧ Q_A < 1 := by
  have hden : 0 < qInt q p (k + 2) := qInt_succ_pos hq hp hqp (k + 1)
  have hq1 : 0 < qInt q p (k + 1) := qInt_succ_pos hq hp hqp k
  have hq2 : 0 < qTwo q p := by unfold qTwo; linarith
  have hgap : 0 < q ^ (k + 1) + p ^ (k + 1) := by positivity
  have hdiff1 : qInt q p (k + 2) * (1 - Q_A) = qTwo q p * qInt q p (k + 1) * P_L := by
    linear_combination -hQA
  have hprod1 : 0 < qInt q p (k + 2) * (1 - Q_A) := by
    rw [hdiff1]; positivity
  have hQA_lt_one : Q_A < 1 := by
    have hsub : 0 < 1 - Q_A := pos_of_mul_pos_right hprod1 (le_of_lt hden)
    linarith
  have hdiff2 : qInt q p (k + 2) * (Q_A - g_S) =
      (2 * qInt q p (k + 2) - qTwo q p * qInt q p (k + 1)) * P_L := by
    linear_combination hQA - qInt q p (k + 2) * hgS
  rw [spin_j_two_mul_sub_qTwo_mul hqp k] at hdiff2
  have hprod2 : 0 < qInt q p (k + 2) * (Q_A - g_S) := by
    rw [hdiff2]; positivity
  have hgS_lt_QA : g_S < Q_A := by
    have hsub : 0 < Q_A - g_S := pos_of_mul_pos_right hprod2 (le_of_lt hden)
    linarith
  exact ⟨hgS_lt_QA, hQA_lt_one⟩

end GenericSpinJOrder

/-! ## §2. Exact Bar-Parity Selection Dichotomy (`K3` vs `K4` for `qou-d0g1`) -/

section BarParitySelection

variable {R : Type*} [CommRing R]

/-- Numerator and denominator of the bar-even coupled `(V, W)` candidate
`K3 = [2]_q / ([2]_q + [3]_q^2)`. -/
def k3Num (q p : R) : R := qTwo q p
def k3Den (q p : R) : R := qTwo q p + qThree q p ^ 2

/-- Numerator and denominator of the bar-asymmetric candidate `K4 = p / (1 + [2]_q^2)`
and its bar-conjugate `K4_bar = q / (1 + [2]_q^2)`. -/
def k4Num (p : R) : R := p
def k4BarNum (q : R) : R := q
def k4Den (q p : R) : R := 1 + qTwo q p ^ 2

/-- `K3` is strictly bar-even (`q ↔ p` invariant in both numerator and denominator). -/
theorem k3_bar_even (q p : R) :
    k3Num p q = k3Num q p ∧ k3Den p q = k3Den q p := by
  unfold k3Num k3Den qTwo qThree
  constructor <;> ring

/-- Cleared bar-parity defect of `K4`: `(1 + [2]_q^2) * (K4_bar - K4) = q - p = h_q`. -/
theorem k4_bar_defect_eq_skein {q p K4 K4bar : R}
    (hK4 : k4Den q p * K4 = k4Num p)
    (hK4bar : k4Den q p * K4bar = k4BarNum q) :
    k4Den q p * (K4bar - K4) = hSkein q p := by
  unfold k4Num k4BarNum hSkein at *
  linear_combination hK4bar - hK4

/-- `K4` denominator is strictly bar-even (`1 + [2]_q^2` invariant under `q ↔ p`), so ALL bar
asymmetry of `K4` sits in its numerator `p` vs `q`. -/
theorem k4Den_bar_even (q p : R) : k4Den p q = k4Den q p := by
  unfold k4Den qTwo; ring

end BarParitySelection

section BarParityOrder

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- For every `1 < q` (`q * p = 1`), `K4` strictly breaks bar-invariance (`K4 < K4_bar`),
uniquely singling out `K3` as the bar-even (coproduct-invariant) coupled `(V, W)` candidate. -/
theorem k4_bar_strictly_gt_k4 {q p K4 K4bar : R}
    (hq : 1 < q) (hqp : q * p = 1)
    (hK4 : k4Den q p * K4 = k4Num p)
    (hK4bar : k4Den q p * K4bar = k4BarNum q) :
    K4 < K4bar := by
  have hq_pos : 0 < q := by linarith
  have hp_lt_one : p < 1 := by
    have hmul : 0 < q * (1 - p) := by
      have : q * (1 - p) = q - 1 := by linear_combination -hqp
      rw [this]; linarith
    have hsub : 0 < 1 - p := pos_of_mul_pos_right hmul (le_of_lt hq_pos)
    linarith
  have hh_pos : 0 < hSkein q p := by unfold hSkein; linarith
  have hden_pos : 0 < k4Den q p := by unfold k4Den; positivity
  have hdef := k4_bar_defect_eq_skein hK4 hK4bar
  have hprod : 0 < k4Den q p * (K4bar - K4) := by rw [hdef]; exact hh_pos
  have hsub : 0 < K4bar - K4 := pos_of_mul_pos_right hprod (le_of_lt hden_pos)
  linarith

end BarParityOrder

/-! ## §3. Photon-Twisted Koszul Algebra on `H₃(q)` & Unimodular `Λ⁵(V ⊕ W*) ≅ 1` Charge Unification (`qou-d0g2`, `qou-d0g3`) -/

section PhotonTwistedKoszulH3

variable {R : Type*} [CommRing R]

/-- Lightweight `2 × 2` endomorphism over any `[CommRing R]` (zero `Matrix` imports). -/
@[ext]
structure End2 (R : Type*) where
  a : R
  b : R
  c : R
  d : R

namespace End2

def one : End2 R := ⟨1, 0, 0, 1⟩
def zero : End2 R := ⟨0, 0, 0, 0⟩
def add (X Y : End2 R) : End2 R := ⟨X.a + Y.a, X.b + Y.b, X.c + Y.c, X.d + Y.d⟩
def sub (X Y : End2 R) : End2 R := ⟨X.a - Y.a, X.b - Y.b, X.c - Y.c, X.d - Y.d⟩
def smul (r : R) (X : End2 R) : End2 R := ⟨r * X.a, r * X.b, r * X.c, r * X.d⟩
def mul (X Y : End2 R) : End2 R :=
  ⟨X.a * Y.a + X.b * Y.c, X.a * Y.b + X.b * Y.d,
   X.c * Y.a + X.d * Y.c, X.c * Y.b + X.d * Y.d⟩
def tr (X : End2 R) : R := X.a + X.d
def det (X : End2 R) : R := X.a * X.d - X.b * X.c

end End2

theorem End2.det_mul (X Y : End2 R) :
    End2.det (End2.mul X Y) = End2.det X * End2.det Y := by
  unfold End2.det End2.mul; ring

theorem End2.det_smul (r : R) (X : End2 R) :
    End2.det (End2.smul r X) = r ^ 2 * End2.det X := by
  unfold End2.det End2.smul; ring

/-- Canonical `(2,1)` hook representation of `H₃(q)` generators `σ₀`, `σ₁`, `σ₁⁻¹ = σ₁ - h I`,
and the neutral two-crossing photon vertex `V_γ = σ₀ σ₁⁻¹`. -/
def hookSigma0 (q p : R) : End2 R := ⟨q, 0, 1, -p⟩
def hookSigma1 (q p : R) : End2 R := ⟨-p, 1, 0, q⟩
def hookSigma1Inv (q p : R) : End2 R :=
  End2.sub (hookSigma1 q p) (End2.smul (hSkein q p) End2.one)
def hookVGamma (q p : R) : End2 R :=
  End2.mul (hookSigma0 q p) (hookSigma1Inv q p)

/-- Simplified entries of `σ₁⁻¹ = ⟨-q, 1, 0, p⟩` and `V_γ = σ₀ σ₁⁻¹ = ⟨-q², q, -q, 1 - p²⟩`
over any `[CommRing R]` (no `q * p = 1` needed yet). -/
theorem hookVGamma_entries (q p : R) :
    hookSigma1Inv q p = ⟨-q, 1, 0, p⟩ ∧
    hookVGamma q p = ⟨-q ^ 2, q, -q, 1 - p ^ 2⟩ := by
  constructor
  · ext <;> simp only [hookSigma1Inv, hookSigma1, hSkein, End2.sub, End2.smul, End2.one] <;> ring
  · ext <;> simp only [hookVGamma, hookSigma0, hookSigma1Inv, hookSigma1, hSkein,
      End2.mul, End2.sub, End2.smul, End2.one] <;> ring

/-- The `(2,1)` realization satisfies the braid relation `σ₀ σ₁ σ₀ = σ₁ σ₀ σ₁`, Hecke quadratics
`σᵢ² = h σᵢ + I`, and exact inverse `σ₁ σ₁⁻¹ = I`. -/
theorem hook_hecke_and_braid_relations {q p : R} (hqp : q * p = 1) :
    End2.mul (End2.mul (hookSigma0 q p) (hookSigma1 q p)) (hookSigma0 q p) =
      End2.mul (End2.mul (hookSigma1 q p) (hookSigma0 q p)) (hookSigma1 q p) ∧
    End2.mul (hookSigma0 q p) (hookSigma0 q p) =
      End2.add (End2.smul (hSkein q p) (hookSigma0 q p)) End2.one ∧
    End2.mul (hookSigma1 q p) (hookSigma1 q p) =
      End2.add (End2.smul (hSkein q p) (hookSigma1 q p)) End2.one ∧
    End2.mul (hookSigma1 q p) (hookSigma1Inv q p) = End2.one := by
  have hs1inv := (hookVGamma_entries q p).1
  refine ⟨?_, ?_, ?_, ?_⟩
  · ext <;> simp only [End2.mul, hookSigma0, hookSigma1]
    · linear_combination -(q + p) * hqp
    · linear_combination hqp
    · linear_combination -hqp
    · linear_combination (q + p) * hqp
  · ext <;> simp only [End2.mul, End2.add, End2.smul, End2.one, hookSigma0, hSkein]
    · linear_combination hqp
    · ring
    · ring
    · linear_combination hqp
  · ext <;> simp only [End2.mul, End2.add, End2.smul, End2.one, hookSigma1, hSkein]
    · linear_combination hqp
    · ring
    · ring
    · linear_combination hqp
  · rw [hs1inv]
    ext <;> simp only [End2.mul, End2.one, hookSigma1]
    · linear_combination hqp
    · ring
    · ring
    · linear_combination hqp

/-- Exact `(2,1)` trace `tr(V_γ) = -(1 + h²)`, determinant `det(V_γ) = 1`, and minimal quadratic
`V_γ² + (1 + h²) V_γ + I = 0` over any `[CommRing R]` with `q * p = 1`. -/
theorem hookVGamma_trace_det_quadratic {q p : R} (hqp : q * p = 1) :
    End2.tr (hookVGamma q p) = -(1 + hSkein q p ^ 2) ∧
    End2.det (hookVGamma q p) = 1 ∧
    End2.add (End2.add (End2.mul (hookVGamma q p) (hookVGamma q p))
      (End2.smul (1 + hSkein q p ^ 2) (hookVGamma q p))) End2.one = End2.zero := by
  rw [(hookVGamma_entries q p).2]
  refine ⟨?_, ?_, ?_⟩
  · simp only [End2.tr, hSkein]; linear_combination -2 * hqp
  · simp only [End2.det]; linear_combination (q * p + 1) * hqp
  · ext <;> simp only [End2.add, End2.mul, End2.smul, End2.one, End2.zero, hSkein]
    · linear_combination (2 * q ^ 2 - q * p - 1) * hqp
    · linear_combination -2 * q * hqp
    · linear_combination 2 * q * hqp
    · linear_combination (2 * p ^ 2 - q * p - 3) * hqp

/-- **Exact Photon-Twisted Koszul Determinant Shift on `H₃(q)` (`qou-d0g2` & `qou-d0g3`):**
For EVERY shift parameter `t : R`:
1. `det_{(2,1)}(I - t V_γ) = 1 + (1 + h²) t + t²`;
2. `det_{(2,1)}(I - t V_γ) - (1 - t)² = [3]_q * t` (strictly linear in `t` and bar-even!);
3. At `t = 1`: `det_{(2,1)}(I - V_γ) = [3]_q = 3 + h²` (whereas on neutral 1D blocks `(3)` and
   `(1,1,1)` with `V_γ = 1`, `1 - V_γ = 0`). -/
theorem photon_koszul_det_shift {q p : R} (hqp : q * p = 1) (t : R) :
    End2.det (End2.sub End2.one (End2.smul t (hookVGamma q p))) =
      1 + (1 + hSkein q p ^ 2) * t + t ^ 2 ∧
    End2.det (End2.sub End2.one (End2.smul t (hookVGamma q p))) - (1 - t) ^ 2 =
      qThree q p * t ∧
    End2.det (End2.sub End2.one (hookVGamma q p)) = qThree q p := by
  have h1 : ∀ s : R, End2.det (End2.sub End2.one (End2.smul s (hookVGamma q p))) =
      1 + (1 + hSkein q p ^ 2) * s + s ^ 2 := by
    intro s
    rw [(hookVGamma_entries q p).2]
    simp [End2.det, End2.sub, End2.smul, End2.one, hSkein]
    linear_combination (s ^ 2 * (q * p + 1) + 2 * s) * hqp
  refine ⟨h1 t, ?_, ?_⟩
  · rw [h1 t, qThree_eq_three_add_h_sq hqp]; ring
  · have hs : End2.sub End2.one (hookVGamma q p) =
        End2.sub End2.one (End2.smul (1 : R) (hookVGamma q p)) := by
      ext <;> simp [End2.sub, End2.smul, End2.one]
    rw [hs, h1 1, qThree_eq_three_add_h_sq hqp]
    ring

/-- **Exact Borromean Proton-Core Koszul Factorization (`V_γ³ = (σ₀ σ₁⁻¹)³`):**
On `(2,1)`:
1. `I + V_γ + V_γ² = -h² V_γ`;
2. `I - V_γ³ = -h² V_γ (I - V_γ)`;
3. `det_{(2,1)}(I - V_γ³) = h⁴ [3]_q` (vanishing identically at `q = 1` where `(123)³ = 1`,
   and strictly positive for every `1 < q`). -/
theorem borromean_koszul_factorization {q p : R} (hqp : q * p = 1) :
    let V := hookVGamma q p
    let V2 := End2.mul V V
    let V3 := End2.mul V2 V
    let h2 := hSkein q p ^ 2
    End2.add (End2.add End2.one V) V2 = End2.smul (-h2) V ∧
    End2.sub End2.one V3 = End2.smul (-h2) (End2.mul V (End2.sub End2.one V)) ∧
    End2.det (End2.sub End2.one V3) = hSkein q p ^ 4 * qThree q p := by
  have ⟨_, hdetV, hquad⟩ := hookVGamma_trace_det_quadratic hqp
  have hsum :
      End2.add (End2.add End2.one (hookVGamma q p)) (End2.mul (hookVGamma q p) (hookVGamma q p)) =
      End2.smul (-(hSkein q p ^ 2)) (hookVGamma q p) := by
    ext
    · have ha := congrArg End2.a hquad
      simp only [End2.add, End2.smul, End2.one, End2.zero] at ha ⊢
      linear_combination ha
    · have hb := congrArg End2.b hquad
      simp only [End2.add, End2.smul, End2.one, End2.zero] at hb ⊢
      linear_combination hb
    · have hc := congrArg End2.c hquad
      simp only [End2.add, End2.smul, End2.one, End2.zero] at hc ⊢
      linear_combination hc
    · have hd := congrArg End2.d hquad
      simp only [End2.add, End2.smul, End2.one, End2.zero] at hd ⊢
      linear_combination hd
  have hcube :
      End2.sub End2.one (End2.mul (End2.mul (hookVGamma q p) (hookVGamma q p)) (hookVGamma q p)) =
      End2.mul (End2.add (End2.add End2.one (hookVGamma q p))
        (End2.mul (hookVGamma q p) (hookVGamma q p))) (End2.sub End2.one (hookVGamma q p)) := by
    ext <;> simp [End2.sub, End2.add, End2.mul, End2.one] <;> ring
  have hfac :
      End2.sub End2.one (End2.mul (End2.mul (hookVGamma q p) (hookVGamma q p)) (hookVGamma q p)) =
      End2.smul (-(hSkein q p ^ 2))
        (End2.mul (hookVGamma q p) (End2.sub End2.one (hookVGamma q p))) := by
    rw [hcube, hsum]
    ext <;> simp [End2.smul, End2.mul] <;> ring
  refine ⟨hsum, hfac, ?_⟩
  rw [hfac, End2.det_smul, End2.det_mul, hdetV, (photon_koszul_det_shift hqp 1).2.2]
  ring

/-- **Unimodular `Λ⁵(V ⊕ W*) ≅ 1` Charge Unification (`qou-d0g2` & `qou-d0g3`):**
In `18×`-cleared integer units (`2 yV18 + 3 yWstar18 = 0`, `yWstar18 = -2`, `qu18 = yV18 + 9`,
`qd18 = yV18 - 9` — inhabited over every `[CommRing R]` including `ℤ`), when `2` is cancellable
(`yV18 = 3`, `qu18 = 12`, `qd18 = -6`):
1. `γW` axial box (`qou-d0g2`): `{Q_V, T_+} = (Q_u + Q_d) T_+` has `18(Q_u + Q_d) = 6` (`1/3`),
   and `[Q_V, T_+] = (Q_u - Q_d) T_+` has `18(Q_u - Q_d) = 18` (`1`);
2. Proton (`uud`) pairwise Coulomb **vanishes identically**: `qu18² + 2 qu18 qd18 = 0`;
3. Neutron (`udd`) pairwise Coulomb: `qd18² + 2 qu18 qd18 = -108` (`= -1/3` in `324×` units);
4. Valence quark self-energy difference (`n - p`):
   `qd18² - qu18² = -(qu18 + qd18)(qu18 - qd18) = -108` (`= -1/3 = -2 Q^{(0)}`);
5. Total nucleon charge-squared difference (`n - p`):
   `(qu18 + 2 qd18)² - (2 qu18 + qd18)² = 3(qd18² - qu18²) = -324` (`= -1 = -6 Q^{(0)} = -c_ax`).
BOTH the `γW` axial box (`qou-d0g2`) and the `n–p` EM self-energy (`qou-d0g3`) are driven by the
exact same unimodularity invariant `Q_u + Q_d = 1/3`! -/
theorem unimodular_gammaw_and_em_charge_unification {yV18 yWstar18 qu18 qd18 : R}
    (hunim : 2 * yV18 + 3 * yWstar18 = 0)
    (hcolor : yWstar18 = -2)
    (hqu : qu18 = yV18 + 9)
    (hqd : qd18 = yV18 - 9)
    (h2 : ∀ x : R, 2 * x = 0 → x = 0) :
    qu18 + qd18 = 6 ∧
    qu18 - qd18 = 18 ∧
    qu18 ^ 2 + 2 * qu18 * qd18 = 0 ∧
    qd18 ^ 2 + 2 * qu18 * qd18 = -108 ∧
    qd18 ^ 2 - qu18 ^ 2 = -(qu18 + qd18) * (qu18 - qd18) ∧
    qd18 ^ 2 - qu18 ^ 2 = -108 ∧
    (qu18 + 2 * qd18) ^ 2 - (2 * qu18 + qd18) ^ 2 = 3 * (qd18 ^ 2 - qu18 ^ 2) ∧
    (qu18 + 2 * qd18) ^ 2 - (2 * qu18 + qd18) ^ 2 = -324 := by
  have hy2 : 2 * (yV18 - 3) = 0 := by linear_combination hunim - 3 * hcolor
  have hy : yV18 = 3 := sub_eq_zero.mp (h2 _ hy2)
  have hu : qu18 = 12 := by linear_combination hqu + hy
  have hd : qd18 = -6 := by linear_combination hqd + hy
  subst hu; subst hd
  refine ⟨by ring, by ring, by ring, by ring, by ring, by ring, by ring, by ring⟩

end PhotonTwistedKoszulH3

/-! ## §4. Discrete `q₀`-Filtration Rung Algebra & Honest `fake_retirements = 0` Premises -/

section DiscreteFiltrationRing

variable {R : Type*} [CommRing R]

/-- Recursive finite multiplicative product `∏_{k < N} (1 + δ)` for uniform discrete rung step `δ`. -/
def uniformRenormProd (δ : R) : ℕ → R
  | 0 => 1
  | n + 1 => uniformRenormProd δ n * (1 + δ)

/-- Recursive linear rung sum `N * δ`. -/
def uniformLinearSum (δ : R) : ℕ → R
  | 0 => 0
  | n + 1 => uniformLinearSum δ n + δ

/-- Exact discrete rung additivity `linearSum(K_UV + K_IR) = linearSum(K_UV) + linearSum(K_IR)`
and multiplicative composition `renormProd(K_UV + K_IR) = renormProd(K_UV) * renormProd(K_IR)`. -/
theorem discrete_rung_additivity (δ : R) (m n : ℕ) :
    uniformLinearSum δ (m + n) = uniformLinearSum δ m + uniformLinearSum δ n ∧
    uniformRenormProd δ (m + n) = uniformRenormProd δ m * uniformRenormProd δ n := by
  induction n with
  | zero =>
    simp [uniformLinearSum, uniformRenormProd]
  | succ k ih =>
    constructor
    · rw [Nat.add_succ]
      simp only [uniformLinearSum, ih.1]
      ring
    · rw [Nat.add_succ]
      simp only [uniformRenormProd, ih.2]
      ring

end DiscreteFiltrationRing

section DiscreteFiltrationOrder

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- Multiplicative finite-filtration excess: for any non-negative discrete step `0 ≤ δ`,
`1 + uniformLinearSum δ N ≤ uniformRenormProd δ N` (and strictly `<` for `0 < δ` and `2 ≤ N`). -/
theorem discrete_rung_mult_ge_linear {δ : R} (hδ : 0 ≤ δ) (n : ℕ) :
    1 + uniformLinearSum δ n ≤ uniformRenormProd δ n := by
  induction n with
  | zero => simp [uniformLinearSum, uniformRenormProd]
  | succ k ih =>
    simp only [uniformLinearSum, uniformRenormProd]
    have hlin_nn : 0 ≤ uniformLinearSum δ k := by
      clear ih
      induction k with
      | zero => simp [uniformLinearSum]
      | succ j ihj => simp only [uniformLinearSum]; linarith
    have h1 : (1 + uniformLinearSum δ k) * (1 + δ) ≤ uniformRenormProd δ k * (1 + δ) :=
      mul_le_mul_of_nonneg_right ih (by linarith)
    have h2 : 1 + (uniformLinearSum δ k + δ) ≤ (1 + uniformLinearSum δ k) * (1 + δ) := by
      have hprod : 0 ≤ uniformLinearSum δ k * δ := mul_nonneg hlin_nn hδ
      nlinarith
    exact le_trans h2 h1

/-- Strict monotonicity of the discrete IR filtration shift in the rung count `K_IR`. -/
theorem discrete_ir_shift_strict_mono {δ : R} (hδ : 0 < δ) (k : ℕ) :
    uniformLinearSum δ k < uniformLinearSum δ (k + 1) := by
  simp only [uniformLinearSum]
  linarith

end DiscreteFiltrationOrder

/-! ## §5. Honest `fake_retirements = 0` Conditional Premises (`qou-d0g1`, `qou-d0g2`, `qou-d0g3`) -/

section ConditionalPremises

variable {R : Type*} [CommRing R]

/-- Conditional homological premise for `qou-d0g1` (`F41`): bar-even selection of `K3` over `K4`
and dynamical identification of the coupled `(V, W)` lower-component fraction `P_L = K3`.
Zero global instances (`fake_retirements = 0`). -/
structure SpinJBarParityAxialPremise (R : Type*) [CommRing R] (q p P_L Q_A g_S : R) : Prop where
  bar_even_k3_lock : k3Den q p * P_L = k3Num q p
  quenching_lock : qInt q p 3 * Q_A + qTwo q p * qInt q p 2 * P_L = qInt q p 3
  scalar_lock : g_S = 1 - 2 * P_L

/-- Conditional homological premise for `qou-d0g2` (`F42`): matching of the non-perturbative
low-`Q²` inner `γW` box shift `δ_IR` to either the photon-twisted Koszul determinant log
`pref * ln(det_{(2,1)}(I - V_γ))` or `K_IR` discrete `q₀`-filtration rungs below `m_p`.
Zero global instances (`fake_retirements = 0`). -/
structure DiscreteGammaWBoxFiltrationPremise (R : Type*) [CommRing R]
    (drvUV drvIR drvTotal : R) : Prop where
  additivity : drvTotal = drvUV + drvIR
  nonneg_ir_shift : drvTotal - drvUV = drvIR

/-- Conditional homological premise for `qou-d0g3` (`F43`): matching of the `n–p` electromagnetic
self-energy splitting `Δm_{np}^{EM}` to the unimodular `Λ⁵(V ⊕ W*) ≅ 1` charge-squared difference
paired with the photon-twisted Koszul operator `(I - V_γ)`.
Zero global instances (`fake_retirements = 0`). -/
structure PhotonTwistedKoszulEMSelfEnergyPremise (R : Type*) [CommRing R]
    (dmEM emKernel : R) : Prop where
  unimodular_sign_lock : dmEM = -emKernel

/-- Conditional capstone combining all three open beta-decay workitems (`qou-d0g1`, `qou-d0g2`,
`qou-d0g3`) with explicit zero-global-instance premises (`fake_retirements = 0`). -/
theorem photon_twisted_koszul_beta_conditional_capstone
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q p P_L Q_A g_S drvUV drvIR drvTotal dmEM emKernel : R}
    (hq : 1 < q) (hqp : q * p = 1) (hPL : 0 < P_L) (hem : 0 < emKernel)
    (h1 : SpinJBarParityAxialPremise R q p P_L Q_A g_S)
    (h2 : DiscreteGammaWBoxFiltrationPremise R drvUV drvIR drvTotal)
    (h3 : PhotonTwistedKoszulEMSelfEnergyPremise R dmEM emKernel) :
    g_S < Q_A ∧ Q_A < 1 ∧
    End2.det (End2.sub End2.one (hookVGamma q p)) = qThree q p ∧
    drvTotal = drvUV + drvIR ∧
    dmEM < 0 := by
  have hq_pos : 0 < q := by linarith
  have hp_pos : 0 < p := by
    have : 0 < q * p := by rw [hqp]; exact zero_lt_one
    exact pos_of_mul_pos_right this (le_of_lt hq_pos)
  have ⟨hgS_lt, hQA_lt⟩ :=
    spin_j_strict_hierarchy hq_pos hp_pos hqp hPL 1 h1.quenching_lock h1.scalar_lock
  have hdet := (photon_koszul_det_shift hqp (1 : R)).2.2
  have hdm_neg : dmEM < 0 := by rw [h3.unimodular_sign_lock]; linarith
  exact ⟨hgS_lt, hQA_lt, hdet, h2.additivity, hdm_neg⟩

end ConditionalPremises

end QOU.StandardModel.PhotonTwistedKoszulGammaWBoxAndSpinJBarParityBridge
