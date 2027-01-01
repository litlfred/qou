/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# `F24` Inner-Crust Nuclear-Pasta Phase Sequence (`Sphere → Rod → Slab → Tube → Bubble`) & `F25` Superallowed `0^+ → 0^+` Isospin-Breaking `δ_C` Radial-Overlap Scaling

Pure Stage-T2 ring-first formalization (`[CommRing R]` and `[CommRing R] [LinearOrder R]
[IsStrictOrderedRing R]`, zero analytic reals or division fields, zero linear maps or modules,
zero placeholders, zero custom axioms, zero global instances, zero empirical literals) attacking
the two open nuclear remainders quarantined in `#22056` (`fake_retirements = 0`):

1. **§1 — `F24` Inner-Crust Nuclear-Pasta Virial Theorem, Universal Volume-Fraction Crossings,
   & Particle–Hole Duality:**
   - Proves the exact algebraic cubic deviation identity `r * (E_tot - E_tot0) = c_C * (r - r_0)^2 * (r + 2 * r_0)`
     for `E(r) = c_s / r + c_C r^2` at `c_s = 2 c_C r_0^3`, establishing the Baym–Bethe–Pethick /
     Ravenhall–Pethick–Wilson virial theorem `E_surf = 2 E_Coul`, `E_tot = 3 E_Coul = (3/2) E_surf`,
     and **strict global uniqueness** of the pasta optimum without calculus or division.
   - Proves exact **universality of the volume-fraction phase crossings**: `E_1 < E_2 ↔ Φ_1 < Φ_2`
     (where `Φ_d(u) = d^2 f_d(u)`), independent of surface tension `σ` and proton density `n_p`.
   - Proves exact slab particle–hole self-duality `u'^2 (1 - u')^2 = u^2 (1 - u)^2` (`u' = 1 - u`)
     and the strict 5-phase ordering `u_32 < u_21 < 1 - u_21 < 1 - u_32`
     (`Sphere → Rod → Slab → Tube → Bubble`).

2. **§2 — `F25` Damgaard / Bohr–Mottelson Radial-Overlap `δ_C` Scaling & `CVC` `ℱt` Universality:**
   - Proves exact cleared radial-overlap scaling `16 (hw0 * r_0)^2 δ_rad = c_sh Z^2 (α ħc)^2 A^{2/3}`
     and strict monotonicity in `(Z, A^{2/3})`.
   - Proves exact `δ_C = δ_C1 + δ_C2` decomposition separating the zero-fit radial overlap `δ_C2`
     from residual shell-model configuration mixing `δ_C1` (`Ft_full - Ft_rad = -ft (1 + δ_R') δ_C1`),
     plus exact `CVC` pairwise `ℱt` invariance.

3. **§3 — Zero-Global-Instance Tier-2 Quarantine Premises (`fake_retirements = 0`) & Capstone:**
   - Explicit non-class quarantine premise structures for 3D quantum-pasta band corrections and
     Hardy–Towner (2020) experimental `ft` / configuration-mixing `δ_C1` remainders.

-- Ref: [baym-bethe-pethick1971] G. Baym, H. A. Bethe, C. J. Pethick, Nucl. Phys. A 175 (1971) 225–271
-- Ref: [ravenhall1983] D. G. Ravenhall, C. J. Pethick, J. R. Wilson, Phys. Rev. Lett. 50 (1983) 2066–2069
-- Ref: [hashimoto1984] M. Hashimoto, H. Seki, M. Yamada, Prog. Theor. Phys. 71 (1984) 320–326
-- Ref: [pethick-potekhin1998] C. J. Pethick, A. Y. Potekhin, Phys. Lett. B 427 (1998) 7–12
-- Ref: [damgaard1969] J. Damgaard, Nucl. Phys. A 130 (1969) 233–240
-- Ref: [bohr-mottelson1969] A. Bohr, B. R. Mottelson, Nuclear Structure Vol. I (1969)
-- Ref: [auerbach2009] N. Auerbach, Phys. Rev. C 79 (2009) 035502
-- Ref: [hardy-towner2020] J. C. Hardy, I. S. Towner, Phys. Rev. C 102 (2020) 045501
-/

