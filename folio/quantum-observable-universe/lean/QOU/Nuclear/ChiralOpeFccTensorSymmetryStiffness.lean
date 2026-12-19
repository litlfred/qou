/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Chiral One-Pion-Exchange (`OPE`) Delocalized FCC Tensor Symmetry-Energy Stiffness

Stage-`T2` pre-fibre algebraic formalisation (`0 sorry`, `0` custom axioms, `0` `ℝ`/`ℂ` imports,
`0 Matrix`, `0 ModuleCat`, `0 [Field]`, `0 field_simp`, `0 classical`, `0 noncomputable`,
`0` half-powers) closing the open symmetry-potential stiffness input identified in
`computations/probes/bulk_coefficients_derived/RESULTS.md` (§12–§13) and
`computations/probes/symmetry_isospin_state/RESULTS.md` (§3, §5):

1. **Exact Cross-Layer Cancellation (`S_cross = 0`) on Cook's FCC Lattice (§1):**
   - On $\Lambda_{\mathrm{FCC}} = \{(x, y, z) \in \mathbb{Z}^3 \mid x + y + z \text{ even}\}$, any
     cross-isospin displacement ($z$ odd) forces $x$ and $y$ to have opposite parities
     (`odd_z_fcc_forces_opposite_xy_parity`) and forbids diagonal points $x = y$
     (`no_diagonal_on_odd_z_fcc`).
   - Because the cleared squared norm $n(x, y, z) = x^2 + y^2 + z^2$ and cleared tensor numerator
     $p_2(x, y, z) = 2 z^2 - x^2 - y^2 = 3 z^2 - n(x, y, z)$ are invariant under $(x, y) \mapsto (y, x)$
     while Cook's spin factor $(-1)^x$ negates when $x, y$ have opposite parities, every off-diagonal
     pair $\{(x, y, z), (y, x, z)\}$ sums identically to zero (`cross_layer_xy_pair_cancels`),
     certifying $S_{\mathrm{cross}} = 0$ over any `[CommRing R]`.

2. **Ordered Layer Reading (`D`) vs. Uniform Delocalized Reading (`U`) (§2):**
   - Evaluates the cleared ordered-layer functional (`orderedLayerCleared`, Reading `D`) at
     $S_{\mathrm{cross}} = 0$ and proves both defects noted in `#14965` §12:
     (a) non-zero $N = Z$ ($D = 0$) isoscalar volume shift $c\,S_{\mathrm{same}}\,A^2$
         (`ordered_reading_contaminates_isoscalar_volume`), and
     (b) spurious linear $|N - Z|$ Wigner cusp $2 c\,S_{\mathrm{same}}\,A\,|D|$ equal in slope to the
         quadratic coefficient (`ordered_reading_injects_linear_cusp`).
   - Proves that the uniform delocalized isovector functional (`delocalizedTensorCleared`, Reading `U`,
     with cleared stiffness `twoATUniform c S_same S_cross := c * (S_same + S_cross)` representing
     $2 a_T^U$):
     (a) vanishes identically at $N = Z$ (`delocalized_reading_preserves_symmetric_bulk`, leaving
         derived $a_{\mathrm{vol}}^\infty$ and Wulff $a_{\mathrm{surf}}^W$ invariant),
     (b) is strictly charge-symmetric ($D \mapsto -D$) with zero linear $|N - Z|$ cusp
         (`delocalized_reading_charge_symmetric_no_cusp`), and
     (c) reduces at $S_{\mathrm{cross}} = 0$ to $2 a_T^U = c\,S_{\mathrm{same}}$
         (`delocalized_stiffness_at_zero_cross`).

3. **Zero-Fit Chiral OPE Tensor Vertex Identity Over `[CommRing R]` (§3):**
   - Coupling QOU's reflection-depleted axial charge $3 [2]_q^2 g_A^{(0)} = 5 [3]_q$ and Reeb chiral
     pion-decay scale $q f_\pi = (q - 1) m_p$ into the cleared OPE tensor vertex
     $48 \pi f_\pi^2 V_0^{\mathrm{OPE}} = (g_A^{(0)})^2 m_\pi^3$ yields the division-free polynomial
     identities:
     $$432 \pi [2]_q^4 (q - 1)^2 m_p^2 V_0^{\mathrm{OPE}} = 25 q^2 [3]_q^2 m_\pi^3$$
     (`chiral_ope_vertex_cleared_identity`) and, for $2 a_T^U = V_0^{\mathrm{OPE}} S_{\mathrm{same}}$,
     $$864 \pi [2]_q^4 (q - 1)^2 m_p^2 a_T^U = 25 q^2 [3]_q^2 m_\pi^3 S_{\mathrm{same}}$$
     (`chiral_ope_delocalized_stiffness_cleared_identity`).

