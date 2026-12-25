/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import Mathlib.Tactic

set_option autoImplicit false

/-!
# Sirlin on-shell ↔ MS-bar bridge for `sin² θ_W`

Purely algebraic, division-free, radical-free (`[CommRing R]`, `0 sorry`, `0` custom axioms,
`0 [Field]`, `0 field_simp`, `0 ℝ`) identities behind the "Sirlin route"
`ŝ²(M_Z) = s²_OS + c²_OS · Δρ̂`.  No empirical number appears in any statement or proof:
every physical quantity is an arbitrary ring element constrained only by its defining relation.

Conventions (all cleared):
* on-shell:   `MW2 = c2 * MZ2`,  `s2 + c2 = 1`                       (`c²_OS = M_W²/M_Z²`)
* MS-bar:     `MW2 = rho * MZ2 * ch2`, `sh2 + ch2 = 1`               (`ρ̂ ≡ M_W²/(M_Z² ĉ²)`)
* `ρ̂ = 1/(1 - Δρ̂)` cleared as `rho * (1 - drho) = 1`
* `κ̂ ≡ ŝ²/s²_OS` cleared as `sh2 = kappa * s2`
* `√2` is a ring element `sq2` with `sq2 ^ 2 = 2`; `π` is a ring element `piR`;
  `G_F = 1/(√2 v²)` cleared as `sq2 * GF * v ^ 2 = 1`.

-- Ref: [sirlin1980] Phys. Rev. D 22 (1980), 971–981
-- Ref: [degrassi-fanchiotti-sirlin1991] Nucl. Phys. B 351 (1991), 49–69
-- Ref: [degrassi-gambino-sirlin1997] Phys. Lett. B 394 (1997) 188–194
-- Ref: [degrassi-gambino-giardino2015] JHEP 05 (2015) 154
-- Ref: [veltman1977] Nucl. Phys. B 123 (1977) 89–99
-/

namespace QOU.StandardModel.SirlinOnShellMSbarBridge

variable {R : Type*} [CommRing R]

/-! ## §1. Exact on-shell ↔ MS-bar relation (only `Δρ̂` is model-dependent) -/

/-- `M_Z² · (ŝ² - (s²_OS + c²_OS Δρ̂)) = 0`: the exact Sirlin bridge, with `M_Z²` left
uncancelled (no division, no non-zero-divisor hypothesis). -/
theorem msbar_sin2_eq_onshell_plus_drho
    (MW2 MZ2 c2 s2 ch2 sh2 rho drho : R)
    (hOS : MW2 = c2 * MZ2) (hs : s2 + c2 = 1)
    (hMS : MW2 = rho * MZ2 * ch2) (hsh : sh2 + ch2 = 1)
    (hrho : rho * (1 - drho) = 1) :
    MZ2 * (sh2 - (s2 + c2 * drho)) = 0 := by
  linear_combination MZ2 * hsh - MZ2 * hs - (1 - drho) * hOS + (1 - drho) * hMS
    + MZ2 * ch2 * hrho

/-- Cancelled form: if `ρ̂ ĉ² = c²_OS` then `ŝ² = s²_OS + c²_OS Δρ̂` exactly. -/
theorem msbar_sin2_cancelled
    (c2 s2 ch2 sh2 rho drho : R)
    (hs : s2 + c2 = 1) (hsh : sh2 + ch2 = 1)
    (hc : rho * ch2 = c2) (hrho : rho * (1 - drho) = 1) :
    sh2 = s2 + c2 * drho := by
  linear_combination hsh - hs - (1 - drho) * hc + ch2 * hrho

/-- `κ̂ - 1 = (c²_OS/s²_OS) Δρ̂`, cleared. -/
theorem kappa_identity
    (c2 s2 sh2 drho kappa : R)
    (hmain : sh2 = s2 + c2 * drho) (hk : sh2 = kappa * s2) :
    s2 * (kappa - 1) = c2 * drho := by
  linear_combination hmain - hk

/-! ## §2. Z-standard ⇔ W-standard (`ŝ² ĉ² M_Z² ρ̂ = ŝ² M_W²`) -/

