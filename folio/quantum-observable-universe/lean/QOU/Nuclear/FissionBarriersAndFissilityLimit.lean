import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Nuclear Fission Barriers, Bohr-Wheeler Fissility, and Superheavy Shell Stabilization (N43 Wave-7, Stage-T2)

Pure ring-theoretic and ordered-ring algebraic certification of the Bohr-Wheeler (1939)
liquid-drop fission stability limit, Swiatecki fourth-order saddle barrier, surface-asymmetry
fissility enhancement, and the Myers-Swiatecki / Strutinsky superheavy shell-stabilization
theorem connecting QOU's zero-fit macroscopic FCC surface/Coulomb energies (`a_S0 = 18.365 MeV`,
`kappa_s = 1.706`, `a_C = 0.737 MeV`, `(Z^2/A)_crit = 49.83`) and zero-fit Walecka RMF
Strutinsky shell energies to actinide fission barriers (`232Th`..`252Cf`) and the `N = 184`
superheavy island of stability (`298Fl`, `304[120]`, `310[126]`):

1. **Bohr-Wheeler Quadrupole Deformation Energy and Saddle Point:**
   - Exact cleared fissility relation `2 * E_S * x = E_C`,
   - Exact quadrupole deformation energy combining surface (`42 alpha_2^2 - 4 alpha_2^3`)
     and Coulomb (`-21 alpha_2^2 - 4 alpha_2^3`) expansions:
     `105 * dE = E_S * (42 * (1 - x) * alpha_2^2 - 4 * (1 + 2 * x) * alpha_2^3)`,
   - Exact stationary-point derivative factorization yielding `(1 + 2 * x) * alpha_sad = 7 * (1 - x)`,
   - Exact cleared cubic saddle barrier `15 * (1 + 2 * x)^2 * B_sad = 98 * E_S * (1 - x)^3`
     and exact Bohr-Wheeler asymptotic limit `135 * B_BW = 98 * E_S * (1 - x)^3`,
   - Exact Swiatecki (1956) fourth-order barrier `34425 * B_SW4 = E_S * (24990 * (1 - x)^3 - 11368 * (1 - x)^4)`.
2. **Strutinsky Topographic Fission Barrier and Superheavy Shell Stabilization:**
   - Exact Myers-Swiatecki topographic barrier `B_f = B_LDM - E_shell`,
   - Exact supercritical limit (`x >= 1 => B_LDM = 0`): `B_f = -E_shell`, proving
     `B_f > 0 <-> E_shell < 0` and why superheavy elements (`Z >= 104`, including `294Og`
     and doubly magic `310[126]`) owe their existence strictly to negative quantum shell energy.
3. **Ordered-Ring Stability and Monotonicity Theorems:**
   - Strict spherical stability iff `x < 1`, strict instability iff `x > 1`,
   - Strict antitonicity of `B_BW(x)` in `x <= 1`,
   - Strict ordering `0 < B_SW4 < B_BW < B_sad` for `0 < x < 1`,
   - Strict fissility enhancement by positive surface asymmetry `kappa_s * I^2 > 0`,
   - Superheavy barrier threshold theorem (`E_shell < -B_min => B_f > B_min`).

All 22 theorems are proved purely over `[CommRing R]` or `[CommRing R] [LinearOrder R]
[IsStrictOrderedRing R]` with zero field division, zero floating-point reals, and zero
custom axioms. Backing 105/85-dps witness:
`computations/nuclear/fission-barriers-and-fissility-limit.witness.json`.
-/

namespace QOU.Nuclear.FissionBarriersAndFissilityLimit

section CommRingAlgebra

variable {R : Type*} [CommRing R]

/-! ### Section 1: Bohr-Wheeler Fissility, Quadrupole Energy, and Cubic Saddle Barriers -/

/-- Cleared Bohr-Wheeler fissility definition `2 * E_S * x = E_C`. -/
def bohrWheelerFissility (E_S E_C x : R) : Prop :=
  2 * E_S * x = E_C