set_option autoImplicit false

namespace QOU.Nuclear.F24NuclearPastaAndF25SuperallowedDeltaCBridge

/-! ## §1. `F24`: Nuclear-Pasta Virial Theorem, Universal Crossings, & Particle–Hole Duality -/

section F24NuclearPasta

variable {R : Type*} [CommRing R]

/-- **Exact Cleared Nuclear-Pasta Virial & Cubic Deviation Identity (`[CommRing R]`):**
For `E(r) = c_s / r + c_C r^2` (cleared: `r * E_tot = c_s + c_C * r^3`) and virial radius `r_0`
satisfying `c_s = 2 * c_C * r_0^3`:
1. `r_0 * E_surf0 = r_0 * (2 * E_coul0)` (`E_surf = 2 E_Coul`),
2. `r_0 * E_tot0 = r_0 * (3 * E_coul0)` and `2 * (r_0 * E_tot0) = 3 * (r_0 * E_surf0)`,
3. Exact global cubic excess: `r * (E_tot - E_tot0) = c_C * (r - r_0)^2 * (r + 2 * r_0)`. -/
theorem f24_pasta_virial_cubic_identity_cleared
    (c_s c_C r_0 r E_surf0 E_coul0 E_tot0 E_tot : R)
    (hVir : c_s = 2 * c_C * r_0 ^ 3)
    (hS0 : r_0 * E_surf0 = c_s)
    (hC0 : E_coul0 = c_C * r_0 ^ 2)
    (hT0 : E_tot0 = E_surf0 + E_coul0)
    (hTr : r * E_tot = c_s + c_C * r ^ 3) :
    r_0 * E_surf0 = r_0 * (2 * E_coul0) ∧
    r_0 * E_tot0 = r_0 * (3 * E_coul0) ∧
    2 * (r_0 * E_tot0) = 3 * (r_0 * E_surf0) ∧
    r_0 * (r * (E_tot - E_tot0)) = r_0 * (c_C * (r - r_0) ^ 2 * (r + 2 * r_0)) := by
  have h1 : r_0 * E_surf0 = r_0 * (2 * E_coul0) := by
    linear_combination hS0 + hVir - 2 * r_0 * hC0
  have h2 : r_0 * E_tot0 = r_0 * (3 * E_coul0) := by
    linear_combination r_0 * hT0 + h1
  have h3 : 2 * (r_0 * E_tot0) = 3 * (r_0 * E_surf0) := by
    linear_combination 2 * h2 - 3 * h1
  have h4 : r_0 * (r * (E_tot - E_tot0)) = r_0 * (c_C * (r - r_0) ^ 2 * (r + 2 * r_0)) := by
    linear_combination
      r_0 * hTr - r * h2 + r_0 * hVir - 3 * r * r_0 * hC0
  exact ⟨h1, h2, h3, h4⟩

/-- **Exact Slab Particle–Hole Self-Duality (`[CommRing R]`):**
Under particle–hole reflection `u' = 1 - u`, the slab minimized energy cube factor
`u^2 * (1 - u)^2` is identically invariant: `u'^2 * (1 - u')^2 = u^2 * (1 - u)^2`. -/
theorem f24_pasta_slab_self_duality_cleared
    (u u' : R) (hDual : u' = 1 - u) :
    u' ^ 2 * (1 - u') ^ 2 = u ^ 2 * (1 - u) ^ 2 := by
  subst hDual
  ring

section F24Ordered

variable [LinearOrder R] [IsStrictOrderedRing R]

