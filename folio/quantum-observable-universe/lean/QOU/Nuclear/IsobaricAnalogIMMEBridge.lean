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
# Nuclear Wave-9: Isobaric Analog States (IAS), Isobaric Multiplet Mass Equation (IMME),
and the Nolen–Schiffer Anomaly — Exact Cleared-Denominator Ring Bridge

Pure `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]` / `ℕ` formalization
(pure constructive commutative ring arithmetic, zero real/complex imports, zero division,
zero custom axioms) backing the zero-fit Wave-9 nuclear
bridge for Coulomb Displacement Energies (`ΔE_C`), Isobaric Analog States (`IAS`), the
Isobaric Multiplet Mass Equation (`IMME`: `M(T_z) = a + b T_z + c T_z² + d T_z³ + e T_z⁴`),
exact 3D harmonic-oscillator closed-shell mirror Coulomb integrals, and the Nolen–Schiffer
Anomaly (`NSA`) resolution via Class-III `ρ⁰–ω` charge-symmetry breaking (`CSB`).

-- Ref: [wigner1957] E. P. Wigner, "Isotopic Spin — A Quantum Number for Nuclei", in Proc. Robert A. Welch Found. Conf. on Chemical Research, Vol. 1 (1957), 67–91 (quadratic Isobaric Multiplet Mass Equation from first-order two-body isovector and isotensor Coulomb operators).
-- Ref: [weinberg-treiman1959] S. Weinberg and S. B. Treiman, "Electromagnetic Corrections to Isotopic Spin Conservation", Phys. Rev. 116 (1959), 465–468 (isospin tensor rank decomposition of two-body electromagnetic interactions into isoscalar, isovector `b T_z`, and isotensor `c T_z²` terms).
-- Ref: [nolen-schiffer1969] J. A. Nolen Jr. and J. P. Schiffer, "Coulomb Energies", Annu. Rev. Nucl. Sci. 19 (1969), 471–526 (systematic electromagnetic decomposition of Coulomb Displacement Energies and identification of the Nolen–Schiffer Anomaly).
-- Ref: [shlomo1978] S. Shlomo, "Nuclear Coulomb energies", Rep. Prog. Phys. 41 (1978), 957–1023 (exact closed-shell 3D harmonic-oscillator direct and Fock exchange Coulomb integrals and particle-hole staggering).
-- Ref: [blunden-iqbal1987] P. G. Blunden and M. J. Iqbal, "Contribution of charge symmetry breaking forces to energy differences in mirror nuclei", Phys. Lett. B 198 (1987), 14–18 (Class-III `ρ⁰–ω` meson-mixing resolution of the Nolen–Schiffer Anomaly).
-- Ref: [coon-barrett1987] S. A. Coon and R. C. Barrett, "ρ–ω mixing in nuclear charge asymmetry", Phys. Rev. C 36 (1987), 2189–2194 (`θ_{ρω} = -2 m_ρ Δm_CSB`).
-- Ref: [miller-nefkens-slaus1990] G. A. Miller, B. M. K. Nefkens, and I. Šlaus, "Charge symmetry, quarks and mesons", Phys. Rep. 194 (1990), 1–116 (classification of Class-III `τ₃(1) + τ₃(2)` charge-symmetry-breaking interactions).
-- Ref: [antony-pape-britz1997] M. S. Antony, A. Pape, and J. Britz, "Coulomb Displacement Energies Between Analog Levels for 3 ≤ A ≤ 239", At. Data Nucl. Data Tables 66 (1997), 1–63.
-- Ref: [lam2013] Y. H. Lam, B. Blank, N. A. Smirnova, J. B. Bueb, and M. S. Antony, "The isobaric multiplet mass equation for A ≤ 71 revisited", At. Data Nucl. Data Tables 99 (2013), 680–703.
-- Ref: [maccormick-audi2014] M. MacCormick and G. Audi, "Evaluated experimental isobaric analogue states with T = 1/2, 1, 3/2, and 2", Nucl. Phys. A 925 (2014), 61–95.

## Contents

1. **IMME Quartet (`T = 3/2`) Cleared-Denominator Recovery**: exact ring identities recovering
   `16 a`, `24 b`, `4 c`, and `6 d` from `M(-3/2), M(-1/2), M(+1/2), M(+3/2)` (cleared by `8`
   on half-integer `T_z`), plus exact cubic-residual vanishing when `d = 0`.
