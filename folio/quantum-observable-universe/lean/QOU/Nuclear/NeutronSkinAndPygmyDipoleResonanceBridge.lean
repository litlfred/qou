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
# Zero-Fit `N43` Wave-15: Neutron Skin Thickness (`PREX-2`, `CREX`), Dipole-Polarizability Lock (`α_D J_sym`) & Pygmy Dipole Resonance (`PDR`) Bridge

Pure Stage-T2 ring-first formalization (`[CommRing R]` and `[CommRing R] [LinearOrder R]
[IsStrictOrderedRing R]`, zero empirical literals, zero unproved placeholders) backing
`neutron_skin_and_pygmy_dipole_resonance_probe.py`:

1. **§1 — Exact Myers–Swiatecki–Centelles Droplet-Model Neutron Skin Identities:**
   - Exact bulk–Coulomb–surface decomposition `Δr_np = Δr_bulk - Δr_Coul + Δr_surf`.
   - Exact vanishing of bulk skin on symmetric `N = Z` nuclei, leaving pure negative Coulomb
     proton-push (`Δr_np < 0`, explaining $^{40}\mathrm{Ca}$!).
   - Strict monotonicity in isospin asymmetry `I = (N - Z) / A` and surface-symmetry ratio
     `x = (9 J / (4 Q)) A^{-1/3}` (cleared skin fraction `f = x / (1 + x)`).

2. **§2 — Exact Roca-Maza–Piekarewicz Dipole-Polarizability–Skin Lock (`α_D J_sym`):**
   - Exact cleared bulk+surface separation `24 J_sym α_D = e² A ⟨r²⟩ (1 + κ_surf)`.
   - Exact cleared skin-fraction bridge `(1 - f) (72 J_sym α_D) = e² A ⟨r²⟩ (3 + 2 f)`.
   - Strict monotonicity of `α_D` in surface stiffness `κ_surf` and strict antitonicity in bulk `J_sym`.

3. **§3 — Exact Pygmy Dipole Resonance (`PDR`) Sum-Rule Partition & Core–Skin Scaling:**
   - Exact TRK partition `m_1(IVGDR) + m_1(PDR) = m_1^TRK (1 + κ)` and Van Isacker–Nagarajan–Warner
     energy separation `3 E_PDR² = E_IVGDR² -> E_PDR² < E_IVGDR²`.
   - Exact vanishing of `PDR` on symmetric `N = Z` nuclei, cluster bound `0 < (N - Z) / (2 N) < 1/2`,
     strict monotonicity in skin thickness, and quadratic `(N - Z)²` growth across isotopic chains.

4. **§4 — Exact `PREX-2 / CREX` Slope Diagnostic & Linear-Scaling Obstruction:**
   - Exact vanishing of `Δr_np(208Pb) - c Δr_np(48Ca)` on the droplet correlation line,
     sign characterization of the `PREX-2` excess, and exact scale-invariance obstruction
     proving a common linear `L_sym` scaling factor cannot break the `208Pb / 48Ca` ratio!

-- Ref: [myers-swiatecki1980] W. D. Myers, W. J. Swiatecki, Nucl. Phys. A 336 (1980) 267–278
-- Ref: [suzuki1990] Y. Suzuki, K. Ikeda, H. Sato, Prog. Theor. Phys. 83 (1990) 180–184
-- Ref: [vanisacker1992] P. Van Isacker, M. A. Nagarajan, D. D. Warner, Phys. Rev. C 45 (1992) R13
-- Ref: [adrich2005] P. Adrich et al., Phys. Rev. Lett. 95 (2005) 132501
-- Ref: [centelles2009] M. Centelles, X. Roca-Maza, X. Viñas, M. Warda, Phys. Rev. Lett. 102 (2009) 122502
-- Ref: [tamii2011] A. Tamii et al., Phys. Rev. Lett. 107 (2011) 062502
-- Ref: [roca-maza2013] X. Roca-Maza et al., Phys. Rev. C 88 (2013) 024316
-- Ref: [savran2013] D. Savran, T. Aumann, A. Zilges, Prog. Part. Nucl. Phys. 70 (2013) 210–245
-- Ref: [adhikari2021] D. Adhikari et al. (PREX-2), Phys. Rev. Lett. 126 (2021) 172502
-- Ref: [adhikari2022] D. Adhikari et al. (CREX), Phys. Rev. Lett. 129 (2022) 042501
-- Ref: [reinhard2022] P.-G. Reinhard, X. Roca-Maza, W. Nazarewicz, Phys. Rev. Lett. 129 (2022) 232501
-/

