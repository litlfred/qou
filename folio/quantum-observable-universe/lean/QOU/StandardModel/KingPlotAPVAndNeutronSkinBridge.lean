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
# Optical-Clock Isotope-Shift King-Plot Linearity, Heavy-Atom Parity Violation (`APV`), & Neutron-Skin Bridge

Pure ring-first Stage-`T2` formalization over `[CommRing R]` and
`[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` (`0` `ℝ`/`ℂ`/`ℚ`,
`0` field-division hypotheses, `0` `Matrix`, `0` `Classical`, `0` `by_contra`,
`0` unproved goals, `0` custom axioms, `0` global instances, `fake_retirements = 0`).

## Main Results

1. **§1 Optical-Clock Isotope-Shift King-Plot Linearity & 3-Transition Generalized King-Plot Determinant:**
   - `king_plot_two_transition_exact_linearity`: under pure mass-shift + single-moment
     field-shift (`ν̄_i^a = K_i + F_i * x_a`), proves the isotope-independent cleared King
     relation `F_1 * ν̄_2^a - F_2 * ν̄_1^a = F_1 * K_2 - F_2 * K_1` and exact vanishing of the
     `3×3` King-plot nonlinearity determinant `Δ_KP = 0`.
   - `king_plot_two_transition_nonlinearity_factorization`: exact factorization of the `2`-transition
     nonlinearity determinant under one perturbation channel (`G_i * η_a`, whether quadratic field
     shift `G_i^{(2)}`, fourth-moment `G_i^{(4)}`, or new Yukawa boson `D_i * γ_a`):
     `Δ_KP = (F_1 * G_2 - F_2 * G_1) * ((x_2 - x_1) * (η_3 - η_1) - (x_3 - x_1) * (η_2 - η_1))`.
   - `generalized_king_plot_3transition_exact_vanishing`: proves exact vanishing of the
     `3`-transition (`4`-isotope-pair) Generalized King-Plot determinant `Δ_GKP = 0` in the
     presence of mass-shift + `F_i * x_a` + any single nuclear nonlinearity `G_i * η_a`.
   - `generalized_king_plot_3transition_yukawa_separation`: exact Cauchy–Binet `3×3` determinant
     factorization separating nuclear deformation/quadratic field shift `G_i * η_a` from an
     independent scalar/vector mediator `D_i * w_a`.
2. **§2 Heavy-Atom Parity Violation (`APV`) & Neutron-Skin Weak-Charge Shift Identity:**
   - `apv_neutron_skin_shift_cleared`: exact cleared Pollock–Fortson–Wilets weak-charge shift
     `14 * R_p² * (Q_W^eff - q_p * (Z * Q_W^p + N * Q_W^n)) = -3 * N * Q_W^n * (Z * α)² * ΔR_np * (2 * R_p + ΔR_np) * q_p`.
   - `apv_neutron_skin_strict_sign`: proves strictly `q_p * Q_W^point < Q_W^eff` for positive
     neutron skin `ΔR_np > 0` and negative neutron weak charge `Q_W^n < 0`.
   - `apv_prex_crex_skin_difference_link`: exact sensitivity of `ΔQ_W^{n.s.}` between two
     neutron-skin hypotheses (`ΔR_1`, `ΔR_2`), linking `PREX-2`/`CREX` to `^{133}Cs` APV.
3. **§3 Isotope-Chain APV Ratio Cancellation (`Yb`, `Ba⁺`, `Ra⁺`, `Fr`):**
   - `apv_isotope_chain_ratio_cancellation` & `apv_isotope_chain_ratio_eq`: exact cancellation
     of the atomic structure factor `k_PNC` in ratios `E_PNC(A_1) / E_PNC(A_2)`.
   - `apv_isotope_chain_proton_weak_charge_isolation`: exact identity
     `Q_1 * N_2 - Q_2 * N_1 = Z * (N_2 - N_1) * Q_p`, proving that `Q_n` cancels identically
     and isotope-chain deviations from `N_1 / N_2` directly isolate `Q_W(p) = 1 - 4 sin² θ_W(0)`.
4. **§4 Zero-Global-Instance Honesty Premises (`fake_retirements = 0`):**
   - `OpticalClockElectronicFactorPremise`, `HeavyAtomPNCFactorPremise`,
     `DropletNeutronSkinPremise`, and packaging theorem
     `mission11_premise_isotope_ratio_closure`.