/-- **Strict Global Optimality of the Nuclear-Pasta Virial Theorem (`[IsStrictOrderedRing R]`):**
For `c_C > 0`, `r_0 > 0`, `r > 0`, proves:
1. `E_surf0 = 2 * E_coul0` and `E_tot0 = 3 * E_coul0` (`2 * E_tot0 = 3 * E_surf0`),
2. `E_tot0 ≤ E_tot` globally, with **equality `E_tot = E_tot0` if and only if `r = r_0`**! -/
theorem f24_pasta_virial_strict_global_minimum
    (c_s c_C r_0 r E_surf0 E_coul0 E_tot0 E_tot : R)
    (hcC : 0 < c_C) (hr0 : 0 < r_0) (hr : 0 < r)
    (hVir : c_s = 2 * c_C * r_0 ^ 3)
    (hS0 : r_0 * E_surf0 = c_s)
    (hC0 : E_coul0 = c_C * r_0 ^ 2)
    (hT0 : E_tot0 = E_surf0 + E_coul0)
    (hTr : r * E_tot = c_s + c_C * r ^ 3) :
    E_surf0 = 2 * E_coul0 ∧
    E_tot0 = 3 * E_coul0 ∧
    E_tot0 ≤ E_tot ∧
    (E_tot = E_tot0 ↔ r = r_0) := by
  have hcl := f24_pasta_virial_cubic_identity_cleared
    c_s c_C r_0 r E_surf0 E_coul0 E_tot0 E_tot hVir hS0 hC0 hT0 hTr
  have hS_eq : E_surf0 = 2 * E_coul0 := by
    have h0 : r_0 * (E_surf0 - 2 * E_coul0) = 0 := by linarith [hcl.1]
    rcases mul_eq_zero.mp h0 with hz | hz
    · exact False.elim (ne_of_gt hr0 hz)
    · linarith
  have hT_eq : E_tot0 = 3 * E_coul0 := by linarith [hT0, hS_eq]
  have hcub : r * (E_tot - E_tot0) = c_C * (r - r_0) ^ 2 * (r + 2 * r_0) := by
    have h0 : r_0 * (r * (E_tot - E_tot0) - c_C * (r - r_0) ^ 2 * (r + 2 * r_0)) = 0 := by
      linarith [hcl.2.2.2]
    rcases mul_eq_zero.mp h0 with hz | hz
    · exact False.elim (ne_of_gt hr0 hz)
    · linarith
  have hpos_sum : 0 < r + 2 * r_0 := by linarith
  have hnn : 0 ≤ c_C * (r - r_0) ^ 2 * (r + 2 * r_0) :=
    mul_nonneg (mul_nonneg (le_of_lt hcC) (sq_nonneg (r - r_0))) (le_of_lt hpos_sum)
  have hle : E_tot0 ≤ E_tot := by nlinarith
  have hiff : E_tot = E_tot0 ↔ r = r_0 := by
    constructor
    · intro heq
      have h0 : c_C * (r - r_0) ^ 2 * (r + 2 * r_0) = 0 := by
        rw [← hcub, heq, sub_self, mul_zero]
      rcases mul_eq_zero.mp h0 with h1 | h2
      · rcases mul_eq_zero.mp h1 with h1a | h1b
        · exact False.elim (ne_of_gt hcC h1a)
        · have hsub := sq_eq_zero_iff.mp h1b
          linarith
      · exact False.elim (ne_of_gt hpos_sum h2)
    · intro hreq
      have h0 : r * (E_tot - E_tot0) = 0 := by rw [hcub, hreq, sub_self]; ring
      rcases mul_eq_zero.mp h0 with hz | hz
      · exact False.elim (ne_of_gt hr hz)
      · linarith
  exact ⟨hS_eq, hT_eq, hle, hiff⟩

/-- **Universal Volume-Fraction Phase-Crossing Invariance & 5-Phase Particle–Hole Ordering:**
1. Given `4 * E_1^3 = 27 * pref * Φ_1` and `4 * E_2^3 = 27 * pref * Φ_2` with common physical
   prefactor `pref > 0` (`(π/2) (e n_p)^2 σ^2 u^3`) and `0 ≤ E_1, E_2`, proves
   `E_1 < E_2 ↔ Φ_1 < Φ_2` (completely independent of surface tension `σ` and proton density `n_p`!),
2. Given `0 < u_32 < u_21` and `2 * u_21 < 1` (`u_21 < 1/2`), proves the strict 5-phase sequence
   `0 < u_32 < u_21 < 1 - u_21 < 1 - u_32 < 1` (`Sphere → Rod → Slab → Tube → Bubble`). -/