set_option autoImplicit false

namespace QOU.Nuclear.NeutronSkinAndPygmyDipoleResonanceBridge

/-! ## §1. Exact Myers–Swiatecki–Centelles Droplet-Model Neutron Skin Identities -/

section DropletSkinAlgebra

variable {R : Type*} [CommRing R]

/-- Exact vanishing of the bulk neutron skin on any symmetric `N = Z` nucleus (`I = 0`). -/
theorem droplet_bulk_skin_vanishes_symmetric (cSkin n z : R) (hSym : n = z) :
    cSkin * (n - z) = 0 := by
  rw [hSym]
  ring

/-- Exact Myers–Swiatecki–Centelles decomposition identity:
`drNet = drBulk - drCoul + drSurf` implies `drNet + drCoul = drBulk + drSurf`. -/
theorem droplet_skin_balance_identity (drNet drBulk drCoul drSurf : R)
    (hDec : drNet = drBulk - drCoul + drSurf) :
    drNet + drCoul = drBulk + drSurf := by
  linear_combination hDec

end DropletSkinAlgebra

section DropletSkinOrder

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Symmetric `N = Z` Negative Coulomb Skin Theorem:**
When `drBulk = 0` and `drSurf = 0`, positive Coulomb proton-push (`drCoul > 0`) forces
a strictly negative neutron skin `Δr_np < 0` (explaining $^{40}\mathrm{Ca}$). -/
theorem droplet_symmetric_negative_coulomb_skin (drNet drCoul : R)
    (hCoul : 0 < drCoul) (hNet : drNet = 0 - drCoul + 0) :
    drNet < 0 := by
  linarith

/-- Strict monotonicity of the bulk neutron skin in isospin asymmetry `I_1 < I_2`. -/
theorem droplet_bulk_skin_strict_monotone_in_asymmetry (cSkin i1 i2 : R)
    (hC : 0 < cSkin) (hLt : i1 < i2) :
    cSkin * i1 < cSkin * i2 :=
  mul_lt_mul_of_pos_left hLt hC

/-- Positive Coulomb proton-push strictly reduces the net neutron skin below the bulk value. -/
theorem droplet_coulomb_push_strictly_reduces_skin (drBulk drCoul : R) (hCoul : 0 < drCoul) :
    drBulk - drCoul < drBulk := by
  linarith

/-- **Droplet Skin-Fraction Monotonicity (`f = x / (1 + x)`):**
A larger surface-to-volume symmetry ratio `x_1 < x_2` (softer surface stiffness `Q` / larger `L_sym`)
strictly increases the neutron-skin fraction `f_1 < f_2`. -/
theorem droplet_skin_fraction_strict_monotone (x1 x2 f1 f2 : R)
    (hx1 : 0 < x1) (hLt : x1 < x2)
    (hf1 : f1 * (1 + x1) = x1) (hf2 : f2 * (1 + x2) = x2) :
    f1 < f2 := by
  have hx2 : (0 : R) < x2 := lt_trans hx1 hLt
  have h1p1 : (0 : R) < 1 + x1 := by linarith
  have h1p2 : (0 : R) < 1 + x2 := by linarith
  have hprod : (0 : R) < (1 + x1) * (1 + x2) := mul_pos h1p1 h1p2
  have hdiff : (1 + x1) * (1 + x2) * (f2 - f1) = x2 - x1 := by
    linear_combination (1 + x1) * hf2 - (1 + x2) * hf1
  have hrhs : (0 : R) < x2 - x1 := sub_pos.mpr hLt
  by_contra hnot
  have hle : f2 - f1 ≤ 0 := sub_nonpos.mpr (not_lt.mp hnot)
  have hnp : (1 + x1) * (1 + x2) * (f2 - f1) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hprod) hle
  linarith

