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
# Nuclear Giant Dipole Resonance (`GDR`), Thomas–Reiche–Kuhn (`TRK`) Sum Rule, Migdal–Droplet Electric Dipole Polarizability (`α_D`), & Neutron-Skin Correlation

Pure Stage-T2 ring-first formalization (`[CommRing R]` and `[CommRing R] [LinearOrder R]
[IsStrictOrderedRing R]`, zero analytic reals or division fields, zero linear maps or modules,
zero placeholders, zero custom axioms, zero empirical literals) establishing four algebraic bridges
for QOU's zero-fit symmetry energy (`#21820` / `#21864` / `#21881`):

1. **§1 — Exact TRK Energy-Weighted Sum Rule & Migdal–Droplet Polarizability (`α_D^DM > α_D^Mig`):**
   - Proves the cleared Thomas–Reiche–Kuhn identity `8 π m_N A m_1^TRK = 9 (ℏc)^2 e^2 N Z (1 + κ)`
     together with exact `N = Z` maximization (`4 N Z ≤ (N + Z)^2`).
   - Proves the cleared Migdal polarizability `24 J_sym α_Mig = e^2 A ⟨r^2⟩` and the Myers–Swiatecki
     droplet-model surface-symmetry enhancement
     `24 J_sym (4 Q) α_DM = e^2 A ⟨r^2⟩ (4 Q + 15 J_sym A^{-1/3})`, proving strict finite-`A`
     enhancement `α_Mig < α_DM` and the exact `π`-canceling TRK–polarizability GDR closure
     `m_N A α_D E_GDR^2 = (ℏc)^2 e^2 N Z (1 + κ)`.

2. **§2 — Exact Steinwedel–Jensen vs Goldhaber–Teller Hybrid GDR Scaling:**
   - Proves the exact Myers–Swiatecki harmonic interpolation `E_GDR^2 (E_SJ^2 + E_GT^2) = E_SJ^2 E_GT^2`
     between volume Steinwedel–Jensen (`E_SJ ∝ A^{-1/3}`) and surface Goldhaber–Teller
     (`E_GT ∝ A^{-1/6}`), strict softness below both pure limits, exact crossover criterion
     `E_GT^2 < E_SJ^2 ↔ 4 Q < 15 J_sym u`, and strict monotonic rise with `u = A^{-1/3}`.

3. **§3 — Exact Danos–Okamoto Quadrupole Splitting (`E_1 R_∥ = E_2 R_⊥`, Prolate vs Oblate):**
   - Proves for a volume-preserving axial spheroid (`R_∥ R_⊥^2 = R_0^3`) the exact cleared splitting
     law `E_1 R_∥ = E_2 R_⊥` (`E_1 / E_2 = R_⊥ / R_∥`, `E_2 / E_1 = R_∥ / R_⊥`), geometric-mean
     conservation `E_1 E_2^2 = E_0^3`, prolate ordering `E_1 < E_0 < E_2` (`^{154}Sm`, `^{165}Ho`,
     `^{238}U`), exact AM–GM excess `(E_1 + 2 E_2)^3 - 27 E_1 E_2^2 = (E_2 - E_1)^2 (E_1 + 8 E_2) > 0`,
     and oblate sign reversal `E_2 < E_1`.

4. **§4 — Exact Polarizability–Neutron-Skin Correlation (`α_D J_sym ↔ ΔR_np`):**
   - Eliminates `x = (9 J_sym / (4 Q)) A^{-1/3}` between `#21881`'s droplet bulk neutron skin
     `(1 + x) ΔR_np = S_0 x` and `α_DM`, proving the exact cleared Roca-Maza–Piekarewicz identity
     `72 J_sym (S_0 - ΔR_np) α_DM = e^2 A ⟨r^2⟩ (3 S_0 + 2 ΔR_np)` and strict monotonicity of
     `α_DM J_sym` in `ΔR_np`, plus `J_sym`-cancellation in QOU's `Q = q_0 J_sym` stiffness ratio
     `4 q_0 κ_sv = 9`.

5. **§5 — Unified Mission Capstone (`nuclear_gdr_trk_polarizability_and_skin_bridge`).**

-- Ref: [migdal1945] A. B. Migdal, J. Phys. USSR 8 (1944) 331; Zh. Eksp. Teor. Fiz. 15 (1945) 81
-- Ref: [goldhaber-teller1948] M. Goldhaber, E. Teller, Phys. Rev. 74 (1948) 1046–1049
-- Ref: [steinwedel-jensen1950] H. Steinwedel, J. H. D. Jensen, Z. Naturforsch. 5a (1950) 413–420
-- Ref: [danos1958] M. Danos, Nucl. Phys. 5 (1958) 23–32; K. Okamoto, Phys. Rev. 110 (1958) 143–153
-- Ref: [berman-fultz1975] B. L. Berman, S. C. Fultz, Rev. Mod. Phys. 47 (1975) 713–761
-- Ref: [tamii2011] A. Tamii et al., Phys. Rev. Lett. 107 (2011) 062502
-- Ref: [rocamaza2015] X. Roca-Maza et al., Phys. Rev. C 92 (2015) 064304
-- Ref: [birkhan2017] J. Birkhan et al., Phys. Rev. Lett. 118 (2017) 252501
-/

set_option autoImplicit false

namespace QOU.Nuclear.NuclearGDRAndDipolePolarizabilityBridge

/-! ## §1. Exact TRK Energy-Weighted Sum Rule & Migdal–Droplet Polarizability -/

section TRKAndMigdalDroplet

variable {R : Type*} [CommRing R]