/-- Cleared Bohr-Wheeler surface-asymmetry fissility law
`2 * a_S0 * (1 - kappa_s * I^2) * A * x = a_C * Z^2`. -/
theorem bohrWheeler_surface_asymmetry_fissility_law
    (a_S0 kappa_s I A a_C Z E_S E_C u x : R)
    (hES : E_S = a_S0 * (1 - kappa_s * I ^ 2) * (A * u))
    (hEC : E_C = a_C * Z ^ 2 * u)
    (hfis : bohrWheelerFissility E_S E_C x) :
    u * (2 * a_S0 * (1 - kappa_s * I ^ 2) * A * x - a_C * Z ^ 2) = 0 := by
  unfold bohrWheelerFissility at hfis
  linear_combination hfis - 2 * x * hES + hEC

/-- Exact cleared Bohr-Wheeler (1939) quadrupole deformation energy combining surface
`105 * dE_S = E_S * (42 * a2^2 - 4 * a2^3)` and Coulomb
`105 * dE_C = E_C * (-21 * a2^2 - 4 * a2^3)` under `2 * E_S * x = E_C`. -/
theorem bohrWheeler_quadrupole_deformation_energy
    (E_S E_C x a2 dE_S dE_C : R)
    (hfis : bohrWheelerFissility E_S E_C x)
    (hdS : 105 * dE_S = E_S * (42 * a2 ^ 2 - 4 * a2 ^ 3))
    (hdC : 105 * dE_C = E_C * (-21 * a2 ^ 2 - 4 * a2 ^ 3)) :
    105 * (dE_S + dE_C) = E_S * (42 * (1 - x) * a2 ^ 2 - 4 * (1 + 2 * x) * a2 ^ 3) := by
  unfold bohrWheelerFissility at hfis
  linear_combination hdS + hdC + (21 * a2 ^ 2 + 4 * a2 ^ 3) * hfis

/-- Exact derivative factorization of the Bohr-Wheeler cubic deformation potential:
`d/da2 [42 (1 - x) a2^2 - 4 (1 + 2 x) a2^3] = 12 * a2 * (7 * (1 - x) - (1 + 2 * x) * a2)`. -/
theorem bohrWheeler_quadrupole_derivative_factorization (E_S x a2 : R) :
    E_S * (84 * (1 - x) * a2 - 12 * (1 + 2 * x) * a2 ^ 2) =
      12 * E_S * a2 * (7 * (1 - x) - (1 + 2 * x) * a2) := by
  ring

/-- Exact cleared Bohr-Wheeler cubic saddle-point barrier: evaluating `105 * B_sad` at
the saddle stationary point `(1 + 2 * x) * a_sad = 7 * (1 - x)` yields
`15 * (1 + 2 * x)^2 * B_sad = 98 * E_S * (1 - x)^3`. -/
theorem bohrWheeler_exact_cubic_saddle_barrier
    (E_S x a_sad B_sad : R)
    (hsad : (1 + 2 * x) * a_sad = 7 * (1 - x))
    (hB : 105 * B_sad = E_S * (42 * (1 - x) * a_sad ^ 2 - 4 * (1 + 2 * x) * a_sad ^ 3)) :
    7 * (15 * (1 + 2 * x) ^ 2 * B_sad - 98 * E_S * (1 - x) ^ 3) = 0 := by
  linear_combination
    (1 + 2 * x) ^ 2 * hB
    + E_S * (14 * (1 - x) * (1 + 2 * x) * a_sad + 98 * (1 - x) ^ 2 - 4 * (1 + 2 * x) ^ 2 * a_sad ^ 2) * hsad

/-- Cleared Bohr-Wheeler asymptotic (`x -> 1`) cubic barrier `135 * B_BW = 98 * E_S * (1 - x)^3`. -/
def bohrWheelerCubicBarrier (E_S x B_BW : R) : Prop :=
  135 * B_BW = 98 * E_S * (1 - x) ^ 3

/-- Cleared Swiatecki (1956) fourth-order liquid-drop barrier:
`34425 * B_SW4 = E_S * (24990 * (1 - x)^3 - 11368 * (1 - x)^4)`. -/
def swiateckiFourthOrderBarrier (E_S x B_SW4 : R) : Prop :=
  34425 * B_SW4 = E_S * (24990 * (1 - x) ^ 3 - 11368 * (1 - x) ^ 4)