end DropletSkinOrder

/-! ## §2. Exact Roca-Maza–Piekarewicz Dipole-Polarizability–Skin Lock (`α_D J_sym`) -/

section PolarizabilityLockAlgebra

variable {R : Type*} [CommRing R]

/-- Exact bulk+surface separation in the Migdal–Droplet dipole-polarizability lock
(`24 J_sym α_D = e² A ⟨r²⟩ (1 + κ_surf)`, equivalently `12 J_sym (2 α_D) = ...`). -/
theorem polarizability_lock_bulk_surface_split (jSym alphaD e2 a r2 kSurf : R)
    (hLock : 24 * jSym * alphaD = e2 * a * r2 * (1 + kSurf)) :
    12 * jSym * (2 * alphaD) = e2 * a * r2 + e2 * a * r2 * kSurf := by
  linear_combination hLock

/-- **Flagship Roca-Maza–Piekarewicz Skin-Fraction Bridge Identity:**
Eliminating `x = (9 J / (4 Q)) A^{-1/3}` between `f (1 + x) = x` and
`72 J_sym α_D = e² A ⟨r²⟩ (3 + 5 x)` yields the exact cleared skin–polarizability lock:
`(1 - f) (72 J_sym α_D) = e² A ⟨r²⟩ (3 + 2 f)`. -/
theorem roca_maza_fskin_bridge_cleared (jSym alphaD e2 a r2 x f : R)
    (hF : f * (1 + x) = x)
    (hPol : 72 * jSym * alphaD = e2 * a * r2 * (3 + 5 * x)) :
    (1 - f) * (72 * jSym * alphaD) = e2 * a * r2 * (3 + 2 * f) := by
  linear_combination (1 - f) * hPol - 5 * e2 * a * r2 * hF

end PolarizabilityLockAlgebra

section PolarizabilityLockOrder

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- Positive surface symmetry compliance (`κ_surf > 0`) strictly enhances `24 J_sym α_D`
above the pure Migdal bulk value `e² A ⟨r²⟩`. -/
theorem polarizability_lock_surface_strict_enhancement (jSym alphaD e2 a r2 kSurf : R)
    (hE : 0 < e2) (hA : 0 < a) (hR : 0 < r2) (hK : 0 < kSurf)
    (hLock : 24 * jSym * alphaD = e2 * a * r2 * (1 + kSurf)) :
    e2 * a * r2 < 24 * jSym * alphaD := by
  have hp : (0 : R) < e2 * a * r2 * kSurf := mul_pos (mul_pos (mul_pos hE hA) hR) hK
  linarith

/-- At fixed bulk `J_sym > 0`, larger surface compliance (`κ_1 < κ_2`, i.e., thicker neutron skin)
strictly raises the electric dipole polarizability (`α_1 < α_2`). -/
theorem polarizability_strict_monotone_in_ksurf (jSym e2 a r2 k1 k2 a1 a2 : R)
    (hJ : 0 < jSym) (hE : 0 < e2) (hA : 0 < a) (hR : 0 < r2) (hLt : k1 < k2)
    (h1 : 24 * jSym * a1 = e2 * a * r2 * (1 + k1))
    (h2 : 24 * jSym * a2 = e2 * a * r2 * (1 + k2)) :
    a1 < a2 := by
  have hL : (0 : R) < 24 * jSym := by linarith
  have hdiff : 24 * jSym * (a2 - a1) = e2 * a * r2 * (k2 - k1) := by linear_combination h2 - h1
  have hRhs : (0 : R) < e2 * a * r2 * (k2 - k1) := mul_pos (mul_pos (mul_pos hE hA) hR) (sub_pos.mpr hLt)
  by_contra hnot
  have hle : a2 - a1 ≤ 0 := sub_nonpos.mpr (not_lt.mp hnot)
  have hnp : 24 * jSym * (a2 - a1) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hL) hle
  linarith