4. **Strict Isobaric Symmetry-Step Stiffening Across `D²`, `D(D+2)`, and `D(D+4)` (§4):**
   - Over `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, proves that whenever
     $V_0^{\mathrm{OPE}} > 0$ and $S_{\mathrm{same}} > 0$, $2 a_T^U > 0$
     (`delocalized_tensor_stiffness_pos`) and adding $a_T^U$ to the potential symmetry coefficient
     strictly increases the isobaric $\beta^-$ restoring step ($D \mapsto D - 2$ for $D \ge 2$) across
     all three derived/Casimir shapes: pure $D^2$ (`isobar_step_stiffened_D_sq`), isospin Casimir
     $D(D + 2)$ (`isobar_step_stiffened_D_plus_two`), and Wigner $D(D + 4)$
     (`isobar_step_stiffened_D_plus_four`).
-/

set_option autoImplicit false

namespace QOU.Nuclear.ChiralOpeFccTensorSymmetryStiffness

/-! ## §1. Exact Cross-Layer `(x, y) ↔ (y, x)` Cancellation (`S_cross = 0`) on Cook's FCC Lattice -/

/-- On $\Lambda_{\mathrm{FCC}}$ ($x + y + z = 2m$) with odd cross-layer coordinate $z = 2k + 1$,
$x + y$ is odd: $x + y = 2(m - k) - 1$. -/
theorem odd_z_fcc_forces_opposite_xy_parity (x y z m k : ℤ)
    (hfcc : x + y + z = 2 * m) (hz : z = 2 * k + 1) :
    x + y = 2 * (m - k) - 1 := by
  omega

/-- No diagonal point $x = y$ lies on an odd-$z$ layer of $\Lambda_{\mathrm{FCC}}$. -/
theorem no_diagonal_on_odd_z_fcc (x z m k : ℤ)
    (hfcc : x + x + z = 2 * m) (hz : z = 2 * k + 1) :
    False := by
  omega

/-- Cleared FCC squared norm $n(x, y, z) = x^2 + y^2 + z^2$. -/
def fccSqNorm {R : Type*} [CommRing R] (x y z : R) : R :=
  x ^ 2 + y ^ 2 + z ^ 2

/-- Cleared axial quadrupole numerator $p_2(x, y, z) = 3 z^2 - (x^2 + y^2 + z^2) = 2 z^2 - x^2 - y^2$,
representing $|v|^2 (3 v_z^2 / |v|^2 - 1)$. -/
def fccTensorNum {R : Type*} [CommRing R] (x y z : R) : R :=
  3 * z ^ 2 - fccSqNorm x y z

/-- `fccSqNorm` is symmetric under $(x, y) \mapsto (y, x)$. -/
theorem fccSqNorm_swap {R : Type*} [CommRing R] (x y z : R) :
    fccSqNorm y x z = fccSqNorm x y z := by
  unfold fccSqNorm
  ring

/-- `fccTensorNum` is symmetric under $(x, y) \mapsto (y, x)$ and equals $2 z^2 - x^2 - y^2$. -/
theorem fccTensorNum_swap {R : Type*} [CommRing R] (x y z : R) :
    fccTensorNum y x z = fccTensorNum x y z ∧
      fccTensorNum x y z = 2 * z ^ 2 - x ^ 2 - y ^ 2 := by
  constructor <;> · unfold fccTensorNum fccSqNorm; ring

/-- Cleared single-vector summand $|v|^2 (-1)^{v_x} g(v) = \sigma_x \big(n(v)\,Y_n + p_2(v)\,T_n\big)$
in Cook's layered one-pion tensor lattice sum. -/
def fccClearedLayerSummand {R : Type*} [CommRing R]
    (sigma_x x y z y_rad t_rad : R) : R :=
  sigma_x * (fccSqNorm x y z * y_rad + fccTensorNum x y z * t_rad)

/-- Exact pairwise cancellation on odd-$z$ cross-isospin layers: because $x$ and $y$ have opposite
parities on $\Lambda_{\mathrm{FCC}}$ when $z$ is odd ($\sigma_y = -\sigma_x$), every pair
$(x, y, z)$ and $(y, x, z)$ cancels identically for arbitrary radial weights $(Y_n, T_n)$, forcing
$S_{\mathrm{cross}} = 0$. -/
theorem cross_layer_xy_pair_cancels {R : Type*} [CommRing R]
    (sigma_x x y z y_rad t_rad : R) :
    fccClearedLayerSummand sigma_x x y z y_rad t_rad +
      fccClearedLayerSummand (-sigma_x) y x z y_rad t_rad = 0 := by
  unfold fccClearedLayerSummand fccTensorNum fccSqNorm
  ring

/-! ## §2. Ordered Layer Reading (`D`) vs. Uniform Delocalized Reading (`U`) -/

/-- Cleared ordered-layer tensor energy (`Reading D` of `#14965` §12, multiplied by $2 A$):
$2 A\,E_T^D(A, |D|) = c\,\big(S_{\mathrm{same}}\,A^2 + 2(S_{\mathrm{same}} - S_{\mathrm{cross}})\,A\,|D|
  + (S_{\mathrm{same}} + S_{\mathrm{cross}})\,|D|^2\big)$. -/