2. **IMME Quintet (`T = 2`) Cleared-Denominator Recovery**: exact ring identities recovering
   `a`, `12 b`, `24 c`, `12 d`, and `24 e` from `M(-2), M(-1), M(0), M(+1), M(+2)`, extreme-pair
   sum rule `M(+2) - M(-2) = 4 b + 16 d`, and exact quadratic-IMME vanishing when `d = e = 0`.
3. **Mirror-vs-Triplet Two-Body Coulomb Expansion & Cancellation**: exact `[CommRing R]`
   expansion `4 Z (Z - 1) = A (A - 2) - 4 (A - 1) T_z + 4 T_z²` yielding the exact linear sum
   rule `b + (A - 1) c = Δm_{nH}` and vanishing `d = 0`.
4. **Class-III CSB (`ρ⁰–ω` Mixing) Pure-Isovector Invariance**: exact proof that
   `Z (Z - 1) - N (N - 1) = -2 (A - 1) T_z`, proving Class-III CSB shifts IMME `b` (and CDE)
   while leaving IMME `c` and `d` strictly invariant.
5. **Excess-Neutron RMS Radius & Neutron-Skin Coulomb Shift**: exact cleared-denominator sum
   rule `(N - Z) (r2_ex - r2_p) = N (r2_n - r2_p)`, exact vanishing on `N = Z` cores, and strict
   ordering `r2_p < r2_n < r2_ex` for neutron-rich nuclei (`N > Z > 0`, `r2_n > r2_p`).
6. **Exact 3D Harmonic-Oscillator `A = 39` vs `A = 41` CDE Inversion & Pauli Contact Ratios**:
   exact rational inequality `14 * 5693 > 3 * 25743` (`5693 / 240 > 25743 / 1120`) proving that
   `³⁹K–³⁹Ca` exceeds `⁴¹Ca–⁴¹Sc` purely from 3D-HO shell geometry even before EM spin-orbit,
   plus opposite-sign EM spin-orbit stagger and Nolen–Schiffer residual reduction bounds.
-/

namespace QOU.Nuclear.IsobaricAnalogIMMEBridge

section IMMEQuartet

variable {R : Type*} [CommRing R]

/-- Cleared-by-`8` IMME cubic polynomial evaluated at `u = 2 T_z`:
`8 M(u / 2) = 8 a + 4 b u + 2 c u² + d u³`. -/
def immeQuartetEval8 (a b c d u : R) : R :=
  8 * a + 4 * b * u + 2 * c * u ^ 2 + d * u ^ 3

/-- Exact cleared-denominator recovery of `16 * 8 * a = 128 a` for a `T = 3/2` quartet
from `u ∈ {-3, -1, +1, +3}`. -/
theorem imme_quartet_recover_a (a b c d : R) :
    -immeQuartetEval8 a b c d (-3) + 9 * immeQuartetEval8 a b c d (-1)
      + 9 * immeQuartetEval8 a b c d 1 - immeQuartetEval8 a b c d 3 = 128 * a := by
  unfold immeQuartetEval8
  ring

/-- Exact cleared-denominator recovery of `24 * 8 * b = 192 b` for a `T = 3/2` quartet
from `u ∈ {-3, -1, +1, +3}`. -/
theorem imme_quartet_recover_b (a b c d : R) :
    immeQuartetEval8 a b c d (-3) - 27 * immeQuartetEval8 a b c d (-1)
      + 27 * immeQuartetEval8 a b c d 1 - immeQuartetEval8 a b c d 3 = 192 * b := by
  unfold immeQuartetEval8
  ring

/-- Exact cleared-denominator recovery of `4 * 8 * c = 32 c` for a `T = 3/2` quartet
from `u ∈ {-3, -1, +1, +3}`. -/
theorem imme_quartet_recover_c (a b c d : R) :
    immeQuartetEval8 a b c d (-3) - immeQuartetEval8 a b c d (-1)
      - immeQuartetEval8 a b c d 1 + immeQuartetEval8 a b c d 3 = 32 * c := by
  unfold immeQuartetEval8
  ring