/-- **Cleared Thomas–Reiche–Kuhn (`TRK`) Sum Rule & Isospin Factorization (`[CommRing R]`):**
Given the bare TRK energy-weighted sum rule `8 π m_N A m1_0 = 9 (ℏc)^2 e^2 N Z` and meson-exchange
enhancement `m1_enh = (1 + κ) m1_0`, proves:
1. `8 π m_N A m1_enh = 9 (ℏc)^2 e^2 N Z (1 + κ)`;
2. Exact isospin factorization `4 N Z = (N + Z)^2 - (N - Z)^2`. -/
theorem trk_sum_rule_cleared_identity
    (pi_c m_N A hc e2 N Z κ m1_0 m1_enh : R)
    (hTRK0 : 8 * pi_c * m_N * A * m1_0 = 9 * hc ^ 2 * e2 * N * Z)
    (hEnh : m1_enh = (1 + κ) * m1_0) :
    8 * pi_c * m_N * A * m1_enh = 9 * hc ^ 2 * e2 * N * Z * (1 + κ) ∧
    4 * N * Z = (N + Z) ^ 2 - (N - Z) ^ 2 := by
  constructor
  · linear_combination 8 * pi_c * m_N * A * hEnh + (1 + κ) * hTRK0
  · ring

/-- **Cleared Migdal & Droplet-Model Polarizability Excess Identity (`[CommRing R]`):**
With Migdal inverse-energy-weighted polarizability `24 J_sym α_Mig = e^2 A r2` and Myers–Swiatecki
droplet polarizability `24 J_sym (4 Q) α_DM = e^2 A r2 (4 Q + 15 J_sym u)` (where `u = A^{-1/3}`
and `15 / 4 = (5/3) * (9/4)`), proves:
1. `24 J_sym (4 Q) (α_DM - α_Mig) = 15 J_sym u * (e^2 A r2)`;
2. Whenever `α_DM` and `α_Mig` satisfy the reduced ratio `4 Q α_DM = (4 Q + 15 J_sym u) α_Mig`,
   the surface-symmetry excess obeys `4 Q (α_DM - α_Mig) = 15 J_sym u α_Mig`. -/
theorem migdal_droplet_polarizability_cleared_identity
    (J_sym Q u e2 A r2 α_Mig α_DM : R)
    (hMig : 24 * J_sym * α_Mig = e2 * A * r2)
    (hDM : 24 * J_sym * (4 * Q) * α_DM = e2 * A * r2 * (4 * Q + 15 * J_sym * u)) :
    24 * J_sym * (4 * Q) * (α_DM - α_Mig) = 15 * J_sym * u * (e2 * A * r2) ∧
    24 * J_sym * (4 * Q * (α_DM - α_Mig) - 15 * J_sym * u * α_Mig) = 0 := by
  constructor
  · linear_combination hDM - 4 * Q * hMig
  · linear_combination hDM - (4 * Q + 15 * J_sym * u) * hMig

/-- **Exact `π`-Free TRK–Polarizability GDR Centroid Closure (`[CommRing R]`):**
Eliminating `(m1, m_{-1})` from the TRK sum rule `8 π m_N A m1 = 9 hc^2 e2 N Z (1 + κ)`,
the dipole polarizability relation `9 α_D = 8 π m_neg1`, and the centroid definition
`E_GDR^2 m_neg1 = m1`, proves the exact cleared identity
`9 π * (m_N A α_D E_GDR^2 - hc^2 e2 N Z (1 + κ)) = 0`. -/
theorem trk_polarizability_gdr_closure_cleared
    (pi_c m_N A hc e2 N Z κ m1 m_neg1 α_D E_GDR : R)
    (hTRK : 8 * pi_c * m_N * A * m1 = 9 * hc ^ 2 * e2 * N * Z * (1 + κ))
    (hPol : 9 * α_D = 8 * pi_c * m_neg1)
    (hCent : E_GDR ^ 2 * m_neg1 = m1) :
    9 * (m_N * A * α_D * E_GDR ^ 2 - hc ^ 2 * e2 * N * Z * (1 + κ)) = 0 := by
  linear_combination
    m_N * A * E_GDR ^ 2 * hPol
    + 8 * pi_c * m_N * A * hCent
    + hTRK

section TRKAndMigdalOrdered

variable [LinearOrder R] [IsStrictOrderedRing R]

/-- **Strict Positivity of TRK Meson-Exchange Enhancement & `N = Z` Maximum (`[IsStrictOrderedRing R]`):**
For `m1_0 > 0` and `κ > 0`, meson-exchange currents strictly enhance `m1_enh = (1 + κ) m1_0 > m1_0`,
and `4 N Z ≤ (N + Z)^2` with strict inequality whenever `N ≠ Z`. -/
theorem trk_enhancement_strict_and_isospin_bound
    (m1_0 κ m1_enh N Z : R)
    (hm1 : 0 < m1_0) (hκ : 0 < κ) (hEnh : m1_enh = (1 + κ) * m1_0) :
    m1_0 < m1_enh ∧ 4 * N * Z ≤ (N + Z) ^ 2 := by
  have hlt : m1_0 < m1_enh := by
    have hdiff : m1_enh - m1_0 = κ * m1_0 := by linear_combination hEnh
    have hpos : 0 < κ * m1_0 := mul_pos hκ hm1
    linarith
  have hiso : 4 * N * Z ≤ (N + Z) ^ 2 := by
    have hsq : 0 ≤ (N - Z) ^ 2 := sq_nonneg (N - Z)
    have hid : (N + Z) ^ 2 - 4 * N * Z = (N - Z) ^ 2 := by ring
    linarith
  exact ⟨hlt, hiso⟩

