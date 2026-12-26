import Mathlib.Algebra.Ring.Defs
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# Gap #9 Wave-20: Heavy-Quark Expansion (HQE) b- & c-Hadron Lifetime Hierarchy,
# Cubic (m_b/m_c)^3 Pauli-Interference Scaling & Additive 3-Channel B_c+ Collapse Bridge

Pure Stage-T2 algebraic and order-theoretic theorems over arbitrary
`[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`
(zero `[Field]`, zero `Real`/`Complex`/`Rat`, zero `sorry`, zero custom axioms).

Certifies:
1. Exact QCD Wilson-coefficient inversion (`2 C_1 = C_+ + C_-`, `2 C_2 = C_+ - C_-`)
   and exact `N_c = 3` Pauli-interference identity:
   `C_1^2 + 6 C_1 C_2 + C_2^2 = 2 C_+^2 - C_-^2`.
2. Destructive Pauli-interference sign flip from QCD asymptotic freedom:
   - Free-quark limit (`C_+ = C_- = 1`): `2 C_+^2 - C_-^2 = 1 > 0` (constructive).
   - QCD running (`0 < C_+ < 1 < C_-` with `2 C_+^2 < C_-^2`): `2 C_+^2 - C_-^2 < 0`
     (destructive), strictly forcing `Gamma(Q^+) < Gamma(Q^0)` and `tau(Q^+) > tau(Q^0)`
     for both `B^+` and `D^+`.
3. Exact cubic `(m_b / m_c)^3` Pauli-interference amplification ratio and strict
   lifetime-ratio hierarchy `1 < tau(B^+)/tau(B_d) < tau(D^+)/tau(D^0)`.
4. Additive 3-channel `B_c^+ (bbar c)` lifetime collapse theorem:
   `Gamma(B_c) = Gamma_b + Gamma_c + Gamma_WA` with all three positive implies
   `tau(B_c) < min(tau_b, tau_c)` and the exact harmonic-sum ceiling
   `tau(B_c) * (tau_b + tau_c) < tau_b * tau_c`, plus `c`-decay dominance `> 1/2`.
5. Exact `1/m_b^2` chromomagnetic baryon-meson splitting (`mu_G^2(B_d) > 0`,
   `mu_G^2(Lambda_b) = 0` spin-0 light diquark) forcing `Gamma(Lambda_b) > Gamma(B_d)`
   and `tau(Lambda_b) < tau(B_d)`.
-/

namespace QOU.StandardModel.HQEBAndCHadronLifetimeHierarchyBridge

section DestructivePauliInterference

/-- Exact `N_c = 3` Pauli-interference Wilson-coefficient identity:
when `C_+ = C_1 + C_2` and `C_- = C_1 - C_2`, the color-cleared VSA Pauli-interference
factor `3 * (2 C_1 C_2 + (C_1^2 + C_2^2)/3) = C_1^2 + 6 C_1 C_2 + C_2^2` equals
`2 C_+^2 - C_-^2` identically. -/
theorem pauli_interference_wilson_identity {R : Type*} [CommRing R] (C1 C2 : R) :
    C1 ^ 2 + 6 * C1 * C2 + C2 ^ 2 = 2 * (C1 + C2) ^ 2 - (C1 - C2) ^ 2 := by
  ring

/-- Free-quark (no-QCD) limit `C_1 = 1, C_2 = 0` (`C_+ = C_- = 1`):
Pauli interference would be constructive (`+1 > 0`). -/
theorem pauli_interference_free_quark_constructive {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R] :
    (0 : R) < (1 : R) ^ 2 + 6 * 1 * 0 + 0 ^ 2 := by
  norm_num