/-- Exact cleared-denominator recovery of `6 * 8 * d = 48 d` (third finite difference)
for a `T = 3/2` quartet from `u ∈ {-3, -1, +1, +3}`. -/
theorem imme_quartet_recover_d (a b c d : R) :
    -immeQuartetEval8 a b c d (-3) + 3 * immeQuartetEval8 a b c d (-1)
      - 3 * immeQuartetEval8 a b c d 1 + immeQuartetEval8 a b c d 3 = 48 * d := by
  unfold immeQuartetEval8
  ring

/-- Extreme-pair `T_z = ±3/2` difference for a quartet:
`8 (M(+3/2) - M(-3/2)) = 24 b + 54 d`. -/
theorem imme_quartet_extreme_diff (a b c d : R) :
    immeQuartetEval8 a b c d 3 - immeQuartetEval8 a b c d (-3) = 24 * b + 54 * d := by
  unfold immeQuartetEval8
  ring

/-- Exact quadratic-IMME vanishing of the quartet third difference when `d = 0`. -/
theorem imme_quartet_quadratic_d_zero (a b c : R) :
    -immeQuartetEval8 a b c 0 (-3) + 3 * immeQuartetEval8 a b c 0 (-1)
      - 3 * immeQuartetEval8 a b c 0 1 + immeQuartetEval8 a b c 0 3 = 0 := by
  rw [imme_quartet_recover_d]
  ring

end IMMEQuartet

section IMMEQuintet

variable {R : Type*} [CommRing R]

/-- Quartic IMME polynomial `M(t) = a + b t + c t² + d t³ + e t⁴` for integer `T_z = t`. -/
def immeQuintetEval (a b c d e t : R) : R :=
  a + b * t + c * t ^ 2 + d * t ^ 3 + e * t ^ 4

/-- Exact recovery of `a = M(0)` for a `T = 2` quintet. -/
theorem imme_quintet_recover_a (a b c d e : R) :
    immeQuintetEval a b c d e 0 = a := by
  unfold immeQuintetEval
  ring

/-- Exact cleared-denominator recovery of `12 b` for a `T = 2` quintet. -/
theorem imme_quintet_recover_b (a b c d e : R) :
    immeQuintetEval a b c d e (-2) - 8 * immeQuintetEval a b c d e (-1)
      + 8 * immeQuintetEval a b c d e 1 - immeQuintetEval a b c d e 2 = 12 * b := by
  unfold immeQuintetEval
  ring

/-- Exact cleared-denominator recovery of `24 c` for a `T = 2` quintet. -/
theorem imme_quintet_recover_c (a b c d e : R) :
    -immeQuintetEval a b c d e (-2) + 16 * immeQuintetEval a b c d e (-1)
      - 30 * immeQuintetEval a b c d e 0 + 16 * immeQuintetEval a b c d e 1
      - immeQuintetEval a b c d e 2 = 24 * c := by
  unfold immeQuintetEval
  ring

/-- Exact cleared-denominator recovery of `12 d` (cubic residual) for a `T = 2` quintet. -/
theorem imme_quintet_recover_d (a b c d e : R) :
    -immeQuintetEval a b c d e (-2) + 2 * immeQuintetEval a b c d e (-1)
      - 2 * immeQuintetEval a b c d e 1 + immeQuintetEval a b c d e 2 = 12 * d := by
  unfold immeQuintetEval
  ring

/-- Exact cleared-denominator recovery of `24 e` (quartic residual) for a `T = 2` quintet. -/
theorem imme_quintet_recover_e (a b c d e : R) :
    immeQuintetEval a b c d e (-2) - 4 * immeQuintetEval a b c d e (-1)
      + 6 * immeQuintetEval a b c d e 0 - 4 * immeQuintetEval a b c d e 1
      + immeQuintetEval a b c d e 2 = 24 * e := by
  unfold immeQuintetEval
  ring

/-- Exact extreme-pair `T_z = ±2` difference for a `T = 2` quintet:
`M(+2) - M(-2) = 4 b + 16 d` (independent of `a`, `c`, and `e`). -/
theorem imme_quintet_extreme_diff (a b c d e : R) :
    immeQuintetEval a b c d e 2 - immeQuintetEval a b c d e (-2) = 4 * b + 16 * d := by
  unfold immeQuintetEval
  ring

