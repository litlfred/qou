/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# Target 5 Heavy-`A` Synthesis: N44 Edge-Share Hinge Reduction, 6-Vertex Shared-Edge

**Status (owner card 2027-01-01, "Move them to comparisons").** Not derived from QOU;
comparison only. The probe this file backs builds its shell table with a Strutinsky smoothing
of order 4 and width 6/5 ħω₀, which QOU does not derive. Under the owner ruling of 2026-12-15
("No standard fix (a Strutinsky order or plateau width, a textbook pairing G) enters a
derivation unless QOU itself drives it") no derivation may cite this module, its probe, its
witness or its audit page. The theorems below are true algebra; any "zero fit" reading of the
numbers they are attached to is withdrawn, and the scorecard shows those numbers as comparisons.

Bitetrahedron Isospin Weight, Hartree–Fock Slater Coulomb Exchange, Pauli-Switch Odd–Odd
Pairing Symmetrization, and Kramers Odd–Even Deduplication

Pure Stage-`T2` `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]` / `ℤ` / `ℕ`
formalization (zero `ℝ`/`ℂ`/`ℚ` imports, zero `[Field]`, zero `field_simp`, zero `Matrix`,
zero `Classical`, zero `noncomputable`, zero `sorry`, zero custom axioms) backing the
85-dps synthesis probe `computations/nuclear/target5_heavy_a_n44_hinge_exchange_synthesis_probe.py`:

1. **N44 Edge-Share Hinge Volume Reduction (§1):**
   Applying the N44 cell-gluing share `s_4 = 1 / [2]_q` (`s_4 * n2 = 1`) uniformly to FCC
   edge-hinges lowers bulk saturation energy by `2 * n2 * Δa_V = 3 * (n2 - 1) * w_hinge > 0`
   for every `q > 0` (`q + q⁻¹ ≥ 2 > 1`) and `w_hinge > 0`.
2. **Exact 6-Vertex Shared-Edge Bitetrahedron Balanced-Isospin Identity (§2):**
   For two balanced `p²n²` tetrahedra glued along a shared FCC edge (6 vertices total, not 8),
   with `p + q = 1` and `u = 4 p q = 1 - I²`, the exact charge-state sum satisfies
   `32 ((2 p q)³ + p² q⁴ + q² p⁴) = u² (2 + 3 u)`, reducing to `5` at `N = Z` (`u = 1`) and
   strictly exceeding the independent-tetrahedron weight `5 u⁴` by `u² (1 - u) (2 + 5 u) ≥ 0`
   for all `0 ≤ u ≤ 1`.
3. **Hartree–Fock Slater Coulomb Exchange & Mirror Doublet Identity (§3):**
   Adding the derived Slater exchange correction `E_C^ex = (c_1 Z - c_4 Z^{4/3}) A^{-1/3}`
   to the direct site-sum `Z (Z - 1) c_1 A^{-1/3}` restores the exact `c_1 Z² - c_4 Z^{4/3}`
   Hartree–Fock Coulomb energy and lowers mirror-doublet Coulomb splits whenever
   `c_4 ((Z + 1)^{4/3} - Z^{4/3}) > c_1`, while preserving exact `0` strong mirror symmetry.
4. **Pauli-Switch (`#21604` PS1) Odd–Odd Residual & Kramers Deduplication (§4):**
   Exact `ee → oo` (`-2 Δ + r`) and `oo → ee` (`+2 Δ - r`) parity symmetrization, odd-`A`
   invariance, and cleared-2 elimination of the bare single-particle Kramers sawtooth.
-/

set_option autoImplicit false

namespace QOU.Nuclear.Target5HeavyAN44HingeExchangeSynthesis

/-! ## §1. N44 Edge-Share Hinge Reduction & Bulk Saturation Shift -/

section N44HingeReduction

variable {R : Type*} [CommRing R]

/-- Cleared-2 bulk FCC saturation energy before N44 edge-share is applied to edge-hinges:
`2 a_V^old = 2 a_rest + 3 w_hinge`. -/
def bulkVolOldCleared2 (a_rest w_hinge : R) : R :=
  2 * a_rest + 3 * w_hinge

/-- Cleared-2 bulk FCC saturation energy with N44 bulk edge-share `s_4 = 1/[2]_q` applied
to edge-hinges: `2 a_V^N44 = 2 a_rest + 3 s_4 w_hinge`. -/
def bulkVolN44Cleared2 (a_rest s4 w_hinge : R) : R :=
  2 * a_rest + 3 * s4 * w_hinge

/-- **Exact cleared-`2 [2]_q` bulk volume energy shift from N44 edge-sharing on hinges:**
When `s_4 * n2 = 1`, `n2 * (2 a_V^old - 2 a_V^N44) = 3 * (n2 - 1) * w_hinge`. -/
theorem n44_hinge_volume_reduction_cleared (a_rest n2 s4 w_hinge : R)
    (hs : s4 * n2 = 1) :
    n2 * (bulkVolOldCleared2 a_rest w_hinge - bulkVolN44Cleared2 a_rest s4 w_hinge) =
      3 * (n2 - 1) * w_hinge := by
  unfold bulkVolOldCleared2 bulkVolN44Cleared2
  linear_combination -3 * w_hinge * hs

/-- **Exact cleared-`[2]_q` quantum integer identity:**
If `q * qi = 1` and `n2 = q + qi`, then `q * (n2 - 2) = (q - 1)^2`. -/
theorem qint2_minus_two_mul_q (q qi n2 : R) (hinv : q * qi = 1) (hn2 : n2 = q + qi) :
    q * (n2 - 2) = (q - 1) ^ 2 := by
  linear_combination q * hn2 + hinv

end N44HingeReduction

section N44HingeOrder

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Strict positivity of `[2]_q - 1` for every real `q > 0`:**
Since `q * (n2 - 2) = (q - 1)^2 ≥ 0` and `q > 0`, we have `n2 ≥ 2 > 1`. -/
theorem qint2_gt_one_of_pos (q qi n2 : R) (hq : 0 < q) (hinv : q * qi = 1) (hn2 : n2 = q + qi) :
    1 < n2 := by
  have hsq : 0 ≤ (q - 1) ^ 2 := sq_nonneg (q - 1)
  have hmul : 0 ≤ q * (n2 - 2) := by
    rw [qint2_minus_two_mul_q q qi n2 hinv hn2]
    exact hsq
  have hge2 : 0 ≤ n2 - 2 := nonneg_of_mul_nonneg_right hmul hq
  linarith

/-- **Strict reduction of bulk volume energy under N44 edge-sharing on hinges:**
For every `q > 0` and `w_hinge > 0`, `n2 * (2 a_V^old - 2 a_V^N44) > 0`, so
`bulkVolN44Cleared2 < bulkVolOldCleared2` strictly. -/
theorem n44_hinge_strictly_reduces_bulk_vol (a_rest q qi n2 s4 w_hinge : R)
    (hq : 0 < q) (hinv : q * qi = 1) (hn2 : n2 = q + qi)
    (hs : s4 * n2 = 1) (hw : 0 < w_hinge) :
    bulkVolN44Cleared2 a_rest s4 w_hinge < bulkVolOldCleared2 a_rest w_hinge := by
  have hn2_gt1 : 1 < n2 := qint2_gt_one_of_pos q qi n2 hq hinv hn2
  have hn2_pos : 0 < n2 := by linarith
  have hrhs_pos : 0 < 3 * (n2 - 1) * w_hinge := by
    have h1 : 0 < n2 - 1 := sub_pos.mpr hn2_gt1
    positivity
  have hprod_pos :
      0 < n2 * (bulkVolOldCleared2 a_rest w_hinge - bulkVolN44Cleared2 a_rest s4 w_hinge) := by
    rw [n44_hinge_volume_reduction_cleared a_rest n2 s4 w_hinge hs]
    exact hrhs_pos
  have hdiff_pos :
      0 < bulkVolOldCleared2 a_rest w_hinge - bulkVolN44Cleared2 a_rest s4 w_hinge :=
    pos_of_mul_pos_right hprod_pos (le_of_lt hn2_pos)
  linarith

end N44HingeOrder

/-! ## §2. Exact 6-Vertex Shared-Edge Bitetrahedron Balanced-Isospin Identity -/

section BitetrahedronIsospin

variable {R : Type*} [CommRing R]

/-- Raw 6-vertex bitetrahedron balanced-isospin probability summed over the three charge
states of the shared edge (`pn`: `(2pq)³`, `pp`: `p² q⁴`, `nn`: `q² p⁴`). -/
def bitetBalancedRaw (p q : R) : R :=
  (2 * p * q) ^ 3 + p ^ 2 * q ^ 4 + q ^ 2 * p ^ 4

/-- Cleared-5 normalized 6-vertex bitetrahedron isospin factor `5 * P(u)/P(1) = u² (2 + 3 u)`. -/
def bitetNormalizedCleared5 (u : R) : R :=
  u ^ 2 * (2 + 3 * u)

/-- **Exact 6-vertex shared-edge bitetrahedron identity (zero denominators):**
Whenever `p + q = 1` and `u = 4 p q`, `32 * bitetBalancedRaw p q = u² (2 + 3 u)`. -/
theorem bitet_balanced_raw_eq (p q u : R) (hpq : p + q = 1) (hu : u = 4 * p * q) :
    32 * bitetBalancedRaw p q = bitetNormalizedCleared5 u := by
  unfold bitetBalancedRaw bitetNormalizedCleared5
  rw [hu]
  linear_combination 32 * p ^ 2 * q ^ 2 * (p + q + 1) * (hpq)

/-- **Exact `N = Z` normalization (`u = 1`):** `bitetNormalizedCleared5 1 = 5`. -/
theorem bitet_normalized_at_symmetric :
    bitetNormalizedCleared5 (1 : R) = 5 := by
  unfold bitetNormalizedCleared5
  ring

/-- **Exact excess over independent 8-vertex pair (`u⁴`):**
`u² (2 + 3 u) - 5 u⁴ = u² (1 - u) (2 + 5 u)`. -/
theorem bitet_minus_independent_u4 (u : R) :
    bitetNormalizedCleared5 u - 5 * u ^ 4 = u ^ 2 * (1 - u) * (2 + 5 * u) := by
  unfold bitetNormalizedCleared5
  ring

/-- **Exact linear isovector slope comparison (cleared `× 5`):**
Writing `u = 1 - y`, `u² (2 + 3 u) = 5 - 13 y + 11 y² - 3 y³` (slope `13/5` vs `4` for `u⁴`). -/
theorem bitet_isovector_expansion (y : R) :
    bitetNormalizedCleared5 (1 - y) = 5 - 13 * y + 11 * y ^ 2 - 3 * y ^ 3 := by
  unfold bitetNormalizedCleared5
  ring

end BitetrahedronIsospin

section BitetrahedronOrder

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Shared-edge correlation strictly enhances bitetrahedron survival:**
For every `0 < u < 1`, the 6-vertex shared-edge balanced probability strictly exceeds the
independent-tetrahedron `u⁴` approximation (`5 u⁴ < u² (2 + 3 u)`). -/
theorem bitet_strictly_gt_independent_u4 (u : R) (hu0 : 0 < u) (hu1 : u < 1) :
    5 * u ^ 4 < bitetNormalizedCleared5 u := by
  have h1 : 0 < 1 - u := sub_pos.mpr hu1
  have h2 : 0 < 2 + 5 * u := by linarith
  have hpos : 0 < u ^ 2 * (1 - u) * (2 + 5 * u) := by positivity
  rw [← bitet_minus_independent_u4 u] at hpos
  linarith

end BitetrahedronOrder

/-! ## §3. Hartree–Fock Slater Coulomb Exchange & Mirror Doublet Identity -/

section SlaterCoulombExchange

variable {R : Type*} [CommRing R]

/-- Direct site-sum Coulomb term `Z (Z - 1) c_1` (at fixed `A^{-1/3}` scale). -/
def coulDirect (c1 z : R) : R :=
  z * (z - 1) * c1

/-- Derived Slater exchange correction `c_1 Z - c_4 Z^{4/3}` (where `z43` represents `Z^{4/3}`). -/
def coulExchangeCorr (c1 c4 z z43 : R) : R :=
  c1 * z - c4 * z43

/-- **Exact Hartree–Fock Coulomb restoration:**
Adding the Slater exchange correction `c_1 Z - c_4 Z^{4/3}` to the direct `Z (Z - 1) c_1`
term yields identically the Hartree–Fock total `c_1 Z² - c_4 Z^{4/3}`. -/
theorem coulomb_direct_plus_exchange_eq_hf (c1 c4 z z43 : R) :
    coulDirect c1 z + coulExchangeCorr c1 c4 z z43 = c1 * z ^ 2 - c4 * z43 := by
  unfold coulDirect coulExchangeCorr
  ring

/-- **Exact mirror-doublet direct Coulomb splitting (`(Z + 1, Z)` vs `(Z, Z + 1)`):**
`coulDirect c1 (Z + 1) - coulDirect c1 Z = 2 Z c1`. -/
theorem mirror_direct_coulomb_split (c1 z : R) :
    coulDirect c1 (z + 1) - coulDirect c1 z = 2 * z * c1 := by
  unfold coulDirect
  ring

/-- **Exact mirror-doublet Hartree–Fock Coulomb splitting with Slater exchange:**
The exchange term shifts the `(Z + 1, Z)` vs `(Z, Z + 1)` mirror Coulomb energy difference
by `c_1 - c_4 (Z_{+}^{4/3} - Z^{4/3})`. -/
theorem mirror_hf_coulomb_split (c1 c4 z z43 z1_43 : R) :
    (coulDirect c1 (z + 1) + coulExchangeCorr c1 c4 (z + 1) z1_43) -
      (coulDirect c1 z + coulExchangeCorr c1 c4 z z43) =
      2 * z * c1 + (c1 - c4 * (z1_43 - z43)) := by
  unfold coulDirect coulExchangeCorr
  ring

/-- **Exact strong mirror invariance:**
If strong binding `b_s(Z, N) = b_s(N, Z)`, then the mirror doublet binding difference
depends solely on the Coulomb difference `E_C(N, Z) - E_C(Z, N)`. -/
theorem mirror_doublet_pure_coulomb_diff (b_s e_c : ℤ → ℤ → R)
    (h_sym : ∀ z n, b_s z n = b_s n z) (z n : ℤ) :
    (b_s z n - e_c z n) - (b_s n z - e_c n z) = e_c n z - e_c z n := by
  rw [h_sym z n]
  ring

end SlaterCoulombExchange

section SlaterCoulombOrder

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Exchange reduction of mirror-doublet Coulomb splits:**
Whenever `c_1 < c_4 (Z_{+}^{4/3} - Z^{4/3})`, Slater exchange strictly reduces the
mirror-doublet Coulomb splitting below the direct `2 Z c_1` value. -/
theorem mirror_exchange_reduces_split (c1 c4 z z43 z1_43 : R)
    (hex : c1 < c4 * (z1_43 - z43)) :
    (coulDirect c1 (z + 1) + coulExchangeCorr c1 c4 (z + 1) z1_43) -
      (coulDirect c1 z + coulExchangeCorr c1 c4 z z43) <
      2 * z * c1 := by
  rw [mirror_hf_coulomb_split]
  linarith

end SlaterCoulombOrder

/-! ## §4. Pauli-Switch (`#21604` PS1) Odd–Odd Residual & Kramers Deduplication -/

section PauliSwitchAndKramers

variable {R : Type*} [CommRing R]

/-- Pauli-switch weighted odd–odd pn residual `r = (2 w - (1 - w) c_1) Δ` (`#21604`). -/
def pauliSwitchResidual (w c1 delta : R) : R :=
  (2 * w - (1 - w) * c1) * delta

/-- Pairing binding shift for even–even (`+Δ`), odd-`A` (`0`), and odd–odd (`-Δ + r`). -/
def pairEvenEven (delta : R) : R := delta
def pairOddOdd (w c1 delta : R) : R := -delta + pauliSwitchResidual w c1 delta

/-- **Exact `ee → oo` isobaric `Q_β⁻` pairing shift under Pauli switch `PS1`:**
`pairOddOdd - pairEvenEven = -2 Δ + r`, raising `Q_β⁻(ee → oo)` by `+r`. -/
theorem pauli_switch_ee_to_oo_shift (w c1 delta : R) :
    pairOddOdd w c1 delta - pairEvenEven delta =
      -2 * delta + pauliSwitchResidual w c1 delta := by
  unfold pairOddOdd pairEvenEven
  ring

/-- **Exact `oo → ee` isobaric `Q_β⁻` pairing shift under Pauli switch `PS1`:**
`pairEvenEven - pairOddOdd = 2 Δ - r`, lowering `Q_β⁻(oo → ee)` by `-r`. -/
theorem pauli_switch_oo_to_ee_shift (w c1 delta : R) :
    pairEvenEven delta - pairOddOdd w c1 delta =
      2 * delta - pauliSwitchResidual w c1 delta := by
  unfold pairOddOdd pairEvenEven
  ring

/-- **Exact antisymmetry of `ee → oo` and `oo → ee` Pauli-switch pairing shifts:** -/
theorem pauli_switch_parity_antisymmetry (w c1 delta : R) :
    (pairOddOdd w c1 delta - pairEvenEven delta) +
      (pairEvenEven delta - pairOddOdd w c1 delta) = 0 := by
  ring

/-- **Exact cleared-2 Kramers odd–even sawtooth elimination:**
For a linear trend `a n + b` plus an alternating Kramers sawtooth `(-1)^n d`, replacing
an odd-`n` value `a (2k + 1) + b - d` by the midpoint of its even neighbors
`g(2k) = a (2k) + b + d` and `g(2k + 2) = a (2k + 2) + b + d` cancels the `-2 d`
sawtooth dip identically while preserving the exact linear slope `a`. -/
theorem kramers_sawtooth_midpoint_dedup_cleared2 (a b d k : R) :
    (a * (2 * k) + b + d) + (a * (2 * k + 2) + b + d) =
      2 * (a * (2 * k + 1) + b + d) := by
  ring

end PauliSwitchAndKramers

end QOU.Nuclear.Target5HeavyAN44HingeExchangeSynthesis