-/

namespace QOU.StandardModel.KingPlotAPVAndNeutronSkinBridge

/-! ### §1. Optical-Clock King-Plot Linearity & 3-Transition Generalized King-Plot Determinant -/

section KingPlot

/-- Exact `3×3` determinant of three rows `(a1, a2, a3)`, `(b1, b2, b3)`, `(c1, c2, c3)`
over any commutative ring (no `Matrix` import required). -/
def det3 {R : Type*} [CommRing R] (a1 a2 a3 b1 b2 b3 c1 c2 c3 : R) : R :=
  a1 * (b2 * c3 - b3 * c2) - a2 * (b1 * c3 - b3 * c1) + a3 * (b1 * c2 - b2 * c1)

/-- Exact `2`-transition King-plot linearity and vanishing of the `3`-pair nonlinearity
determinant `Δ_KP = 0` under pure mass-shift + single-moment field-shift
`ν̄_i^a = K_i + F_i * x_a`. -/
theorem king_plot_two_transition_exact_linearity {R : Type*} [CommRing R]
    (K1 F1 K2 F2 x1 x2 x3 : R) :
    let v11 := K1 + F1 * x1
    let v12 := K1 + F1 * x2
    let v13 := K1 + F1 * x3
    let v21 := K2 + F2 * x1
    let v22 := K2 + F2 * x2
    let v23 := K2 + F2 * x3
    (F1 * v21 - F2 * v11 = F1 * K2 - F2 * K1) ∧
      ((v12 - v11) * (v23 - v21) - (v13 - v11) * (v22 - v21) = 0) := by
  constructor <;> ring

/-- Exact factorization of the `2`-transition King-plot nonlinearity determinant under a
single perturbation channel `G_i * η_a` (quadratic field shift `G_i^{(2)}`, fourth-moment
`G_i^{(4)}`, or new Yukawa mediator `D_i * γ_a`):
`Δ_KP = (F_1 * G_2 - F_2 * G_1) * ((x_2 - x_1) * (η_3 - η_1) - (x_3 - x_1) * (η_2 - η_1))`. -/
theorem king_plot_two_transition_nonlinearity_factorization {R : Type*} [CommRing R]
    (K1 F1 G1 K2 F2 G2 x1 x2 x3 e1 e2 e3 : R) :
    let v11 := K1 + F1 * x1 + G1 * e1
    let v12 := K1 + F1 * x2 + G1 * e2
    let v13 := K1 + F1 * x3 + G1 * e3
    let v21 := K2 + F2 * x1 + G2 * e1
    let v22 := K2 + F2 * x2 + G2 * e2
    let v23 := K2 + F2 * x3 + G2 * e3
    (v12 - v11) * (v23 - v21) - (v13 - v11) * (v22 - v21) =
      (F1 * G2 - F2 * G1) * ((x2 - x1) * (e3 - e1) - (x3 - x1) * (e2 - e1)) := by
  ring

/-- Exact vanishing of the `3`-transition (`4`-isotope-pair) Generalized King-Plot determinant
`Δ_GKP = 0` over any commutative ring when mass-shift + `F_i * x_a` + ONE nuclear
nonlinearity `G_i * η_a` (e.g. `δ⟨r⁴⟩` or `(δ⟨r²⟩)²`) are present. -/
theorem generalized_king_plot_3transition_exact_vanishing {R : Type*} [CommRing R]
    (K1 F1 G1 K2 F2 G2 K3 F3 G3 x1 x2 x3 x4 e1 e2 e3 e4 : R) :
    let d12 := (K1 + F1 * x2 + G1 * e2) - (K1 + F1 * x1 + G1 * e1)
    let d13 := (K1 + F1 * x3 + G1 * e3) - (K1 + F1 * x1 + G1 * e1)
    let d14 := (K1 + F1 * x4 + G1 * e4) - (K1 + F1 * x1 + G1 * e1)
    let d22 := (K2 + F2 * x2 + G2 * e2) - (K2 + F2 * x1 + G2 * e1)
    let d23 := (K2 + F2 * x3 + G2 * e3) - (K2 + F2 * x1 + G2 * e1)
    let d24 := (K2 + F2 * x4 + G2 * e4) - (K2 + F2 * x1 + G2 * e1)
    let d32 := (K3 + F3 * x2 + G3 * e2) - (K3 + F3 * x1 + G3 * e1)
    let d33 := (K3 + F3 * x3 + G3 * e3) - (K3 + F3 * x1 + G3 * e1)
    let d34 := (K3 + F3 * x4 + G3 * e4) - (K3 + F3 * x1 + G3 * e1)
    det3 d12 d22 d32 d13 d23 d33 d14 d24 d34 = 0 := by
  dsimp [det3]
  ring

