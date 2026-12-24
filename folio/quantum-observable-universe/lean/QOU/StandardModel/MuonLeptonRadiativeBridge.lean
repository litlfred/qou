/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

set_option autoImplicit false

/-!
# Lean Wave 17: Gap #5 Muon–Proton–Alpha Three-Pin Obstruction & Koide Radiative Bridge

Pure Stage-`T2` (`[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`, `0` `sorry`,
`0` custom axioms, `0` `ℝ`/`ℂ`/`ℚ`, `0` `[Field]`, `0` `Matrix`, `0` `Module`, `0` `open Classical`,
`0` `noncomputable`, `0` half-powers, `0` measured values in proofs) algebraic formalization of
Gap #5 (the `+211.206 ppb` / `+9.49σ` muon-to-electron mass ratio tension in
`conj:muon-lepton-relation` and the `m_τ/m_e` Koide `Q = 2/3` / `Q_piv(q)` radiative bridge):

1. **§1 First-Order Jet Ring `Jet R` & Exact Muon Carrier Elasticity:**
   - `Jet R` (`CommRing (Jet R)`): first-order dual-number ring `(val, deriv)` over any `[CommRing R]`.
   - `muon_carrier_cleared_jet_identity`: from the cleared figure-eight muon relation
     `(q - 1)² * M_μ = V * q²` with constant `V`, proves
     `(q - 1) * ((q - 1) * (q * dM_μ) + 2 * M_μ) = 0` over any `[CommRing R]`, and cancels to
     `(q - 1) * (q * dM_μ) = -2 * M_μ` and `(q - 1) * E_μ = -2` whenever `1 < q` over
     `[LinearOrder R] [IsStrictOrderedRing R]`.
   - `muon_elasticity_neg`, `muon_elasticity_lt_neg_one`, `muon_elasticity_le_neg_eighteen`:
     strict negativity `E_μ < 0` for all `q > 1`, `E_μ < -1` for `1 < q < 3`, and `E_μ ≤ -18`
     whenever `9 * (q - 1) ≤ 1`.

2. **§2 Bring–Schwinger `1/α` Tree Monotonicity & Borromean Factor `F_Bor` Cleared Structure:**
   - `qSymPair`, `qInt9`, `qInt10`: balanced `q`-integers `[9]_q` and `[10]_q` over `[CommRing R]`
     given `(q, qi)` with `q * qi = 1`, together with their exact logarithmic derivatives.
   - `alpha_tree_deriv_gt_self`: proves that the Bring–Schwinger tree term
     `T_tree(q) = q * [9]_q * [10]_q` satisfies `q * dT_tree > T_tree > 0` (elasticity `E_T > 1 > 0`)
     for every `1 < q`.
   - `borromean_qfact_poly_p`, `borromean_qfact_deriv_neg`: exact polynomial identity
     `[3]_q! / q³ = (1 + p)(1 + p + p²) = 1 + 2 p + 2 p² + p³` (`p = q⁻²`) with strictly negative
     logarithmic derivative `q * d([3]_q!/q³) = -2 p (2 + 4 p + 3 p²) < 0` for all `0 < p`.
   - `borromean_trace_cleared`: denominator-free cleared numerator identity for `tr_M(V³)`.

3. **§3 The Three-Pin `(m_p, m_μ, 1/α)` Joint-Obstruction Theorem (Routes I, II, III):**
   - **Route II (Proton-offset counterterm `k ↦ k - δk`, including Type-B `3 δk = -tr_{M,4}(P_1) · 8G`):**
     `route_II_cross_response` proves `-2 * δ_α = (q - 1) * E_α * δ_μ`;
     `route_II_proton_offset_forces_alpha_pos` proves that for `1 < q` and `0 < E_α`, ANY downward
     muon shift `δ_μ < 0` necessarily forces `δ_α > 0` (`+79.34 ppb` / `+517.7σ` exact, `+79.71 ppb`
     / `+520.1σ` for Type-B against Form-C `1/α`!).
     `route_II_dk_alpha_lock` directly links `δk` to `δ_α` via `E_α * δk = (r_p + k) * (E_μ + E_F) * δ_α`.
   - **Route I (Shared carrier dressing `M_μ ↦ M_μ(1 + δ_c)` in both `m_μ` and `m_p` at fixed `k`):**
     `two_pin_elimination_jet` and `route_I_shared_carrier_cross_response` prove
     `E_F * δ_α = -E_α * δ_μ` (100% independent of `δ_c`!);
     `route_I_shared_carrier_forces_alpha_neg` proves `δ_α < 0` whenever `E_F < 0 < E_α` and `δ_μ < 0`
     (`-539.50 ppb` / `-3520.5σ` against Form-C `1/α`!), and `route_I_amplification_exceeds_route_II`
     proves `-δ_α^(I) > δ_α^(II) > 0` whenever `E_μ < E_F < 0`.
   - **Route III (Unique Admissible Channel — Decoupled Muon-Sector Shift):**
     `route_III_unique_decoupled_muon_channel` proves that requiring `δ_α = 0` with `0 < E_α`
     uniquely locks `δ_q = 0`, `δk = 0`, and `δ_rad = δ_μ`.

4. **§4 Exact QED Radiative Scale-Invariance & Two-Tier Power-Hierarchy Obstructions:**
   - `qed_one_loop_ratio_scale_invariance`: exact cancellation of `c_0` and `L_μ` in `δ_μ(μ) - δ_e(μ)`.
   - `koide_perturbation_weights_sum_zero` and `koide_first_order_scale_invariance`: proves
     `∑_i (s_i² - Q S s_i) = 0`, forcing exact renormalization-scale independence of the first-order
     QED pole-vs-`MS-bar` Koide shift (Li–Ma 2006 / Xing–Zhang 2006 / Sumino 2009).
   - `radiative_power_hierarchy_strict` and `no_unit_qed_power_in_two_loop_three_loop_gap`:
     constructively proves `∀ n : ℕ, a ^ n ≠ t` whenever `0 < a < 1` and `a³ < t < a²`.

5. **§5 Radical-Free Koide Resolvent, Vieta Laws, Joint `(m_μ, Q)` Sensitivity, & Pivotal `h²` Deficit:**
   - `koide_general_cleared_quadratic`, `koide_two_thirds_vieta_and_discriminant`: exact cleared
     quadratic, Vieta sum/product laws, and positive discriminant `12 (s_e² + 4 s_e s_μ + s_μ²)`.
   - `koide_joint_differential_law`, `koide_two_thirds_joint_sensitivity`,
     `koide_upper_branch_sensitivities_pos`: exact cleared `(ds_μ, dQ) ↦ ds_τ` tangent decomposition
     and strict positivity of both sensitivities on the physical upper branch.
   - `koide_pivotal_h_sq_identity`, `koide_pivotal_strictly_below_two_thirds`: exact `h²`-only
     cleared identity `3(h² + 2) Q_piv = h² + 4` and strict `O(h²)` deficit `2(h² + 2) - (h² + 4) = h² > 0`.

6. **§6 Concrete `ℤ` Non-Vacuity Witnesses & Bundled Wave-17 Capstone Theorem.**

-- Ref: [koide1983prd] Y. Koide, Phys. Rev. D 28 (1983) 252
-- Ref: [gray1990] N. Gray, D. J. Broadhurst, W. Grafe, K. Schilcher, Z. Phys. C 48 (1990) 673
-- Ref: [broadhurst1991] D. J. Broadhurst, N. Gray, K. Schilcher, Z. Phys. C 52 (1991) 111
-- Ref: [melnikov2000] K. Melnikov, T. van Ritbergen, Phys. Lett. B 482 (2000) 99
-- Ref: [lima2006] N. Li, B.-Q. Ma, Phys. Lett. B 637 (2006) 250
-- Ref: [xing2006] Z.-z. Xing, H. Zhang, Phys. Lett. B 635 (2006) 107
-- Ref: [sumino2009] Y. Sumino, Phys. Lett. B 671 (2009) 477
-/

namespace QOU.StandardModel.MuonLeptonRadiativeBridge

/-! ## §1. First-Order Jet Ring `Jet R` & Exact Muon Carrier Elasticity -/

section JetAndMuonElasticity

/-- First-order dual-number (jet) ring `R[ε]/(ε²)` over any commutative ring `R`,
representing a value `val` together with its first derivative `deriv`. -/
@[ext]
structure Jet (R : Type*) where
  /-- Base value (order `0`). -/
  val : R
  /-- First-order tangent / derivative component (order `1`). -/
  deriv : R
  deriving DecidableEq, Repr