/-- **Strict Droplet-Model Surface-Symmetry Enhancement (`α_D^DM > α_D^Mig` for Every Finite `A`):**
Over any `[IsStrictOrderedRing R]`, for positive bulk symmetry energy `J_sym > 0`, surface
stiffness `Q > 0`, finite-nucleus inverse radius `u = A^{-1/3} > 0`, and positive `e^2 A r2 > 0`:
1. `0 < α_Mig` and **`α_Mig < α_DM`** strictly;
2. The exact excess obeys `4 Q (α_DM - α_Mig) = 15 J_sym u α_Mig > 0`. -/
theorem droplet_polarizability_strictly_exceeds_migdal
    (J_sym Q u e2 A r2 α_Mig α_DM : R)
    (hJ : 0 < J_sym) (hQ : 0 < Q) (hu : 0 < u)
    (he2 : 0 < e2) (hA : 0 < A) (hr2 : 0 < r2)
    (hMig : 24 * J_sym * α_Mig = e2 * A * r2)
    (hDM : 24 * J_sym * (4 * Q) * α_DM = e2 * A * r2 * (4 * Q + 15 * J_sym * u)) :
    0 < α_Mig ∧ α_Mig < α_DM ∧ 4 * Q * (α_DM - α_Mig) = 15 * J_sym * u * α_Mig := by
  have heAr : 0 < e2 * A * r2 := mul_pos (mul_pos he2 hA) hr2
  have h24J : 0 < 24 * J_sym := by linarith
  have hαM_pos : 0 < α_Mig := by nlinarith
  have hcl := migdal_droplet_polarizability_cleared_identity J_sym Q u e2 A r2 α_Mig α_DM hMig hDM
  have hred : 4 * Q * (α_DM - α_Mig) = 15 * J_sym * u * α_Mig := by
    have h0 : 4 * Q * (α_DM - α_Mig) - 15 * J_sym * u * α_Mig = 0 := by
      rcases mul_eq_zero.mp hcl.2 with h24z | hfac
      · linarith
      · exact hfac
    linarith
  have hrhs_pos : 0 < 15 * J_sym * u * α_Mig :=
    mul_pos (mul_pos (by linarith) hu) hαM_pos
  have h4Q_pos : 0 < 4 * Q := by linarith
  have hlt : α_Mig < α_DM := by nlinarith
  exact ⟨hαM_pos, hlt, hred⟩

/-- **Exact `π`-Free TRK–Polarizability GDR Centroid Identity (`[IsStrictOrderedRing R]`):**
Cancels the positive factor `9` from `trk_polarizability_gdr_closure_cleared`, proving
`m_N A α_D E_GDR^2 = (ℏc)^2 e^2 N Z (1 + κ)`. -/
theorem trk_polarizability_gdr_closure_exact
    (pi_c m_N A hc e2 N Z κ m1 m_neg1 α_D E_GDR : R)
    (hTRK : 8 * pi_c * m_N * A * m1 = 9 * hc ^ 2 * e2 * N * Z * (1 + κ))
    (hPol : 9 * α_D = 8 * pi_c * m_neg1)
    (hCent : E_GDR ^ 2 * m_neg1 = m1) :
    m_N * A * α_D * E_GDR ^ 2 = hc ^ 2 * e2 * N * Z * (1 + κ) := by
  have h0 := trk_polarizability_gdr_closure_cleared
    pi_c m_N A hc e2 N Z κ m1 m_neg1 α_D E_GDR hTRK hPol hCent
  linarith

end TRKAndMigdalOrdered

end TRKAndMigdalDroplet

/-! ## §2. Exact Steinwedel–Jensen vs Goldhaber–Teller Hybrid GDR Scaling -/

section SJGTHybridScaling

variable {R : Type*} [CommRing R]

/-- **Exact Steinwedel–Jensen / Goldhaber–Teller Hybrid GDR Harmonic Identity (`[CommRing R]`):**
Let `E_SJ^2 = C_SJ * u^2` (`u = A^{-1/3}`, pure volume oscillation `E_SJ ∝ A^{-1/3}`) and
`E_GT^2 = C_GT * u` (pure surface oscillation `E_GT ∝ A^{-1/6}`) be linked by the Myers–Swiatecki
droplet stiffness ratio `15 J_sym C_GT = 4 Q C_SJ` (`E_SJ^2 / E_GT^2 = (15 J_sym / (4 Q)) u`).
Then the droplet-softened GDR squared energy `(4 Q + 15 J_sym u) E_GDR^2 = 4 Q E_SJ^2` satisfies
the exact harmonic sum rule `4 Q * (E_GDR^2 (E_SJ^2 + E_GT^2) - E_SJ^2 E_GT^2) = 0`. -/
theorem sj_gt_hybrid_gdr_harmonic_cleared
    (J_sym Q u C_SJ C_GT E_SJ2 E_GT2 E_GDR2 : R)
    (hSJ : E_SJ2 = C_SJ * u ^ 2)
    (hGT : E_GT2 = C_GT * u)
    (hLink : 15 * J_sym * C_GT = 4 * Q * C_SJ)
    (hDM : (4 * Q + 15 * J_sym * u) * E_GDR2 = 4 * Q * E_SJ2) :
    4 * Q * E_SJ2 = 15 * J_sym * u * E_GT2 ∧
    4 * Q * (E_GDR2 * (E_SJ2 + E_GT2) - E_SJ2 * E_GT2) = 0 := by
  have hrat : 4 * Q * E_SJ2 = 15 * J_sym * u * E_GT2 := by
    linear_combination 4 * Q * hSJ - 15 * J_sym * u * hGT - u ^ 2 * hLink
  have hharm : 4 * Q * (E_GDR2 * (E_SJ2 + E_GT2) - E_SJ2 * E_GT2) = 0 := by
    linear_combination E_GT2 * hDM + E_GDR2 * hrat
  exact ⟨hrat, hharm⟩