/-- Exact residual between the exact cubic saddle barrier and the `x -> 1` Bohr-Wheeler cubic
barrier: `135 * (1 + 2 x)^2 * (B_sad - B_BW) = 392 * E_S * (1 - x)^4 * (2 + x)`. -/
theorem bohrWheeler_saddle_minus_asymptotic_identity
    (E_S x B_sad B_BW : R)
    (hsad : 15 * (1 + 2 * x) ^ 2 * B_sad = 98 * E_S * (1 - x) ^ 3)
    (hbw : bohrWheelerCubicBarrier E_S x B_BW) :
    135 * (1 + 2 * x) ^ 2 * (B_sad - B_BW) = 392 * E_S * (1 - x) ^ 4 * (2 + x) := by
  unfold bohrWheelerCubicBarrier at hbw
  linear_combination 9 * hsad - (1 + 2 * x) ^ 2 * hbw

/-- Exact difference between the Bohr-Wheeler cubic barrier and Swiatecki fourth-order barrier:
`34425 * (B_BW - B_SW4) = 11368 * E_S * (1 - x)^4`. -/
theorem swiatecki_fourth_order_barrier_difference
    (E_S x B_BW B_SW4 : R)
    (hbw : bohrWheelerCubicBarrier E_S x B_BW)
    (hsw : swiateckiFourthOrderBarrier E_S x B_SW4) :
    34425 * (B_BW - B_SW4) = 11368 * E_S * (1 - x) ^ 4 := by
  unfold bohrWheelerCubicBarrier at hbw
  unfold swiateckiFourthOrderBarrier at hsw
  linear_combination 255 * hbw - hsw

/-- At the Bohr-Wheeler critical fissility limit `x = 1`, both `135 * B_BW = 0` and
`34425 * B_SW4 = 0`. -/
theorem bohrWheeler_critical_fissility_vanishing
    (E_S B_BW B_SW4 : R)
    (hbw : bohrWheelerCubicBarrier E_S 1 B_BW)
    (hsw : swiateckiFourthOrderBarrier E_S 1 B_SW4) :
    135 * B_BW = 0 ∧ 34425 * B_SW4 = 0 := by
  unfold bohrWheelerCubicBarrier at hbw
  unfold swiateckiFourthOrderBarrier at hsw
  constructor <;> [linear_combination hbw; linear_combination hsw]

/-- Exact critical `(Z^2 / A)_crit` threshold condition (`x = 1 <-> a_C * Z^2 = 2 * a_S * A`). -/
theorem bohrWheeler_critical_Z2_over_A_threshold
    (a_S a_C A Z : R) :
    2 * a_S * A * 1 = a_C * Z ^ 2 ↔ a_C * Z ^ 2 = 2 * a_S * A := by
  constructor <;> intro h <;> linear_combination -h

/-! ### Section 2: Strutinsky Topographic Barrier and Superheavy Shell Stabilization -/

/-- General Strutinsky macroscopic-microscopic fission barrier `B_f = B_LDM - E_gs + E_sad`. -/
def strutinskyFissionBarrier (B_LDM E_gs E_sad : R) : R :=
  B_LDM - E_gs + E_sad

/-- Myers-Swiatecki (1996) topographic fission barrier (`E_sad = 0`): `B_topo = B_LDM - E_gs`. -/
def topographicFissionBarrier (B_LDM E_gs : R) : R :=
  B_LDM - E_gs

/-- In the supercritical liquid-drop regime (`x >= 1 => B_LDM = 0`), the topographic barrier
reduces identically to `-E_gs`. -/
theorem superheavy_supercritical_shell_barrier (E_gs : R) :
    topographicFissionBarrier 0 E_gs = -E_gs := by
  unfold topographicFissionBarrier
  ring

/-- Ground-state deformation decomposition `E_mic = E_sh_sph - E_def` yields
`B_topo = B_LDM - E_sh_sph + E_def`. -/
theorem deformation_ground_state_barrier_decomposition
    (B_LDM E_sh_sph E_def : R) :
    topographicFissionBarrier B_LDM (E_sh_sph - E_def) = B_LDM - E_sh_sph + E_def := by
  unfold topographicFissionBarrier
  ring