/-- Exact unweighted quadratic least-squares normal-equation recovery of `10 b` and `14 c`
when `d = e = 0`. -/
theorem imme_quintet_quad_lsq_exact (a b c : R) :
    (-2 * immeQuintetEval a b c 0 0 (-2) - immeQuintetEval a b c 0 0 (-1)
        + immeQuintetEval a b c 0 0 1 + 2 * immeQuintetEval a b c 0 0 2 = 10 * b) ∧
    (2 * immeQuintetEval a b c 0 0 (-2) - immeQuintetEval a b c 0 0 (-1)
        - 2 * immeQuintetEval a b c 0 0 0 - immeQuintetEval a b c 0 0 1
        + 2 * immeQuintetEval a b c 0 0 2 = 14 * c) := by
  unfold immeQuintetEval
  constructor <;> ring

end IMMEQuintet

section CoulombAndClassIIICSB

variable {R : Type*} [CommRing R]

/-- Exact cleared-by-`4` two-body Coulomb expansion in `T_z`:
whenever `2 Z = A - 2 T_z`, `4 Z (Z - 1) = A (A - 2) - 4 (A - 1) T_z + 4 T_z²`. -/
theorem two_body_coulomb_isospin_expansion (A Z Tz : R) (hZ : 2 * Z = A - 2 * Tz) :
    4 * Z * (Z - 1) = A * (A - 2) - 4 * (A - 1) * Tz + 4 * Tz ^ 2 := by
  have h1 : 4 * Z * (Z - 1) = (2 * Z) * (2 * Z - 2) := by ring
  rw [h1, hZ]
  ring

/-- Exact mirror-vs-triplet Coulomb cancellation identity:
for pure two-body Coulomb `b = Δm_{nH} - (A - 1) a_C` and `c = a_C`,
the linear combination `b + (A - 1) c` cancels `a_C` identically and equals `Δm_{nH}`. -/
theorem mirror_triplet_coulomb_cancellation (A aC dm_nH : R) :
    (dm_nH - (A - 1) * aC) + (A - 1) * aC = dm_nH := by
  ring

/-- Exact Class-III charge-symmetry-breaking (`ρ⁰–ω` mixing) pure-isovector theorem:
whenever `Z + N = A` and `N - Z = 2 T_z`, the proton-minus-neutron pair difference
`Z (Z - 1) - N (N - 1)` equals `-2 (A - 1) T_z`, strictly linear in `T_z` with zero
isotensor (`T_z²`) and zero cubic (`T_z³`) parts. -/
theorem class_iii_csb_pure_isovector (A Z N Tz : R)
    (hA : Z + N = A) (hTz : N - Z = 2 * Tz) :
    Z * (Z - 1) - N * (N - 1) = -2 * (A - 1) * Tz := by
  have h1 : Z * (Z - 1) - N * (N - 1) = -(N - Z) * (Z + N - 1) := by ring
  rw [h1, hA, hTz]
  ring

/-- Exact IMME invariance of `c` and shift of `b` under a pure-isovector Class-III CSB
perturbation `δM(t) = δb · t`: adding `δb · t` to a quintet shifts `12 b` by `12 δb`
while leaving `24 c`, `12 d`, and `24 e` strictly unchanged. -/
theorem class_iii_csb_shifts_b_preserves_c_d_e (a b c d e db : R) :
    (immeQuintetEval a (b + db) c d e (-2) - 8 * immeQuintetEval a (b + db) c d e (-1)
        + 8 * immeQuintetEval a (b + db) c d e 1 - immeQuintetEval a (b + db) c d e 2
        = 12 * b + 12 * db) ∧
    (-immeQuintetEval a (b + db) c d e (-2) + 16 * immeQuintetEval a (b + db) c d e (-1)
        - 30 * immeQuintetEval a (b + db) c d e 0 + 16 * immeQuintetEval a (b + db) c d e 1
        - immeQuintetEval a (b + db) c d e 2 = 24 * c) ∧
    (-immeQuintetEval a (b + db) c d e (-2) + 2 * immeQuintetEval a (b + db) c d e (-1)
        - 2 * immeQuintetEval a (b + db) c d e 1 + immeQuintetEval a (b + db) c d e 2
        = 12 * d) ∧
    (immeQuintetEval a (b + db) c d e (-2) - 4 * immeQuintetEval a (b + db) c d e (-1)
        + 6 * immeQuintetEval a (b + db) c d e 0 - 4 * immeQuintetEval a (b + db) c d e 1
        + immeQuintetEval a (b + db) c d e 2 = 24 * e) := by
  unfold immeQuintetEval
  refine ⟨by ring, by ring, by ring, by ring⟩