namespace Jet

variable {R : Type*} [CommRing R]

/-- Constant embedding `c ↦ (c, 0)`. -/
def const (c : R) : Jet R := ⟨c, 0⟩

instance : Zero (Jet R) := ⟨⟨0, 0⟩⟩
instance : One (Jet R) := ⟨⟨1, 0⟩⟩
instance : Add (Jet R) := ⟨fun x y => ⟨x.val + y.val, x.deriv + y.deriv⟩⟩
instance : Neg (Jet R) := ⟨fun x => ⟨-x.val, -x.deriv⟩⟩
instance : Sub (Jet R) := ⟨fun x y => ⟨x.val - y.val, x.deriv - y.deriv⟩⟩
instance : Mul (Jet R) := ⟨fun x y => ⟨x.val * y.val, x.val * y.deriv + x.deriv * y.val⟩⟩

@[simp] theorem zero_val : (0 : Jet R).val = 0 := rfl
@[simp] theorem zero_deriv : (0 : Jet R).deriv = 0 := rfl
@[simp] theorem one_val : (1 : Jet R).val = 1 := rfl
@[simp] theorem one_deriv : (1 : Jet R).deriv = 0 := rfl
@[simp] theorem const_val (c : R) : (const c).val = c := rfl
@[simp] theorem const_deriv (c : R) : (const c).deriv = 0 := rfl
@[simp] theorem add_val (x y : Jet R) : (x + y).val = x.val + y.val := rfl
@[simp] theorem add_deriv (x y : Jet R) : (x + y).deriv = x.deriv + y.deriv := rfl
@[simp] theorem neg_val (x : Jet R) : (-x).val = -x.val := rfl
@[simp] theorem neg_deriv (x : Jet R) : (-x).deriv = -x.deriv := rfl
@[simp] theorem sub_val (x y : Jet R) : (x - y).val = x.val - y.val := rfl
@[simp] theorem sub_deriv (x y : Jet R) : (x - y).deriv = x.deriv - y.deriv := rfl
@[simp] theorem mul_val (x y : Jet R) : (x * y).val = x.val * y.val := rfl
@[simp] theorem mul_deriv (x y : Jet R) : (x * y).deriv = x.val * y.deriv + x.deriv * y.val := rfl

instance instCommRing : CommRing (Jet R) where
  add := (· + ·)
  add_assoc a b c := by ext <;> simp <;> ring
  zero := 0
  zero_add a := by ext <;> simp
  add_zero a := by ext <;> simp
  nsmul := nsmulRec
  neg := (-·)
  sub := (· - ·)
  sub_eq_add_neg a b := by ext <;> simp [sub_eq_add_neg]
  zsmul := zsmulRec
  neg_add_cancel a := by ext <;> simp
  add_comm a b := by ext <;> simp <;> ring
  mul := (· * ·)
  left_distrib a b c := by ext <;> simp <;> ring
  right_distrib a b c := by ext <;> simp <;> ring
  zero_mul a := by ext <;> simp
  mul_zero a := by ext <;> simp
  mul_assoc a b c := by ext <;> simp <;> ring
  one := 1
  one_mul a := by ext <;> simp
  mul_one a := by ext <;> simp
  mul_comm a b := by ext <;> simp <;> ring

/-- Exact square value `(x²).val = x.val²`. -/
theorem sq_val (x : Jet R) : (x ^ 2).val = x.val ^ 2 := by
  rw [sq]
  simp [sq]

/-- Exact square derivative `(x²).deriv = 2 * x.val * x.deriv`. -/
theorem sq_deriv (x : Jet R) : (x ^ 2).deriv = 2 * x.val * x.deriv := by
  rw [sq]
  simp
  ring

@[simp] theorem two_val : (2 : Jet R).val = 2 := by
  have h : (2 : Jet R) = 1 + 1 := by norm_num
  rw [h, add_val, one_val, one_add_one_eq_two]

@[simp] theorem two_deriv : (2 : Jet R).deriv = 0 := by
  have h : (2 : Jet R) = 1 + 1 := by norm_num
  rw [h, add_deriv, one_deriv, add_zero]

end Jet

/-- Constructive left-cancellation by a strictly positive element in `[LinearOrder R] [IsStrictOrderedRing R]`. -/
private theorem eq_zero_of_pos_mul_eq_zero {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] {a b : R} (ha : 0 < a) (hab : a * b = 0) : b = 0 := by
  rcases lt_trichotomy b 0 with hb | hb | hb
  · exact absurd (mul_neg_of_pos_of_neg ha hb) (by rw [hab]; exact lt_irrefl 0)
  · exact hb
  · exact absurd (mul_pos ha hb) (by rw [hab]; exact lt_irrefl 0)

/-- Constructive negativity of `b` from `0 < a` and `a * b < 0`. -/
private theorem neg_of_pos_mul_neg {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] {a b : R} (ha : 0 < a) (hab : a * b < 0) : b < 0 := by
  rcases lt_trichotomy b 0 with hb | hb | hb
  · exact hb
  · rw [hb, mul_zero] at hab; exact absurd hab (lt_irrefl 0)
  · exact absurd (lt_trans hab (mul_pos ha hb)) (lt_irrefl (a * b))

/-- Constructive positivity of `b` from `0 < a` and `0 < a * b`. -/
private theorem pos_of_pos_mul_pos {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] {a b : R} (ha : 0 < a) (hab : 0 < a * b) : 0 < b := by
  rcases lt_trichotomy b 0 with hb | hb | hb
  · exact absurd (lt_trans (mul_neg_of_pos_of_neg ha hb) hab) (lt_irrefl (a * b))
  · rw [hb, mul_zero] at hab; exact absurd hab (lt_irrefl 0)
  · exact hb

/-- **Exact cleared muon carrier jet identity (`[CommRing R]`):**
Differentiating `(q - 1)² * M_μ = V * q²` in `Jet R` with constant `V` and coordinate jet `(q, 1)`
eliminates `V` identically, yielding `(q - 1) * ((q - 1) * (q * dM_μ) + 2 * M_μ) = 0`. -/
theorem muon_carrier_cleared_jet_identity {R : Type*} [CommRing R]
    (q V M_mu dM_mu : R)
    (hJet : (Jet.mk q 1 - 1) ^ 2 * Jet.mk M_mu dM_mu = Jet.const V * Jet.mk q 1 ^ 2) :
    (q - 1) * ((q - 1) * (q * dM_mu) + 2 * M_mu) = 0 := by
  have hval : (q - 1) ^ 2 * M_mu = V * q ^ 2 := by
    have hv := congrArg Jet.val hJet
    simpa [Jet.sq_val, sq] using hv
  have hder : (q - 1) ^ 2 * dM_mu + 2 * (q - 1) * M_mu = 2 * V * q := by
    have hd := congrArg Jet.deriv hJet
    simp only [Jet.mul_deriv, Jet.sq_val, Jet.sq_deriv, Jet.sub_val, Jet.sub_deriv,
      Jet.one_val, Jet.one_deriv, Jet.const_val, Jet.const_deriv] at hd
    linear_combination hd
  linear_combination q * hder - 2 * hval

/-- **Exact cancelled muon carrier logarithmic derivative (`1 < q`):**
Over `[LinearOrder R] [IsStrictOrderedRing R]`, for `1 < q`, the factor `q - 1 > 0` cancels to
`(q - 1) * (q * dM_μ) = -2 * M_μ`. -/
theorem muon_carrier_log_deriv_cleared {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] (q V M_mu dM_mu : R) (hq : 1 < q)
    (hJet : (Jet.mk q 1 - 1) ^ 2 * Jet.mk M_mu dM_mu = Jet.const V * Jet.mk q 1 ^ 2) :
    (q - 1) * (q * dM_mu) = -2 * M_mu := by
  have h0 := muon_carrier_cleared_jet_identity q V M_mu dM_mu hJet
  have hq1 : 0 < q - 1 := sub_pos.mpr hq
  have h1 := eq_zero_of_pos_mul_eq_zero hq1 h0
  linear_combination h1