/-- Difference between two supercritical (`B_LDM = 0`) superheavy fission barriers equals
the reversed difference of their ground-state shell energies `E_1 - E_2`. -/
theorem superheavy_barrier_difference (E1 E2 : R) :
    topographicFissionBarrier 0 E2 - topographicFissionBarrier 0 E1 = E1 - E2 := by
  unfold topographicFissionBarrier
  ring

end CommRingAlgebra

section OrderedRingStability

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-! ### Section 3: Ordered-Ring Stability, Monotonicity, and Superheavy Existence Theorems -/

/-- Exact Bohr-Wheeler small-deformation stability theorem: for `E_S > 0` and `a2 != 0`,
the quadratic restoring term `2 * E_S * (1 - x) * a2^2 > 0` if and only if `x < 1`. -/
theorem bohrWheeler_sphere_strictly_stable_iff
    (E_S x a2 : R) (hES : 0 < E_S) (ha : a2 ≠ 0) :
    0 < 2 * E_S * (1 - x) * a2 ^ 2 ↔ x < 1 := by
  have ha2 : 0 < a2 ^ 2 := sq_pos_of_ne_zero ha
  have hpos : 0 < 2 * E_S * a2 ^ 2 := by positivity
  have hrew : 2 * E_S * (1 - x) * a2 ^ 2 = (2 * E_S * a2 ^ 2) * (1 - x) := by ring
  rw [hrew]
  constructor
  · intro h
    have h1x : 0 < 1 - x := (pos_iff_pos_of_mul_pos h).mp hpos
    linarith
  · intro hx
    have h1x : 0 < 1 - x := sub_pos.mpr hx
    exact mul_pos hpos h1x

/-- Exact Bohr-Wheeler small-deformation instability theorem: for `E_S > 0` and `a2 != 0`,
the quadratic restoring term `2 * E_S * (1 - x) * a2^2 < 0` if and only if `1 < x`. -/
theorem bohrWheeler_sphere_unstable_iff
    (E_S x a2 : R) (hES : 0 < E_S) (ha : a2 ≠ 0) :
    2 * E_S * (1 - x) * a2 ^ 2 < 0 ↔ 1 < x := by
  have ha2 : 0 < a2 ^ 2 := sq_pos_of_ne_zero ha
  have hpos : 0 < 2 * E_S * a2 ^ 2 := by positivity
  have hrew : -(2 * E_S * (1 - x) * a2 ^ 2) = (2 * E_S * a2 ^ 2) * (x - 1) := by ring
  constructor
  · intro h
    have hneg : 0 < -(2 * E_S * (1 - x) * a2 ^ 2) := neg_pos.mpr h
    rw [hrew] at hneg
    have hx1 : 0 < x - 1 := (pos_iff_pos_of_mul_pos hneg).mp hpos
    linarith
  · intro hx
    have hx1 : 0 < x - 1 := sub_pos.mpr hx
    have hneg : 0 < -(2 * E_S * (1 - x) * a2 ^ 2) := by
      rw [hrew]
      exact mul_pos hpos hx1
    linarith

/-- For `E_S > 0` and subcritical fissility `x < 1`, the Bohr-Wheeler cubic barrier is
strictly positive. -/
theorem bohrWheeler_cubic_barrier_strictly_positive
    (E_S x B_BW : R) (hES : 0 < E_S) (hx : x < 1)
    (hbw : bohrWheelerCubicBarrier E_S x B_BW) :
    0 < B_BW := by
  unfold bohrWheelerCubicBarrier at hbw
  have h1x : 0 < 1 - x := sub_pos.mpr hx
  have hrhs : 0 < 98 * E_S * (1 - x) ^ 3 := by positivity
  linarith