/-- Exact Cauchy–Binet separation theorem for the `3`-transition Generalized King Plot over
any commutative ring: with mass-shift + `F_i * x_a` + nuclear nonlinearity `G_i * η_a` +
new scalar/vector Yukawa mediator `D_i * w_a`, the `4`-pair Generalized King-Plot determinant
factors exactly as `det(F, G, D) * det(Δx, Δη, Δw)`. -/
theorem generalized_king_plot_3transition_yukawa_separation {R : Type*} [CommRing R]
    (K1 F1 G1 D1 K2 F2 G2 D2 K3 F3 G3 D3
      x1 x2 x3 x4 e1 e2 e3 e4 w1 w2 w3 w4 : R) :
    let d12 := (K1 + F1 * x2 + G1 * e2 + D1 * w2) - (K1 + F1 * x1 + G1 * e1 + D1 * w1)
    let d13 := (K1 + F1 * x3 + G1 * e3 + D1 * w3) - (K1 + F1 * x1 + G1 * e1 + D1 * w1)
    let d14 := (K1 + F1 * x4 + G1 * e4 + D1 * w4) - (K1 + F1 * x1 + G1 * e1 + D1 * w1)
    let d22 := (K2 + F2 * x2 + G2 * e2 + D2 * w2) - (K2 + F2 * x1 + G2 * e1 + D2 * w1)
    let d23 := (K2 + F2 * x3 + G2 * e3 + D2 * w3) - (K2 + F2 * x1 + G2 * e1 + D2 * w1)
    let d24 := (K2 + F2 * x4 + G2 * e4 + D2 * w4) - (K2 + F2 * x1 + G2 * e1 + D2 * w1)
    let d32 := (K3 + F3 * x2 + G3 * e2 + D3 * w2) - (K3 + F3 * x1 + G3 * e1 + D3 * w1)
    let d33 := (K3 + F3 * x3 + G3 * e3 + D3 * w3) - (K3 + F3 * x1 + G3 * e1 + D3 * w1)
    let d34 := (K3 + F3 * x4 + G3 * e4 + D3 * w4) - (K3 + F3 * x1 + G3 * e1 + D3 * w1)
    det3 d12 d22 d32 d13 d23 d33 d14 d24 d34 =
      det3 F1 G1 D1 F2 G2 D2 F3 G3 D3 *
        det3 (x2 - x1) (e2 - e1) (w2 - w1)
             (x3 - x1) (e3 - e1) (w3 - w1)
             (x4 - x1) (e4 - e1) (w4 - w1) := by
  dsimp [det3]
  ring

end KingPlot

/-! ### §2. Heavy-Atom Parity Violation (`APV`) & Neutron-Skin Weak-Charge Shift Identity -/

section NeutronSkinAPV

/-- Exact cleared Pollock–Fortson–Wilets neutron-skin shift identity for the atomic weak
charge `Q_W^eff = Z * q_p * Q_W^p + N * q_n * Q_W^n` over any commutative ring. -/
theorem apv_neutron_skin_shift_cleared {R : Type*} [CommRing R]
    (Z N alpha Rp Rn dRnp qp qn QWp QWn QWeff : R)
    (hdR : Rn = Rp + dRnp)
    (hqn : 14 * Rp ^ 2 * (qn - qp) = -3 * (Z * alpha) ^ 2 * (Rn ^ 2 - Rp ^ 2) * qp)
    (heff : QWeff = Z * qp * QWp + N * qn * QWn) :
    14 * Rp ^ 2 * (QWeff - qp * (Z * QWp + N * QWn)) =
      -3 * N * QWn * (Z * alpha) ^ 2 * dRnp * (2 * Rp + dRnp) * qp := by
  rw [hdR] at hqn
  linear_combination 14 * Rp ^ 2 * heff + N * QWn * hqn