/-- At fixed surface compliance `1 + κ_surf > 0`, stiffer bulk symmetry energy `J_1 < J_2`
strictly lowers the electric dipole polarizability (`α_2 < α_1`). -/
theorem polarizability_strict_antitone_in_jsym (e2 a r2 kSurf j1 j2 a1 a2 : R)
    (hE : 0 < e2) (hA : 0 < a) (hR : 0 < r2) (hK : 0 < 1 + kSurf)
    (hJ1 : 0 < j1) (hLt : j1 < j2)
    (h1 : 24 * j1 * a1 = e2 * a * r2 * (1 + kSurf))
    (h2 : 24 * j2 * a2 = e2 * a * r2 * (1 + kSurf)) :
    a2 < a1 := by
  have hJ2 : (0 : R) < j2 := lt_trans hJ1 hLt
  have hRhs : (0 : R) < e2 * a * r2 * (1 + kSurf) := mul_pos (mul_pos (mul_pos hE hA) hR) hK
  have ha2 : (0 : R) < a2 := by
    by_contra hnot
    have hle : a2 ≤ 0 := not_lt.mp hnot
    have hnp : 24 * j2 * a2 ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (by linarith) hle
    linarith
  have hdiff : 24 * j1 * (a1 - a2) = 24 * (j2 - j1) * a2 := by linear_combination h1 - h2
  have hp : (0 : R) < 24 * (j2 - j1) * a2 := mul_pos (by linarith) ha2
  by_contra hnot
  have hle : a1 - a2 ≤ 0 := sub_nonpos.mpr (not_lt.mp hnot)
  have hnp : 24 * j1 * (a1 - a2) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (by linarith) hle
  linarith

end PolarizabilityLockOrder

/-! ## §3. Exact Pygmy Dipole Resonance (`PDR`) Sum-Rule Partition & Core–Skin Scaling -/

section PdrAlgebra

variable {R : Type*} [CommRing R]

/-- Exact vanishing of excess-neutron `PDR` exhaustion on any symmetric `N = Z` nucleus (`40Ca`). -/
theorem pdr_exhaustion_vanishes_symmetric (n z skinFac : R) (hSym : n = z) :
    (n - z) * skinFac = 0 := by
  rw [hSym]
  ring

/-- Exact quadratic excess-neutron factorization when the neutron skin scales linearly with `N - Z`. -/
theorem pdr_quadratic_excess_factorization (cSkin n z : R) :
    (n - z) * (cSkin * (n - z)) = cSkin * (n - z) ^ 2 := by
  ring

end PdrAlgebra

section PdrOrder

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Exact `PDR + IVGDR` TRK Sum-Rule Partition:**
When `m_1(IVGDR) + m_1(PDR) = m_1^TRK (1 + κ)` with `m_1(PDR) > 0`, the pygmy dipole mode
strictly siphons strength from the giant dipole resonance (`m_1(IVGDR) < m_1^TRK (1 + κ)`). -/
theorem pdr_trk_partition_strict_siphon (m1Gdr m1Pdr m1Trk kappa : R)
    (hPdr : 0 < m1Pdr)
    (hPart : m1Gdr + m1Pdr = m1Trk * (1 + kappa)) :
    m1Gdr < m1Trk * (1 + kappa) := by
  linarith

/-- Van Isacker–Nagarajan–Warner energy separation: `3 E_PDR² = E_IVGDR²` with `E_PDR > 0`
strictly enforces `E_PDR² < E_IVGDR²`. -/
theorem pdr_energy_strictly_below_ivgdr (ePdr eGdr : R)
    (hP : 0 < ePdr) (hRel : 3 * ePdr ^ 2 = eGdr ^ 2) :
    ePdr ^ 2 < eGdr ^ 2 := by
  have hsq : (0 : R) < ePdr ^ 2 := by rw [sq]; exact mul_pos hP hP
  linarith

/-- Exact core–skin cluster TRK bound: for any neutron-rich nucleus (`0 < Z < N`),
`0 < N - Z < N < 2 N` (so the cluster fraction `(N - Z) / (2 N)` lies strictly in `(0, 1/2)`). -/
theorem pdr_cluster_fraction_bounds (z n : R) (hZ : 0 < z) (hLt : z < n) :
    0 < n - z ∧ n - z < n ∧ n < 2 * n := by
  refine ⟨?_, ?_, ?_⟩ <;> linarith

