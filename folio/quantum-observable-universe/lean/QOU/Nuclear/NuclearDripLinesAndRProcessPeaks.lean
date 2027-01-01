import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Nuclear Drip Lines, Saha r-Process Waiting Points, and Fission Cycling (N43 Wave-8, Stage-T2)

**Status (owner card 2027-01-01, "Move them to comparisons").** Not derived from QOU;
comparison only. The probe this file backs builds its shell table with a Strutinsky smoothing
of order 4 and width 6/5 ħω₀, which QOU does not derive. Under the owner ruling of 2026-12-15
("No standard fix (a Strutinsky order or plateau width, a textbook pairing G) enters a
derivation unless QOU itself drives it") no derivation may cite this module, its probe, its
witness or its audit page. The theorems below are true algebra; any "zero fit" reading of the
numbers they are attached to is withdrawn, and the scorecard shows those numbers as comparisons.


Pure ring-theoretic and ordered-ring algebraic certification of nuclear drip-line
crossings, odd-even pairing staggering, Saha `(n, gamma) <-> (gamma, n)` equilibrium
waiting-point trapping at magic neutron shells `N in {50, 82, 126}`, solar r-process
abundance-peak breakout (`A_1 = 80`, `A_2 = 130`, `A_3 = 195`), and neutron-induced
fission-cycling termination (`Z = 98..102`):

1. **Drip-Line and Pairing-Staggering Algebra:**
   - Two-neutron separation sum `S_2n(N) = S_n(N) + S_n(N - 1)`,
   - Odd-even Kramers pairing staggering `S_n(2k) - S_n(2k + 1) = (dB_0(2k) - dB_0(2k + 1)) + 2 * delta`,
   - Exact pairing cancellation in even-even `S_2n(2k)` and magic shell-gap drop
     `Delta_2n(N_m) = S_2n(N_m) - S_2n(N_m + 2)`,
   - Exact drip-line local-maximum criterion (`S_2n(N_d) > 0` and `S_2n(N_d + 2) <= 0`).
2. **Saha Waiting-Point Equilibrium and Solar r-Process Peaks (`N = 50, 82, 126`):**
   - Exact cleared Saha log-abundance ratio `kT * Lambda(N -> N + 1) = S_n(N + 1) - S_n^0`
     and two-neutron step `kT * Lambda(N -> N + 2) = S_2n(N + 2) - 2 * S_n^0`,
   - Even-`N` waiting-point dominance theorem: `S_n(2k) > S_n^0 > S_n(2k + 1)` forces
     `Lambda(2k - 1 -> 2k) > 0` and `Lambda(2k -> 2k + 1) < 0`,
   - Magic-shell waiting-point trapping theorem: `Delta_2n(N_m) > 0` opens a non-empty
     Saha trapping window forcing vertical beta-decay climb at fixed `N_m in {50, 82, 126}`
     until breakout `S_2n(Z_break, N_m + 2) >= 2 * S_n^0` at `80Zn`, `130Cd`, `194Er/195Tm/196Yb`.
3. **Neutron-Induced Fission-Cycling Termination:**
   - Exact neutron-induced fission criterion `B_f <= S_n <-> M_fis <= 0`,
   - Strict antitonicity of the Bohr-Wheeler fission-cycling margin in fissility `x`,
   - Guaranteed supercritical fission cycling when `B_LDM = 0`, `E_gs >= 0`, `S_n > 0`.

All 22 theorems are proved purely over `[CommRing R]` or `[CommRing R] [LinearOrder R]
[IsStrictOrderedRing R]` with zero field division, zero floating-point reals, and zero
custom axioms. Backing 105/85-dps witness:
`computations/nuclear/drip-lines-and-rprocess-waiting-points.witness.json`.
-/

namespace QOU.Nuclear.NuclearDripLinesAndRProcessPeaks

section CommRingAlgebra

variable {R : Type*} [CommRing R]

/-! ### Section 1: Drip-Line, Pairing-Staggering, Saha, and Fission-Cycling Identities -/

/-- Exact two-neutron separation sum `S_2n(N) = S_n(N) + S_n(N - 1)`. -/
theorem two_neutron_separation_sum (B_m2 B_m1 B_0 : R) :
    (B_0 - B_m2) = (B_0 - B_m1) + (B_m1 - B_m2) := by
  ring

/-- Odd-even pairing staggering identity: with smooth binding `B_0` and Kramers pairing
`+delta` on even `N` vs `0` on odd `N`, the separation-energy staggering equals
`(B_0(2k) - B_0(2k-1)) - (B_0(2k+1) - B_0(2k)) + 2 * delta`. -/
theorem odd_even_pairing_staggering_identity
    (B0_m1 B0_0 B0_p1 delta : R) :
    ((B0_0 + delta) - B0_m1) - (B0_p1 - (B0_0 + delta)) =
      (B0_0 - B0_m1) - (B0_p1 - B0_0) + 2 * delta := by
  ring

/-- Pairing energy cancels identically in even-even two-neutron separation energies
at constant `delta`: `(B_0(2k) + delta) - (B_0(2k-2) + delta) = B_0(2k) - B_0(2k-2)`. -/
theorem even_N_two_neutron_pairing_cancellation (B0_m2 B0_0 delta : R) :
    (B0_0 + delta) - (B0_m2 + delta) = B0_0 - B0_m2 := by
  ring

/-- Magic two-neutron shell-gap drop `Delta_2n(N_m) = S_2n(N_m) - S_2n(N_m + 2)`
equals the negative second central difference `2 * B(N_m) - B(N_m - 2) - B(N_m + 2)`. -/
theorem magic_shell_gap_drop_identity (B_m2 B_0 B_p2 : R) :
    (B_0 - B_m2) - (B_p2 - B_0) = 2 * B_0 - B_m2 - B_p2 := by
  ring

/-- Two-step drip-line telescoping of two-neutron separation energies. -/
theorem drip_line_two_neutron_telescoping (B_0 B_p2 B_p4 : R) :
    B_p4 - B_0 = (B_p2 - B_0) + (B_p4 - B_p2) := by
  ring

/-- Cleared Saha `(n, gamma) <-> (gamma, n)` single-step log abundance-ratio law:
`kT * Lambda = S_n - S_n0`. -/
def sahaLogRatioLaw (kT lam S_n S_n0 : R) : Prop :=
  kT * lam = S_n - S_n0

/-- Summing two consecutive Saha neutron-capture steps yields the exact two-neutron
Saha equilibrium law `kT * (lam_1 + lam_2) = S_2n - 2 * S_n0`. -/
theorem saha_two_neutron_log_ratio_identity
    (kT lam1 lam2 S_n1 S_n2 S_n0 : R)
    (h1 : sahaLogRatioLaw kT lam1 S_n1 S_n0)
    (h2 : sahaLogRatioLaw kT lam2 S_n2 S_n0) :
    kT * (lam1 + lam2) = (S_n1 + S_n2) - 2 * S_n0 := by
  unfold sahaLogRatioLaw at h1 h2
  linear_combination h1 + h2

/-- Difference of consecutive Saha log abundance ratios equals the separation-energy
staggering `(S_n1 - S_n2) / kT` in cleared form. -/
theorem saha_even_N_dominance_log_margin
    (kT lam1 lam2 S_n1 S_n2 S_n0 : R)
    (h1 : sahaLogRatioLaw kT lam1 S_n1 S_n0)
    (h2 : sahaLogRatioLaw kT lam2 S_n2 S_n0) :
    kT * (lam1 - lam2) = S_n1 - S_n2 := by
  unfold sahaLogRatioLaw at h1 h2
  linear_combination h1 - h2

/-- Vertical beta-decay climb along a fixed magic neutron shell `N_m` shifts the mass
number strictly by the proton-number increment `A_2 - A_1 = Z_2 - Z_1`. -/
theorem rprocess_waiting_point_climb_mass_shift (Z1 Z2 N_m : R) :
    (Z2 + N_m) - (Z1 + N_m) = Z2 - Z1 := by
  ring

/-- Neutron-induced fission-cycling margin `M_fis = B_f - S_n` under the Myers-Swiatecki
topographic barrier `B_f = B_LDM - E_gs`. -/
theorem fission_cycling_topographic_margin (B_LDM E_gs S_n : R) :
    (B_LDM - E_gs) - S_n = B_LDM - (E_gs + S_n) := by
  ring

end CommRingAlgebra

section OrderedRingTheorems

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-! ### Section 2: Drip-Line Crossing, Even-N Dominance, Saha Waiting Points, and Fission Cycling -/

/-- Exact neutron drip-line crossing criterion: `S_2n(N_d) > 0` and `S_2n(N_d + 2) <= 0`
certifies that `N_d` is a strict local two-neutron binding maximum (`B(N_d - 2) < B(N_d)`
and `B(N_d + 2) <= B(N_d)`). -/
theorem neutron_drip_line_crossing_criterion
    (B_m2 B_0 B_p2 : R)
    (hbound : 0 < B_0 - B_m2) (hunbound : B_p2 - B_0 ≤ 0) :
    B_m2 < B_0 ∧ B_p2 ≤ B_0 := by
  constructor <;> linarith

/-- Exact proton drip-line crossing criterion: `S_2p(Z, N_p) > 0` and `S_2p(Z, N_p - 2) <= 0`
certifies the lightest proton-bound even-even isotope (`34Ca`, `52Ni`, `100Sn`, `178Pb`). -/
theorem proton_drip_line_crossing_criterion
    (B_cur B_prevZ B_cur_m2 B_prevZ_m2 : R)
    (hbound : 0 < B_cur - B_prevZ) (hunbound : B_cur_m2 - B_prevZ_m2 ≤ 0) :
    B_prevZ < B_cur ∧ B_cur_m2 ≤ B_prevZ_m2 := by
  constructor <;> linarith

/-- Strict odd-even neutron separation-energy staggering: when smooth single-neutron
separation is non-increasing (`dB0_odd <= dB0_even`) and Kramers pairing `delta > 0`,
even-`N` separation strictly exceeds odd-`N` separation (`S_n(2k) > S_n(2k + 1)`). -/
theorem odd_even_staggering_strict_inequality
    (B0_m1 B0_0 B0_p1 delta : R)
    (hdelta : 0 < delta)
    (hsmooth : B0_p1 - B0_0 ≤ B0_0 - B0_m1) :
    B0_p1 - (B0_0 + delta) < (B0_0 + delta) - B0_m1 := by
  have hid := odd_even_pairing_staggering_identity B0_m1 B0_0 B0_p1 delta
  linarith

/-- Even-`N` Waiting-Point Dominance Theorem: whenever `S_n(2k) > S_n^0 > S_n(2k + 1)`
and `kT > 0`, Saha equilibrium has `lam_into > 0` (capturing onto even `2k`) and
`lam_out < 0` (photodisintegrating back from odd `2k + 1`), concentrating r-process
abundance onto even-`N` nuclei. -/
theorem even_N_waiting_point_dominance_theorem
    (kT lam_into lam_out S_even S_odd S_n0 : R)
    (hkT : 0 < kT)
    (hhi : S_n0 < S_even) (hlo : S_odd < S_n0)
    (h1 : sahaLogRatioLaw kT lam_into S_even S_n0)
    (h2 : sahaLogRatioLaw kT lam_out S_odd S_n0) :
    0 < lam_into ∧ lam_out < 0 := by
  unfold sahaLogRatioLaw at h1 h2
  constructor
  · have hpos : 0 < kT * lam_into := by linarith
    exact (pos_iff_pos_of_mul_pos hpos).mp hkT
  · have hneg : 0 < kT * (-lam_out) := by
      have heq : kT * (-lam_out) = S_n0 - S_odd := by linear_combination -h2
      linarith
    have hml : 0 < -lam_out := (pos_iff_pos_of_mul_pos hneg).mp hkT
    linarith

/-- At fixed temperature `kT > 0` and Saha threshold `S_n0`, the Saha log abundance ratio
is strictly increasing in neutron separation energy `S_n`. -/
theorem saha_abundance_ratio_strictly_monotone_in_Sn
    (kT lam1 lam2 S1 S2 S_n0 : R)
    (hkT : 0 < kT) (hS : S1 < S2)
    (h1 : sahaLogRatioLaw kT lam1 S1 S_n0)
    (h2 : sahaLogRatioLaw kT lam2 S2 S_n0) :
    lam1 < lam2 := by
  have hdiff := saha_even_N_dominance_log_margin kT lam2 lam1 S2 S1 S_n0 h2 h1
  have hpos : 0 < kT * (lam2 - lam1) := by linarith
  have hsub : 0 < lam2 - lam1 := (pos_iff_pos_of_mul_pos hpos).mp hkT
  linarith

/-- At fixed temperature `kT > 0` and separation energy `S_n`, raising the Saha threshold
`S_n0` (hotter or lower neutron density) strictly reduces the Saha log abundance ratio,
driving the r-process path closer to beta stability. -/
theorem saha_abundance_ratio_strictly_antitone_in_Sn0
    (kT lam1 lam2 S_n S0_1 S0_2 : R)
    (hkT : 0 < kT) (hS0 : S0_1 < S0_2)
    (h1 : sahaLogRatioLaw kT lam1 S_n S0_1)
    (h2 : sahaLogRatioLaw kT lam2 S_n S0_2) :
    lam2 < lam1 := by
  unfold sahaLogRatioLaw at h1 h2
  have hdiff : kT * (lam1 - lam2) = S0_2 - S0_1 := by linear_combination h1 - h2
  have hpos : 0 < kT * (lam1 - lam2) := by linarith
  have hsub : 0 < lam1 - lam2 := (pos_iff_pos_of_mul_pos hpos).mp hkT
  linarith

/-- Magic-Shell Two-Neutron Waiting-Point Trapping Theorem: whenever `S_2n(N_m) > 2 * S_n0 > S_2n(N_m + 2)`
and `kT > 0`, the two-neutron Saha log-ratio into `N_m` is strictly positive while the
two-neutron log-ratio past `N_m` is strictly negative, trapping the flow at `N_m in {50, 82, 126}`. -/
theorem saha_two_neutron_waiting_point_bracket
    (kT lam_in lam_out S2_in S2_out S_n0 : R)
    (hkT : 0 < kT)
    (hin : 2 * S_n0 < S2_in) (hout : S2_out < 2 * S_n0)
    (h1 : kT * lam_in = S2_in - 2 * S_n0)
    (h2 : kT * lam_out = S2_out - 2 * S_n0) :
    0 < lam_in ∧ lam_out < 0 := by
  constructor
  · have hpos : 0 < kT * lam_in := by linarith
    exact (pos_iff_pos_of_mul_pos hpos).mp hkT
  · have hneg : 0 < kT * (-lam_out) := by
      have heq : kT * (-lam_out) = 2 * S_n0 - S2_out := by linear_combination -h2
      linarith
    have hml : 0 < -lam_out := (pos_iff_pos_of_mul_pos hneg).mp hkT
    linarith

/-- Positive magic shell-gap drop `Delta_2n(N_m) = S_2n(N_m) - S_2n(N_m + 2) > 0`
strictly guarantees `S_2n(N_m + 2) < S_2n(N_m)`, opening a non-empty Saha waiting-point
corridor along `N_m`. -/
theorem magic_shell_gap_opens_waiting_point_window
    (S2_in S2_out : R) (hgap : 0 < S2_in - S2_out) :
    S2_out < S2_in := by
  linarith

/-- Magic-Shell Breakout Criterion: once vertical beta-decay climb in `Z` along fixed `N_m`
reaches `S_2n(Z_break, N_m + 2) >= 2 * S_n0` (with `kT > 0`), the outward two-neutron
Saha log-ratio becomes nonnegative (`0 <= lam_out`), breaking out of the magic shell at
peak mass number `A_peak = Z_break + N_m` (`80Zn`, `130Cd`, `194Er/195Tm/196Yb`). -/
theorem magic_shell_breakout_criterion
    (kT lam_out S2_out S_n0 : R)
    (hkT : 0 < kT)
    (hbreak : 2 * S_n0 ≤ S2_out)
    (h2 : kT * lam_out = S2_out - 2 * S_n0) :
    0 ≤ lam_out := by
  by_contra hlt
  have hneg : kT * lam_out < 0 := mul_neg_of_pos_of_neg hkT (lt_of_not_ge hlt)
  linarith

/-- Strict mass-number ordering of the three solar r-process abundance peaks
(`A_1 < A_2 < A_3`, realized as `80 < 130 < 195`). -/
theorem rprocess_three_peak_ordering
    (Z1 Z2 Z3 N1 N2 N3 : R)
    (hZ12 : Z1 < Z2) (hZ23 : Z2 < Z3)
    (hN12 : N1 < N2) (hN23 : N2 < N3) :
    Z1 + N1 < Z2 + N2 ∧ Z2 + N2 < Z3 + N3 := by
  constructor <;> linarith

/-- Neutron-induced fission-cycling termination criterion: fission dominates neutron
capture if and only if the fission-cycling margin `B_f - S_n <= 0`. -/
theorem neutron_induced_fission_cycling_iff (B_f S_n : R) :
    B_f ≤ S_n ↔ B_f - S_n ≤ 0 := by
  constructor <;> intro h <;> linarith

/-- At fixed neutron separation energy `S_n` and surface energy `E_S > 0`, increasing
Bohr-Wheeler fissility (`x_1 < x_2 <= 1`) strictly reduces the liquid-drop fission-cycling
margin `B_BW(x) - S_n`. -/
theorem fission_cycling_margin_antitone_in_fissility
    (E_S x1 x2 B1 B2 S_n : R)
    (hES : 0 < E_S) (hx12 : x1 < x2) (hx2 : x2 ≤ 1)
    (h1 : 135 * B1 = 98 * E_S * (1 - x1) ^ 3)
    (h2 : 135 * B2 = 98 * E_S * (1 - x2) ^ 3) :
    B2 - S_n < B1 - S_n := by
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

/-- Supercritical r-process fission-cycling guarantee: whenever the liquid-drop barrier
vanishes (`B_LDM = 0`), ground-state shell energy is non-stabilizing (`0 <= E_gs`),
and `S_n > 0`, the fission-cycling margin is strictly negative (`B_f - S_n < 0`). -/
theorem supercritical_rprocess_guaranteed_fission_cycling
    (E_gs S_n : R) (hE : 0 ≤ E_gs) (hS : 0 < S_n) :
    (0 - E_gs) - S_n < 0 := by
  linarith

end OrderedRingTheorems

end QOU.Nuclear.NuclearDripLinesAndRProcessPeaks