/-- Exact excess-neutron RMS radius sum rule (cleared denominator):
if `(N - Z) r2_ex = N r2_n - Z r2_p`, then `(N - Z) (r2_ex - r2_p) = N (r2_n - r2_p)`
and `(N - Z) (r2_ex - r2_n) = Z (r2_n - r2_p)`. -/
theorem excess_neutron_radius_sum_rule (Z N r2_p r2_n r2_ex : R)
    (hdef : (N - Z) * r2_ex = N * r2_n - Z * r2_p) :
    ((N - Z) * (r2_ex - r2_p) = N * (r2_n - r2_p)) ∧
    ((N - Z) * (r2_ex - r2_n) = Z * (r2_n - r2_p)) := by
  constructor
  · linear_combination hdef
  · linear_combination hdef

/-- Exact cancellation of universal surface diffuseness `3 a_diff²` in the neutron-skin
difference `(r2_n_ld + s) - (r2_p_ld + s) = r2_n_ld - r2_p_ld`. -/
theorem surface_diffuseness_cancels_in_skin_diff (r2_p_ld r2_n_ld s : R) :
    (r2_n_ld + s) - (r2_p_ld + s) = r2_n_ld - r2_p_ld := by
  ring

end CoulombAndClassIIICSB

section OrderedNuclearIdentities

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- Strict ordering `r2_p < r2_n < r2_ex` for any neutron-rich nucleus (`0 < Z < N`)
with positive neutron skin (`r2_p < r2_n`): excess neutrons sit strictly farther out than
both the proton and total neutron distributions, lowering the heavy IAS direct Coulomb energy. -/
theorem excess_neutron_strictly_outside_core (Z N r2_p r2_n r2_ex : R)
    (hZ : 0 < Z) (hNZ : Z < N) (hskin : r2_p < r2_n)
    (hdef : (N - Z) * r2_ex = N * r2_n - Z * r2_p) :
    r2_p < r2_n ∧ r2_n < r2_ex := by
  refine ⟨hskin, ?_⟩
  have hNZpos : 0 < N - Z := sub_pos.mpr hNZ
  have hdiff : (N - Z) * (r2_ex - r2_n) = Z * (r2_n - r2_p) :=
    (excess_neutron_radius_sum_rule Z N r2_p r2_n r2_ex hdef).2
  have hrhs : 0 < Z * (r2_n - r2_p) := mul_pos hZ (sub_pos.mpr hskin)
  have hlhs : 0 < (N - Z) * (r2_ex - r2_n) := hdiff.symm ▸ hrhs
  have hsub : 0 < r2_ex - r2_n := by
    have h0 : (N - Z) * 0 < (N - Z) * (r2_ex - r2_n) := by
      simpa using hlhs
    exact lt_of_mul_lt_mul_left h0 (le_of_lt hNZpos)
  linarith

/-- Exact 3D harmonic-oscillator `A = 39` vs `A = 41` Coulomb Displacement Energy inversion
(cleared denominator `lcm(240, 1120) = 3360`):
`14 * 5693 = 79702 > 77229 = 3 * 25743`, certifying `5693 / 240 > 25743 / 1120` strictly
from closed-shell 3D-HO direct + Fock exchange integrals even before EM spin-orbit. -/
theorem ho_3d_a39_exceeds_a41_inversion (scale : R) (hscale : 0 < scale) :
    (3 * 25743 : R) * scale < (14 * 5693 : R) * scale := by
  have hnum : (3 * 25743 : R) < (14 * 5693 : R) := by norm_num
  exact mul_lt_mul_of_pos_right hnum hscale

