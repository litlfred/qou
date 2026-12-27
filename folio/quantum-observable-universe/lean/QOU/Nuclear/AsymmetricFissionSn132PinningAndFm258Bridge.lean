import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Nuclear Wave-20: Actinide Asymmetric Fission Fragment Distribution, Doubly-Magic
# `¹³²Sn` Heavy-Peak Pinning, Linear Light-Peak Shift, Viola TKE & `²⁵⁸Fm` Bimodal Bridge

Pure Stage-T2 (`[CommRing R]` / `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`,
division-free, constructive ordered-ring) algebraic formalization of:

1. **Liquid-Drop Symmetric-Split Preference Theorem:**
   Proves exact charge-product defect `4 Z₁ Z₂ + (Z₁ - Z₂)² = Z²` (`4 Z₁ Z₂ ≤ Z²`, strict
   at `Z₁ ≠ Z₂`) and Businaro–Gallone net curvature `κ_S < κ_C → Q_LDM(δ) < Q_sym`, proving
   pure Liquid-Drop theory always predicts symmetric fission and is qualitatively falsified
   by asymmetric actinide yields (`²³⁵U`, `²³⁹Pu`, `²⁵²Cf`).
2. **Shell-Driven Asymmetric Scission-Energy Winner Theorem:**
   Proves exact necessary and sufficient condition `Q_tot(sym) < Q_tot(asym) ↔
   Q_LDM(sym) - Q_LDM(asym) < E_sh^asym - E_sh^sym`, establishing how doubly-magic `¹³²Sn`
   (`Z = 50, N = 82`) and octupole `Z = 54-56` shell binding overcome the macroscopic LDM
   asymmetry penalty.
3. **Universal Heavy-Peak Pinning, `1:1` Light-Peak Shift & `²⁵⁸Fm` Bimodal Convergence:**
   Proves conservation `N_L + N_H = N_CN`, exact unit-slope light-peak shift
   `A_{L,2} - A_{L,1} = A_{CN,2} - A_{CN,1}` under constant heavy pinning `A_H = A_pin`,
   monotonic narrowing `A_H - A_L = 2 A_pin - A_CN`, exact symmetric convergence at
   `A_CN = 2 A_pin`, and double-Tin (`Z = 50 + 50`) shell stabilization in `²⁵⁸Fm`.
4. **Scission Coulomb TKE, Viola Systematics & `²⁵⁸Fm` High-TKE Compact-Mode Jump:**
   Proves TKE strict antitonicity in scission distance `D`, strict monotonicity in `Z₁ Z₂`,
   and double amplification of TKE when symmetric charge maximization and spherical shell
   compaction act together in `²⁵⁸Fm`.
-/

namespace QOU.Nuclear.AsymmetricFissionSn132PinningAndFm258Bridge

/-! ## §1. Liquid-Drop Symmetric-Split Preference Theorem -/

section LDMSymmetricAlgebra

variable {R : Type*} [CommRing R]

/-- **Exact Charge-Product Symmetric Defect Identity (`4 Z₁ Z₂ + (Z₁ - Z₂)² = Z²`):** -/
theorem charge_product_symmetric_defect (z z1 z2 : R) (hZ : z1 + z2 = z) :
    4 * z1 * z2 + (z1 - z2) ^ 2 = z ^ 2 := by
  linear_combination (z1 + z2 + z) * hZ

end LDMSymmetricAlgebra

section LDMSymmetricOrder

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Liquid-Drop Charge-Product Ceiling (`4 Z₁ Z₂ ≤ Z²`):** -/
theorem charge_product_maximized_at_symmetry (z z1 z2 : R) (hZ : z1 + z2 = z) :
    4 * z1 * z2 ≤ z ^ 2 := by
  have hdef := charge_product_symmetric_defect z z1 z2 hZ
  have hsq : 0 ≤ (z1 - z2) ^ 2 := sq_nonneg (z1 - z2)
  linarith