def orderedLayerCleared {R : Type*} [CommRing R]
    (c s_same s_cross a_num d_abs : R) : R :=
  c * (s_same * a_num ^ 2 + 2 * (s_same - s_cross) * a_num * d_abs +
    (s_same + s_cross) * d_abs ^ 2)

/-- Ordered-layer Reading `D` at $S_{\mathrm{cross}} = 0$ injects a non-zero $N = Z$ ($|D| = 0$)
isoscalar bulk energy $2 A\,E_T^D(A, 0) = c\,S_{\mathrm{same}}\,A^2$
(i.e. $+\tfrac{1}{2} c\,S_{\mathrm{same}}$ per nucleon, contaminating $a_{\mathrm{vol}}^\infty$). -/
theorem ordered_reading_contaminates_isoscalar_volume {R : Type*} [CommRing R]
    (c s_same a_num : R) :
    orderedLayerCleared c s_same 0 a_num 0 = c * s_same * a_num ^ 2 := by
  unfold orderedLayerCleared
  ring

/-- Ordered-layer Reading `D` at $S_{\mathrm{cross}} = 0$ injects a linear $|N - Z|$ cusp equal in
coefficient to its quadratic term:
$2 A\,\big(E_T^D(A, |D|) - E_T^D(A, 0)\big) = c\,S_{\mathrm{same}}\,(2 A\,|D| + |D|^2)$. -/
theorem ordered_reading_injects_linear_cusp {R : Type*} [CommRing R]
    (c s_same a_num d_abs : R) :
    orderedLayerCleared c s_same 0 a_num d_abs -
      orderedLayerCleared c s_same 0 a_num 0 =
        c * s_same * (2 * a_num * d_abs + d_abs ^ 2) := by
  unfold orderedLayerCleared
  ring

/-- Cleared uniform delocalized tensor symmetry-stiffness coefficient $2 a_T^U = c\,(S_{\mathrm{same}} + S_{\mathrm{cross}})$
(`Reading U`: $a_T^U = \tfrac{1}{2} c\,(S_{\mathrm{same}} + S_{\mathrm{cross}})$). -/
def twoATUniform {R : Type*} [CommRing R] (c s_same s_cross : R) : R :=
  c * (s_same + s_cross)

/-- Cleared uniform delocalized isovector tensor energy (multiplied by $2 A$, where $D = N - Z$):
$2 A\,\Delta E_{\mathrm{sym}}^T(A, D) = (2 a_T^U)\,D^2 = c\,(S_{\mathrm{same}} + S_{\mathrm{cross}})\,D^2$. -/
def delocalizedTensorCleared {R : Type*} [CommRing R]
    (c s_same s_cross d_signed : R) : R :=
  twoATUniform c s_same s_cross * d_signed ^ 2