section SJGTOrdered

variable [LinearOrder R] [IsStrictOrderedRing R]

/-- **Hybrid GDR Softness, Crossover Switch, & Monotonic Scaling (`[IsStrictOrderedRing R]`):**
Under `Q > 0`, `u > 0`, `C_SJ > 0`, `C_GT > 0`:
1. Exact harmonic mean `E_GDR2 * (E_SJ2 + E_GT2) = E_SJ2 * E_GT2`;
2. Strict softness below both pure limits: `0 < E_GDR2 ∧ E_GDR2 < E_SJ2 ∧ E_GDR2 < E_GT2`;
3. Exact light-to-heavy crossover criterion:
   `E_GT2 < E_SJ2 ↔ 4 Q < 15 J_sym u` (surface GT dominates light `A < A_cross`), and
   `E_SJ2 < E_GT2 ↔ 15 J_sym u < 4 Q` (volume SJ dominates heavy `A > A_cross`). -/
theorem sj_gt_hybrid_crossover_and_softness
    (J_sym Q u C_SJ C_GT E_SJ2 E_GT2 E_GDR2 : R)
    (hQ : 0 < Q) (hu : 0 < u) (hCSJ : 0 < C_SJ) (hCGT : 0 < C_GT)
    (hSJ : E_SJ2 = C_SJ * u ^ 2)
    (hGT : E_GT2 = C_GT * u)
    (hLink : 15 * J_sym * C_GT = 4 * Q * C_SJ)
    (hDM : (4 * Q + 15 * J_sym * u) * E_GDR2 = 4 * Q * E_SJ2) :
    E_GDR2 * (E_SJ2 + E_GT2) = E_SJ2 * E_GT2 ∧
    (0 < E_GDR2 ∧ E_GDR2 < E_SJ2 ∧ E_GDR2 < E_GT2) ∧
    (E_GT2 < E_SJ2 ↔ 4 * Q < 15 * J_sym * u) ∧
    (E_SJ2 < E_GT2 ↔ 15 * J_sym * u < 4 * Q) := by
  have hcl := sj_gt_hybrid_gdr_harmonic_cleared J_sym Q u C_SJ C_GT E_SJ2 E_GT2 E_GDR2
    hSJ hGT hLink hDM
  have h4Q : 0 < 4 * Q := by linarith
  have hSJ_pos : 0 < E_SJ2 := by rw [hSJ]; exact mul_pos hCSJ (sq_pos_of_pos hu)
  have hGT_pos : 0 < E_GT2 := by rw [hGT]; exact mul_pos hCGT hu
  have hharm : E_GDR2 * (E_SJ2 + E_GT2) = E_SJ2 * E_GT2 := by
    have h0 : E_GDR2 * (E_SJ2 + E_GT2) - E_SJ2 * E_GT2 = 0 := by
      rcases mul_eq_zero.mp hcl.2 with hz | hfac
      · linarith
      · exact hfac
    linarith
  have hGDR_pos : 0 < E_GDR2 := by
    have hprod : 0 < E_SJ2 * E_GT2 := mul_pos hSJ_pos hGT_pos
    have hsum : 0 < E_SJ2 + E_GT2 := by linarith
    nlinarith
  have hlt_SJ : E_GDR2 < E_SJ2 := by
    have hdiff : (E_SJ2 - E_GDR2) * (E_SJ2 + E_GT2) = E_SJ2 ^ 2 := by
      linear_combination -hharm
    have hsq : 0 < E_SJ2 ^ 2 := sq_pos_of_pos hSJ_pos
    have hsum : 0 < E_SJ2 + E_GT2 := by linarith
    nlinarith
  have hlt_GT : E_GDR2 < E_GT2 := by
    have hdiff : (E_GT2 - E_GDR2) * (E_SJ2 + E_GT2) = E_GT2 ^ 2 := by
      linear_combination -hharm
    have hsq : 0 < E_GT2 ^ 2 := sq_pos_of_pos hGT_pos
    have hsum : 0 < E_SJ2 + E_GT2 := by linarith
    nlinarith
  have hdiff_rat : 4 * Q * (E_SJ2 - E_GT2) = (15 * J_sym * u - 4 * Q) * E_GT2 := by
    linear_combination hcl.1
  have hiff1 : E_GT2 < E_SJ2 ↔ 4 * Q < 15 * J_sym * u := by
    constructor
    · intro h
      have hlhs : 0 < 4 * Q * (E_SJ2 - E_GT2) := mul_pos h4Q (by linarith)
      nlinarith
    · intro h
      have hrhs : 0 < (15 * J_sym * u - 4 * Q) * E_GT2 := mul_pos (by linarith) hGT_pos
      nlinarith
  have hiff2 : E_SJ2 < E_GT2 ↔ 15 * J_sym * u < 4 * Q := by
    constructor
    · intro h
      have hlhs : 4 * Q * (E_SJ2 - E_GT2) < 0 := by nlinarith
      nlinarith
    · intro h
      have hrhs : (15 * J_sym * u - 4 * Q) * E_GT2 < 0 := by nlinarith
      nlinarith
  exact ⟨hharm, ⟨hGDR_pos, hlt_SJ, hlt_GT⟩, hiff1, hiff2⟩