/-- Strict sign theorem for the neutron-skin weak-charge shift: for positive neutron number
`N > 0`, negative neutron weak charge `Q_W^n < 0`, positive `Z * α`, `R_p > 0`, `q_p > 0`,
and positive neutron skin `ΔR_np > 0`, the effective weak charge satisfies
`q_p * (Z * Q_W^p + N * Q_W^n) < Q_W^eff` (a neutron skin reduces `|Q_W^eff|`). -/
theorem apv_neutron_skin_strict_sign {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R]
    {Z N alpha Rp Rn dRnp qp qn QWp QWn QWeff : R}
    (hN : 0 < N) (hQWn : QWn < 0) (hZa : 0 < Z * alpha)
    (hRp : 0 < Rp) (hdRpos : 0 < dRnp) (hqp : 0 < qp)
    (hdR : Rn = Rp + dRnp)
    (hqn : 14 * Rp ^ 2 * (qn - qp) = -3 * (Z * alpha) ^ 2 * (Rn ^ 2 - Rp ^ 2) * qp)
    (heff : QWeff = Z * qp * QWp + N * qn * QWn) :
    qp * (Z * QWp + N * QWn) < QWeff := by
  have hid := apv_neutron_skin_shift_cleared Z N alpha Rp Rn dRnp qp qn QWp QWn QWeff hdR hqn heff
  have hnegQWn : 0 < -QWn := neg_pos.mpr hQWn
  have h2Rp : 0 < 2 * Rp + dRnp := by linarith
  have hrhs_pos : 0 < -3 * N * QWn * (Z * alpha) ^ 2 * dRnp * (2 * Rp + dRnp) * qp := by
    have hrew : -3 * N * QWn * (Z * alpha) ^ 2 * dRnp * (2 * Rp + dRnp) * qp =
        3 * N * (-QWn) * (Z * alpha) ^ 2 * dRnp * (2 * Rp + dRnp) * qp := by ring
    rw [hrew]
    positivity
  have hfac_pos : 0 < 14 * Rp ^ 2 := by positivity
  have hdiff_pos : 0 < QWeff - qp * (Z * QWp + N * QWn) :=
    pos_of_mul_pos_right (by rw [hid]; exact hrhs_pos) (le_of_lt hfac_pos)
  linarith

/-- Exact cleared sensitivity of the neutron-skin weak-charge shift between two skin
hypotheses `dR1` and `dR2` (linking `PREX-2` / `CREX` directly to heavy-atom `APV`). -/
theorem apv_prex_crex_skin_difference_link {R : Type*} [CommRing R]
    (Z N alpha Rp dR1 dR2 QWn dQ1 dQ2 : R)
    (h1 : 14 * Rp ^ 2 * dQ1 = -3 * N * QWn * (Z * alpha) ^ 2 * dR1 * (2 * Rp + dR1))
    (h2 : 14 * Rp ^ 2 * dQ2 = -3 * N * QWn * (Z * alpha) ^ 2 * dR2 * (2 * Rp + dR2)) :
    14 * Rp ^ 2 * (dQ2 - dQ1) =
      -3 * N * QWn * (Z * alpha) ^ 2 * (dR2 - dR1) * (2 * Rp + dR1 + dR2) := by
  linear_combination h2 - h1

end NeutronSkinAPV

/-! ### §3. Isotope-Chain APV Ratio Cancellation (`Yb`, `Ba⁺`, `Ra⁺`, `Fr`) -/

section IsotopeChainAPV

/-- Exact cleared cancellation of the atomic structure factor `k_PNC` across two isotopes
in the same element (`E_1 = k_PNC * Q_1`, `E_2 = k_PNC * Q_2`). -/
theorem apv_isotope_chain_ratio_cancellation {R : Type*} [CommRing R]
    (kPNC E1 E2 Q1 Q2 : R)
    (h1 : E1 = kPNC * Q1) (h2 : E2 = kPNC * Q2) :
    E1 * Q2 = E2 * Q1 := by
  linear_combination Q2 * h1 - Q1 * h2

/-- Exact Dzuba–Flambaum–Khriplovich / Antypas isotope-chain weak-charge cross-product
identity over any commutative ring: the neutron weak charge `Q_n` cancels identically,
isolating `Q_W(p) = 1 - 4 sin² θ_W(0)` from the deviation of `E_PNC(A_1)/E_PNC(A_2)`
relative to `N_1 / N_2`. -/
theorem apv_isotope_chain_proton_weak_charge_isolation {R : Type*} [CommRing R]
    (Z N1 N2 Qp Qn : R) :
    (Z * Qp + N1 * Qn) * N2 - (Z * Qp + N2 * Qn) * N1 = Z * (N2 - N1) * Qp := by
  ring