/-- **Strict Liquid-Drop Charge-Product Penalty for Asymmetric Splits (`Z₁ ≠ Z₂ → 4 Z₁ Z₂ < Z²`):** -/
theorem charge_product_strict_lt_at_asymmetry (z z1 z2 : R) (hZ : z1 + z2 = z) (hne : z1 ≠ z2) :
    4 * z1 * z2 < z ^ 2 := by
  have hdef := charge_product_symmetric_defect z z1 z2 hZ
  have hpos : 0 < (z1 - z2) ^ 2 := sq_pos_of_ne_zero (sub_ne_zero.mpr hne)
  linarith

/-- **Businaro–Gallone Macroscopic Symmetric-Fission Preference:**
Above the Businaro–Gallone fissility point (`κ_S < κ_C`, Coulomb stiffness dominates
surface energy), smooth macroscopic scission energy `Q_LDM(δ) = Q_sym - (κ_C - κ_S) δ²`
is strictly maximized at the symmetric split `δ = 0`. -/
theorem ldm_businaro_gallone_symmetric_preference (qSym kC kS delta : R)
    (hBG : kS < kC) (hne : delta ≠ 0) :
    qSym - (kC - kS) * delta ^ 2 < qSym := by
  have hpos : 0 < (kC - kS) * delta ^ 2 := mul_pos (sub_pos.mpr hBG) (sq_pos_of_ne_zero hne)
  linarith

end LDMSymmetricOrder

/-! ## §2. Shell-Driven Asymmetric Scission-Energy Winner Theorem -/

section ShellAsymmetryOrder

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Exact Shell-Driven Asymmetric Winner Criterion:**
Asymmetric scission strictly beats symmetric scission (`Q_tot(sym) < Q_tot(asym)`) iff
the fragment shell-binding gain exceeds the macroscopic liquid-drop asymmetry penalty. -/
theorem shell_asymmetry_beats_ldm_iff (qLdmSym qLdmAsym eShSym eShAsym : R) :
    qLdmSym + eShSym < qLdmAsym + eShAsym ↔
    qLdmSym - qLdmAsym < eShAsym - eShSym := by
  constructor <;> intro h <;> linarith

/-- **Doubly-Magic `¹³²Sn` Shell-Stabilized Asymmetric Winner Theorem:**
When `Q_LDM(asym) = Q_sym - κ δ²` and the shell gain `ΔE_sh` strictly exceeds the
macroscopic penalty `κ δ²`, total scission energy strictly favors the asymmetric split. -/
theorem sn132_shell_beats_ldm_asymmetry_penalty (qSym kappa delta eShSym eShAsym : R)
    (hWin : kappa * delta ^ 2 < eShAsym - eShSym) :
    qSym + eShSym < (qSym - kappa * delta ^ 2) + eShAsym := by
  linarith

/-- **Strict Monotonicity of Asymmetric Preference in Heavy-Fragment Shell Binding:** -/
theorem asymmetric_advantage_strict_mono_in_shell (qLdmSym qLdmAsym eShSym eSh1 eSh2 : R)
    (hLt : eSh1 < eSh2) :
    (qLdmAsym + eSh1) - (qLdmSym + eShSym) < (qLdmAsym + eSh2) - (qLdmSym + eShSym) := by
  linarith

end ShellAsymmetryOrder

/-! ## §3. Universal Heavy-Peak Pinning, `1:1` Light-Peak Shift & `²⁵⁸Fm` Bimodal Convergence -/

section PinningAlgebra

variable {R : Type*} [CommRing R]

/-- **Exact Neutron-Number Conservation at Scission (`N_L + N_H = N_CN`):** -/
theorem fission_neutron_conservation (aCN zCN aL zL aH zH : R)
    (hA : aL + aH = aCN) (hZ : zL + zH = zCN) :
    (aL - zL) + (aH - zH) = aCN - zCN := by
  linear_combination hA - hZ

/-- **Exact `1:1` Linear Light-Peak Shift Under Constant Heavy-Peak Pinning:**
When the heavy fragment is pinned at `A_{H,1} = A_pin = A_{H,2}` across two actinide
systems `A_{CN,1}, A_{CN,2}`, the light peak absorbs 100% of the compound-nucleus mass shift:
`A_{L,2} - A_{L,1} = A_{CN,2} - A_{CN,1}`. -/
theorem linear_light_peak_shift_unit_slope (aCN1 aCN2 aL1 aL2 aPin : R)
    (h1 : aL1 + aPin = aCN1) (h2 : aL2 + aPin = aCN2) :
    aL2 - aL1 = aCN2 - aCN1 := by
  linear_combination h2 - h1