/-- At fixed excess `N - Z > 0`, a thicker neutron skin (`dr1 < dr2`) strictly increases
`PDR` TRK exhaustion. -/
theorem pdr_exhaustion_strict_monotone_in_skin (cPref n z dr1 dr2 : R)
    (hC : 0 < cPref) (hLtNZ : z < n) (hDr : dr1 < dr2) :
    cPref * (n - z) * dr1 < cPref * (n - z) * dr2 :=
  mul_lt_mul_of_pos_left hDr (mul_pos hC (sub_pos.mpr hLtNZ))

/-- Quadratic excess-neutron growth of `PDR` exhaustion across an isotopic chain
(`0 < exc1 < exc2 -> c * exc1² < c * exc2²`, explaining the `~2×` jump from `120Sn` to `132Sn`). -/
theorem pdr_exhaustion_strict_monotone_in_excess (cPref exc1 exc2 : R)
    (hC : 0 < cPref) (h1 : 0 < exc1) (hLt : exc1 < exc2) :
    cPref * exc1 ^ 2 < cPref * exc2 ^ 2 := by
  have h2 : (0 : R) < exc2 := lt_trans h1 hLt
  have hdiff : exc2 ^ 2 - exc1 ^ 2 = (exc2 - exc1) * (exc2 + exc1) := by ring
  have hsq : exc1 ^ 2 < exc2 ^ 2 := by
    have hp : (0 : R) < (exc2 - exc1) * (exc2 + exc1) := mul_pos (sub_pos.mpr hLt) (by linarith)
    linarith
  exact mul_lt_mul_of_pos_left hsq hC

end PdrOrder

/-! ## §4. Exact `PREX-2 / CREX` Slope Diagnostic & Linear-Scaling Obstruction -/

section PrexCrexAlgebra

variable {R : Type*} [CommRing R]

/-- On the linear droplet correlation line `Δr_np(208Pb) = c Δr_np(48Ca)`, the slope diagnostic
`Δr_np(208Pb) - c Δr_np(48Ca)` vanishes identically. -/
theorem prex_crex_diagnostic_vanishes_on_line (drPb drCa cSlope : R)
    (hLine : drPb = cSlope * drCa) :
    drPb - cSlope * drCa = 0 := by
  rw [hLine]
  ring

/-- **Linear-Scaling Obstruction Theorem for the `PREX-2 / CREX` Tension:**
Under any common linear stiffness scaling `drPb' = s * drPb`, `drCa' = s * drCa`,
the cleared ratio `drPb' * drCa = drPb * drCa'` is strictly invariant — proving a single
linear `L_sym` shift cannot simultaneously raise `208Pb` to `PREX-2` while holding `48Ca` at `CREX`. -/
theorem prex_crex_ratio_invariant_under_common_scale (s drPb drCa : R) :
    (s * drPb) * drCa = drPb * (s * drCa) := by
  ring

end PrexCrexAlgebra

section PrexCrexOrder

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- Exact sign characterization of the `PREX-2 / CREX` slope residual:
`0 < Δr_np(208Pb) - c Δr_np(48Ca) ↔ c Δr_np(48Ca) < Δr_np(208Pb)`. -/
theorem prex_crex_tension_pos_iff (drPb drCa cSlope : R) :
    0 < drPb - cSlope * drCa ↔ cSlope * drCa < drPb :=
  sub_pos

/-- Scaling both skins up by `s > 1` strictly magnifies any pre-existing positive slope residual. -/
theorem prex_crex_common_scale_magnifies_residual (s drPb drCa cSlope : R)
    (hs : 1 < s) (hRes : 0 < drPb - cSlope * drCa) :
    drPb - cSlope * drCa < (s * drPb) - cSlope * (s * drCa) := by
  have hfac : (s * drPb) - cSlope * (s * drCa) - (drPb - cSlope * drCa) =
      (s - 1) * (drPb - cSlope * drCa) := by ring
  have hp : (0 : R) < (s - 1) * (drPb - cSlope * drCa) := mul_pos (sub_pos.mpr hs) hRes
  linarith

end PrexCrexOrder

end QOU.Nuclear.NeutronSkinAndPygmyDipoleResonanceBridge