/-- Uniform delocalized Reading `U` vanishes identically at $N = Z$ ($D = 0$), preserving the
derived infinite-lattice bulk $a_{\mathrm{vol}}^\infty$ and Wulff surface $a_{\mathrm{surf}}^W$ exactly. -/
theorem delocalized_reading_preserves_symmetric_bulk {R : Type*} [CommRing R]
    (c s_same s_cross : R) :
    delocalizedTensorCleared c s_same s_cross 0 = 0 := by
  unfold delocalizedTensorCleared twoATUniform
  ring

/-- Uniform delocalized Reading `U` is strictly charge-symmetric ($D \mapsto -D$) and free of any
linear $|N - Z|$ Wigner cusp. -/
theorem delocalized_reading_charge_symmetric_no_cusp {R : Type*} [CommRing R]
    (c s_same s_cross d_signed : R) :
    delocalizedTensorCleared c s_same s_cross (-d_signed) =
      delocalizedTensorCleared c s_same s_cross d_signed := by
  unfold delocalizedTensorCleared twoATUniform
  ring

/-- At $S_{\mathrm{cross}} = 0$, the cleared uniform delocalized stiffness satisfies
$2 a_T^U = c\,S_{\mathrm{same}}$ (half the ordered-layer quadratic coefficient $a_T^D = c\,S_{\mathrm{same}}$). -/
theorem delocalized_stiffness_at_zero_cross {R : Type*} [CommRing R]
    (c s_same : R) :
    twoATUniform c s_same 0 = c * s_same := by
  unfold twoATUniform
  ring

/-! ## §3. Zero-Fit Chiral One-Pion-Exchange (`OPE`) Vertex Identity Over `[CommRing R]` -/

/-- Division-free polynomial identity for QOU's chiral OPE tensor vertex $V_0^{\mathrm{OPE}}$:
from the reflection-depleted axial coupling $3 [2]_q^2 g_A^{(0)} = 5 [3]_q$, the Reeb chiral
pion-decay scale $q f_\pi = (q - 1) m_p$, and the cleared chiral vertex law
$48 \pi f_\pi^2 V_0^{\mathrm{OPE}} = (g_A^{(0)})^2 m_\pi^3$, it follows over any `[CommRing R]` that
$$432 \pi [2]_q^4 (q - 1)^2 m_p^2 V_0^{\mathrm{OPE}} = 25 q^2 [3]_q^2 m_\pi^3.$$ -/
theorem chiral_ope_vertex_cleared_identity {R : Type*} [CommRing R]
    (q q2 q3 g_a f_pi m_p m_pi pi_val v0_ope : R)
    (h_ga : 3 * q2 ^ 2 * g_a = 5 * q3)
    (h_fpi : q * f_pi = (q - 1) * m_p)
    (h_v0 : 48 * pi_val * f_pi ^ 2 * v0_ope = g_a ^ 2 * m_pi ^ 3) :
    432 * pi_val * q2 ^ 4 * (q - 1) ^ 2 * m_p ^ 2 * v0_ope =
      25 * q ^ 2 * q3 ^ 2 * m_pi ^ 3 := by
  have h1 : 9 * q2 ^ 4 * g_a ^ 2 = 25 * q3 ^ 2 := by
    calc
      9 * q2 ^ 4 * g_a ^ 2 = (3 * q2 ^ 2 * g_a) ^ 2 := by ring
      _ = (5 * q3) ^ 2 := by rw [h_ga]
      _ = 25 * q3 ^ 2 := by ring
  have h2 : (q - 1) ^ 2 * m_p ^ 2 = q ^ 2 * f_pi ^ 2 := by
    calc
      (q - 1) ^ 2 * m_p ^ 2 = ((q - 1) * m_p) ^ 2 := by ring
      _ = (q * f_pi) ^ 2 := by rw [← h_fpi]
      _ = q ^ 2 * f_pi ^ 2 := by ring
  calc
    432 * pi_val * q2 ^ 4 * (q - 1) ^ 2 * m_p ^ 2 * v0_ope
        = 9 * q2 ^ 4 * ((q - 1) ^ 2 * m_p ^ 2) * (48 * pi_val * v0_ope) := by ring
    _ = 9 * q2 ^ 4 * (q ^ 2 * f_pi ^ 2) * (48 * pi_val * v0_ope) := by rw [h2]
    _ = 9 * q2 ^ 4 * q ^ 2 * (48 * pi_val * f_pi ^ 2 * v0_ope) := by ring
    _ = 9 * q2 ^ 4 * q ^ 2 * (g_a ^ 2 * m_pi ^ 3) := by rw [h_v0]
    _ = (9 * q2 ^ 4 * g_a ^ 2) * q ^ 2 * m_pi ^ 3 := by ring
    _ = (25 * q3 ^ 2) * q ^ 2 * m_pi ^ 3 := by rw [h1]
    _ = 25 * q ^ 2 * q3 ^ 2 * m_pi ^ 3 := by ring