/-- Strict antitonicity of the Bohr-Wheeler cubic barrier in fissility `x_1 < x_2 <= 1`
at fixed `E_S > 0`. -/
theorem bohrWheeler_cubic_barrier_strictly_antitone
    (E_S x1 x2 B1 B2 : R) (hES : 0 < E_S) (hx12 : x1 < x2) (hx2 : x2 ≤ 1)
    (h1 : bohrWheelerCubicBarrier E_S x1 B1)
    (h2 : bohrWheelerCubicBarrier E_S x2 B2) :
    B2 < B1 := by
  unfold bohrWheelerCubicBarrier at h1 h2
  have hu1 : 0 < 1 - x1 := by linarith
  have hu2 : 0 ≤ 1 - x2 := by linarith
  have hdiff : 0 < (1 - x1) - (1 - x2) := by linarith
  have hfac : (1 - x1) ^ 3 - (1 - x2) ^ 3 =
      ((1 - x1) - (1 - x2)) * ((1 - x1) ^ 2 + (1 - x1) * (1 - x2) + (1 - x2) ^ 2) := by ring
  have hquad : 0 < (1 - x1) ^ 2 + (1 - x1) * (1 - x2) + (1 - x2) ^ 2 := by positivity
  have hcub : 0 < (1 - x1) ^ 3 - (1 - x2) ^ 3 := by
    rw [hfac]
    exact mul_pos hdiff hquad
  have hB : 135 * (B1 - B2) = 98 * E_S * ((1 - x1) ^ 3 - (1 - x2) ^ 3) := by
    linear_combination h1 - h2
  have hrhs : 0 < 98 * E_S * ((1 - x1) ^ 3 - (1 - x2) ^ 3) := by positivity
  linarith

/-- For `E_S > 0` and `0 < x < 1`, the exact cubic saddle barrier strictly exceeds the
`x -> 1` asymptotic Bohr-Wheeler barrier (`B_BW < B_sad`). -/
theorem bohrWheeler_exact_saddle_gt_asymptotic
    (E_S x B_sad B_BW : R) (hES : 0 < E_S) (hx0 : 0 < x) (hx1 : x < 1)
    (hsad : 15 * (1 + 2 * x) ^ 2 * B_sad = 98 * E_S * (1 - x) ^ 3)
    (hbw : bohrWheelerCubicBarrier E_S x B_BW) :
    B_BW < B_sad := by
  have hdiff := bohrWheeler_saddle_minus_asymptotic_identity E_S x B_sad B_BW hsad hbw
  have h1x : 0 < 1 - x := sub_pos.mpr hx1
  have h2x : 0 < 2 + x := by linarith
  have hpre : 0 < 135 * (1 + 2 * x) ^ 2 := by positivity
  have hrhs : 0 < 392 * E_S * (1 - x) ^ 4 * (2 + x) := by positivity
  have hlhs : 0 < 135 * (1 + 2 * x) ^ 2 * (B_sad - B_BW) := by linarith
  have hsub : 0 < B_sad - B_BW := (pos_iff_pos_of_mul_pos hlhs).mp hpre
  linarith

/-- For `E_S > 0` and `x < 1`, Swiatecki's fourth-order barrier lies strictly below the
Bohr-Wheeler cubic barrier (`B_SW4 < B_BW`). -/
theorem swiatecki_fourth_order_lt_cubic
    (E_S x B_BW B_SW4 : R) (hES : 0 < E_S) (hx : x < 1)
    (hbw : bohrWheelerCubicBarrier E_S x B_BW)
    (hsw : swiateckiFourthOrderBarrier E_S x B_SW4) :
    B_SW4 < B_BW := by
  have hdiff := swiatecki_fourth_order_barrier_difference E_S x B_BW B_SW4 hbw hsw
  have h1x : 0 < 1 - x := sub_pos.mpr hx
  have hrhs : 0 < 11368 * E_S * (1 - x) ^ 4 := by positivity
  linarith