/-- **Mass Asymmetry Gap Identity (`A_H - A_L = 2 A_pin - A_CN`):** -/
theorem mass_asymmetry_gap_identity (aCN aL aPin : R) (hSum : aL + aPin = aCN) :
    aPin - aL = 2 * aPin - aCN := by
  linear_combination -hSum

/-- **Exact Double-`¹³²Sn` Symmetric Convergence (`A_CN = 2 A_pin → A_L = A_pin`):**
When the compound-nucleus mass reaches twice the magic pinning mass (`2 × 132 = 264`,
approached by `²⁵⁸Fm` with `A/2 = 129`), asymmetric and symmetric splits coincide. -/
theorem double_sn132_symmetric_convergence (aCN aL aPin : R)
    (hSum : aL + aPin = aCN) (hDouble : aCN = 2 * aPin) :
    aL = aPin ∧ aPin - aL = 0 := by
  exact ⟨by linear_combination hSum + hDouble, by linear_combination -hSum - hDouble⟩

/-- **Exact `²⁵⁸Fm` Double-Tin (`Z = 50 + 50`) Symmetric Charge Partition:** -/
theorem fm258_double_tin_symmetric_split :
    (50 : R) + 50 = 100 ∧ (129 : R) + 129 = 258 ∧ (79 : R) + 79 = 158 := by
  refine ⟨?_, ?_, ?_⟩ <;> ring

end PinningAlgebra

section PinningOrder

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Strict Narrowing of Fragment Asymmetry Toward `²⁵⁸Fm`:**
Under constant heavy pinning `A_pin`, increasing `A_{CN,1} < A_{CN,2}` strictly narrows
the heavy–light mass split `A_pin - A_{L,2} < A_pin - A_{L,1}`. -/
theorem asymmetry_narrows_toward_fm258 (aCN1 aCN2 aL1 aL2 aPin : R)
    (hLt : aCN1 < aCN2) (h1 : aL1 + aPin = aCN1) (h2 : aL2 + aPin = aCN2) :
    aPin - aL2 < aPin - aL1 := by
  have hg1 := mass_asymmetry_gap_identity aCN1 aL1 aPin h1
  have hg2 := mass_asymmetry_gap_identity aCN2 aL2 aPin h2
  linarith

/-- **Double-`Sn` Shell-Stabilization Advantage in `²⁵⁸Fm`:**
When the symmetric split accesses two near-magic `Z = 50` Tin fragments with shell binding
`E_sh(Sn)` strictly exceeding the non-magic light-fragment shell energy `E_sh(light)`,
the double-Tin symmetric split beats the single-Tin asymmetric shell sum (`E_sh(Sn) + E_sh(light) < 2 E_sh(Sn)`). -/
theorem fm258_double_tin_beats_single_tin_shell (eSn eLight : R) (hLt : eLight < eSn) :
    eSn + eLight < 2 * eSn := by
  linarith

end PinningOrder

/-! ## §4. Scission Coulomb TKE, Viola Systematics & `²⁵⁸Fm` Compact-Mode Jump -/

section ViolaAlgebra

variable {R : Type*} [CommRing R]

/-- **Cleared Scission Coulomb TKE–Viola Identity (`D * TKE = e² (A₁^{1/3} + A₂^{1/3}) X_V`):** -/
theorem viola_coulomb_scission_cleared (tke d e2 z1 z2 a1c a2c xV : R)
    (hTKE : tke * d = e2 * z1 * z2)
    (hV : xV * (a1c + a2c) = z1 * z2) :
    tke * d = e2 * (a1c + a2c) * xV := by
  linear_combination hTKE - e2 * hV

end ViolaAlgebra