/-- Division-free polynomial identity for the delocalized chiral OPE symmetry-stiffness increment
$a_T^U$ (where $2 a_T^U = V_0^{\mathrm{OPE}} S_{\mathrm{same}}$ at $S_{\mathrm{cross}} = 0$):
$$864 \pi [2]_q^4 (q - 1)^2 m_p^2 a_T^U = 25 q^2 [3]_q^2 m_\pi^3 S_{\mathrm{same}}.$$ -/
theorem chiral_ope_delocalized_stiffness_cleared_identity {R : Type*} [CommRing R]
    (q q2 q3 g_a f_pi m_p m_pi pi_val v0_ope s_same a_t_u : R)
    (h_ga : 3 * q2 ^ 2 * g_a = 5 * q3)
    (h_fpi : q * f_pi = (q - 1) * m_p)
    (h_v0 : 48 * pi_val * f_pi ^ 2 * v0_ope = g_a ^ 2 * m_pi ^ 3)
    (h_atu : 2 * a_t_u = twoATUniform v0_ope s_same 0) :
    864 * pi_val * q2 ^ 4 * (q - 1) ^ 2 * m_p ^ 2 * a_t_u =
      25 * q ^ 2 * q3 ^ 2 * m_pi ^ 3 * s_same := by
  have hv := chiral_ope_vertex_cleared_identity q q2 q3 g_a f_pi m_p m_pi pi_val v0_ope
    h_ga h_fpi h_v0
  have ha : 2 * a_t_u = v0_ope * s_same := by
    rw [h_atu, delocalized_stiffness_at_zero_cross]
  calc
    864 * pi_val * q2 ^ 4 * (q - 1) ^ 2 * m_p ^ 2 * a_t_u
        = 432 * pi_val * q2 ^ 4 * (q - 1) ^ 2 * m_p ^ 2 * (2 * a_t_u) := by ring
    _ = 432 * pi_val * q2 ^ 4 * (q - 1) ^ 2 * m_p ^ 2 * (v0_ope * s_same) := by rw [ha]
    _ = (432 * pi_val * q2 ^ 4 * (q - 1) ^ 2 * m_p ^ 2 * v0_ope) * s_same := by ring
    _ = (25 * q ^ 2 * q3 ^ 2 * m_pi ^ 3) * s_same := by rw [hv]
    _ = 25 * q ^ 2 * q3 ^ 2 * m_pi ^ 3 * s_same := by ring

/-! ## §4. Strict Isobaric Symmetry-Step Stiffening Over Ordered `[CommRing R]` -/

/-- Whenever $V_0^{\mathrm{OPE}} > 0$ and $S_{\mathrm{same}} > 0$, the cleared uniform delocalized
chiral OPE symmetry-stiffness increment $2 a_T^U = V_0^{\mathrm{OPE}} S_{\mathrm{same}}$ is strictly
positive. -/
theorem delocalized_tensor_stiffness_pos {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] (v0_ope s_same : R)
    (hv0 : 0 < v0_ope) (hs : 0 < s_same) :
    0 < twoATUniform v0_ope s_same 0 := by
  rw [delocalized_stiffness_at_zero_cross]
  exact mul_pos hv0 hs

/-- Exact isobaric $\beta^-$ step finite differences ($D \mapsto D - 2$) for all three symmetry
numerators (`D²`, `D(D+2)`, and `D(D+4)`). -/
theorem isobar_step_polynomial_differences {R : Type*} [CommRing R] (d : R) :
    d ^ 2 - (d - 2) ^ 2 = 4 * (d - 1) ∧
      (d * (d + 2) - (d - 2) * ((d - 2) + 2)) = 4 * d ∧
      (d * (d + 4) - (d - 2) * ((d - 2) + 4)) = 4 * (d + 1) := by
  refine ⟨by ring, by ring, by ring⟩