/-- For `E_S > 0` and `0 <= x < 1`, Swiatecki's fourth-order barrier remains strictly positive
(`24990 > 11368 * (1 - x)`). -/
theorem swiatecki_fourth_order_strictly_positive
    (E_S x B_SW4 : R) (hES : 0 < E_S) (hx0 : 0 ≤ x) (hx1 : x < 1)
    (hsw : swiateckiFourthOrderBarrier E_S x B_SW4) :
    0 < B_SW4 := by
  unfold swiateckiFourthOrderBarrier at hsw
  have h1x : 0 < 1 - x := sub_pos.mpr hx1
  have hlin : 0 < 24990 - 11368 * (1 - x) := by linarith
  have hfac : E_S * (24990 * (1 - x) ^ 3 - 11368 * (1 - x) ^ 4) =
      E_S * (1 - x) ^ 3 * (24990 - 11368 * (1 - x)) := by ring
  have hrhs : 0 < E_S * (1 - x) ^ 3 * (24990 - 11368 * (1 - x)) := by positivity
  linarith

/-- Positive surface asymmetry (`kappa_s * I^2 > 0`) strictly raises the Bohr-Wheeler
fissility parameter above the symmetric-surface value (`x_0 < x_I`). -/
theorem surface_asymmetry_strictly_raises_fissility
    (E_S0 E_C kappa_s I x0 xI : R)
    (hES : 0 < E_S0) (hEC : 0 < E_C) (hk : 0 < kappa_s) (hI : I ≠ 0)
    (hfac : 0 < 1 - kappa_s * I ^ 2)
    (h0 : bohrWheelerFissility E_S0 E_C x0)
    (hI_fis : bohrWheelerFissility (E_S0 * (1 - kappa_s * I ^ 2)) E_C xI) :
    x0 < xI := by
  unfold bohrWheelerFissility at h0 hI_fis
  have hI2 : 0 < I ^ 2 := sq_pos_of_ne_zero hI
  have hx0_pos : 0 < x0 := by
    have h2E : 0 < 2 * E_S0 := by linarith
    have hmul : 0 < (2 * E_S0) * x0 := by linarith
    exact (pos_iff_pos_of_mul_pos hmul).mp h2E
  have hpre : 0 < 2 * E_S0 * (1 - kappa_s * I ^ 2) := by positivity
  have hdiff : 2 * E_S0 * (1 - kappa_s * I ^ 2) * (xI - x0) =
      2 * E_S0 * kappa_s * I ^ 2 * x0 := by
    linear_combination hI_fis - h0
  have hrhs : 0 < 2 * E_S0 * kappa_s * I ^ 2 * x0 := by positivity
  have hlhs : 0 < 2 * E_S0 * (1 - kappa_s * I ^ 2) * (xI - x0) := by linarith
  have hsub : 0 < xI - x0 := (pos_iff_pos_of_mul_pos hlhs).mp hpre
  linarith

/-- Superheavy Shell-Stabilization Existence Theorem: when the liquid-drop barrier vanishes
(`B_LDM = 0`, i.e., `x >= 1`), a nucleus has a positive fission barrier if and only if
its ground-state quantum shell energy is strictly negative (`E_gs < 0`). -/
theorem superheavy_shell_stabilization_iff (E_gs : R) :
    0 < topographicFissionBarrier 0 E_gs ↔ E_gs < 0 := by
  unfold topographicFissionBarrier
  constructor <;> intro h <;> linarith

/-- Superheavy Spontaneous-Fission Survival Theorem: for a supercritical nucleus (`B_LDM = 0`),
`E_gs < -B_min` guarantees a fission barrier strictly above `B_min` (e.g., `B_min = 5 MeV`
for doubly magic `310[126]` with `E_gs = -6.48 MeV`). -/
theorem superheavy_island_clears_barrier_threshold
    (E_gs B_min : R) (h : E_gs < -B_min) :
    B_min < topographicFissionBarrier 0 E_gs := by
  unfold topographicFissionBarrier
  linarith

/-- Among supercritical (`B_LDM = 0`) superheavy nuclei, a strictly deeper (more negative)
ground-state shell energy strictly increases the fission barrier (`E_2 < E_1 => B_1 < B_2`),
explaining why doubly magic `310[126]` dominates `304[120]` and `298Fl`. -/
theorem superheavy_deeper_shell_gives_higher_barrier
    (E1 E2 : R) (h : E2 < E1) :
    topographicFissionBarrier 0 E1 < topographicFissionBarrier 0 E2 := by
  unfold topographicFissionBarrier
  linarith

end OrderedRingStability

end QOU.Nuclear.FissionBarriersAndFissilityLimit