/-- If `ŝ² ĉ² M_Z² ρ̂ (1 - δ) = A` (Z-standard, `A = π α̂/(√2 G_F)`), then
`ŝ² M_W² (1 - δ) = A` (W-standard).  So the two routes differ only through the
inputs `(M_W, ρ̂, δ, A)`, never through algebra. -/
theorem zstandard_iff_wstandard
    (MW2 MZ2 ch2 sh2 rho dvb A : R)
    (hMS : MW2 = rho * MZ2 * ch2)
    (hZ : sh2 * ch2 * MZ2 * rho * (1 - dvb) = A) :
    sh2 * MW2 * (1 - dvb) = A := by
  linear_combination sh2 * (1 - dvb) * hMS + hZ

/-- `ŝ²` is a root of `x² - x + ŝ²ĉ² = 0`. -/
theorem sin2hat_quadratic (sh2 ch2 P : R)
    (hsh : sh2 + ch2 = 1) (hP : sh2 * ch2 = P) :
    sh2 ^ 2 - sh2 + P = 0 := by
  linear_combination sh2 * hsh - hP

/-! ## §3. Clearing `G_F = 1/(√2 v²)` -/

/-- `A = π α /(√2 G_F)` cleared, with `√2 G_F v² = 1`, gives `A = π α v²`. -/
theorem fermi_clearing (GF v sq2 A piR al : R)
    (hG : sq2 * GF * v ^ 2 = 1) (hA : sq2 * GF * A = piR * al) :
    A = piR * al * v ^ 2 := by
  linear_combination (-A) * hG + v ^ 2 * hA

/-- Veltman top term `Δρ_t = 3 G_F m_t² /(8 √2 π²)` with `G_F = 1/(√2 v²)` is
`16 π² v² Δρ_t = 3 m_t²`. -/
theorem top_drho_clearing (GF v sq2 piR mt drho : R)
    (hsq : sq2 ^ 2 = 2) (hG : sq2 * GF * v ^ 2 = 1)
    (hyp : 8 * sq2 * piR ^ 2 * drho = 3 * GF * mt ^ 2) :
    16 * piR ^ 2 * v ^ 2 * drho = 3 * mt ^ 2 := by
  linear_combination sq2 * v ^ 2 * hyp - 8 * piR ^ 2 * v ^ 2 * drho * hsq + 3 * mt ^ 2 * hG

/-! ## §4. The QOU torus-link ratio as an on-shell angle -/

/-- With `r = M_Z/M_W` cleared as `4 Q₂ r = Q₃ D` (`Q_m = 2 P_m(h)`, `D = [2]_q²`) and
`c²_OS r² = 1`: `s²_OS (Q₃ D)² = (Q₃ D)² - 16 Q₂²`. -/
theorem qou_ratio_onshell_sin2 (c2 s2 Q2 Q3 D r : R)
    (hs : s2 + c2 = 1) (hc : c2 * r ^ 2 = 1) (hr : 4 * Q2 * r = Q3 * D) :
    s2 * (Q3 * D) ^ 2 = (Q3 * D) ^ 2 - 16 * Q2 ^ 2 := by
  linear_combination (Q3 * D) ^ 2 * hs - 16 * Q2 ^ 2 * hc + c2 * (Q3 * D + 4 * Q2 * r) * hr

/-- `(q + q⁻¹) · 2P₂(q - q⁻¹) = q⁵ + q⁻⁵`, with `q⁻¹` an element `qi`, `q qi = 1`. -/
theorem laurent_P2 (q qi : R) (hq : q * qi = 1) :
    (q + qi) * (1 + 3 * (q - qi) ^ 2 + (q - qi) ^ 4) = q ^ 5 + qi ^ 5 := by
  linear_combination (-(q + qi) * (3 * q ^ 2 - 5 * q * qi + 3 * qi ^ 2 + 1)) * hq

/-- `(q + q⁻¹) · 2P₃(q - q⁻¹) = q⁷ + q⁻⁷`. -/
theorem laurent_P3 (q qi : R) (hq : q * qi = 1) :
    (q + qi) * (1 + 6 * (q - qi) ^ 2 + 5 * (q - qi) ^ 4 + (q - qi) ^ 6) = q ^ 7 + qi ^ 7 := by
  linear_combination (-(q + qi) * (5 * q ^ 4 - 14 * q ^ 3 * qi + 19 * q ^ 2 * qi ^ 2 + 6 * q ^ 2
    - 14 * q * qi ^ 3 - 11 * q * qi + 5 * qi ^ 4 + 6 * qi ^ 2 + 1)) * hq

end QOU.StandardModel.SirlinOnShellMSbarBridge