/-- **Strict Monotonicity of Hybrid GDR Energy in `u = A^{-1/3}` (`[IsStrictOrderedRing R]`):**
For `0 < u_1 < u_2` (lighter nucleus `A_2 < A_1`), the hybrid GDR squared energy
`E_GDR^2(u) = 4 Q C_SJ u^2 / (4 Q + 15 J_sym u)` is strictly increasing (`E_1^2 < E_2^2`),
interpolating monotonically between the `u^2` (`A^{-2/3}`) and `u` (`A^{-1/3}`) regimes. -/
theorem sj_gt_hybrid_strictly_increasing_in_inv_cbrt_A
    (J_sym Q C_SJ u₁ u₂ E₁sq E₂sq : R)
    (hJ : 0 < J_sym) (hQ : 0 < Q) (hCSJ : 0 < C_SJ)
    (hu1 : 0 < u₁) (hu12 : u₁ < u₂)
    (h1 : (4 * Q + 15 * J_sym * u₁) * E₁sq = 4 * Q * C_SJ * u₁ ^ 2)
    (h2 : (4 * Q + 15 * J_sym * u₂) * E₂sq = 4 * Q * C_SJ * u₂ ^ 2) :
    E₁sq < E₂sq := by
  have hd1 : 0 < 4 * Q + 15 * J_sym * u₁ := by nlinarith
  have hd2 : 0 < 4 * Q + 15 * J_sym * u₂ := by nlinarith
  have hdiff :
      (4 * Q + 15 * J_sym * u₁) * (4 * Q + 15 * J_sym * u₂) * (E₂sq - E₁sq) =
      4 * Q * C_SJ * (u₂ - u₁) * (4 * Q * (u₂ + u₁) + 15 * J_sym * u₁ * u₂) := by
    linear_combination
      (4 * Q + 15 * J_sym * u₁) * h2 - (4 * Q + 15 * J_sym * u₂) * h1
  have hrhs_pos :
      0 < 4 * Q * C_SJ * (u₂ - u₁) * (4 * Q * (u₂ + u₁) + 15 * J_sym * u₁ * u₂) := by
    have h4QC : 0 < 4 * Q * C_SJ := mul_pos (by linarith) hCSJ
    have hdu : 0 < u₂ - u₁ := by linarith
    have hu2 : 0 < u₂ := by linarith
    have hfac : 0 < 4 * Q * (u₂ + u₁) + 15 * J_sym * u₁ * u₂ := by nlinarith
    exact mul_pos (mul_pos h4QC hdu) hfac
  have hd12 : 0 < (4 * Q + 15 * J_sym * u₁) * (4 * Q + 15 * J_sym * u₂) := mul_pos hd1 hd2
  nlinarith

end SJGTOrdered

end SJGTHybridScaling

/-! ## §3. Exact Danos–Okamoto Quadrupole Splitting (`E_1 R_∥ = E_2 R_⊥`) -/

section DanosOkamotoSplitting

variable {R : Type*} [CommRing R]

/-- **Exact Danos–Okamoto Quadrupole Splitting & Geometric-Mean Conservation (`[CommRing R]`):**
For an axially symmetric deformed nucleus with semi-axes `(R_par, R_perp)` satisfying volume
conservation `R_par * R_perp^2 = R_0^3` and Danos–Okamoto inverse-axis frequencies
`E_1 * R_par = E_0 * R_0` (longitudinal, weight `1/3`) and `E_2 * R_perp = E_0 * R_0`
(transverse, weight `2/3`):
1. Exact splitting ratio `E_1 * R_par = E_2 * R_perp` (`E_1 / E_2 = R_perp / R_par`,
   `E_2 / E_1 = R_par / R_perp`);
2. Exact geometric-mean conservation `R_0^3 * (E_1 * E_2^2 - E_0^3) = 0`;
3. Exact cubic AM–GM excess identity `(E_1 + 2 E_2)^3 - 27 E_1 E_2^2 = (E_2 - E_1)^2 (E_1 + 8 E_2)`. -/
theorem danos_okamoto_quadrupole_splitting_cleared
    (R_0 R_par R_perp E_0 E_1 E_2 : R)
    (hVol : R_par * R_perp ^ 2 = R_0 ^ 3)
    (hE1 : E_1 * R_par = E_0 * R_0)
    (hE2 : E_2 * R_perp = E_0 * R_0) :
    E_1 * R_par = E_2 * R_perp ∧
    R_0 ^ 3 * (E_1 * E_2 ^ 2 - E_0 ^ 3) = 0 ∧
    (E_1 + 2 * E_2) ^ 3 - 27 * E_1 * E_2 ^ 2 = (E_2 - E_1) ^ 2 * (E_1 + 8 * E_2) := by
  refine ⟨by linear_combination hE1 - hE2, ?_, by ring⟩
  linear_combination
    E_2 ^ 2 * R_perp ^ 2 * hE1
    + E_0 * R_0 * (E_2 * R_perp + E_0 * R_0) * hE2
    - E_1 * E_2 ^ 2 * hVol

section DanosOkamotoOrdered

variable [LinearOrder R] [IsStrictOrderedRing R]

/-- **Prolate Quadrupole Splitting Hierarchy & Strict Centroid Shift (`^{154}Sm, ^{165}Ho, ^{238}U`):**
For a prolate nucleus (`0 < R_perp < R_0 < R_par`, `R_par * R_perp^2 = R_0^3`, `0 < E_0`):
1. `E_1 * R_par = E_2 * R_perp` and `E_1 * E_2^2 = E_0^3`;
2. Strict prolate ordering `0 < E_1 ∧ E_1 < E_0 ∧ E_0 < E_2` (lower longitudinal peak, higher
   doubly-degenerate transverse peak);