/-- **Exact rational muon elasticity (`(q - 1) * E_μ = -2`):**
Whenever `E_μ * M_μ = q * dM_μ` with `0 < M_μ` and `1 < q`, the figure-eight volume `V` drops out
completely and `E_μ` satisfies `(q - 1) * E_μ = -2`. -/
theorem muon_elasticity_cleared {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] (q V M_mu dM_mu E_mu : R)
    (hq : 1 < q) (hM : 0 < M_mu)
    (hJet : (Jet.mk q 1 - 1) ^ 2 * Jet.mk M_mu dM_mu = Jet.const V * Jet.mk q 1 ^ 2)
    (hE : E_mu * M_mu = q * dM_mu) :
    (q - 1) * E_mu = -2 := by
  have hld := muon_carrier_log_deriv_cleared q V M_mu dM_mu hq hJet
  have hmul : M_mu * ((q - 1) * E_mu + 2) = 0 := by
    linear_combination hld + (q - 1) * hE
  have hzero := eq_zero_of_pos_mul_eq_zero hM hmul
  linear_combination hzero

/-- **Strict negativity of the muon elasticity (`E_μ < 0` for all `q > 1`):**
Increasing `q` strictly decreases `m_μ/m_e = V / ħ_q²`. -/
theorem muon_elasticity_neg {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] (q E_mu : R) (hq : 1 < q) (hE : (q - 1) * E_mu = -2) :
    E_mu < 0 := by
  have hq1 : 0 < q - 1 := sub_pos.mpr hq
  have hneg : (q - 1) * E_mu < 0 := by rw [hE]; norm_num
  exact neg_of_pos_mul_neg hq1 hneg

/-- **Amplification bound (`E_μ < -1` for `1 < q < 3`, and `E_μ ≤ -18` when `9 * (q - 1) ≤ 1`):**
Explains the `18.185×` amplification turning an `11.614 ppb` `q_0` shift into `211.206 ppb` on `m_μ`. -/
theorem muon_elasticity_amplification_bounds {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] (q E_mu : R) (hq : 1 < q) (hE : (q - 1) * E_mu = -2) :
    (q < 3 → E_mu < -1) ∧ (9 * (q - 1) ≤ 1 → E_mu ≤ -18) := by
  have hq1 : 0 < q - 1 := sub_pos.mpr hq
  constructor
  · intro hq3
    have hmul : (q - 1) * (E_mu + 1) < 0 := by
      have h1 : (q - 1) * (E_mu + 1) = q - 3 := by linear_combination hE
      rw [h1]; linarith
    linarith [neg_of_pos_mul_neg hq1 hmul]
  · intro hq9
    have hmul : (q - 1) * (E_mu + 18) ≤ 0 := by
      have h1 : (q - 1) * (E_mu + 18) = 2 * (9 * (q - 1) - 1) := by linear_combination hE
      rw [h1]; linarith
    rcases lt_or_eq_of_le hmul with hlt | heq
    · linarith [neg_of_pos_mul_neg hq1 hlt]
    · have hz := eq_zero_of_pos_mul_eq_zero hq1 heq
      linarith

end JetAndMuonElasticity

/-! ## §2. Bring–Schwinger `1/α` Tree Monotonicity & Borromean Factor `F_Bor` Cleared Structure -/

section BringAlphaAndBorromean

/-- Balanced symmetric power pair `q^k + q^{-k}` with `q * qi = 1`. -/
def qSymPair {R : Type*} [CommRing R] (q qi : R) (k : ℕ) : R :=
  q ^ k + qi ^ k

/-- Logarithmic `q`-derivative `q * d/dq (q^k + q^{-k}) = k * (q^k - q^{-k})`. -/
def qSymPairLogDeriv {R : Type*} [CommRing R] (q qi : R) (k : ℕ) : R :=
  (k : R) * (q ^ k - qi ^ k)

/-- Balanced quantum integer `[9]_q = 1 + (q² + q⁻²) + (q⁴ + q⁻⁴) + (q⁶ + q⁻⁶) + (q⁸ + q⁻⁸)`. -/
def qInt9 {R : Type*} [CommRing R] (q qi : R) : R :=
  1 + qSymPair q qi 2 + qSymPair q qi 4 + qSymPair q qi 6 + qSymPair q qi 8

/-- Logarithmic `q`-derivative `q * d([9]_q)/dq`. -/
def qInt9LogDeriv {R : Type*} [CommRing R] (q qi : R) : R :=
  qSymPairLogDeriv q qi 2 + qSymPairLogDeriv q qi 4 +
    qSymPairLogDeriv q qi 6 + qSymPairLogDeriv q qi 8

/-- Balanced quantum integer `[10]_q = (q + q⁻¹) + (q³ + q⁻³) + (q⁵ + q⁻⁵) + (q⁷ + q⁻⁷) + (q⁹ + q⁻⁹)`. -/
def qInt10 {R : Type*} [CommRing R] (q qi : R) : R :=
  qSymPair q qi 1 + qSymPair q qi 3 + qSymPair q qi 5 + qSymPair q qi 7 + qSymPair q qi 9

/-- Logarithmic `q`-derivative `q * d([10]_q)/dq`. -/
def qInt10LogDeriv {R : Type*} [CommRing R] (q qi : R) : R :=
  qSymPairLogDeriv q qi 1 + qSymPairLogDeriv q qi 3 + qSymPairLogDeriv q qi 5 +
    qSymPairLogDeriv q qi 7 + qSymPairLogDeriv q qi 9

/-- Bring–Schwinger tree electromagnetic coupling `T_tree(q) = q * [9]_q * [10]_q`. -/
def alphaTree {R : Type*} [CommRing R] (q qi : R) : R :=
  q * qInt9 q qi * qInt10 q qi

/-- Logarithmic `q`-derivative `q * d(T_tree)/dq` via the Leibniz product rule. -/
def alphaTreeLogDeriv {R : Type*} [CommRing R] (q qi : R) : R :=
  q * qInt9 q qi * qInt10 q qi +
    q * qInt9LogDeriv q qi * qInt10 q qi +
    q * qInt9 q qi * qInt10LogDeriv q qi

/-- For `1 < q` and `q * qi = 1`, we have `0 < qi < 1 < q`. -/
theorem qi_pos_and_lt_one {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q qi : R) (hq : 1 < q) (hinv : q * qi = 1) :
    0 < qi ∧ qi < 1 := by
  have hq0 : 0 < q := lt_trans zero_lt_one hq
  have hqi_pos : 0 < qi := pos_of_pos_mul_pos hq0 (by rw [hinv]; exact zero_lt_one)
  have hdiff : 0 < q * (1 - qi) := by
    have : q * (1 - qi) = q - 1 := by linear_combination -hinv
    rw [this]; exact sub_pos.mpr hq
  have h1m : 0 < 1 - qi := pos_of_pos_mul_pos hq0 hdiff
  exact ⟨hqi_pos, sub_pos.mp h1m⟩

/-- Strictly positive symmetric power pair `q^k + qi^k > 0` for `0 < q, 0 < qi`. -/
theorem qSymPair_pos {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q qi : R) (hq : 0 < q) (hqi : 0 < qi) (k : ℕ) :
    0 < qSymPair q qi k := by
  unfold qSymPair
  positivity

/-- Strictly positive power gap `qi^k < q^k` for `1 < q`, `q * qi = 1`, `k ≥ 1`. -/
theorem qi_pow_lt_q_pow {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q qi : R) (hq : 1 < q) (hinv : q * qi = 1) :
    ∀ k : ℕ, 0 < k → qi ^ k < q ^ k := by
  intro k hk
  rcases qi_pos_and_lt_one q qi hq hinv with ⟨hqi_pos, hqi_lt⟩
  have hlt : qi < q := lt_trans hqi_lt hq
  induction k with
  | zero => exact absurd hk (lt_irrefl 0)
  | succ m ih =>
    cases m with
    | zero => simpa using hlt
    | succ j =>
      have hj : 0 < j + 1 := Nat.succ_pos j
      have hprev : qi ^ (j + 1) < q ^ (j + 1) := ih hj
      have h1 : qi ^ (j + 1) * qi < q ^ (j + 1) * qi := mul_lt_mul_of_pos_right hprev hqi_pos
      have h2 : q ^ (j + 1) * qi < q ^ (j + 1) * q :=
        mul_lt_mul_of_pos_left hlt (pow_pos (lt_trans zero_lt_one hq) (j + 1))
      simpa [pow_succ] using lt_trans h1 h2

/-- Strictly positive logarithmic derivative `q * d(q^k + q^{-k})/dq > 0` for `1 < q`, `k ≥ 1`. -/
theorem qSymPairLogDeriv_pos {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q qi : R) (hq : 1 < q) (hinv : q * qi = 1) (k : ℕ) (hk : 0 < k) :
    0 < qSymPairLogDeriv q qi k := by
  unfold qSymPairLogDeriv
  have hgap : 0 < q ^ k - qi ^ k := sub_pos.mpr (qi_pow_lt_q_pow q qi hq hinv k hk)
  have hkR : (0 : R) < (k : R) := Nat.cast_pos.mpr hk
  exact mul_pos hkR hgap