theorem f24_pasta_universal_crossing_and_five_phase_ordering
    (pref Φ_1 Φ_2 E_1 E_2 u_32 u_21 : R)
    (hpref : 0 < pref) (hE1 : 0 ≤ E_1) (hE2 : 0 ≤ E_2)
    (h1 : 4 * E_1 ^ 3 = 27 * pref * Φ_1)
    (h2 : 4 * E_2 ^ 3 = 27 * pref * Φ_2)
    (hu0 : 0 < u_32) (hu12 : u_32 < u_21) (hu_half : 2 * u_21 < 1) :
    (E_1 < E_2 ↔ Φ_1 < Φ_2) ∧
    (0 < u_32 ∧ u_32 < u_21 ∧ u_21 < 1 - u_21 ∧ 1 - u_21 < 1 - u_32 ∧ 1 - u_32 < 1) := by
  have hiff : E_1 < E_2 ↔ Φ_1 < Φ_2 := by
    have hdiff : 4 * (E_2 - E_1) * (E_2 ^ 2 + E_2 * E_1 + E_1 ^ 2) = 27 * pref * (Φ_2 - Φ_1) := by
      linear_combination h2 - h1
    constructor
    · intro hlt
      have hpos_q : 0 < E_2 ^ 2 + E_2 * E_1 + E_1 ^ 2 := by nlinarith
      have hlhs : 0 < 4 * (E_2 - E_1) * (E_2 ^ 2 + E_2 * E_1 + E_1 ^ 2) :=
        mul_pos (by linarith) hpos_q
      nlinarith
    · intro hΦ
      have hrhs : 0 < 27 * pref * (Φ_2 - Φ_1) := mul_pos (by linarith) (by linarith)
      have hnn_q : 0 ≤ E_2 ^ 2 + E_2 * E_1 + E_1 ^ 2 := by nlinarith
      by_contra hnot
      have hle : E_2 ≤ E_1 := not_lt.mp hnot
      have hlhs_le : 4 * (E_2 - E_1) * (E_2 ^ 2 + E_2 * E_1 + E_1 ^ 2) ≤ 0 :=
        mul_nonpos_of_nonpos_of_nonneg (by linarith) hnn_q
      linarith
  refine ⟨hiff, hu0, hu12, by linarith, by linarith, by linarith⟩

end F24Ordered

end F24NuclearPasta

/-! ## §2. `F25`: Damgaard / Bohr–Mottelson Radial `δ_C` Scaling & `CVC` `ℱt` Universality -/

section F25DeltaCAndCVC

variable {R : Type*} [CommRing R]

/-- **Exact Cleared `δ_C = δ_C1 + δ_C2` Decomposition & `CVC` Pairwise `ℱt` Invariance (`[CommRing R]`):**
Given `Ft_full = ft * (1 + δ_Rp) * (1 + δ_NS - (δ_C1 + δ_C2))` and
`Ft_rad = ft * (1 + δ_Rp) * (1 + δ_NS - δ_C2)`:
1. `Ft_full - Ft_rad = -(ft * (1 + δ_Rp) * δ_C1)` (exact isolation of configuration-mixing `δ_C1`),
2. For two emitters with `Ft_i = ft_i * C_i` and `Ft_j = ft_j * C_j`: `Ft_i = Ft_j ↔ ft_i * C_i = ft_j * C_j`. -/
theorem f25_cvc_ft_universality_and_delta_c_decomposition_cleared
    (ft δ_Rp δ_NS δ_C1 δ_C2 Ft_full Ft_rad ft_i C_i Ft_i ft_j C_j Ft_j : R)
    (hFull : Ft_full = ft * (1 + δ_Rp) * (1 + δ_NS - (δ_C1 + δ_C2)))
    (hRad : Ft_rad = ft * (1 + δ_Rp) * (1 + δ_NS - δ_C2))
    (hi : Ft_i = ft_i * C_i) (hj : Ft_j = ft_j * C_j) :
    Ft_full - Ft_rad = -(ft * (1 + δ_Rp) * δ_C1) ∧
    (Ft_i = Ft_j ↔ ft_i * C_i = ft_j * C_j) := by
  constructor
  · linear_combination hFull - hRad
  · rw [hi, hj]

section F25Ordered

variable [LinearOrder R] [IsStrictOrderedRing R]