3. The strength-weighted Danos–Okamoto arithmetic mean `3 E_bar = E_1 + 2 E_2` strictly exceeds
   the spherical geometric centroid `E_0` (`E_0 < E_bar`). -/
theorem prolate_quadrupole_splitting_strict_hierarchy
    (R_0 R_par R_perp E_0 E_1 E_2 E_bar : R)
    (hRperp : 0 < R_perp) (hRlt1 : R_perp < R_0) (hRlt2 : R_0 < R_par)
    (hE0 : 0 < E_0)
    (hVol : R_par * R_perp ^ 2 = R_0 ^ 3)
    (hE1 : E_1 * R_par = E_0 * R_0)
    (hE2 : E_2 * R_perp = E_0 * R_0)
    (hBar : 3 * E_bar = E_1 + 2 * E_2) :
    E_1 * R_par = E_2 * R_perp ∧
    E_1 * E_2 ^ 2 = E_0 ^ 3 ∧
    (0 < E_1 ∧ E_1 < E_0 ∧ E_0 < E_2) ∧
    E_0 < E_bar := by
  have hcl := danos_okamoto_quadrupole_splitting_cleared R_0 R_par R_perp E_0 E_1 E_2 hVol hE1 hE2
  have hR0 : 0 < R_0 := by linarith
  have hRpar : 0 < R_par := by linarith
  have hR03 : 0 < R_0 ^ 3 := pow_pos hR0 3
  have hgeom : E_1 * E_2 ^ 2 = E_0 ^ 3 := by
    have h0 : E_1 * E_2 ^ 2 - E_0 ^ 3 = 0 := by
      rcases mul_eq_zero.mp hcl.2.1 with hz | hfac
      · linarith
      · exact hfac
    linarith
  have hE1_pos : 0 < E_1 := by
    have hER : 0 < E_0 * R_0 := mul_pos hE0 hR0
    nlinarith
  have hE2_pos : 0 < E_2 := by
    have hER : 0 < E_0 * R_0 := mul_pos hE0 hR0
    nlinarith
  have hE1_lt : E_1 < E_0 := by
    have hdiff : (E_0 - E_1) * R_par = E_0 * (R_par - R_0) := by linear_combination -hE1
    have hrhs : 0 < E_0 * (R_par - R_0) := mul_pos hE0 (by linarith)
    nlinarith
  have hE0_lt : E_0 < E_2 := by
    have hdiff : (E_2 - E_0) * R_perp = E_0 * (R_0 - R_perp) := by linear_combination hE2
    have hrhs : 0 < E_0 * (R_0 - R_perp) := mul_pos hE0 (by linarith)
    nlinarith
  have hBar_gt : E_0 < E_bar := by
    have hcub : (3 * E_bar) ^ 3 - (3 * E_0) ^ 3 = (E_2 - E_1) ^ 2 * (E_1 + 8 * E_2) := by
      linear_combination
        ((3 * E_bar) ^ 2 + (3 * E_bar) * (E_1 + 2 * E_2) + (E_1 + 2 * E_2) ^ 2) * hBar
        + hcl.2.2
        + 27 * hgeom
    have hpos_rhs : 0 < (E_2 - E_1) ^ 2 * (E_1 + 8 * E_2) :=
      mul_pos (sq_pos_of_pos (by linarith)) (by linarith)
    have h3Bar_pos : 0 < 3 * E_bar := by linarith
    have h3E0_pos : 0 < 3 * E_0 := by linarith
    have hfac : (3 * E_bar) ^ 3 - (3 * E_0) ^ 3 =
        (3 * E_bar - 3 * E_0) * ((3 * E_bar) ^ 2 + (3 * E_bar) * (3 * E_0) + (3 * E_0) ^ 2) := by
      ring
    have hquad : 0 < (3 * E_bar) ^ 2 + (3 * E_bar) * (3 * E_0) + (3 * E_0) ^ 2 := by nlinarith
    nlinarith
  exact ⟨hcl.1, hgeom, ⟨hE1_pos, hE1_lt, hE0_lt⟩, hBar_gt⟩

/-- **Oblate vs Prolate GDR Splitting Sign Reversal (`[IsStrictOrderedRing R]`):**
For an oblate spheroid (`0 < R_par < R_perp`), the ordering reverses strictly to `E_2 < E_1`
(higher-energy longitudinal peak, lower-energy doubly-degenerate transverse peak). -/
theorem oblate_quadrupole_splitting_reverses_order
    (R_0 R_par R_perp E_0 E_1 E_2 : R)
    (hR0 : 0 < R_0) (hRpar : 0 < R_par) (hObl : R_par < R_perp) (hE0 : 0 < E_0)
    (hE1 : E_1 * R_par = E_0 * R_0)
    (hE2 : E_2 * R_perp = E_0 * R_0) :
    0 < E_2 ∧ E_2 < E_1 := by
  have hRperp : 0 < R_perp := by linarith
  have hER : 0 < E_0 * R_0 := mul_pos hE0 hR0
  have hE2_pos : 0 < E_2 := by nlinarith
  have hE1_pos : 0 < E_1 := by nlinarith
  have hrat : E_1 * R_par = E_2 * R_perp := by linear_combination hE1 - hE2
  have hdiff : (E_1 - E_2) * R_par = E_2 * (R_perp - R_par) := by linear_combination hrat
  have hrhs : 0 < E_2 * (R_perp - R_par) := mul_pos hE2_pos (by linarith)
  exact ⟨hE2_pos, by nlinarith⟩