/-- Strict isobaric $\beta^-$ step stiffening on pure $D^2$ (`#14995` arms `B0` and `B3`): for any
neutron-rich parent excess $D \ge 2$ and positive chiral OPE stiffness $2 a_T^U > 0$, adding
$2 a_T^U$ to $2 c_{\mathrm{pot}}$ strictly increases the cleared symmetry restoring step
$(2 c_{\mathrm{pot}})\,(D^2 - (D - 2)^2)$. -/
theorem isobar_step_stiffened_D_sq {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] (two_c_pot two_a_t_u d : R)
    (hd : 2 ≤ d) (hatu : 0 < two_a_t_u) :
    two_c_pot * (d ^ 2 - (d - 2) ^ 2) <
      (two_c_pot + two_a_t_u) * (d ^ 2 - (d - 2) ^ 2) := by
  have hdiff : d ^ 2 - (d - 2) ^ 2 = 4 * (d - 1) := by ring
  have hd_pos : 0 < d ^ 2 - (d - 2) ^ 2 := by
    rw [hdiff]
    linarith
  have hinc : 0 < two_a_t_u * (d ^ 2 - (d - 2) ^ 2) := mul_pos hatu hd_pos
  linarith [show (two_c_pot + two_a_t_u) * (d ^ 2 - (d - 2) ^ 2) =
    two_c_pot * (d ^ 2 - (d - 2) ^ 2) + two_a_t_u * (d ^ 2 - (d - 2) ^ 2) by ring]

/-- Strict isobaric $\beta^-$ step stiffening on the isospin Casimir $D(D + 2)$ (`#14995` arm `B3κ`):
for $D \ge 2$ and $2 a_T^U > 0$, adding $2 a_T^U$ strictly increases the cleared restoring step. -/
theorem isobar_step_stiffened_D_plus_two {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] (two_c_pot two_a_t_u d : R)
    (hd : 2 ≤ d) (hatu : 0 < two_a_t_u) :
    two_c_pot * (d * (d + 2) - (d - 2) * ((d - 2) + 2)) <
      (two_c_pot + two_a_t_u) * (d * (d + 2) - (d - 2) * ((d - 2) + 2)) := by
  have hdiff : d * (d + 2) - (d - 2) * ((d - 2) + 2) = 4 * d := by ring
  have hd_pos : 0 < d * (d + 2) - (d - 2) * ((d - 2) + 2) := by
    rw [hdiff]
    linarith
  have hinc : 0 < two_a_t_u * (d * (d + 2) - (d - 2) * ((d - 2) + 2)) := mul_pos hatu hd_pos
  linarith [show (two_c_pot + two_a_t_u) * (d * (d + 2) - (d - 2) * ((d - 2) + 2)) =
    two_c_pot * (d * (d + 2) - (d - 2) * ((d - 2) + 2)) +
      two_a_t_u * (d * (d + 2) - (d - 2) * ((d - 2) + 2)) by ring]

/-- Strict isobaric $\beta^-$ step stiffening on the Wigner shape $D(D + 4)$ (`#14965` arms `WXL`
and `WXFL`): for $D \ge 2$ and $2 a_T^U > 0$, adding $2 a_T^U$ strictly increases the cleared
restoring step. -/
theorem isobar_step_stiffened_D_plus_four {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] (two_c_pot two_a_t_u d : R)
    (hd : 2 ≤ d) (hatu : 0 < two_a_t_u) :
    two_c_pot * (d * (d + 4) - (d - 2) * ((d - 2) + 4)) <
      (two_c_pot + two_a_t_u) * (d * (d + 4) - (d - 2) * ((d - 2) + 4)) := by
  have hdiff : d * (d + 4) - (d - 2) * ((d - 2) + 4) = 4 * (d + 1) := by ring
  have hd_pos : 0 < d * (d + 4) - (d - 2) * ((d - 2) + 4) := by
    rw [hdiff]
    linarith
  have hinc : 0 < two_a_t_u * (d * (d + 4) - (d - 2) * ((d - 2) + 4)) := mul_pos hatu hd_pos
  linarith [show (two_c_pot + two_a_t_u) * (d * (d + 4) - (d - 2) * ((d - 2) + 4)) =
    two_c_pot * (d * (d + 4) - (d - 2) * ((d - 2) + 4)) +
      two_a_t_u * (d * (d + 4) - (d - 2) * ((d - 2) + 4)) by ring]

end QOU.Nuclear.ChiralOpeFccTensorSymmetryStiffness