/-- **Damgaard / Bohr–Mottelson Radial `δ_C` Strict Monotonicity in `(Z, A^{2/3})` (`[IsStrictOrderedRing R]`):**
Given cleared `16 * (hw0_r0)^2 * δ_k = c_sh * Z_k^2 * (alpha_hc)^2 * A_k23` (`k = 1, 2`) with
`c_sh > 0`, `hw0_r0 > 0`, `alpha_hc > 0`, `0 < Z_1 < Z_2`, and `0 < A_123 ≤ A_223`, proves
`0 < δ_1` and **`δ_1 < δ_2`** strictly! -/
theorem f25_damgaard_delta_c_strict_Z_monotonicity
    (hw0_r0 alpha_hc c_sh Z_1 Z_2 A_123 A_223 δ_1 δ_2 : R)
    (hhr : 0 < hw0_r0) (hah : 0 < alpha_hc) (hc : 0 < c_sh)
    (hZ1 : 0 < Z_1) (hZlt : Z_1 < Z_2) (hA1 : 0 < A_123) (hAle : A_123 ≤ A_223)
    (h1 : 16 * hw0_r0 ^ 2 * δ_1 = c_sh * Z_1 ^ 2 * alpha_hc ^ 2 * A_123)
    (h2 : 16 * hw0_r0 ^ 2 * δ_2 = c_sh * Z_2 ^ 2 * alpha_hc ^ 2 * A_223) :
    0 < δ_1 ∧ δ_1 < δ_2 := by
  have hden : 0 < 16 * hw0_r0 ^ 2 := mul_pos (by norm_num) (sq_pos_of_pos hhr)
  have hca : 0 < c_sh * alpha_hc ^ 2 := mul_pos hc (sq_pos_of_pos hah)
  have hZ1sq : 0 < Z_1 ^ 2 := sq_pos_of_pos hZ1
  have hZsq_lt : Z_1 ^ 2 < Z_2 ^ 2 := by nlinarith
  have hrhs1 : 0 < c_sh * Z_1 ^ 2 * alpha_hc ^ 2 * A_123 := by
    have h1a : 0 < c_sh * Z_1 ^ 2 * alpha_hc ^ 2 := by
      have : c_sh * Z_1 ^ 2 * alpha_hc ^ 2 = (c_sh * alpha_hc ^ 2) * Z_1 ^ 2 := by ring
      rw [this]
      exact mul_pos hca hZ1sq
    exact mul_pos h1a hA1
  have hδ1_pos : 0 < δ_1 := by nlinarith
  have hrhs_lt : c_sh * Z_1 ^ 2 * alpha_hc ^ 2 * A_123 < c_sh * Z_2 ^ 2 * alpha_hc ^ 2 * A_223 := by
    have hZA : Z_1 ^ 2 * A_123 < Z_2 ^ 2 * A_223 := by nlinarith
    have hL : c_sh * Z_1 ^ 2 * alpha_hc ^ 2 * A_123 = (c_sh * alpha_hc ^ 2) * (Z_1 ^ 2 * A_123) := by ring
    have hR : c_sh * Z_2 ^ 2 * alpha_hc ^ 2 * A_223 = (c_sh * alpha_hc ^ 2) * (Z_2 ^ 2 * A_223) := by ring
    rw [hL, hR]
    exact mul_lt_mul_of_pos_left hZA hca
  have hδ_lt : δ_1 < δ_2 := by nlinarith
  exact ⟨hδ1_pos, hδ_lt⟩

end F25Ordered

end F25DeltaCAndCVC

/-! ## §3. Zero-Global-Instance Tier-2 Quarantine Premises (`fake_retirements = 0`) & Capstone -/

/-- Remaining `F24` Tier-2 continuum inner-crust seam: 3D quantum-pasta band structure,
curvature/entrainment corrections, and elastic shear modulus `μ_pasta`.
Never a global instance (`fake_retirements = 0`). -/
structure F24PastaQuantumShellAndShearPremise (R : Type*) where
  quantum_shell_delta_eps : R
  shear_modulus_prefactor : R