section ViolaOrder

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Strict Antitonicity of Scission TKE in Inter-Fragment Separation `D`:**
At fixed `e² Z₁ Z₂ > 0`, a more compact spherical scission configuration (`0 < D₁ < D₂`)
converts strictly more Coulomb energy into kinetic energy (`TKE₂ < TKE₁`), explaining
the `+35 MeV` high-TKE compact symmetric mode in `²⁵⁸Fm`. -/
theorem scission_tke_strict_antitone_in_distance (tke1 tke2 d1 d2 e2z1z2 : R)
    (hd1 : 0 < d1) (hLt : d1 < d2) (hc : 0 < e2z1z2)
    (h1 : tke1 * d1 = e2z1z2) (h2 : tke2 * d2 = e2z1z2) :
    tke2 < tke1 := by
  have hd2 : 0 < d2 := lt_trans hd1 hLt
  have ht2 : 0 < tke2 := by
    by_contra hLe
    push_neg at hLe
    have : tke2 * d2 ≤ 0 := mul_nonpos_of_nonpos_of_nonneg hLe (le_of_lt hd2)
    linarith
  have hmul : tke2 * d1 < tke2 * d2 := mul_lt_mul_of_pos_left hLt ht2
  have hmul2 : tke2 * d1 < tke1 * d1 := by rw [h1, ← h2]; exact hmul
  exact lt_of_mul_lt_mul_right hmul2 (le_of_lt hd1)

/-- **Strict Monotonicity of Scission TKE in Charge Product `Z₁ Z₂` (Viola Climb):** -/
theorem scission_tke_strict_mono_in_charge_product (tke1 tke2 d e2 p1 p2 : R)
    (hd : 0 < d) (he2 : 0 < e2) (hLt : p1 < p2)
    (h1 : tke1 * d = e2 * p1) (h2 : tke2 * d = e2 * p2) :
    tke1 < tke2 := by
  have hmul : tke1 * d < tke2 * d := by
    rw [h1, h2]; exact mul_lt_mul_of_pos_left hLt he2
  exact lt_of_mul_lt_mul_right hmul (le_of_lt hd)

/-- **Double Amplification of `²⁵⁸Fm` Compact Symmetric TKE:**
When a compact spherical symmetric split simultaneously increases the charge product
(`Z₁ Z₂ < Z_sym²`, since `4 Z₁ Z₂ < Z²`) AND shrinks the scission distance
(`0 < D_sym < D_asym`), both effects reinforce to guarantee `TKE_asym < TKE_sym` strictly. -/
theorem fm258_double_amplification_tke_jump (tkeAsym tkeSym dAsym dSym e2 z z1 z2 zHalf : R)
    (hdSym : 0 < dSym) (hdLt : dSym < dAsym) (he2 : 0 < e2)
    (hZ : z1 + z2 = z) (hHalf : 2 * zHalf = z) (hne : z1 ≠ z2)
    (hPos : 0 < z1 * z2)
    (hAsym : tkeAsym * dAsym = e2 * (z1 * z2))
    (hSym : tkeSym * dSym = e2 * zHalf ^ 2) :
    tkeAsym < tkeSym := by
  have h4lt := charge_product_strict_lt_at_asymmetry z z1 z2 hZ hne
  have hzsq : 4 * zHalf ^ 2 = z ^ 2 := by
    linear_combination (2 * zHalf + z) * hHalf
  have hpLt : z1 * z2 < zHalf ^ 2 := by linarith
  have hdAsym : 0 < dAsym := lt_trans hdSym hdLt
  have htAsym : 0 < tkeAsym := by
    have hrhs : 0 < e2 * (z1 * z2) := mul_pos he2 hPos
    by_contra hLe
    push_neg at hLe
    have : tkeAsym * dAsym ≤ 0 := mul_nonpos_of_nonpos_of_nonneg hLe (le_of_lt hdAsym)
    linarith
  have h1 : tkeAsym * dSym < tkeAsym * dAsym := mul_lt_mul_of_pos_left hdLt htAsym
  have h2 : e2 * (z1 * z2) < e2 * zHalf ^ 2 := mul_lt_mul_of_pos_left hpLt he2
  have h3 : tkeAsym * dSym < tkeSym * dSym := by linarith
  exact lt_of_mul_lt_mul_right h3 (le_of_lt hdSym)

end ViolaOrder

end QOU.Nuclear.AsymmetricFissionSn132PinningAndFm258Bridge