/-- QCD asymptotic-freedom sign flip:
whenever `2 * C_p^2 < C_m^2` (as forced by RG evolution `C_+ < 1 < C_-` with
`C_- = C_+^{-2}` once `2 C_+^6 < 1`), the `N_c = 3` Pauli-interference factor
`C_1^2 + 6 C_1 C_2 + C_2^2` is strictly negative (destructive interference). -/
theorem qcd_flips_pauli_interference_destructive {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    {C1 C2 : R} (h_qcd : 2 * (C1 + C2) ^ 2 < (C1 - C2) ^ 2) :
    C1 ^ 2 + 6 * C1 * C2 + C2 ^ 2 < 0 := by
  have hid := pauli_interference_wilson_identity C1 C2
  linarith

/-- Destructive Pauli interference strictly lengthens the charged meson lifetime:
if `Gamma_plus = Gamma_0 + Delta_PI` with `Delta_PI < 0`, `0 < Gamma_plus`, and
`tau_plus * Gamma_plus = hbar`, `tau_0 * Gamma_0 = hbar` (`0 < hbar`),
then `tau_0 < tau_plus` strictly (`tau(B^+) > tau(B_d)` and `tau(D^+) > tau(D^0)`). -/
theorem destructive_pauli_interference_lengthens_lifetime {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    {Gamma_0 Delta_PI Gamma_plus tau_0 tau_plus hbar : R}
    (h_def : Gamma_plus = Gamma_0 + Delta_PI)
    (h_neg : Delta_PI < 0)
    (h_Gp : 0 < Gamma_plus)
    (h_t0 : 0 < tau_0)
    (h_p : tau_plus * Gamma_plus = hbar)
    (h_0 : tau_0 * Gamma_0 = hbar) :
    tau_0 < tau_plus := by
  have h_ltG : Gamma_plus < Gamma_0 := by linarith
  have h_mul : tau_0 * Gamma_plus < tau_0 * Gamma_0 := mul_lt_mul_of_pos_left h_ltG h_t0
  have h_cmp : tau_0 * Gamma_plus < tau_plus * Gamma_plus := by linarith
  by_contra hle
  push_neg at hle
  have : tau_plus * Gamma_plus ≤ tau_0 * Gamma_plus :=
    mul_le_mul_of_nonneg_right hle (le_of_lt h_Gp)
  linarith

end DestructivePauliInterference

section CubicMassScalingHierarchy

/-- Cleared-denominator cubic `(m_b / m_c)^3` Pauli-interference scaling identity:
if `Delta_B * m_b^3 = K_B` and `Delta_D * m_c^3 = K_D`, then
`Delta_D * (K_B * m_c^3) = Delta_B * (K_D * m_b^3)` identically. -/
theorem cubic_pauli_interference_scaling_identity {R : Type*} [CommRing R]
    {Delta_B Delta_D K_B K_D m_b m_c : R}
    (hB : Delta_B * m_b ^ 3 = K_B)
    (hD : Delta_D * m_c ^ 3 = K_D) :
    Delta_D * (K_B * m_c ^ 3) = Delta_B * (K_D * m_b ^ 3) := by
  calc Delta_D * (K_B * m_c ^ 3)
      = (Delta_D * m_c ^ 3) * K_B := by ring
    _ = K_D * (Delta_B * m_b ^ 3) := by rw [hD, ← hB]
    _ = Delta_B * (K_D * m_b ^ 3) := by ring

/-- Strict `1 < tau(B^+)/tau(B_d) < tau(D^+)/tau(D^0)` hierarchy from `m_c < m_b`:
given `0 < m_c < m_b`, `0 < K_B <= K_D` (enhanced Wilson/decay-constant numerator at `m_c`),
`Delta_B * m_b^3 = K_B`, and `Delta_D * m_c^3 = K_D`, we have
`0 < Delta_B < Delta_D`, hence `1 < 1 + Delta_B < 1 + Delta_D` strictly. -/
theorem charm_vs_beauty_lifetime_ratio_hierarchy {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    {Delta_B Delta_D K_B K_D m_b m_c : R}
    (hmc : 0 < m_c) (hord : m_c < m_b)
    (hKB : 0 < K_B) (hK : K_B ≤ K_D)
    (hB : Delta_B * m_b ^ 3 = K_B)
    (hD : Delta_D * m_c ^ 3 = K_D) :
    0 < Delta_B ∧ Delta_B < Delta_D ∧ 1 < 1 + Delta_B ∧ 1 + Delta_B < 1 + Delta_D := by
  have hmb : 0 < m_b := by linarith
  have hmc3 : 0 < m_c ^ 3 := pow_pos hmc 3
  have hmb3 : 0 < m_b ^ 3 := pow_pos hmb 3
  have hcub : m_c ^ 3 < m_b ^ 3 := by
    have hsq : m_c ^ 2 < m_b ^ 2 := by nlinarith
    nlinarith
  have hDB_pos : 0 < Delta_B := by
    by_contra hle
    push_neg at hle
    have : Delta_B * m_b ^ 3 ≤ 0 := mul_nonpos_of_nonpos_of_nonneg hle (le_of_lt hmb3)
    linarith
  have hstep1 : Delta_B * m_c ^ 3 < Delta_B * m_b ^ 3 := mul_lt_mul_of_pos_left hcub hDB_pos
  have hstep2 : Delta_B * m_c ^ 3 < Delta_D * m_c ^ 3 := by linarith
  have hDB_lt_DD : Delta_B < Delta_D := by
    by_contra hle
    push_neg at hle
    have : Delta_D * m_c ^ 3 ≤ Delta_B * m_c ^ 3 := mul_le_mul_of_nonneg_right hle (le_of_lt hmc3)
    linarith
  exact ⟨hDB_pos, hDB_lt_DD, by linarith, by linarith⟩

end CubicMassScalingHierarchy

section BcAdditiveThreeChannelCollapse

/-- Additive 3-channel `B_c^+ (bbar c)` lifetime collapse theorem:
when `Gamma_Bc = Gamma_b + Gamma_c + Gamma_WA` with all three channels strictly positive
and `tau_X * Gamma_X = hbar` (`0 < hbar`), we have:
1. Strict sub-minimum: `tau_Bc < tau_b` and `tau_Bc < tau_c`,
2. Exact harmonic-sum ceiling: `tau_Bc * (tau_b + tau_c) < tau_b * tau_c`
   (i.e. `1/tau_Bc > 1/tau_b + 1/tau_c`). -/
theorem bc_additive_three_channel_collapse {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    {Gamma_b Gamma_c Gamma_WA Gamma_Bc tau_b tau_c tau_Bc hbar : R}
    (h_sum : Gamma_Bc = Gamma_b + Gamma_c + Gamma_WA)
    (hGb : 0 < Gamma_b) (hGc : 0 < Gamma_c) (hGwa : 0 < Gamma_WA)
    (h_tb : 0 < tau_b) (h_tc : 0 < tau_c) (h_tBc : 0 < tau_Bc)
    (h_hb : 0 < hbar)
    (heq_b : tau_b * Gamma_b = hbar)
    (heq_c : tau_c * Gamma_c = hbar)
    (heq_Bc : tau_Bc * Gamma_Bc = hbar) :
    tau_Bc < tau_b ∧ tau_Bc < tau_c ∧ tau_Bc * (tau_b + tau_c) < tau_b * tau_c := by
  have hGBc_pos : 0 < Gamma_Bc := by linarith
  have hlt_b : tau_Bc < tau_b := by
    have h1 : Gamma_b < Gamma_Bc := by linarith
    have h2 : tau_Bc * Gamma_b < tau_Bc * Gamma_Bc := mul_lt_mul_of_pos_left h1 h_tBc
    have h3 : tau_Bc * Gamma_b < tau_b * Gamma_b := by linarith
    by_contra hle
    push_neg at hle
    have : tau_b * Gamma_b ≤ tau_Bc * Gamma_b := mul_le_mul_of_nonneg_right hle (le_of_lt hGb)
    linarith
  have hlt_c : tau_Bc < tau_c := by
    have h1 : Gamma_c < Gamma_Bc := by linarith
    have h2 : tau_Bc * Gamma_c < tau_Bc * Gamma_Bc := mul_lt_mul_of_pos_left h1 h_tBc
    have h3 : tau_Bc * Gamma_c < tau_c * Gamma_c := by linarith
    by_contra hle
    push_neg at hle
    have : tau_c * Gamma_c ≤ tau_Bc * Gamma_c := mul_le_mul_of_nonneg_right hle (le_of_lt hGc)
    linarith
  -- Harmonic-sum ceiling: multiply (tau_b * tau_c - tau_Bc * (tau_b + tau_c)) by hbar:
  -- hbar * tau_b * tau_c - hbar * tau_Bc * (tau_b + tau_c)
  -- = tau_Bc * tau_b * tau_c * Gamma_Bc - tau_Bc * (tau_b * (tau_c * Gamma_c) + tau_c * (tau_b * Gamma_b))
  -- = tau_Bc * tau_b * tau_c * Gamma_WA > 0!
  have h_ident :
      hbar * (tau_b * tau_c - tau_Bc * (tau_b + tau_c)) =
      tau_Bc * tau_b * tau_c * Gamma_WA := by
    calc hbar * (tau_b * tau_c - tau_Bc * (tau_b + tau_c))
        = (tau_Bc * Gamma_Bc) * (tau_b * tau_c)
          - tau_Bc * (tau_b * (tau_c * Gamma_c) + tau_c * (tau_b * Gamma_b)) := by
            rw [heq_Bc, heq_c, heq_b]; ring
      _ = tau_Bc * tau_b * tau_c * (Gamma_Bc - Gamma_c - Gamma_b) := by ring
      _ = tau_Bc * tau_b * tau_c * Gamma_WA := by rw [h_sum]; ring
  have h_pos : 0 < tau_Bc * tau_b * tau_c * Gamma_WA := by positivity
  have h_harm : tau_Bc * (tau_b + tau_c) < tau_b * tau_c := by
    by_contra hle
    push_neg at hle
    have : hbar * (tau_b * tau_c - tau_Bc * (tau_b + tau_c)) ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (le_of_lt h_hb) (sub_nonpos.mpr hle)
    linarith
  exact ⟨hlt_b, hlt_c, h_harm⟩

/-- Charm-decay dominance in `B_c^+`:
whenever `Gamma_c > Gamma_b + Gamma_WA`, the charm channel strictly exceeds half
the total `B_c^+` width (`2 * Gamma_c > Gamma_Bc`). -/
theorem bc_charm_decay_dominance {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    {Gamma_b Gamma_c Gamma_WA Gamma_Bc : R}
    (h_sum : Gamma_Bc = Gamma_b + Gamma_c + Gamma_WA)
    (h_dom : Gamma_b + Gamma_WA < Gamma_c) :
    Gamma_Bc < 2 * Gamma_c := by
  linarith

end BcAdditiveThreeChannelCollapse

section ChromomagneticBaryonMesonSplitting

/-- Exact `1 / m_b^2` kinetic + chromomagnetic baryon-meson width splitting:
with `mu_G^2(Lambda_b) = 0` (spin-0 light `[ud]` diquark), equal `mu_pi^2`,
`c_G > 0`, `mu_G^2(B_d) > 0`, and `Gamma_0 > 0`, we have
`Gamma(B_d) < Gamma(Lambda_b)` and consequently `tau(Lambda_b) < tau(B_d)` strictly. -/
theorem chromomagnetic_baryon_meson_lifetime_splitting {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    {Gamma_0 c_G mu_pi2 mu_G2_Bd m_b2 Gamma_Bd Gamma_Lb tau_Bd tau_Lb hbar : R}
    (hG0 : 0 < Gamma_0) (hcG : 0 < c_G) (hmuG : 0 < mu_G2_Bd) (hmb2 : 0 < m_b2)
    (hGBd : 0 < Gamma_Bd) (htLb : 0 < tau_Lb)
    (h_Bd : 2 * m_b2 * Gamma_Bd = Gamma_0 * (2 * m_b2 - mu_pi2 - c_G * mu_G2_Bd))
    (h_Lb : 2 * m_b2 * Gamma_Lb = Gamma_0 * (2 * m_b2 - mu_pi2))
    (ht_Bd : tau_Bd * Gamma_Bd = hbar)
    (ht_Lb : tau_Lb * Gamma_Lb = hbar) :
    Gamma_Bd < Gamma_Lb ∧ tau_Lb < tau_Bd := by
  have hdiff : 2 * m_b2 * (Gamma_Lb - Gamma_Bd) = Gamma_0 * c_G * mu_G2_Bd := by
    linarith
  have hpos : 0 < Gamma_0 * c_G * mu_G2_Bd := by positivity
  have h2m : 0 < 2 * m_b2 := by positivity
  have hGlt : Gamma_Bd < Gamma_Lb := by
    by_contra hle
    push_neg at hle
    have : 2 * m_b2 * (Gamma_Lb - Gamma_Bd) ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (le_of_lt h2m) (sub_nonpos.mpr hle)
    linarith
  have htlt : tau_Lb < tau_Bd := by
    have h1 : tau_Lb * Gamma_Bd < tau_Lb * Gamma_Lb := mul_lt_mul_of_pos_left hGlt htLb
    have h2 : tau_Lb * Gamma_Bd < tau_Bd * Gamma_Bd := by linarith
    by_contra hle
    push_neg at hle
    have : tau_Bd * Gamma_Bd ≤ tau_Lb * Gamma_Bd := mul_le_mul_of_nonneg_right hle (le_of_lt hGBd)
    linarith
  exact ⟨hGlt, htlt⟩

/-- Concrete `Int` witness instantiating QCD destructive Pauli interference
(`C_1 = 112, C_2 = -27` scaled by 100 -> `2 C_+^2 < C_-^2`) and cubic mass ratio
(`m_c = 1658 < m_b = 4678` MeV -> `m_b^3 > 22 * m_c^3`). -/
theorem wave20_concrete_witness :
    2 * ((112 : ℤ) + (-27)) ^ 2 < (112 - (-27)) ^ 2 ∧
    22 * (1658 : ℤ) ^ 3 < 4678 ^ 3 := by
  decide

end ChromomagneticBaryonMesonSplitting

end QOU.StandardModel.HQEBAndCHadronLifetimeHierarchyBridge