/-- **Strict positivity and super-unit elasticity of the Bring–Schwinger tree `1/α` (`E_T > 1 > 0`):**
For every `q > 1` with `q * qi = 1`, `T_tree(q) = q * [9]_q * [10]_q` satisfies
`0 < T_tree(q) < q * d(T_tree)/dq`, proving that `1/α` moves strictly OPPOSITE to `m_μ/m_e` (`E_μ < 0`). -/
theorem alpha_tree_deriv_gt_self {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q qi : R) (hq : 1 < q) (hinv : q * qi = 1) :
    0 < alphaTree q qi ∧ alphaTree q qi < alphaTreeLogDeriv q qi := by
  have hq0 : 0 < q := lt_trans zero_lt_one hq
  have hqi0 : 0 < qi := (qi_pos_and_lt_one q qi hq hinv).1
  have h9 : 0 < qInt9 q qi := by
    unfold qInt9
    have p2 := qSymPair_pos q qi hq0 hqi0 2
    have p4 := qSymPair_pos q qi hq0 hqi0 4
    have p6 := qSymPair_pos q qi hq0 hqi0 6
    have p8 := qSymPair_pos q qi hq0 hqi0 8
    linarith [zero_lt_one (α := R)]
  have h10 : 0 < qInt10 q qi := by
    unfold qInt10
    have p1 := qSymPair_pos q qi hq0 hqi0 1
    have p3 := qSymPair_pos q qi hq0 hqi0 3
    have p5 := qSymPair_pos q qi hq0 hqi0 5
    have p7 := qSymPair_pos q qi hq0 hqi0 7
    have p9 := qSymPair_pos q qi hq0 hqi0 9
    linarith
  have hd9 : 0 < qInt9LogDeriv q qi := by
    unfold qInt9LogDeriv
    have d2 := qSymPairLogDeriv_pos q qi hq hinv 2 (by norm_num)
    have d4 := qSymPairLogDeriv_pos q qi hq hinv 4 (by norm_num)
    have d6 := qSymPairLogDeriv_pos q qi hq hinv 6 (by norm_num)
    have d8 := qSymPairLogDeriv_pos q qi hq hinv 8 (by norm_num)
    linarith
  have hd10 : 0 < qInt10LogDeriv q qi := by
    unfold qInt10LogDeriv
    have d1 := qSymPairLogDeriv_pos q qi hq hinv 1 (by norm_num)
    have d3 := qSymPairLogDeriv_pos q qi hq hinv 3 (by norm_num)
    have d5 := qSymPairLogDeriv_pos q qi hq hinv 5 (by norm_num)
    have d7 := qSymPairLogDeriv_pos q qi hq hinv 7 (by norm_num)
    have d9 := qSymPairLogDeriv_pos q qi hq hinv 9 (by norm_num)
    linarith
  have ht : 0 < alphaTree q qi := by
    unfold alphaTree
    exact mul_pos (mul_pos hq0 h9) h10
  have hdiff : 0 < q * qInt9LogDeriv q qi * qInt10 q qi + q * qInt9 q qi * qInt10LogDeriv q qi :=
    add_pos (mul_pos (mul_pos hq0 hd9) h10) (mul_pos (mul_pos hq0 h9) hd10)
  refine ⟨ht, ?_⟩
  unfold alphaTree alphaTreeLogDeriv
  linarith

/-- **Exact polynomial factorization of the Borromean factorial factor `[3]_q! / q³`:**
In `p = q⁻² = qi²` (with `q * qi = 1`),
`[3]_q! / q³ = (q + qi) * (q² + 1 + qi²) * qi³ = (1 + p)(1 + p + p²) = 1 + 2 p + 2 p² + p³`. -/
theorem borromean_qfact_poly_p {R : Type*} [CommRing R] (q qi : R) (hinv : q * qi = 1) :
    let p : R := qi ^ 2
    (q + qi) * (q ^ 2 + 1 + qi ^ 2) * qi ^ 3 = (1 + p) * (1 + p + p ^ 2) ∧
      (1 + p) * (1 + p + p ^ 2) = 1 + 2 * p + 2 * p ^ 2 + p ^ 3 := by
  dsimp only
  constructor
  · linear_combination (q ^ 2 * qi ^ 2 + q * qi ^ 3 + q * qi + qi ^ 4 + 2 * qi ^ 2 + 1) * hinv
  · ring