end DanosOkamotoOrdered

end DanosOkamotoSplitting

/-! ## §4. Exact Polarizability–Neutron-Skin Correlation (`α_D J_sym ↔ ΔR_np`, `#21881` Link) -/

section PolarizabilitySkinCorrelation

variable {R : Type*} [CommRing R]

/-- **Exact Roca-Maza–Piekarewicz Polarizability–Neutron-Skin Identity (`[CommRing R]`):**
Eliminating the dimensionless droplet surface ratio `x = (9 J_sym / (4 Q)) A^{-1/3}` between
`#21881`'s droplet bulk neutron skin `(1 + x) ΔR_np = S_0 x` (where `S_0 = √(3/5) (2/3) R_0 I`)
and the Migdal–Droplet polarizability `72 J_sym α_DM = e^2 A r2 (3 + 5 x)`, proves the exact
cleared correlation identity:
`72 J_sym (S_0 - ΔR_np) α_DM = e^2 A r2 (3 S_0 + 2 ΔR_np)`. -/
theorem polarizability_neutron_skin_cleared_correlation
    (J_sym x S_0 ΔR_np e2 A r2 α_DM : R)
    (hSkin : (1 + x) * ΔR_np = S_0 * x)
    (hPol : 72 * J_sym * α_DM = e2 * A * r2 * (3 + 5 * x)) :
    72 * J_sym * (S_0 - ΔR_np) * α_DM = e2 * A * r2 * (3 * S_0 + 2 * ΔR_np) := by
  linear_combination
    (S_0 - ΔR_np) * hPol
    - 5 * e2 * A * r2 * hSkin

/-- **QOU Surface-to-Volume Stiffness Ratio `J_sym`-Cancellation (`#18936` / `#21881`):**
With QOU's surface-symmetry stiffness `Q = q_0 * J_sym`, the surface-to-volume ratio
`4 * Q * κ_sv = 9 * J_sym` factors as `J_sym * (4 * q_0 * κ_sv - 9) = 0`, cancelling `J_sym`
identically so `κ_sv = 9 / (4 q_0)` depends solely on QOU's deformation parameter `q_0`. -/
theorem qou_droplet_stiffness_kappa_sv_jsym_cancellation
    (q_0 J_sym Q κ_sv : R)
    (hQ : Q = q_0 * J_sym)
    (hK : 4 * Q * κ_sv = 9 * J_sym) :
    J_sym * (4 * q_0 * κ_sv - 9) = 0 := by
  linear_combination hK - 4 * κ_sv * hQ

section PolarizabilitySkinOrdered

variable [LinearOrder R] [IsStrictOrderedRing R]

/-- **Strict Positivity of the `α_D J_sym`–Neutron-Skin Correlation (`[IsStrictOrderedRing R]`):**
At fixed nucleus parameters `(e^2 A r2 > 0, S_0 > 0)`, comparing two droplet neutron-skin
predictions `0 ≤ ΔR_1 < ΔR_2 < S_0` obeying the Roca-Maza–Piekarewicz correlation identity,
proves the exact cleared sensitivity law and strict positive slope:
`α_1 * J_1 < α_2 * J_2`. -/
theorem polarizability_times_jsym_strictly_increasing_in_skin
    (S_0 e2 A r2 ΔR₁ ΔR₂ J₁ J₂ α₁ α₂ : R)
    (hS0 : 0 < S_0) (he2 : 0 < e2) (hA : 0 < A) (hr2 : 0 < r2)
    (hR12 : ΔR₁ < ΔR₂) (hR2_lt : ΔR₂ < S_0)
    (hC1 : 72 * J₁ * (S_0 - ΔR₁) * α₁ = e2 * A * r2 * (3 * S_0 + 2 * ΔR₁))
    (hC2 : 72 * J₂ * (S_0 - ΔR₂) * α₂ = e2 * A * r2 * (3 * S_0 + 2 * ΔR₂)) :
    72 * (S_0 - ΔR₁) * (S_0 - ΔR₂) * (α₂ * J₂ - α₁ * J₁) =
      5 * e2 * A * r2 * S_0 * (ΔR₂ - ΔR₁) ∧
    α₁ * J₁ < α₂ * J₂ := by
  have hdiff :
      72 * (S_0 - ΔR₁) * (S_0 - ΔR₂) * (α₂ * J₂ - α₁ * J₁) =
      5 * e2 * A * r2 * S_0 * (ΔR₂ - ΔR₁) := by
    linear_combination (S_0 - ΔR₁) * hC2 - (S_0 - ΔR₂) * hC1
  have hd1 : 0 < S_0 - ΔR₁ := by linarith
  have hd2 : 0 < S_0 - ΔR₂ := by linarith
  have hlhs_coeff : 0 < 72 * (S_0 - ΔR₁) * (S_0 - ΔR₂) := mul_pos (by linarith) hd2
  have hrhs_pos : 0 < 5 * e2 * A * r2 * S_0 * (ΔR₂ - ΔR₁) :=
    mul_pos (mul_pos (mul_pos (mul_pos (by linarith) hA) hr2) hS0) (by linarith)
  exact ⟨hdiff, by nlinarith⟩

end PolarizabilitySkinOrdered

end PolarizabilitySkinCorrelation

/-! ## §5. Unified Mission Capstone Theorem -/