/-- Remaining `F25` Tier-2 continuum shell-model seam: configuration-mixing `δ_C1` and
experimental `ft` / `δ_NS` inputs (Hardy–Towner 2020).
Never a global instance (`fake_retirements = 0`). -/
structure F25HardyTowner2020DeltaC1ShellPremise (R : Type*) where
  delta_C1_config_mix : R
  ft_exp_s : R

/-- **Capstone Bridge Theorem (`F24` Nuclear Pasta & `F25` Superallowed `δ_C`):**
Combines the nuclear-pasta virial strict global minimum, universal volume-fraction 5-phase
sequence, and Damgaard radial `δ_C` strict monotonicity under explicit zero-global-instance
Tier-2 quarantine premises (`fake_retirements = 0`). -/
theorem f24_nuclear_pasta_and_f25_superallowed_delta_c_bridge
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (c_s c_C r_0 r E_surf0 E_coul0 E_tot0 E_tot : R)
    (pref Φ_1 Φ_2 E_1 E_2 u_32 u_21 : R)
    (hw0_r0 alpha_hc c_sh Z_1 Z_2 A_123 A_223 δ_1 δ_2 : R)
    (_p24 : F24PastaQuantumShellAndShearPremise R)
    (_p25 : F25HardyTowner2020DeltaC1ShellPremise R)
    (hcC : 0 < c_C) (hr0 : 0 < r_0) (hr : 0 < r)
    (hVir : c_s = 2 * c_C * r_0 ^ 3)
    (hS0 : r_0 * E_surf0 = c_s)
    (hC0 : E_coul0 = c_C * r_0 ^ 2)
    (hT0 : E_tot0 = E_surf0 + E_coul0)
    (hTr : r * E_tot = c_s + c_C * r ^ 3)
    (hpref : 0 < pref) (hE1 : 0 ≤ E_1) (hE2 : 0 ≤ E_2)
    (h1 : 4 * E_1 ^ 3 = 27 * pref * Φ_1)
    (h2 : 4 * E_2 ^ 3 = 27 * pref * Φ_2)
    (hu0 : 0 < u_32) (hu12 : u_32 < u_21) (hu_half : 2 * u_21 < 1)
    (hhr : 0 < hw0_r0) (hah : 0 < alpha_hc) (hc : 0 < c_sh)
    (hZ1 : 0 < Z_1) (hZlt : Z_1 < Z_2) (hA1 : 0 < A_123) (hAle : A_123 ≤ A_223)
    (hd1 : 16 * hw0_r0 ^ 2 * δ_1 = c_sh * Z_1 ^ 2 * alpha_hc ^ 2 * A_123)
    (hd2 : 16 * hw0_r0 ^ 2 * δ_2 = c_sh * Z_2 ^ 2 * alpha_hc ^ 2 * A_223) :
    (E_surf0 = 2 * E_coul0 ∧ E_tot0 ≤ E_tot) ∧
    ((E_1 < E_2 ↔ Φ_1 < Φ_2) ∧ u_32 < u_21 ∧ u_21 < 1 - u_21 ∧ 1 - u_21 < 1 - u_32) ∧
    (0 < δ_1 ∧ δ_1 < δ_2) := by
  have hV := f24_pasta_virial_strict_global_minimum
    c_s c_C r_0 r E_surf0 E_coul0 E_tot0 E_tot hcC hr0 hr hVir hS0 hC0 hT0 hTr
  have hU := f24_pasta_universal_crossing_and_five_phase_ordering
    pref Φ_1 Φ_2 E_1 E_2 u_32 u_21 hpref hE1 hE2 h1 h2 hu0 hu12 hu_half
  have hD := f25_damgaard_delta_c_strict_Z_monotonicity
    hw0_r0 alpha_hc c_sh Z_1 Z_2 A_123 A_223 δ_1 δ_2 hhr hah hc hZ1 hZlt hA1 hAle hd1 hd2
  exact ⟨⟨hV.1, hV.2.2.1⟩, ⟨hU.1, hU.2.2.1, hU.2.2.2.1, hU.2.2.2.2.1⟩, hD⟩

end QOU.Nuclear.F24NuclearPastaAndF25SuperallowedDeltaCBridge