/-- Cleared isotope-chain amplitude relation isolating `Q_W(p)` directly from measured
parity-violating amplitudes `E_1, E_2` when `E_i = k_PNC * (Z * Q_p + N_i * Q_n)`. -/
theorem apv_isotope_chain_amplitude_proton_isolation {R : Type*} [CommRing R]
    (kPNC Z N1 N2 Qp Qn E1 E2 : R)
    (h1 : E1 = kPNC * (Z * Qp + N1 * Qn))
    (h2 : E2 = kPNC * (Z * Qp + N2 * Qn)) :
    E1 * N2 - E2 * N1 = kPNC * Z * (N2 - N1) * Qp := by
  linear_combination N2 * h1 - N1 * h2

end IsotopeChainAPV

/-! ### §4. Zero-Global-Instance Honesty Premises (`fake_retirements = 0`) -/

/-- Explicit zero-global-instance premise quarantining Tier-2 many-body electronic
mass-shift (`K_i`), field-shift (`F_i`), quadratic (`G_i^{(2)}`), and fourth-moment
(`G_i^{(4)}`) factors for optical-clock ions (`Ca⁺`, `Yb⁺`, `Sr⁺`). -/
class OpticalClockElectronicFactorPremise (R : Type*) [CommRing R] where
  K1 : R
  F1 : R
  K2 : R
  F2 : R
  x1 : R
  x2 : R
  x3 : R
  v11 : R
  v12 : R
  v13 : R
  v21 : R
  v22 : R
  v23 : R
  h11 : v11 = K1 + F1 * x1
  h12 : v12 = K1 + F1 * x2
  h13 : v13 = K1 + F1 * x3
  h21 : v21 = K2 + F2 * x1
  h22 : v22 = K2 + F2 * x2
  h23 : v23 = K2 + F2 * x3

/-- Explicit zero-global-instance premise quarantining Tier-2 relativistic atomic
parity-violation structure factor `k_PNC` and radiative EW box corrections. -/
class HeavyAtomPNCFactorPremise (R : Type*) [CommRing R] where
  kPNC : R
  Z : R
  N1 : R
  N2 : R
  Qp : R
  Qn : R
  E1 : R
  E2 : R
  hE1 : E1 = kPNC * (Z * Qp + N1 * Qn)
  hE2 : E2 = kPNC * (Z * Qp + N2 * Qn)

/-- Explicit zero-global-instance premise quarantining Tier-2 droplet neutron-skin
overlaps from microscopic many-body nuclear structure. -/
class DropletNeutronSkinPremise (R : Type*) [CommRing R] where
  Z : R
  N : R
  alpha : R
  Rp : R
  Rn : R
  dRnp : R
  qp : R
  qn : R
  QWp : R
  QWn : R
  QWeff : R
  hdR : Rn = Rp + dRnp
  hqn : 14 * Rp ^ 2 * (qn - qp) = -3 * (Z * alpha) ^ 2 * (Rn ^ 2 - Rp ^ 2) * qp
  heff : QWeff = Z * qp * QWp + N * qn * QWn

/-- Packaging theorem: any `HeavyAtomPNCFactorPremise` automatically satisfies the exact
isotope-chain ratio cancellation and proton weak-charge isolation identities. -/
theorem mission11_premise_isotope_ratio_closure {R : Type*} [CommRing R]
    [P : HeavyAtomPNCFactorPremise R] :
    P.E1 * (P.Z * P.Qp + P.N2 * P.Qn) = P.E2 * (P.Z * P.Qp + P.N1 * P.Qn) ∧
      P.E1 * P.N2 - P.E2 * P.N1 = P.kPNC * P.Z * (P.N2 - P.N1) * P.Qp :=
  ⟨apv_isotope_chain_ratio_cancellation P.kPNC P.E1 P.E2
      (P.Z * P.Qp + P.N1 * P.Qn) (P.Z * P.Qp + P.N2 * P.Qn) P.hE1 P.hE2,
   apv_isotope_chain_amplitude_proton_isolation P.kPNC P.Z P.N1 P.N2 P.Qp P.Qn P.E1 P.E2
      P.hE1 P.hE2⟩

end QOU.StandardModel.KingPlotAPVAndNeutronSkinBridge