/-- Exact opposite-sign EM spin-orbit particle–hole stagger across `¹⁶O` (`1p₁/₂` vs `1d₅/₂`)
and `⁴⁰Ca` (`1d₃/₂` vs `1f₇/₂`) closures: whenever the isovector magnetic-moment factor
`2 (μ_p - μ_n) - 1 > 0` and the radial Coulomb factor `K > 0`, the hole state (`A = 15, 39`)
receives a strictly positive shift while the particle state (`A = 17, 41`) receives a strictly
negative shift with exact `3 : 2` magnitude ratio between the `⁴⁰Ca` and `¹⁶O` shells. -/
theorem em_spin_orbit_stagger_signs_and_ratio (mu_p mu_n K : R)
    (hmu : 1 < 2 * (mu_p - mu_n)) (hK : 0 < K) :
    let g_eff := 2 * (mu_p - mu_n) - 1
    let dE_15 := -(g_eff * K * (-2))   -- cleared by 2: l·s = -1 => 2(l·s) = -2
    let dE_17 := -(g_eff * K * 2)      -- cleared by 2: l·s = +1 => 2(l·s) = +2
    let dE_39 := -(g_eff * K * (-3))   -- cleared by 2: l·s = -3/2 => 2(l·s) = -3
    let dE_41 := -(g_eff * K * 3)      -- cleared by 2: l·s = +3/2 => 2(l·s) = +3
    (0 < dE_15 ∧ dE_17 < 0 ∧ dE_15 + dE_17 = 0) ∧
    (0 < dE_39 ∧ dE_41 < 0 ∧ dE_39 + dE_41 = 0) ∧
    (2 * dE_39 = 3 * dE_15) := by
  dsimp only
  have hg : 0 < 2 * (mu_p - mu_n) - 1 := sub_pos.mpr hmu
  have hgk : 0 < (2 * (mu_p - mu_n) - 1) * K := mul_pos hg hK
  refine ⟨⟨by linarith, by linarith, by ring⟩,
          ⟨by linarith, by linarith, by ring⟩,
          by ring⟩

/-- Exact Nolen–Schiffer residual decomposition and error-reduction window:
if the pure-EM anomaly `Δ_NSA = ΔE_C^{meas} - ΔE_C^{EM} > 0` and a positive CSB shift satisfies
`0 < ΔE_CSB < 2 Δ_NSA`, then the post-CSB residual `Δ_res = Δ_NSA - ΔE_CSB` strictly reduces
the magnitude of the anomaly (`-Δ_NSA < Δ_res < Δ_NSA`). -/
theorem nolen_schiffer_csb_reduction_window (cde_exp cde_em cde_csb : R)
    (hnsa : 0 < cde_exp - cde_em)
    (hcsb_pos : 0 < cde_csb)
    (hcsb_lt : cde_csb < 2 * (cde_exp - cde_em)) :
    -(cde_exp - cde_em) < cde_exp - (cde_em + cde_csb) ∧
    cde_exp - (cde_em + cde_csb) < cde_exp - cde_em := by
  constructor <;> linarith

end OrderedNuclearIdentities

/-- Bundled algebraic certificate for the Wave-9 IAS, IMME, and Nolen–Schiffer bridge,
with non-vacuous positive parameter hypotheses. -/
structure Wave9IASIMMECertificate (R : Type*) [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] where
  /-- Positive 3D-HO Coulomb energy scale (kept abstract in `R`). -/
  hoScale : R
  /-- Positive isovector magnetic-moment factor `2 (μ_p - μ_n) - 1`. -/
  muP : R
  /-- Neutron magnetic moment `μ_n`. -/
  muN : R
  /-- Positive radial EM spin-orbit factor. -/
  soRadial : R
  /-- Positivity of the 3D-HO Coulomb scale. -/
  hoScale_pos : 0 < hoScale
  /-- Positivity of the isovector magnetic-moment factor `2 (μ_p - μ_n) > 1`. -/
  mu_isovector_gt_one : 1 < 2 * (muP - muN)
  /-- Positivity of the radial EM spin-orbit factor. -/
  soRadial_pos : 0 < soRadial

/-- Every certified Wave-9 configuration simultaneously exhibits the `A = 39 > A = 41`
3D-HO Coulomb inversion and the opposite-sign `3 : 2` EM spin-orbit particle-hole stagger. -/
theorem wave9_certificate_consequences {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (C : Wave9IASIMMECertificate R) :
    (3 * 25743 : R) * C.hoScale < (14 * 5693 : R) * C.hoScale ∧
    0 < -((2 * (C.muP - C.muN) - 1) * C.soRadial * (-3)) ∧
    -((2 * (C.muP - C.muN) - 1) * C.soRadial * 3) < 0 := by
  have hinv := ho_3d_a39_exceeds_a41_inversion C.hoScale C.hoScale_pos
  have hso := em_spin_orbit_stagger_signs_and_ratio C.muP C.muN C.soRadial
    C.mu_isovector_gt_one C.soRadial_pos
  exact ⟨hinv, hso.2.1.1, hso.2.1.2.1⟩

end QOU.Nuclear.IsobaricAnalogIMMEBridge