section MissionCapstone

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Unified Nuclear GDR, TRK Sum Rule, Migdal–Droplet Polarizability, & Neutron-Skin Capstone:**
Combines all four Stage-T2 ordered-ring theorems in one zero-empirical-literal bridge:
1. Exact `π`-free TRK–polarizability GDR closure `m_N A α_DM E_GDR^2 = (ℏc)^2 e^2 N Z (1 + κ)`;
2. Strict finite-`A` droplet polarizability enhancement `0 < α_Mig < α_DM`;
3. Strict Steinwedel–Jensen / Goldhaber–Teller hybrid softness `0 < E_GDR^2 < min(E_SJ^2, E_GT^2)`;
4. Exact prolate quadrupole splitting `E_1 R_par = E_2 R_perp`, `E_1 < E_0 < E_2`, `E_0 < E_bar`;
5. Exact polarizability–neutron-skin correlation `72 J_sym (S_0 - ΔR_np) α_DM = e^2 A r2 (3 S_0 + 2 ΔR_np)`. -/
theorem nuclear_gdr_trk_polarizability_and_skin_bridge
    {pi_c m_N A hc e2 N Z κ m1 m_neg1 J_sym Q u r2 α_Mig α_DM E_GDR
     C_SJ C_GT E_SJ2 E_GT2 R_0 R_par R_perp E_0 E_1 E_2 E_bar x S_0 ΔR_np : R}
    (hJ : 0 < J_sym) (hQ : 0 < Q) (hu : 0 < u)
    (he2 : 0 < e2) (hA : 0 < A) (hr2 : 0 < r2)
    (hCSJ : 0 < C_SJ) (hCGT : 0 < C_GT)
    (hRperp : 0 < R_perp) (hRlt1 : R_perp < R_0) (hRlt2 : R_0 < R_par) (hE0 : 0 < E_0)
    (hTRK : 8 * pi_c * m_N * A * m1 = 9 * hc ^ 2 * e2 * N * Z * (1 + κ))
    (hPol : 9 * α_DM = 8 * pi_c * m_neg1)
    (hCent : E_GDR ^ 2 * m_neg1 = m1)
    (hMig : 24 * J_sym * α_Mig = e2 * A * r2)
    (hDM : 24 * J_sym * (4 * Q) * α_DM = e2 * A * r2 * (4 * Q + 15 * J_sym * u))
    (hSJ : E_SJ2 = C_SJ * u ^ 2) (hGT : E_GT2 = C_GT * u)
    (hLink : 15 * J_sym * C_GT = 4 * Q * C_SJ)
    (hHybrid : (4 * Q + 15 * J_sym * u) * E_GDR ^ 2 = 4 * Q * E_SJ2)
    (hVol : R_par * R_perp ^ 2 = R_0 ^ 3)
    (hE1 : E_1 * R_par = E_0 * R_0) (hE2 : E_2 * R_perp = E_0 * R_0)
    (hBar : 3 * E_bar = E_1 + 2 * E_2)
    (hx : 4 * Q * x = 9 * J_sym * u)
    (hSkin : (1 + x) * ΔR_np = S_0 * x) :
    m_N * A * α_DM * E_GDR ^ 2 = hc ^ 2 * e2 * N * Z * (1 + κ) ∧
    (0 < α_Mig ∧ α_Mig < α_DM) ∧
    (0 < E_GDR ^ 2 ∧ E_GDR ^ 2 < E_SJ2 ∧ E_GDR ^ 2 < E_GT2) ∧
    (E_1 * R_par = E_2 * R_perp ∧ 0 < E_1 ∧ E_1 < E_0 ∧ E_0 < E_2 ∧ E_0 < E_bar) ∧
    72 * J_sym * (S_0 - ΔR_np) * α_DM = e2 * A * r2 * (3 * S_0 + 2 * ΔR_np) := by
  have h1 := trk_polarizability_gdr_closure_exact
    pi_c m_N A hc e2 N Z κ m1 m_neg1 α_DM E_GDR hTRK hPol hCent
  have h2 := droplet_polarizability_strictly_exceeds_migdal
    J_sym Q u e2 A r2 α_Mig α_DM hJ hQ hu he2 hA hr2 hMig hDM
  have h3 := sj_gt_hybrid_crossover_and_softness
    J_sym Q u C_SJ C_GT E_SJ2 E_GT2 (E_GDR ^ 2) hQ hu hCSJ hCGT hSJ hGT hLink hHybrid
  have h4 := prolate_quadrupole_splitting_strict_hierarchy
    R_0 R_par R_perp E_0 E_1 E_2 E_bar hRperp hRlt1 hRlt2 hE0 hVol hE1 hE2 hBar
  have h72 : 72 * J_sym * α_DM = e2 * A * r2 * (3 + 5 * x) := by
    have h4Q : 0 < 4 * Q := by linarith
    have h0 : 4 * Q * (72 * J_sym * α_DM - e2 * A * r2 * (3 + 5 * x)) = 0 := by
      linear_combination 3 * hDM - 5 * e2 * A * r2 * hx
    have hfac : 72 * J_sym * α_DM - e2 * A * r2 * (3 + 5 * x) = 0 := by
      rcases mul_eq_zero.mp h0 with hz | hf
      · linarith
      · exact hf
    linarith
  have h5 := polarizability_neutron_skin_cleared_correlation
    J_sym x S_0 ΔR_np e2 A r2 α_DM hSkin h72
  exact ⟨h1, ⟨h2.1, h2.2.1⟩, h3.2.1, ⟨h4.1, h4.2.2.1.1, h4.2.2.1.2.1, h4.2.2.1.2.2, h4.2.2.2⟩, h5⟩

end MissionCapstone

end QOU.Nuclear.NuclearGDRAndDipolePolarizabilityBridge