/-- **Strict negative elasticity of `[3]_q! / q³` for all `p = q⁻² > 0`:**
Under `q * dp/dq = -2 * p`, the logarithmic derivative
`q * d(1 + 2 p + 2 p² + p³)/dq = -2 p (2 + 4 p + 3 p²)` is strictly negative for all `0 < p`. -/
theorem borromean_qfact_deriv_neg {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (p : R) (hp : 0 < p) :
    let P : Jet R := 1 + 2 * Jet.mk p (-2 * p) + 2 * Jet.mk p (-2 * p) ^ 2 + Jet.mk p (-2 * p) ^ 3
    P.deriv = -2 * p * (2 + 4 * p + 3 * p ^ 2) ∧ P.deriv < 0 := by
  have hder :
      (1 + 2 * Jet.mk p (-2 * p) + 2 * Jet.mk p (-2 * p) ^ 2 + Jet.mk p (-2 * p) ^ 3).deriv =
        -2 * p * (2 + 4 * p + 3 * p ^ 2) := by
    simp only [pow_succ, pow_zero, one_mul, Jet.add_deriv, Jet.mul_deriv, Jet.mul_val,
      Jet.one_deriv, Jet.two_val, Jet.two_deriv]
    ring
  refine ⟨hder, ?_⟩
  rw [hder]
  have hpos : 0 < 2 * p * (2 + 4 * p + 3 * p ^ 2) := by positivity
  linarith

/-- **Cleared Borromean Markov trace numerator identity (`[CommRing R]`):**
At canonical `SL₂` Markov weight `z * (q² + 1) = q³` and skein parameter `h = q - qi`,
clearing `(q² + 1)²` from `tr_M(V³) = 1 + h⁴(z² - h z - 1)` yields the exact polynomial identity
`(q² + 1)² * tr_M(V³) = (q² + 1)² + h⁴ * (q⁶ - h * q³ * (q² + 1) - (q² + 1)²)`. -/
theorem borromean_trace_cleared {R : Type*} [CommRing R] (q qi z : R)
    (hz : z * (q ^ 2 + 1) = q ^ 3) :
    let h : R := q - qi
    (q ^ 2 + 1) ^ 2 * (1 + h ^ 4 * (z ^ 2 - h * z - 1)) =
      (q ^ 2 + 1) ^ 2 + h ^ 4 * (q ^ 6 - h * q ^ 3 * (q ^ 2 + 1) - (q ^ 2 + 1) ^ 2) := by
  dsimp only
  linear_combination ((q - qi) ^ 4 * (z * (q ^ 2 + 1) + q ^ 3) - (q - qi) ^ 5 * (q ^ 2 + 1)) * hz

end BringAlphaAndBorromean

/-! ## §3. The Three-Pin `(m_p, m_μ, 1/α)` Joint-Obstruction Theorem (Routes I, II, III) -/

section ThreePinObstruction

/-- **Route II exact cross-response (`-2 * δ_α = (q - 1) * E_α * δ_μ`):**
For ANY proton-side `q`-repinning (such as `k ↦ k - δk`, including Type-B
`3 δk = -tr_{M,4}(P_1) · 8G`) that leaves `M_μ = V / ħ_q²` unchanged, eliminating `δ_q` between
`δ_μ = E_μ * δ_q`, `δ_α = E_α * δ_q`, and `(q - 1) * E_μ = -2` gives the universal cross-response
`-2 * δ_α = (q - 1) * E_α * δ_μ` over any `[CommRing R]`. -/
theorem route_II_cross_response {R : Type*} [CommRing R]
    (q E_mu E_alpha dq dmu dalpha : R)
    (hEmu : (q - 1) * E_mu = -2)
    (hdmu : dmu = E_mu * dq)
    (hdalpha : dalpha = E_alpha * dq) :
    -2 * dalpha = (q - 1) * E_alpha * dmu := by
  linear_combination -E_alpha * dq * hEmu - 2 * hdalpha - (q - 1) * E_alpha * hdmu

/-- **Route II sign-opposition obstruction (`δ_μ < 0 ⟹ δ_α > 0`):**
Over `[LinearOrder R] [IsStrictOrderedRing R]`, for `1 < q` and `0 < E_α`, EVERY proton-offset
repinning that shifts `m_μ/m_e` downward (`δ_μ < 0`, e.g. `-211.206 ppb`) NECESSARILY shifts
Form-C `1/α` strictly upward (`δ_α > 0`, numerically `+79.34 ppb` / `+517.7σ` exact, and
`+79.71 ppb` / `+520.1σ` for Type-B!). -/
theorem route_II_proton_offset_forces_alpha_pos {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] (q E_mu E_alpha dq dmu dalpha : R)
    (hq : 1 < q) (hEa : 0 < E_alpha) (hdmu_neg : dmu < 0)
    (hEmu : (q - 1) * E_mu = -2)
    (hdmu : dmu = E_mu * dq)
    (hdalpha : dalpha = E_alpha * dq) :
    0 < dalpha := by
  have hcr := route_II_cross_response q E_mu E_alpha dq dmu dalpha hEmu hdmu hdalpha
  have hq1 : 0 < q - 1 := sub_pos.mpr hq
  have hrhs : (q - 1) * E_alpha * dmu < 0 := mul_neg_of_pos_of_neg (mul_pos hq1 hEa) hdmu_neg
  linarith

/-- **Route II direct `δk ↔ δ_α` lock:**
Under proton invariance `(r_p + k) * (E_μ + E_F) * δ_q = δk` (holding `r_p` fixed when `k ↦ k - δk`),
the proton counterterm `δk` locks linearly to the Form-C `1/α` drift via
`E_α * δk = (r_p + k) * (E_μ + E_F) * δ_α` and `-2 * δk = (r_p + k) * (E_μ + E_F) * (q - 1) * δ_μ`. -/
theorem route_II_dk_alpha_lock {R : Type*} [CommRing R]
    (q rp k E_mu E_F E_alpha dq dmu dalpha dk : R)
    (hEmu : (q - 1) * E_mu = -2)
    (hdmu : dmu = E_mu * dq)
    (hdalpha : dalpha = E_alpha * dq)
    (hdk : (rp + k) * (E_mu + E_F) * dq = dk) :
    E_alpha * dk = (rp + k) * (E_mu + E_F) * dalpha ∧
      -2 * dk = (rp + k) * (E_mu + E_F) * (q - 1) * dmu := by
  constructor
  · linear_combination -E_alpha * hdk - (rp + k) * (E_mu + E_F) * hdalpha
  · linear_combination 2 * hdk - (rp + k) * (E_mu + E_F) * dq * hEmu -
      (rp + k) * (E_mu + E_F) * (q - 1) * hdmu

/-- **Two-pin carrier-elimination jet law (Route I):**
If a modified carrier `X(q)` enters BOTH `r_μ = X(q)` and `r_p + k = 2 * X(q) * F_Bor(q)` with
`r_p` and `k` held fixed, differentiating the carrier-eliminated relation
`2 * r_μ * F_Bor(q) = r_p + k` in `Jet R` gives `r_μ * dF_Bor + dr_μ * F_Bor = 0` — completely
independent of the carrier function `X(q)`! -/
theorem two_pin_elimination_jet {R : Type*} [CommRing R]
    (rmu drmu FB dFB rp k : R)
    (hElim : 2 * Jet.mk rmu drmu * Jet.mk FB dFB = Jet.const (rp + k)) :
    2 * (rmu * dFB + drmu * FB) = 0 := by
  have hd := congrArg Jet.deriv hElim
  simp only [Jet.mul_deriv, Jet.mul_val, Jet.two_val, Jet.two_deriv,
    Jet.const_deriv] at hd
  linear_combination hd

/-- **Route I carrier-independent cross-response (`E_F * δ_α = -E_α * δ_μ`):**
From the normalized carrier-elimination law `δ_μ + E_F * δ_q = 0` and `δ_α = E_α * δ_q`,
eliminating `δ_q` gives `E_F * δ_α = -E_α * δ_μ`, completely independent of the shared carrier dressing `δ_c`. -/
theorem route_I_shared_carrier_cross_response {R : Type*} [CommRing R]
    (E_F E_alpha dq dmu dalpha : R)
    (helim : dmu + E_F * dq = 0)
    (hdalpha : dalpha = E_alpha * dq) :
    E_F * dalpha = -E_alpha * dmu := by
  linear_combination E_F * hdalpha + E_alpha * helim

/-- **Route I sign-opposition obstruction (`δ_μ < 0 ⟹ δ_α < 0`):**
Whenever `E_F < 0 < E_α` (as at `q_0`, where `E_F = -2.6753 < 0 < +6.8334 = E_α`), EVERY
shared-carrier dressing that shifts `m_μ/m_e` downward (`δ_μ < 0`) forces `1/α` strictly downward
(`δ_α < 0`, numerically `-539.50 ppb` / `-3520.5σ` against Form-C `1/α`!). -/
theorem route_I_shared_carrier_forces_alpha_neg {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] (E_F E_alpha dq dmu dalpha : R)
    (hEF : E_F < 0) (hEa : 0 < E_alpha) (hdmu_neg : dmu < 0)
    (helim : dmu + E_F * dq = 0)
    (hdalpha : dalpha = E_alpha * dq) :
    dalpha < 0 := by
  have hcr := route_I_shared_carrier_cross_response E_F E_alpha dq dmu dalpha helim hdalpha
  have hnegEF : 0 < -E_F := neg_pos.mpr hEF
  have hprod : (-E_F) * dalpha < 0 := by
    have : (-E_F) * dalpha = E_alpha * dmu := by linear_combination -hcr
    rw [this]
    exact mul_neg_of_pos_of_neg hEa hdmu_neg
  exact neg_of_pos_mul_neg hnegEF hprod

/-- **Route I strictly amplifies `1/α` drift beyond Route II (`-δ_α^(I) > δ_α^(II) > 0`):**
Whenever `E_μ < E_F < 0 < E_α` (as at `q_0`, where `-18.185 < -2.675 < 0 < +6.833`) and `δ_μ < 0`,
Route I produces a strictly larger magnitude Form-C `1/α` breakdown than Route II
(numerically `539.50 ppb` vs `79.34 ppb`, a `6.80×` worse catastrophe!). -/
theorem route_I_amplification_exceeds_route_II {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] (E_mu E_F E_alpha dmu dalphaI dalphaII : R)
    (hEmu_lt_EF : E_mu < E_F) (hEF : E_F < 0) (hEa : 0 < E_alpha) (hdmu_neg : dmu < 0)
    (hI : E_F * dalphaI = -E_alpha * dmu)
    (hII : E_mu * dalphaII = E_alpha * dmu) :
    0 < dalphaII ∧ dalphaII < -dalphaI := by
  have hnegEF : 0 < -E_F := neg_pos.mpr hEF
  have hnegEmu : 0 < -E_mu := neg_pos.mpr (lt_trans hEmu_lt_EF hEF)
  have hdII_pos : 0 < dalphaII := by
    have hprod : 0 < (-E_mu) * dalphaII := by
      have : (-E_mu) * dalphaII = E_alpha * (-dmu) := by linear_combination -hII
      rw [this]
      exact mul_pos hEa (neg_pos.mpr hdmu_neg)
    exact pos_of_pos_mul_pos hnegEmu hprod
  have hdI_neg : dalphaI < 0 := by
    have hprod : (-E_F) * dalphaI < 0 := by
      have : (-E_F) * dalphaI = E_alpha * dmu := by linear_combination -hI
      rw [this]
      exact mul_neg_of_pos_of_neg hEa hdmu_neg
    exact neg_of_pos_mul_neg hnegEF hprod
  have hcmp : (-E_F) * (-dalphaI - dalphaII) > 0 := by
    have h1 : (-E_F) * (-dalphaI) = (-E_mu) * dalphaII := by linear_combination hI + hII
    have h2 : (-E_F) * (-dalphaI - dalphaII) = (E_F - E_mu) * dalphaII := by linear_combination h1
    rw [h2]
    exact mul_pos (sub_pos.mpr hEmu_lt_EF) hdII_pos
  have hsub : 0 < -dalphaI - dalphaII := pos_of_pos_mul_pos hnegEF hcmp
  exact ⟨hdII_pos, sub_pos.mp hsub⟩

/-- **Route III uniqueness (Zero `1/α` drift locks `δ_q = 0`, `δk = 0`, and `δ_rad = δ_μ`):**
Requiring `δ_α = E_α * δ_q = 0` with `0 < E_α` uniquely locks `δ_q = 0`, forces zero proton
counterterm `δk = 0`, and isolates the entire muon residual `δ_μ` exclusively into a decoupled
muon-sector radiative shift `δ_rad = δ_μ` that does not enter the proton calibration. -/
theorem route_III_unique_decoupled_muon_channel {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] (rp k E_mu E_F E_alpha dq dmu drad dalpha dk : R)
    (hEa : 0 < E_alpha)
    (hdalpha : dalpha = E_alpha * dq)
    (hZeroAlpha : dalpha = 0)
    (hdk : (rp + k) * (E_mu + E_F) * dq = dk)
    (hdmu : dmu = E_mu * dq + drad) :
    dq = 0 ∧ dk = 0 ∧ drad = dmu := by
  have hdq : dq = 0 := eq_zero_of_pos_mul_eq_zero hEa (by rw [← hdalpha, hZeroAlpha])
  have hdk0 : dk = 0 := by rw [← hdk, hdq, mul_zero]
  have hdrad : drad = dmu := by rw [hdmu, hdq, mul_zero, zero_add]
  exact ⟨hdq, hdk0, hdrad⟩

end ThreePinObstruction

/-! ## §4. Exact QED Radiative Scale-Invariance & Two-Tier Power-Hierarchy Obstructions -/

section RadiativeScaleAndHierarchy

/-- **Exact scale-invariance of the 1-loop QED pole-vs-`MS-bar` mass-ratio shift:**
For any two leptons with 1-loop shift `δ_i(μ) = c_0 + c_1 (L_μ - L_i)`, both the constant `c_0`
and the renormalization scale `L_μ = ln(μ²)` cancel identically from `δ_μ(μ) - δ_e(μ)`. -/
theorem qed_one_loop_ratio_scale_invariance {R : Type*} [CommRing R]
    (c0 c1 Lmu Le Lm : R) :
    (c0 + c1 * (Lmu - Lm)) - (c0 + c1 * (Lmu - Le)) = c1 * (Le - Lm) := by
  ring

/-- **Zero-sum identity for the first-order Koide perturbation weights:**
Given `S = s_e + s_μ + s_τ`, `N = s_e² + s_μ² + s_τ²`, and cleared Koide ratio `Q * S² = N`,
the three first-order variation weights `w_i = s_i² - Q * S * s_i` sum identically to zero. -/
theorem koide_perturbation_weights_sum_zero {R : Type*} [CommRing R]
    (se smu stau Q : R)
    (hQ : Q * (se + smu + stau) ^ 2 = se ^ 2 + smu ^ 2 + stau ^ 2) :
    let S : R := se + smu + stau
    (se ^ 2 - Q * S * se) + (smu ^ 2 - Q * S * smu) + (stau ^ 2 - Q * S * stau) = 0 := by
  dsimp only
  linear_combination -hQ

/-- **Exact renormalization-scale independence of the 1-loop QED radiative Koide shift
(Li–Ma 2006 / Xing–Zhang 2006 / Sumino 2009):**
Under any first-order multiplicative lepton mass shift `m_i ↦ m_i (1 + ε_0 + ε_i)`, the uniform
part `ε_0` (carrying both the constant `1` and `ln μ²` of the 1-loop QED pole-to-`MS-bar` shift)
drops out identically from the first-order variation of Koide's quotient `Q`. -/
theorem koide_first_order_scale_invariance {R : Type*} [CommRing R]
    (se smu stau Q eps0 epse epsmu epstau : R)
    (hQ : Q * (se + smu + stau) ^ 2 = se ^ 2 + smu ^ 2 + stau ^ 2) :
    let S : R := se + smu + stau
    let we : R := se ^ 2 - Q * S * se
    let wmu : R := smu ^ 2 - Q * S * smu
    let wtau : R := stau ^ 2 - Q * S * stau
    we * (eps0 + epse) + wmu * (eps0 + epsmu) + wtau * (eps0 + epstau) =
      we * epse + wmu * epsmu + wtau * epstau := by
  dsimp only
  linear_combination -eps0 * hQ

/-- **Strict radiative power hierarchy (`0 < a³ < a² < a` and `a³ < a² x < a²`):**
Models the strict ordering among 1-loop `a = α/π`, 2-loop `a²`, power-suppressed 2-loop `a² x`
(`x = m_e/m_μ`), doubly-suppressed `a² x²`, and 3-loop `a³` scales when `0 < a < x < 1`. -/
theorem radiative_power_hierarchy_strict {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] (a x : R) (ha0 : 0 < a) (ha1 : a < 1) (hx0 : 0 < x) (hx1 : x < 1) :
    (0 < a ^ 3 ∧ a ^ 3 < a ^ 2 ∧ a ^ 2 < a ∧ a < 1) ∧
      (0 < a ^ 2 * x ^ 2 ∧ a ^ 2 * x ^ 2 < a ^ 2 * x ∧ a ^ 2 * x < a ^ 2) ∧
      (a < x → a ^ 3 < a ^ 2 * x) := by
  have ha2 : 0 < a ^ 2 := by positivity
  have ha3 : 0 < a ^ 3 := by positivity
  have h2lt1 : a ^ 2 < a := by simpa [sq] using mul_lt_mul_of_pos_left ha1 ha0
  have h3lt2 : a ^ 3 < a ^ 2 := by
    have : a ^ 2 * a < a ^ 2 * 1 := mul_lt_mul_of_pos_left ha1 ha2
    simpa [pow_succ, mul_one] using this
  have hx2lt : x ^ 2 < x := by simpa [sq] using mul_lt_mul_of_pos_left hx1 hx0
  refine ⟨⟨ha3, h3lt2, h2lt1, ha1⟩,
    ⟨by positivity, mul_lt_mul_of_pos_left hx2lt ha2,
      by simpa [mul_one] using mul_lt_mul_of_pos_left hx1 ha2⟩, ?_⟩
  intro hax
  have : a ^ 2 * a < a ^ 2 * x := mul_lt_mul_of_pos_left hax ha2
  simpa [pow_succ] using this

/-- Monotone decay of powers `a^(k + 3) ≤ a^3` for `0 < a < 1`. -/
private theorem pow_add_three_le_cube {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] (a : R) (ha0 : 0 < a) (ha1 : a < 1) :
    ∀ k : ℕ, a ^ (k + 3) ≤ a ^ 3 := by
  intro k
  induction k with
  | zero => exact le_refl _
  | succ m ih =>
    have hstep : a ^ (m + 3) * a ≤ a ^ (m + 3) * 1 :=
      mul_le_mul_of_nonneg_left (le_of_lt ha1) (le_of_lt (pow_pos ha0 (m + 3)))
    have hsucc : a ^ (m + 1 + 3) ≤ a ^ (m + 3) := by
      have : m + 1 + 3 = (m + 3) + 1 := by omega
      rw [this, pow_succ]
      simpa [mul_one] using hstep
    exact le_trans hsucc ih

/-- **Two-tier QED loop-order obstruction (`∀ n : ℕ, a ^ n ≠ t` when `a³ < t < a²`):**
Constructively proves (zero `Classical`, zero `by_contra`) that no unit-coefficient pure loop
power `(α/π)^n` can match a target `t` lying strictly inside the 2-loop / 3-loop window
`(α/π)³ < t < (α/π)²` (numerically `12.53 ppb < 211.21 ppb < 5395.49 ppb`). -/
theorem no_unit_qed_power_in_two_loop_three_loop_gap {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] (a t : R) (ha0 : 0 < a) (ha1 : a < 1)
    (ht_lo : a ^ 3 < t) (ht_hi : t < a ^ 2) :
    ∀ n : ℕ, a ^ n ≠ t := by
  have ha2 : a ^ 2 < a := by simpa [sq] using mul_lt_mul_of_pos_left ha1 ha0
  intro n
  cases n with
  | zero =>
    have hgt : t < a ^ 0 := by rw [pow_zero]; exact lt_trans (lt_trans ht_hi ha2) ha1
    exact ne_of_gt hgt
  | succ n1 =>
    cases n1 with
    | zero =>
      have hgt : t < a ^ 1 := by rw [pow_one]; exact lt_trans ht_hi ha2
      exact ne_of_gt hgt
    | succ n2 =>
      cases n2 with
      | zero => exact ne_of_gt ht_hi
      | succ k =>
        have hle : a ^ (k + 3) ≤ a ^ 3 := pow_add_three_le_cube a ha0 ha1 k
        exact ne_of_lt (lt_of_le_of_lt hle ht_lo)

end RadiativeScaleAndHierarchy

/-! ## §5. Radical-Free Koide Resolvent, Vieta Laws, Joint Sensitivity, & Pivotal `h²` Deficit -/

section KoideResolventAndPivotalDeficit

/-- Cleared Koide quadratic polynomial for general cleared ratio `(N_Q, D)`:
`D * (s_e² + s_μ² + s_τ²) - N_Q * (s_e + s_μ + s_τ)²`. -/
def koideClearedGeneral {R : Type*} [CommRing R] (N_Q D se smu stau : R) : R :=
  D * (se ^ 2 + smu ^ 2 + stau ^ 2) - N_Q * (se + smu + stau) ^ 2

/-- **General cleared Koide quadratic expansion in `s_τ`:**
`D * (s_e² + s_μ² + s_τ²) - N_Q * (s_e + s_μ + s_τ)²` equals
`(D - N_Q) * s_τ² - 2 * N_Q * (s_e + s_μ) * s_τ + (D * (s_e² + s_μ²) - N_Q * (s_e + s_μ)²)`. -/
theorem koide_general_cleared_quadratic {R : Type*} [CommRing R] (N_Q D se smu stau : R) :
    koideClearedGeneral N_Q D se smu stau =
      (D - N_Q) * stau ^ 2 - 2 * N_Q * (se + smu) * stau +
        (D * (se ^ 2 + smu ^ 2) - N_Q * (se + smu) ^ 2) := by
  unfold koideClearedGeneral
  ring

/-- **Exact `Q = 2/3` Vieta sum, Vieta product, and positive cleared discriminant:**
At `(N_Q, D) = (2, 3)`, `koideClearedGeneral 2 3 se smu stau = stau² - 4(se + smu)stau + (se² - 4 se smu + smu²)`.
For any two roots `s_τ⁺, s_τ⁻` with `s_τ⁻ < s_τ⁺` over `[LinearOrder R] [IsStrictOrderedRing R]`:
1. Vieta sum: `s_τ⁺ + s_τ⁻ = 4 * (s_e + s_μ)`,
2. Vieta product: `s_τ⁺ * s_τ⁻ = s_e² - 4 * s_e * s_μ + s_μ²`,
3. Cleared discriminant: `(s_τ⁺ - s_τ⁻)² = 12 * (s_e² + 4 * s_e * s_μ + s_μ²)`,
4. Upper-branch bound: `2 * (s_e + s_μ) < s_τ⁺`. -/
theorem koide_two_thirds_vieta_and_discriminant {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] (se smu stau_p stau_m : R)
    (hp : koideClearedGeneral 2 3 se smu stau_p = 0)
    (hm : koideClearedGeneral 2 3 se smu stau_m = 0)
    (hord : stau_m < stau_p) :
    stau_p + stau_m = 4 * (se + smu) ∧
      stau_p * stau_m = se ^ 2 - 4 * se * smu + smu ^ 2 ∧
      (stau_p - stau_m) ^ 2 = 12 * (se ^ 2 + 4 * se * smu + smu ^ 2) ∧
      2 * (se + smu) < stau_p := by
  have hdiff : (stau_p - stau_m) * (stau_p + stau_m - 4 * (se + smu)) = 0 := by
    unfold koideClearedGeneral at hp hm
    linear_combination hp - hm
  have hsum : stau_p + stau_m = 4 * (se + smu) := by
    have h0 := eq_zero_of_pos_mul_eq_zero (sub_pos.mpr hord) hdiff
    linear_combination h0
  have hprod : stau_p * stau_m = se ^ 2 - 4 * se * smu + smu ^ 2 := by
    unfold koideClearedGeneral at hp
    linear_combination -hp + stau_p * hsum
  have hdisc : (stau_p - stau_m) ^ 2 = 12 * (se ^ 2 + 4 * se * smu + smu ^ 2) := by
    linear_combination (stau_p + stau_m + 4 * (se + smu)) * hsum - 4 * hprod
  have hupper : 2 * (se + smu) < stau_p := by linarith
  exact ⟨hsum, hprod, hdisc, hupper⟩

/-- **Exact joint cleared differential law for `(s_μ, Q) ↦ s_τ` in `Jet R`:**
Differentiating `D * (s_e² + s_μ² + s_τ²) = N_Q * (s_e + s_μ + s_τ)²` in `Jet R` at fixed
`(s_e, D)` with varying `(s_μ, ds_μ)`, `(s_τ, ds_τ)`, `(N_Q, dN_Q)` yields
`2 * (D * s_τ - N_Q * S) * ds_τ = S² * dN_Q - 2 * (D * s_μ - N_Q * S) * ds_μ`. -/
theorem koide_joint_differential_law {R : Type*} [CommRing R]
    (D se smu dsmu stau dstau N_Q dN_Q : R)
    (hJet :
      Jet.const D * (Jet.const se ^ 2 + Jet.mk smu dsmu ^ 2 + Jet.mk stau dstau ^ 2) =
        Jet.mk N_Q dN_Q * (Jet.const se + Jet.mk smu dsmu + Jet.mk stau dstau) ^ 2) :
    let S : R := se + smu + stau
    2 * (D * stau - N_Q * S) * dstau = S ^ 2 * dN_Q - 2 * (D * smu - N_Q * S) * dsmu := by
  have hd := congrArg Jet.deriv hJet
  simp only [Jet.mul_deriv, Jet.add_deriv, Jet.add_val, Jet.sq_deriv, Jet.sq_val,
    Jet.const_val, Jet.const_deriv] at hd
  dsimp only
  linear_combination hd

/-- **Exact `Q = 2/3` joint `(m_μ, Q) ↦ m_τ` tangent decomposition & strict positivity:**
Specializing `koide_joint_differential_law` to `(N_Q, D) = (2, 3)` (`dN_Q = 3 * dQ`) yields
`2 * (3 * s_τ - 2 * S) * ds_τ = 3 * S² * dQ + 2 * (2 * S - 3 * s_μ) * ds_μ`, and on the physical
upper branch (`0 < s_e`, `0 < s_μ`, `2 * (s_e + s_μ) < s_τ`), BOTH the denominator `3 * s_τ - 2 * S`
and the muon-propagation numerator `2 * S - 3 * s_μ` are strictly positive! -/
theorem koide_two_thirds_joint_sensitivity {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] (se smu dsmu stau dstau dQ : R)
    (hse : 0 < se) (hsmu : 0 < smu) (hupper : 2 * (se + smu) < stau)
    (hJet :
      Jet.const (3 : R) * (Jet.const se ^ 2 + Jet.mk smu dsmu ^ 2 + Jet.mk stau dstau ^ 2) =
        Jet.mk 2 (3 * dQ) * (Jet.const se + Jet.mk smu dsmu + Jet.mk stau dstau) ^ 2) :
    let S : R := se + smu + stau
    2 * (3 * stau - 2 * S) * dstau = 3 * S ^ 2 * dQ + 2 * (2 * S - 3 * smu) * dsmu ∧
      0 < 3 * stau - 2 * S ∧ 0 < 2 * S - 3 * smu := by
  have hlaw := koide_joint_differential_law 3 se smu dsmu stau dstau 2 (3 * dQ) hJet
  dsimp only at hlaw ⊢
  refine ⟨by linear_combination hlaw, by linarith, by linarith⟩

/-- **Exact `h²`-only rational identity for the KMS-twisted pivotal Koide quotient `Q_piv(q)`:**
With `q * qi = 1` and `h = q - qi`, proves:
1. `(q² + 1)² = q² * (h² + 4)`,
2. `q⁴ + 1 = q² * (h² + 2)`,
3. Exact cleared deficit `2 * (h² + 2) - (h² + 4) = h²`, and
4. `2 * (q⁴ + 1) - (q² + 1)² = q² * h²`,
showing that `2/3 - Q_piv(q) = h² / (3(h² + 2))` is an exact `O(h²)` effect (`-7128.59 ppm` at `q_0`,
`-6.85%` on `m_τ/m_e`, `-1403σ`), not `O(h⁴)`. -/
theorem koide_pivotal_h_sq_identity {R : Type*} [CommRing R] (q qi : R) (hinv : q * qi = 1) :
    let h : R := q - qi
    (q ^ 2 + 1) ^ 2 = q ^ 2 * (h ^ 2 + 4) ∧
      q ^ 4 + 1 = q ^ 2 * (h ^ 2 + 2) ∧
      2 * (h ^ 2 + 2) - (h ^ 2 + 4) = h ^ 2 ∧
      2 * (q ^ 4 + 1) - (q ^ 2 + 1) ^ 2 = q ^ 2 * h ^ 2 := by
  dsimp only
  refine ⟨?_, ?_, by ring, ?_⟩
  · linear_combination (2 * q ^ 2 - q * qi - 1) * hinv
  · linear_combination (2 * q ^ 2 - q * qi - 1) * hinv
  · linear_combination (2 * q ^ 2 - q * qi - 1) * hinv

/-- **Strict `O(h²)` deficit `Q_piv(q) < 2/3` for all `q > 1`:**
Over `[LinearOrder R] [IsStrictOrderedRing R]`, for `1 < q` and `q * qi = 1`, `h = q - qi > 0`,
so `(q² + 1)² < 2 * (q⁴ + 1)` and `h² + 4 < 2 * (h² + 2)` strictly. -/
theorem koide_pivotal_strictly_below_two_thirds {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] (q qi : R) (hq : 1 < q) (hinv : q * qi = 1) :
    let h : R := q - qi
    0 < h ∧ h ^ 2 + 4 < 2 * (h ^ 2 + 2) ∧ (q ^ 2 + 1) ^ 2 < 2 * (q ^ 4 + 1) := by
  have hqi_lt : qi < 1 := (qi_pos_and_lt_one q qi hq hinv).2
  have hh : 0 < q - qi := sub_pos.mpr (lt_trans hqi_lt hq)
  have hq0 : 0 < q := lt_trans zero_lt_one hq
  rcases koide_pivotal_h_sq_identity q qi hinv with ⟨_, _, hd1, hd2⟩
  dsimp only at hd1 hd2 ⊢
  have hh2 : 0 < (q - qi) ^ 2 := by positivity
  have hqh2 : 0 < q ^ 2 * (q - qi) ^ 2 := by positivity
  exact ⟨hh, by linarith, by linarith⟩

end KoideResolventAndPivotalDeficit

/-! ## §6. Concrete `ℤ` Non-Vacuity Witnesses & Bundled Wave-17 Capstone Theorem -/

section NonVacuityAndCapstone

/-- Concrete `ℤ` non-vacuity witness for the cleared muon jet elasticity (`q = 2, V = 1, M_μ = 4, dM_μ = -4`),
the Three-Pin Route I/II cross-response (`q = 2, E_μ = -2, E_F = -1, E_α = 4, δ_μ = -2`),
the general cleared Koide quadratic (`N_Q = 1, D = 2, s_e = 1, s_μ = 1, s_τ = 0`),
and the pivotal `h²` deficit (`h = 3`). -/
theorem nonvacuity_int_witnesses :
    ((Jet.mk (2 : ℤ) 1 - 1) ^ 2 * Jet.mk 4 (-4) = Jet.const 1 * Jet.mk 2 1 ^ 2 ∧
      ((2 : ℤ) - 1) * (2 * (-4)) = -2 * 4) ∧
    ((-(2 : ℤ)) * (4 : ℤ) = ((2 : ℤ) - 1) * 4 * (-2) ∧
      (-(1 : ℤ)) * (-8 : ℤ) = -(4 : ℤ) * (-2)) ∧
    (koideClearedGeneral (1 : ℤ) 2 1 1 0 = 0 ∧
      (2 : ℤ) * (3 ^ 2 + 2) - (3 ^ 2 + 4) = 3 ^ 2) := by
  refine ⟨⟨by ext <;> norm_num [Jet.sq_val, Jet.sq_deriv], by norm_num⟩,
    ⟨by norm_num, by norm_num⟩,
    ⟨by norm_num [koideClearedGeneral], by norm_num⟩⟩

/-- **Bundled Wave-17 Stage-`T2` Capstone Package:**
Unifies all five Gap #5 algebraic results over any `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`:
1. Exact rational muon elasticity `(q - 1) * E_μ = -2 < 0` and super-unit Bring–Schwinger tree
   `1/α` monotonicity `0 < T_tree < q * dT_tree`.
2. Route II proton-offset obstruction (`δ_μ < 0 ⟹ δ_α > 0`, refuting Type-B `12 ↦ 12 - δk` against Form-C `1/α`)
   and Route I shared-carrier obstruction (`δ_μ < 0 ⟹ δ_α < 0`, strictly worse magnitude than Route II).
3. Route III uniqueness (`δ_α = 0 ⟹ δ_q = 0 ∧ δk = 0 ∧ δ_rad = δ_μ`), isolating the muon gap
   exclusively to a decoupled muon-sector shift.
4. Exact QED 1-loop scale-invariance of Koide's perturbation and constructive two-tier QED
   loop-order obstruction (`∀ n : ℕ, a ^ n ≠ t` for `a³ < t < a²`).
5. Exact `Q = 2/3` Koide joint sensitivity positivity and strict `O(h²)` deficit `Q_piv(q) < 2/3`. -/
theorem wave17_muon_lepton_radiative_bridge_package
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q qi V M_mu dM_mu E_mu E_F E_alpha : R)
    (dqII dmu dalphaII dqI dalphaI dqIII drad dalphaIII dkIII : R)
    (rp k a t : R)
    (hq : 1 < q) (hinv : q * qi = 1) (hM : 0 < M_mu)
    (hJetMu : (Jet.mk q 1 - 1) ^ 2 * Jet.mk M_mu dM_mu = Jet.const V * Jet.mk q 1 ^ 2)
    (hEmu_def : E_mu * M_mu = q * dM_mu)
    (hEmu_lt_EF : E_mu < E_F) (hEF : E_F < 0) (hEa : 0 < E_alpha) (hdmu_neg : dmu < 0)
    (hII_mu : dmu = E_mu * dqII) (hII_a : dalphaII = E_alpha * dqII)
    (hI_elim : dmu + E_F * dqI = 0) (hI_a : dalphaI = E_alpha * dqI)
    (hIII_a : dalphaIII = E_alpha * dqIII) (hIII_zero : dalphaIII = 0)
    (hIII_dk : (rp + k) * (E_mu + E_F) * dqIII = dkIII)
    (hIII_mu : dmu = E_mu * dqIII + drad)
    (ha0 : 0 < a) (ha1 : a < 1) (ht_lo : a ^ 3 < t) (ht_hi : t < a ^ 2) :
    ((q - 1) * E_mu = -2 ∧ E_mu < 0 ∧
      0 < alphaTree q qi ∧ alphaTree q qi < alphaTreeLogDeriv q qi) ∧
    (0 < dalphaII ∧ dalphaI < 0 ∧ dalphaII < -dalphaI) ∧
    (dqIII = 0 ∧ dkIII = 0 ∧ drad = dmu) ∧
    (∀ n : ℕ, a ^ n ≠ t) ∧
    ((q ^ 2 + 1) ^ 2 < 2 * (q ^ 4 + 1)) := by
  have hEmu := muon_elasticity_cleared q V M_mu dM_mu E_mu hq hM hJetMu hEmu_def
  have hEmu_neg := muon_elasticity_neg q E_mu hq hEmu
  have hTree := alpha_tree_deriv_gt_self q qi hq hinv
  have hII_pos := route_II_proton_offset_forces_alpha_pos q E_mu E_alpha dqII dmu dalphaII
    hq hEa hdmu_neg hEmu hII_mu hII_a
  have hI_neg := route_I_shared_carrier_forces_alpha_neg E_F E_alpha dqI dmu dalphaI
    hEF hEa hdmu_neg hI_elim hI_a
  have hI_cr := route_I_shared_carrier_cross_response E_F E_alpha dqI dmu dalphaI hI_elim hI_a
  have hII_cr_mul : E_mu * dalphaII = E_alpha * dmu := by
    linear_combination E_mu * hII_a - E_alpha * hII_mu
  have hAmp := route_I_amplification_exceeds_route_II E_mu E_F E_alpha dmu dalphaI dalphaII
    hEmu_lt_EF hEF hEa hdmu_neg hI_cr hII_cr_mul
  have hIII := route_III_unique_decoupled_muon_channel rp k E_mu E_F E_alpha dqIII dmu drad
    dalphaIII dkIII hEa hIII_a hIII_zero hIII_dk hIII_mu
  have hPow := no_unit_qed_power_in_two_loop_three_loop_gap a t ha0 ha1 ht_lo ht_hi
  have hPiv := koide_pivotal_strictly_below_two_thirds q qi hq hinv
  exact ⟨⟨hEmu, hEmu_neg, hTree.1, hTree.2⟩, ⟨hII_pos, hI_neg, hAmp.2⟩, hIII, hPow, hPiv.2.2⟩

end NonVacuityAndCapstone

end QOU.StandardModel.MuonLeptonRadiativeBridge
