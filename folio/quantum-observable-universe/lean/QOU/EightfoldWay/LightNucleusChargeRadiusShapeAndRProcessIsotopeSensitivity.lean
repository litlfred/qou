import Mathlib.Algebra.Ring.Basic
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# Light-Nucleus Charge-Radius Moment Algebra, Density-Shape Ceiling & Cancellation Guard (`qou-jogb`, `qou-usft`), and Far-From-Stability r-Process Isotopic Discriminators (`qou-fu7d`, `qou-ihtw`)

Stage-`T2` (`[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`,
`0 sorry`, `0` custom axioms, `0 noncomputable`, `0` array/grid or linear-space imports,
`0` choice tactics, `0` division-ring/field or real/complex imports, `0` empirical literals)
formalization draining the final four concrete `todo` beans of the `qou-8lxd` Eightfold Way
milestone:

1. **Beans `qou-jogb` & `qou-usft` — Three-Route Charge-Radius Equivalence, Binding-Length
   Monotonicity, Two-Error Cancellation Guard, Classical Shape Ordering, & Trace-Space Boundary:**
   - **Three-route second-moment equivalence (`three_route_charge_radius_second_moment_equivalence`,
     `qou-jogb`):** Over `[CommRing R]`, proves that for the formal form-factor expansion
     `G_E(u) = G_0 - c_2 u + c_4 u²` (`u = Q²`), `-6 G_E'(0) = 6 c_2 = M_2` matches the second
     radial charge moment `M_2 = ⟨r²⟩` and drives the finite-size bound-state contact shift
     `ΔE_FS = κ_wf · M_2 = -6 κ_wf · G_E'(0)` without transverse-plane momentum-space imports,
     while the generation-dependent Reeb harmonic difference `(γ_{ℓ₂} - γ_{ℓ₁}) ħ_q` (`ħ_q = 1 - q⁻¹`)
     vanishes at `q = 1` and scales linearly with `ħ_q` on deformed patches `q(x) > 1`.
   - **Binding-length monotonicity & two-error cancellation guard
     (`binding_length_monotonicity_and_cde_cancellation_guard`, `qou-usft` Steps 2 & R2):**
     Over `[IsStrictOrderedRing R]`, proves from cleared `2 μ S R² = H²` (`μ > 0, H > 0`) that
     `0 < S_QOU < S_AME ⟹ R_AME² < R_QOU² ∧ R_AME < R_QOU` (explaining why replacing empirical
     `S_AME` by QOU's currently underbound `A = 3` separation energy `S_QOU` flips `R` from
     `-6.26%` to `+37.82%`), and proves that an undersized radius `0 < R_1 < R_true` inflates
     Coulomb energy `E_{C,1} > E_{C,true}` (`ε_R = E_{C,1} - E_{C,true} > 0`) in the opposite
     direction to an omitted positive strong-CSB term `δ_CSB > 0`, shrinking the squared residual
     `(E_{C,1} - Δ_true)² < (E_{C,true} - Δ_true)²` whenever `0 < ε_R < 2 δ_CSB` purely by
     two-error cancellation.
   - **Corrected classical squared shape-factor ordering & Bożejko–Speicher `q > 1` obstruction
     (`classical_shape_factor_ordering_and_bozejko_speicher_obstruction`, `qou-usft` Steps 3–4,
     R5, & 2026-11-27 exponential correction):** Proves with cleared denominators for any
     `π_R` satisfying `25/8 < π_R < 22/7` that
     `f_unif² = 27/125 < f_Gauss² = 3/(4 π_R) < f_shell² = 1/4 < 27/100 < 28/100 < f_exp² = 75/256`
     (bracketing `³He`'s zero-CSB required `f_req² ≈ 0.27187` strictly between Gaussian and
     exponential, reflecting the `2026-11-27` `f_exp = 5√3/16` correction), proves `h_q = q - q⁻¹`
     exceeds `19/100` whenever `q ≥ 11/10`, proves Bożejko–Speicher compact-support `q_BS`-Gaussian
     positivity `1 - q_BS > 0` fails on every QOU patch `q(x) > 1`, and isolates zero-instance
     `SpatialChargeDensityFromBraidTracePremise` (`selected = "none"`, respecting `qou-7e67` no-`CAL-4`).

2. **Beans `qou-fu7d` & `qou-ihtw` — Reticulum II Elemental-vs-Isotopic Discriminator,
   Non-Transfer of Dead `α_EM` Drift Bounds, & GW170817 Sr II Far-From-Stability Sensitivity:**
   - **Elemental kernel vs hyperfine/isotope-shift separation & sensitivity non-transfer
     (`elemental_kernel_vs_isotopic_hyperfine_discriminator_and_non_transfer`, `qou-fu7d`):**
     Over `[CommRing R]`, proves that total elemental abundance `∑_i Y_i` is completely blind to
     every zero-sum isotopic redistribution (`∑_i ΔY_i = 0`), whereas the isotope-shift /
     hyperfine centroid functional `∑_i ν_i Y_i` shifts by `δ (ν_i - ν_j) ≠ 0` on pairwise
     transfers `δ (e_i - e_j)` whenever `ν_i ≠ ν_j`, and proves via cleared sensitivity inversion
     `B_O · S_O = σ_O` that the `qou-ultb` actinide `α_EM`-variation looseness does not transfer
     to nuclear observables with independent slopes `S_nuc`.
   - **Far-from-stability `Q_β` and `S_{2n}` neutron-excess `q`-derivative amplification
     (`rprocess_qbeta_and_s2n_neutron_excess_q_sensitivity`, `qou-ihtw`):**
     Over `[CommRing R]` / `[IsStrictOrderedRing R]`, proves exact cleared polynomial identities
     for isobaric `β⁻` transition `(N - Z)² - (N - Z - 2)² = 4(N - Z - 1)`, discrete proton-pair
     increment `(Z + 1)Z - Z(Z - 1) = 2Z`, and two-neutron separation numerator
     `A(D - 2)² - (A - 2)D² = -(2 D² + 4(2Z - 1)D - 8Z)` (`D = N - Z`, `A = 2Z + D`), together
     with positivity of the logarithmic `q`-derivatives `D_q λ̃_C(q) = 6(q⁶ + q⁻⁶) > 0` and
     `D_q ã_asym(q) = 3(7(q⁷ - q⁻⁷) + 10(q⁵ - q⁻⁵) + 6(q³ - q⁻³) + 2(q - q⁻¹)) > 0` on every
     patch `q(x) > 1` — establishing linear `(N - Z)` growth of the `Q_β` asymmetry `q`-slope and
     quadratic `(N - Z)` growth of the `S_{2n}` asymmetry `q`-slope along r-process isotopic chains
     (such as `Z = 38` Sr, `N = 50..62`), while isolating `RProcessAstrophysicalYieldTransportPremise`
     (`0` instances, `selected = "none"`).

Substrate deformation note: `q(x) > 1` is a **locally varying substrate deformation field**
across spatial/cosmic patches (increasing in gravitational cusps and approaching `1⁺` near
conformal/horizon boundaries); `q_0 ≈ 1.10997858` is solely our local solar/galactic ambient
patch benchmark (`q0Anchor = "proton"`).
-/

set_option autoImplicit false

namespace QOU.EightfoldWay

/-! ## Section 1: `qou-jogb` & `qou-usft` — Charge-Radius Moments, Shape Bounds & Cancellation Guard -/

/-- Formal quadratic form-factor polynomial `G_E(u) = G_0 - c_2 u + c_4 u²` in `u = Q² ∈ R`. -/
structure FormFactorTaylor2 (R : Type*) where
  G0 : R
  c2 : R
  c4 : R

/-- Evaluation of `G_E(u)` at momentum-transfer square `u = Q² ∈ R`. -/
def evalFormFactor {R : Type*} [CommRing R] (F : FormFactorTaylor2 R) (u : R) : R :=
  F.G0 - F.c2 * u + F.c4 * u ^ 2

/-- Formal first derivative `G_E'(0) = -c_2` at `u = Q² = 0`. -/
def formFactorSlopeAtZero {R : Type*} [CommRing R] (F : FormFactorTaylor2 R) : R :=
  -F.c2

/-- Cleared second radial charge moment `M_2 = ⟨r²⟩ = 6 c_2` (`G_0 = 1`). -/
def secondRadialMoment {R : Type*} [CommRing R] (F : FormFactorTaylor2 R) : R :=
  6 * F.c2

/-- Finite-size s-wave bound-state contact energy shift `ΔE_FS = κ_wf · M_2`. -/
def finiteSizeEnergyShift {R : Type*} [CommRing R] (kappa_wf M2 : R) : R :=
  kappa_wf * M2

/-- Generation-dependent Reeb harmonic effective second-moment shift `M_2 + γ_ℓ · ħ_q`
(`ħ_q = 1 - q⁻¹`, `rem:proton-radius-puzzle`). -/
def reebDressedSecondMoment {R : Type*} [CommRing R] (M2_bare gamma_lep q_inv : R) : R :=
  M2_bare + gamma_lep * (1 - q_inv)

/-- **Theorem (`three_route_charge_radius_second_moment_equivalence`, Bean `qou-jogb`).**
Over any `[CommRing R]`:
1. The form-factor slope route `-6 G_E'(0)` and the density second-moment route `M_2 = 6 c_2`
   are algebraically identical (`-6 G_E'(0) = M_2`), with `G_E(0) - G_E(u) = u (c_2 - c_4 u)`;
2. The bound-state finite-size energy-shift route satisfies
   `ΔE_FS = κ_wf · M_2 = -6 κ_wf · G_E'(0)` without requiring transverse-plane momentum geometry;
3. The generation difference between two lepton probes (`ℓ₂` vs `ℓ₁`, e.g. muonic vs electronic
   hydrogen in `rem:proton-radius-puzzle`) equals `(γ_{ℓ₂} - γ_{ℓ₁})(1 - q⁻¹)`, vanishing at
   `q = 1` (`q⁻¹ = 1`). -/
theorem three_route_charge_radius_second_moment_equivalence {R : Type*} [CommRing R]
    (F : FormFactorTaylor2 R) (u kappa_wf gamma1 gamma2 q_inv : R) :
    -6 * formFactorSlopeAtZero F = secondRadialMoment F ∧
      evalFormFactor F 0 - evalFormFactor F u = u * (F.c2 - F.c4 * u) ∧
      finiteSizeEnergyShift kappa_wf (secondRadialMoment F) =
        -6 * kappa_wf * formFactorSlopeAtZero F ∧
      reebDressedSecondMoment (secondRadialMoment F) gamma2 q_inv -
        reebDressedSecondMoment (secondRadialMoment F) gamma1 q_inv =
          (gamma2 - gamma1) * (1 - q_inv) ∧
      reebDressedSecondMoment (secondRadialMoment F) gamma2 1 -
        reebDressedSecondMoment (secondRadialMoment F) gamma1 1 = 0 := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · unfold formFactorSlopeAtZero secondRadialMoment
    ring
  · unfold evalFormFactor
    ring
  · unfold finiteSizeEnergyShift secondRadialMoment formFactorSlopeAtZero
    ring
  · unfold reebDressedSecondMoment
    ring
  · unfold reebDressedSecondMoment
    ring

/-- **Theorem (`binding_length_monotonicity_and_cde_cancellation_guard`, Bean `qou-usft` Steps 2 & R2).**
Over any `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`:
1. **Binding-length inverse monotonicity:** Given cleared separation-length relations
   `2 μ S_QOU R_QOU² = H²` and `2 μ S_AME R_AME² = H²` with `μ > 0`, `0 < S_QOU < S_AME`,
   `0 < R_QOU`, and `0 < R_AME`, one has `R_AME² < R_QOU²` and `R_AME < R_QOU` (an underbound
   predicted separation energy `S_QOU < S_AME` strictly inflates the binding-length radius).
2. **Two-error CDE cancellation guard:** Suppose the true mirror displacement is
   `Δ_true = E_{C,true} + δ_CSB` with omitted positive strong-CSB contribution `δ_CSB > 0`,
   while a zero-CSB Coulomb evaluation at an undersized radius `0 < R_1 < R_true` satisfies
   `E_{C,1} · R_1 = K = E_{C,true} · R_true` (`K > 0`). Then `ε_R := E_{C,1} - E_{C,true} > 0`,
   `E_{C,1} - Δ_true = ε_R - δ_CSB`, and whenever `ε_R < 2 δ_CSB`, the squared discrepancy
   strictly shrinks `(E_{C,1} - Δ_true)² < (E_{C,true} - Δ_true)²` purely by opposite-sign
   two-error cancellation. -/
theorem binding_length_monotonicity_and_cde_cancellation_guard {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (mu H S_QOU S_AME R_QOU R_AME K R_1 R_true E_C1 E_Ctrue delta_CSB : R)
    (hmu : 0 < mu)
    (hS_pos : 0 < S_QOU) (hS_lt : S_QOU < S_AME)
    (hRq_pos : 0 < R_QOU) (hRa_pos : 0 < R_AME)
    (h_bind_q : 2 * mu * S_QOU * R_QOU ^ 2 = H ^ 2)
    (h_bind_a : 2 * mu * S_AME * R_AME ^ 2 = H ^ 2)
    (hK_pos : 0 < K)
    (hR1_pos : 0 < R_1) (hR_lt : R_1 < R_true)
    (hEC1 : E_C1 * R_1 = K) (hECt : E_Ctrue * R_true = K)
    (hCSB_pos : 0 < delta_CSB)
    (h_under_twice : E_C1 - E_Ctrue < 2 * delta_CSB) :
    (R_AME ^ 2 < R_QOU ^ 2 ∧ R_AME < R_QOU) ∧
      (E_Ctrue < E_C1 ∧
        E_Ctrue < E_Ctrue + delta_CSB ∧
        E_C1 - (E_Ctrue + delta_CSB) = (E_C1 - E_Ctrue) - delta_CSB ∧
        (E_C1 - (E_Ctrue + delta_CSB)) ^ 2 <
          (E_Ctrue - (E_Ctrue + delta_CSB)) ^ 2) := by
  have h2mu_pos : 0 < 2 * mu := mul_pos (by norm_num) hmu
  have h2muS_pos : 0 < 2 * mu * S_QOU := mul_pos h2mu_pos hS_pos
  have h_sq_diff :
      2 * mu * S_QOU * (R_QOU ^ 2 - R_AME ^ 2) =
        2 * mu * (S_AME - S_QOU) * R_AME ^ 2 := by
    linear_combination h_bind_q - h_bind_a
  have h_rhs_pos : 0 < 2 * mu * (S_AME - S_QOU) * R_AME ^ 2 :=
    mul_pos (mul_pos h2mu_pos (sub_pos.mpr hS_lt)) (pow_pos hRa_pos 2)
  rw [← h_sq_diff] at h_rhs_pos
  have h_r2_sub_pos : 0 < R_QOU ^ 2 - R_AME ^ 2 := by
    by_contra hnot
    have hle : R_QOU ^ 2 - R_AME ^ 2 ≤ 0 := le_of_not_gt hnot
    have hmul_nonpos : 2 * mu * S_QOU * (R_QOU ^ 2 - R_AME ^ 2) ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (le_of_lt h2muS_pos) hle
    exact not_lt_of_ge hmul_nonpos h_rhs_pos
  have h_r2_lt : R_AME ^ 2 < R_QOU ^ 2 := sub_pos.mp h_r2_sub_pos
  have h_r_lt : R_AME < R_QOU := by
    have hfac : (R_QOU - R_AME) * (R_QOU + R_AME) = R_QOU ^ 2 - R_AME ^ 2 := by ring
    rw [← hfac] at h_r2_sub_pos
    have hsum_pos : 0 < R_QOU + R_AME := add_pos hRq_pos hRa_pos
    by_contra hnot
    have hle : R_QOU - R_AME ≤ 0 := sub_nonpos.mpr (le_of_not_gt hnot)
    have hmul_nonpos : (R_QOU - R_AME) * (R_QOU + R_AME) ≤ 0 :=
      mul_nonpos_of_nonpos_of_nonneg hle (le_of_lt hsum_pos)
    exact not_lt_of_ge hmul_nonpos h_r2_sub_pos
  -- Part 2: E_C1 > E_Ctrue and squared residual cancellation
  have hRtrue_pos : 0 < R_true := lt_trans hR1_pos hR_lt
  have hECt_pos : 0 < E_Ctrue := by
    by_contra hnot
    have hle : E_Ctrue ≤ 0 := le_of_not_gt hnot
    have hmul : E_Ctrue * R_true ≤ 0 :=
      mul_nonpos_of_nonpos_of_nonneg hle (le_of_lt hRtrue_pos)
    rw [hECt] at hmul
    exact not_lt_of_ge hmul hK_pos
  have hEC_diff_eq : (E_C1 - E_Ctrue) * R_1 = E_Ctrue * (R_true - R_1) := by
    linear_combination hEC1 - hECt
  have hEC_rhs_pos : 0 < E_Ctrue * (R_true - R_1) :=
    mul_pos hECt_pos (sub_pos.mpr hR_lt)
  rw [← hEC_diff_eq] at hEC_rhs_pos
  have h_eps_pos : 0 < E_C1 - E_Ctrue := by
    by_contra hnot
    have hle : E_C1 - E_Ctrue ≤ 0 := le_of_not_gt hnot
    have hmul : (E_C1 - E_Ctrue) * R_1 ≤ 0 :=
      mul_nonpos_of_nonpos_of_nonneg hle (le_of_lt hR1_pos)
    exact not_lt_of_ge hmul hEC_rhs_pos
  have hEC_lt : E_Ctrue < E_C1 := sub_pos.mp h_eps_pos
  have h_sq_shrink :
      (E_C1 - (E_Ctrue + delta_CSB)) ^ 2 <
        (E_Ctrue - (E_Ctrue + delta_CSB)) ^ 2 := by
    have h_diff_fac :
        (E_Ctrue - (E_Ctrue + delta_CSB)) ^ 2 -
          (E_C1 - (E_Ctrue + delta_CSB)) ^ 2 =
            (E_C1 - E_Ctrue) * (2 * delta_CSB - (E_C1 - E_Ctrue)) := by
      ring
    have h_prod_pos :
        0 < (E_C1 - E_Ctrue) * (2 * delta_CSB - (E_C1 - E_Ctrue)) :=
      mul_pos h_eps_pos (sub_pos.mpr h_under_twice)
    rw [← h_diff_fac] at h_prod_pos
    exact sub_pos.mp h_prod_pos
  exact ⟨⟨h_r2_lt, h_r_lt⟩, ⟨hEC_lt, lt_add_of_pos_right E_Ctrue hCSB_pos, by ring, h_sq_shrink⟩⟩

/-- **Theorem (`classical_shape_factor_ordering_and_bozejko_speicher_obstruction`, Bean `qou-usft` Steps 3–4, R5, & 2026-11-27 Correction).**
Over any `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`:
1. **Cleared classical squared shape-factor ordering:** For any `π_R ∈ R` satisfying the rational
   Archimedes bracket `25 < 8 π_R` and `7 π_R < 22` (`3.125 < π < 3.142857`), the exact classical
   squared Coulomb shape factors
   `f_unif² = 27/125`, `f_Gauss² = 3/(4 π_R)`, `f_shell² = 1/4`, and `f_exp² = 75/256`
   (together with the `³He` zero-CSB required interval `f_req² ∈ (27/100, 28/100)`) satisfy
   cleared strict inequalities:
   - `27 * (4 * π_R) < 3 * 125` (`f_unif² < f_Gauss²`),
   - `3 * 4 < 1 * (4 * π_R)` (`f_Gauss² < f_shell² = 1/4`),
   - `1 * 100 < 27 * 4` and `28 * 256 < 75 * 100` (`f_shell² < 27/100 < 28/100 < f_exp²`).
2. **Skein-step scale & Bożejko–Speicher `q > 1` obstruction:** On every deformed patch `q > 1`
   with `q * q_inv = 1` and `0 < q_inv`:
   - `0 < q - q_inv`, and whenever `10 * q ≥ 11` (`q ≥ 1.1`), `100 * (q - q_inv) > 19`
     (`h_q > 0.19`, exceeding the `16.46%` classical shape spread and `~7%` NSA);
   - The Bożejko–Speicher 1D compact-interval `q_BS`-Gaussian boundedness/positivity condition
     `0 < 1 - q` (and `0 < 1 - q²`) is **strictly false** (`1 - q < 0` and `1 - q² < 0`). -/
theorem classical_shape_factor_ordering_and_bozejko_speicher_obstruction {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (pi_R q q_inv : R)
    (hpi_lo : (25 : R) < 8 * pi_R) (hpi_hi : 7 * pi_R < 22)
    (hq_unit : q * q_inv = 1) (hq_gt1 : 1 < q) (hq_inv_pos : 0 < q_inv) :
    (27 * (4 * pi_R) < 3 * 125 ∧
      (3 : R) * 4 < 1 * (4 * pi_R) ∧
      (1 : R) * 100 < 27 * 4 ∧
      (28 : R) * 256 < 75 * 100) ∧
      (0 < q - q_inv ∧
        (10 * q ≥ 11 → 19 < 100 * (q - q_inv)) ∧
        1 - q < 0 ∧
        1 - q ^ 2 < 0) := by
  have h1 : 27 * (4 * pi_R) < 3 * 125 := by
    have hmul : 108 * (7 * pi_R) < 108 * 22 :=
      mul_lt_mul_of_pos_left hpi_hi (by norm_num)
    have hceil : (108 * 22 : R) < 7 * 375 := by norm_num
    have h7 : 7 * (27 * (4 * pi_R)) < 7 * (3 * 125) := by
      have heq1 : 7 * (27 * (4 * pi_R)) = 108 * (7 * pi_R) := by ring
      have heq2 : (7 * (3 * 125) : R) = 7 * 375 := by norm_num
      rw [heq1, heq2]
      exact lt_trans hmul hceil
    by_contra hnot
    have hge : (3 * 125 : R) ≤ 27 * (4 * pi_R) := le_of_not_gt hnot
    have h7ge : 7 * (3 * 125 : R) ≤ 7 * (27 * (4 * pi_R)) :=
      mul_le_mul_of_nonneg_left hge (by norm_num)
    exact not_lt_of_ge h7ge h7
  have h2 : (3 : R) * 4 < 1 * (4 * pi_R) := by
    have h24 : (24 : R) < 25 := by norm_num
    have h8 : (24 : R) < 8 * pi_R := lt_trans h24 hpi_lo
    by_contra hnot
    have hge : 1 * (4 * pi_R) ≤ (3 : R) * 4 := le_of_not_gt hnot
    have h2ge : 2 * (1 * (4 * pi_R)) ≤ 2 * ((3 : R) * 4) :=
      mul_le_mul_of_nonneg_left hge (by norm_num)
    have heqL : 2 * (1 * (4 * pi_R)) = 8 * pi_R := by ring
    have heqR : (2 * ((3 : R) * 4) : R) = 24 := by norm_num
    rw [heqL, heqR] at h2ge
    exact not_lt_of_ge h2ge h8
  have h_inv_lt1 : q_inv < 1 := by
    have hp : 0 < (q - 1) * q_inv := mul_pos (sub_pos.mpr hq_gt1) hq_inv_pos
    have hid : (q - 1) * q_inv = 1 - q_inv := by linear_combination hq_unit
    rw [hid] at hp
    exact sub_pos.mp hp
  have h_hq_pos : 0 < q - q_inv := sub_pos.mpr (lt_trans h_inv_lt1 hq_gt1)
  have h_patch11 : 10 * q ≥ 11 → 19 < 100 * (q - q_inv) := by
    intro h10
    have hq_inv_le : 11 * q_inv ≤ 10 := by
      have hdiff : 0 ≤ (10 * q - 11) * q_inv :=
        mul_nonneg (sub_nonneg.mpr h10) (le_of_lt hq_inv_pos)
      have hid : (10 * q - 11) * q_inv = 10 - 11 * q_inv := by
        linear_combination 10 * hq_unit
      rw [hid] at hdiff
      exact sub_nonneg.mp hdiff
    -- Multiply 19 < 100*(q - q_inv) by 110: 2090 < 11000*(q - q_inv)
    -- 11000*q ≥ 1100 * 11 = 12100, and 11000*q_inv = 1000*(11*q_inv) ≤ 10000, diff ≥ 2100 > 2090!
    have h11000q : (12100 : R) ≤ 11000 * q := by
      have hm : 1100 * (11 : R) ≤ 1100 * (10 * q) :=
        mul_le_mul_of_nonneg_left h10 (by norm_num)
      have he1 : (1100 * (11 : R)) = 12100 := by norm_num
      have he2 : 1100 * (10 * q) = 11000 * q := by ring
      rwa [he1, he2] at hm
    have h11000inv : 11000 * q_inv ≤ 10000 := by
      have hm : 1000 * (11 * q_inv) ≤ 1000 * (10 : R) :=
        mul_le_mul_of_nonneg_left hq_inv_le (by norm_num)
      have he1 : 1000 * (11 * q_inv) = 11000 * q_inv := by ring
      have he2 : (1000 * (10 : R)) = 10000 := by norm_num
      rwa [he1, he2] at hm
    have hdiff2100 : (2100 : R) ≤ 110 * (100 * (q - q_inv)) := by
      have hsub : (12100 : R) - 10000 ≤ 11000 * q - 11000 * q_inv :=
        sub_le_sub h11000q h11000inv
      have heL : ((12100 : R) - 10000) = 2100 := by norm_num
      have heR : 11000 * q - 11000 * q_inv = 110 * (100 * (q - q_inv)) := by ring
      rwa [heL, heR] at hsub
    have h2090 : 110 * (19 : R) < 110 * (100 * (q - q_inv)) :=
      lt_of_lt_of_le (by norm_num) hdiff2100
    by_contra hnot
    have hle : 100 * (q - q_inv) ≤ 19 := le_of_not_gt hnot
    have h110le : 110 * (100 * (q - q_inv)) ≤ 110 * (19 : R) :=
      mul_le_mul_of_nonneg_left hle (by norm_num)
    exact not_lt_of_ge h110le h2090
  have h_bs1 : 1 - q < 0 := sub_neg.mpr hq_gt1
  have h_bs2 : 1 - q ^ 2 < 0 := sub_neg.mpr (one_lt_pow₀ hq_gt1 (by decide))
  exact ⟨⟨h1, h2, by norm_num, by norm_num⟩, ⟨h_hq_pos, h_patch11, h_bs1, h_bs2⟩⟩

/-- Zero-instance premise carrier for Beans `qou-jogb` & `qou-usft` (`selected = "none"`,
respecting owner ruling `qou-7e67` rejecting any `CAL-4` measured charge-radius input):
isolates the open derivation of a 3D radial spatial charge profile (shape factor `f²` and
derived `A ≤ 4` three-body energy/separation scale) from QOU's trace-space / hyperbolic
substrate. -/
class SpatialChargeDensityFromBraidTracePremise (R : Type*) [CommRing R] where
  /-- Derived cleared squared Coulomb shape factor numerator & denominator for nucleon count `A`. -/
  derivedShapeSqNum : ℕ → R
  derivedShapeSqDen : ℕ → R
  /-- Derived parameter-free light-nucleus squared charge-radius moment `M_2(Z, A) ∈ R`. -/
  derivedSecondMoment : ℕ → ℕ → R

/-! ## Section 2: `qou-fu7d` & `qou-ihtw` — Reticulum II Isotopic Kernel & GW170817 Sr II Sensitivity -/

/-- Sum of a finite list of ring elements (elemental abundance `Y_Z = ∑_i Y_{Z, N_i}`). -/
def ringListSum {R : Type*} [CommRing R] : List R → R
  | [] => 0
  | x :: xs => x + ringListSum xs

/-- Elementwise sum of two isotopic abundance vectors. -/
def ringListAdd {R : Type*} [CommRing R] : List R → List R → List R
  | [], ys => ys
  | xs, [] => xs
  | x :: xs, y :: ys => (x + y) :: ringListAdd xs ys

/-- Isotope-shift / hyperfine weighted line-profile functional `∑_i ν_i Y_i`. -/
def hyperfineIsotopeFunctional {R : Type*} [CommRing R] : List R → List R → R
  | [], _ => 0
  | _, [] => 0
  | nu :: nus, y :: ys => nu * y + hyperfineIsotopeFunctional nus ys

private theorem ringListSum_add_same_len {R : Type*} [CommRing R] :
    ∀ (xs ys : List R), xs.length = ys.length →
      ringListSum (ringListAdd xs ys) = ringListSum xs + ringListSum ys
  | [], [], _ => by simp [ringListAdd, ringListSum]
  | _ :: _, [], h => by cases h
  | [], _ :: _, h => by cases h
  | x :: xs, y :: ys, h => by
      have hlen : xs.length = ys.length := Nat.succ.inj h
      simp only [ringListAdd, ringListSum, ringListSum_add_same_len xs ys hlen]
      ring

private theorem hyperfine_add_same_len {R : Type*} [CommRing R] :
    ∀ (nus xs ys : List R), nus.length = xs.length → xs.length = ys.length →
      hyperfineIsotopeFunctional nus (ringListAdd xs ys) =
        hyperfineIsotopeFunctional nus xs + hyperfineIsotopeFunctional nus ys
  | [], [], [], _, _ => by simp [ringListAdd, hyperfineIsotopeFunctional]
  | [], _ :: _, _, h1, _ => by cases h1
  | _ :: _, [], _, h1, _ => by cases h1
  | _ :: _, _ :: _, [], _, h2 => by cases h2
  | nu :: nus, x :: xs, y :: ys, h1, h2 => by
      have hl1 : nus.length = xs.length := Nat.succ.inj h1
      have hl2 : xs.length = ys.length := Nat.succ.inj h2
      simp only [ringListAdd, hyperfineIsotopeFunctional,
        hyperfine_add_same_len nus xs ys hl1 hl2]
      ring

/-- **Theorem (`elemental_kernel_vs_isotopic_hyperfine_discriminator_and_non_transfer`, Bean `qou-fu7d`).**
1. **Elemental kernel vs isotopic hyperfine separation:** Over any `[CommRing R]`, every
   equal-length isotopic redistribution `dY` with `∑_i dY_i = 0` produces **identically zero**
   change in total elemental abundance `Y_Z = ∑_i Y_i`, whereas for any 3-isotope hyperfine /
   isotope-shift profile `[ν₁, ν₂, ν₃]` (such as r-process `Eu II` / `Ba II` / `Sr II` lines in
   Reticulum II), a pairwise transfer `[δ, -δ, 0]` shifts the hyperfine functional by
   `δ (ν₁ - ν₂)` (strictly non-zero whenever `δ > 0` and `ν₁ ≠ ν₂` over `[IsStrictOrderedRing R]`).
2. **Non-transfer of the dead `qou-ultb` actinide `α_EM` bound:** Under cleared sensitivity
   inversion `B_α · S_α = σ_α` and `B_nuc · S_nuc = σ_nuc` (`S_α > 0, S_nuc > 0`),
   `B_nuc < B_α Longleftrightarrow σ_nuc · S_α < σ_α · S_nuc`; hence looseness on the `α_EM`
   channel never bounds a nuclear/isotopic channel with independent sensitivity `S_nuc`. -/
theorem elemental_kernel_vs_isotopic_hyperfine_discriminator_and_non_transfer {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (Y dY : List R) (nu1 nu2 nu3 y1 y2 y3 delta B_alpha S_alpha sig_alpha B_nuc S_nuc sig_nuc : R)
    (hlen : Y.length = dY.length) (hzero_sum : ringListSum dY = 0)
    (hS_alpha : 0 < S_alpha) (hS_nuc : 0 < S_nuc)
    (hinv_alpha : B_alpha * S_alpha = sig_alpha)
    (hinv_nuc : B_nuc * S_nuc = sig_nuc) :
    ringListSum (ringListAdd Y dY) = ringListSum Y ∧
      ringListSum [delta, -delta, (0 : R)] = 0 ∧
      hyperfineIsotopeFunctional [nu1, nu2, nu3]
        (ringListAdd [y1, y2, y3] [delta, -delta, 0]) -
        hyperfineIsotopeFunctional [nu1, nu2, nu3] [y1, y2, y3] =
          delta * (nu1 - nu2) ∧
      (0 < delta → nu1 ≠ nu2 → delta * (nu1 - nu2) ≠ 0) ∧
      (B_nuc < B_alpha ↔ sig_nuc * S_alpha < sig_alpha * S_nuc) := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · rw [ringListSum_add_same_len Y dY hlen, hzero_sum, add_zero]
  · simp [ringListSum]
  · simp only [ringListAdd, hyperfineIsotopeFunctional]
    ring
  · intro hdelta hnu_ne
    exact mul_ne_zero (ne_of_gt hdelta) (sub_ne_zero.mpr hnu_ne)
  · have hcross : (B_alpha - B_nuc) * (S_alpha * S_nuc) =
        sig_alpha * S_nuc - sig_nuc * S_alpha := by
      linear_combination S_nuc * hinv_alpha - S_alpha * hinv_nuc
    have hprod_pos : 0 < S_alpha * S_nuc := mul_pos hS_alpha hS_nuc
    constructor
    · intro hB_lt
      have hpos : 0 < (B_alpha - B_nuc) * (S_alpha * S_nuc) :=
        mul_pos (sub_pos.mpr hB_lt) hprod_pos
      rw [hcross] at hpos
      exact sub_pos.mp hpos
    · intro hsig_lt
      have hpos : 0 < sig_alpha * S_nuc - sig_nuc * S_alpha := sub_pos.mpr hsig_lt
      rw [← hcross] at hpos
      by_contra hnot
      have hle : B_alpha - B_nuc ≤ 0 := sub_nonpos.mpr (le_of_not_gt hnot)
      have hmul : (B_alpha - B_nuc) * (S_alpha * S_nuc) ≤ 0 :=
        mul_nonpos_of_nonpos_of_nonneg hle (le_of_lt hprod_pos)
      exact not_lt_of_ge hmul hpos

/-- Formal logarithmic `q`-derivative `D_q λ̃_C(q) = q d/dq (q⁶ - q⁻⁶) = 6(q⁶ + q⁻⁶)` of the
dimensionless Coulomb factor over `[CommRing R]`. -/
def logDerivCoulombQFactor {R : Type*} [CommRing R] (q q_inv : R) : R :=
  6 * (q ^ 6 + q_inv ^ 6)

/-- Formal logarithmic `q`-derivative `D_q ã_asym(q) = q d/dq (3[2]_q[7]_q)` of the
dimensionless asymmetry factor `3(q⁷ + 2q⁵ + 2q³ + 2q + 2q⁻¹ + 2q⁻³ + 2q⁻⁵ + q⁻⁷)` over
`[CommRing R]`. -/
def logDerivAsymQFactor {R : Type*} [CommRing R] (q q_inv : R) : R :=
  3 * (7 * (q ^ 7 - q_inv ^ 7) + 10 * (q ^ 5 - q_inv ^ 5) +
    6 * (q ^ 3 - q_inv ^ 3) + 2 * (q - q_inv))

/-- Cleared asymmetry numerator `(2Z + D)(D - 2)² - (2Z + D - 2) D²` entering two-neutron
separation `A(A - 2) · ΔE_asym^{(S_{2n})}(Z, N)` with `D = N - Z` and `A = 2Z + D`. -/
def s2nClearedAsymNumerator {R : Type*} [CommRing R] (Z D : R) : R :=
  (2 * Z + D) * (D - 2) ^ 2 - (2 * Z + D - 2) * D ^ 2

/-- **Theorem (`rprocess_qbeta_and_s2n_neutron_excess_q_sensitivity`, Bean `qou-ihtw`).**
Over any `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` on a deformed patch `q > 1`
with `q * q_inv = 1` and `0 < q_inv`:
1. **Isobaric `β⁻` difference algebra:** Under `(Z, N) → (Z + 1, N - 1)` at constant `A = Z + N`,
   `(N - Z)² - (N - Z - 2)² = 4(N - Z - 1)` and discrete proton-pair count increments by
   `(Z + 1)Z - Z(Z - 1) = 2Z`.
2. **Two-neutron separation `S_{2n}` cleared asymmetry numerator:** For `D = N - Z` and
   `A = 2Z + D`, `s2nClearedAsymNumerator Z D = -(2 D² + 4(2Z - 1)D - 8Z)`, which is strictly
   negative and strictly decreasing (increasing in magnitude) with neutron excess `D` for all
   `Z ≥ 1` and `2 ≤ D₁ < D₂`.
3. **Strict positivity & `(N - Z)` amplification of logarithmic `q`-derivatives:**
   At `q = 1`, `logDerivAsymQFactor 1 1 = 0` (bar-symmetric critical point) and
   `logDerivCoulombQFactor 1 1 = 12`, whereas on every deformed patch `q > 1`, both
   `0 < logDerivCoulombQFactor q q_inv` and `0 < logDerivAsymQFactor q q_inv`, so between two
   isotopes `N₁ < N₂` of the same element `Z` (such as `Z = 38` Sr along the r-process waiting
   chain feeding GW170817 Sr II), the `Q_β` asymmetry `q`-slope grows strictly by
   `4(N₂ - N₁) · logDerivAsymQFactor q q_inv > 0`. -/
theorem rprocess_qbeta_and_s2n_neutron_excess_q_sensitivity {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q q_inv Z N N1 N2 D1 D2 : R)
    (hq_unit : q * q_inv = 1) (hq_gt1 : 1 < q) (hq_inv_pos : 0 < q_inv)
    (hZ : 1 ≤ Z) (hN12 : N1 < N2) (hD1 : 2 ≤ D1) (hD12 : D1 < D2) :
    ((N - Z) ^ 2 - (N - Z - 2) ^ 2 = 4 * (N - Z - 1) ∧
      (Z + 1) * Z - Z * (Z - 1) = 2 * Z) ∧
      (s2nClearedAsymNumerator Z D1 = -(2 * D1 ^ 2 + 4 * (2 * Z - 1) * D1 - 8 * Z) ∧
        s2nClearedAsymNumerator Z D1 < 0 ∧
        s2nClearedAsymNumerator Z D2 < s2nClearedAsymNumerator Z D1) ∧
      (logDerivAsymQFactor (1 : R) 1 = 0 ∧
        logDerivCoulombQFactor (1 : R) 1 = 12 ∧
        0 < logDerivCoulombQFactor q q_inv ∧
        0 < logDerivAsymQFactor q q_inv ∧
        0 < 4 * (N2 - Z - 1) * logDerivAsymQFactor q q_inv -
              4 * (N1 - Z - 1) * logDerivAsymQFactor q q_inv) := by
  have h_s2n_id : ∀ D : R,
      s2nClearedAsymNumerator Z D = -(2 * D ^ 2 + 4 * (2 * Z - 1) * D - 8 * Z) := by
    intro D
    unfold s2nClearedAsymNumerator
    ring
  have hD1_neg : s2nClearedAsymNumerator Z D1 < 0 := by
    rw [h_s2n_id D1]
    -- 2 D1^2 + 4(2Z-1)D1 - 8Z = 2(D1 - 2)(D1 + 4Z) + 4 D1 + 8Z*(...): let's rewrite cleanly!
    -- Check: 2*(D1 - 2)*(D1 + 2) + 8*(Z - 1)*(D1 - 1) + 4*(D1 - 2) + 8 > 0!
    -- Let's check exact identity:
    -- 2*(D1 - 2)^2 + (8*Z + 4)*(D1 - 2) + 8*Z = 2*(D1^2 - 4*D1 + 4) + 8*Z*D1 - 16*Z + 4*D1 - 8 + 8*Z
    -- = 2*D1^2 - 4*D1 + 8*Z*D1 - 8*Z = 2*D1^2 + 4*(2*Z - 1)*D1 - 8*Z!!
    have h_decomp :
        2 * D1 ^ 2 + 4 * (2 * Z - 1) * D1 - 8 * Z =
          2 * (D1 - 2) ^ 2 + (8 * Z + 4) * (D1 - 2) + 8 * Z := by
      ring
    rw [h_decomp]
    have h_d1_sub : 0 ≤ D1 - 2 := sub_nonneg.mpr hD1
    have h_z_pos : 0 < Z := lt_of_lt_of_le zero_lt_one hZ
    have h_t1 : 0 ≤ 2 * (D1 - 2) ^ 2 := mul_nonneg (by norm_num) (pow_nonneg h_d1_sub 2)
    have h_8z4 : 0 ≤ 8 * Z + 4 :=
      add_nonneg (mul_nonneg (by norm_num) (le_of_lt h_z_pos)) (by norm_num)
    have h_t2 : 0 ≤ (8 * Z + 4) * (D1 - 2) := mul_nonneg h_8z4 h_d1_sub
    have h_t3 : 0 < 8 * Z := mul_pos (by norm_num) h_z_pos
    have h_sum_pos : 0 < 2 * (D1 - 2) ^ 2 + (8 * Z + 4) * (D1 - 2) + 8 * Z :=
      add_pos_of_nonneg_of_pos (add_nonneg h_t1 h_t2) h_t3
    exact neg_neg_of_pos h_sum_pos
  have hD_step : s2nClearedAsymNumerator Z D2 < s2nClearedAsymNumerator Z D1 := by
    have h_diff :
        s2nClearedAsymNumerator Z D1 - s2nClearedAsymNumerator Z D2 =
          (D2 - D1) * (2 * (D1 + D2) + 4 * (2 * Z - 1)) := by
      rw [h_s2n_id D1, h_s2n_id D2]
      ring
    have hD2_ge2 : 2 ≤ D2 := le_trans hD1 (le_of_lt hD12)
    have h_sumD_pos : 0 < 2 * (D1 + D2) := by
      have hD1_pos : 0 < D1 := lt_of_lt_of_le (by norm_num) hD1
      have hD2_pos : 0 < D2 := lt_of_lt_of_le (by norm_num) hD2_ge2
      exact mul_pos (by norm_num) (add_pos hD1_pos hD2_pos)
    have h_2z1_nonneg : 0 ≤ 4 * (2 * Z - 1) := by
      have hz2 : (1 : R) ≤ 2 * Z := by
        have h1 : (2 : R) ≤ 2 * Z := by
          simpa using mul_le_mul_of_nonneg_left hZ (by norm_num : (0 : R) ≤ 2)
        exact le_trans (by norm_num) h1
      exact mul_nonneg (by norm_num) (sub_nonneg.mpr hz2)
    have h_pos : 0 < (D2 - D1) * (2 * (D1 + D2) + 4 * (2 * Z - 1)) :=
      mul_pos (sub_pos.mpr hD12) (add_pos_of_pos_of_nonneg h_sumD_pos h_2z1_nonneg)
    rw [← h_diff] at h_pos
    exact sub_pos.mp h_pos
  -- q-derivative positivity for q > 1
  have h_inv_lt1 : q_inv < 1 := by
    have hp : 0 < (q - 1) * q_inv := mul_pos (sub_pos.mpr hq_gt1) hq_inv_pos
    have hid : (q - 1) * q_inv = 1 - q_inv := by linear_combination hq_unit
    rw [hid] at hp
    exact sub_pos.mp hp
  have hq_pos : 0 < q := lt_trans zero_lt_one hq_gt1
  have h_coul_deriv_pos : 0 < logDerivCoulombQFactor q q_inv := by
    unfold logDerivCoulombQFactor
    exact mul_pos (by norm_num) (add_pos (pow_pos hq_pos 6) (pow_pos hq_inv_pos 6))
  have h_pow_diff_pos : ∀ m : ℕ, 1 ≤ m → 0 < q ^ m - q_inv ^ m := by
    intro m hm
    have hqm : 1 < q ^ m := one_lt_pow₀ hq_gt1 (by omega)
    have hqim : q_inv ^ m < 1 := pow_lt_one₀ (le_of_lt hq_inv_pos) h_inv_lt1 (by omega)
    exact sub_pos.mpr (lt_trans hqim hqm)
  have h_asym_deriv_pos : 0 < logDerivAsymQFactor q q_inv := by
    unfold logDerivAsymQFactor
    have hp7 : 0 < 7 * (q ^ 7 - q_inv ^ 7) := mul_pos (by norm_num) (h_pow_diff_pos 7 (by decide))
    have hp5 : 0 < 10 * (q ^ 5 - q_inv ^ 5) := mul_pos (by norm_num) (h_pow_diff_pos 5 (by decide))
    have hp3 : 0 < 6 * (q ^ 3 - q_inv ^ 3) := mul_pos (by norm_num) (h_pow_diff_pos 3 (by decide))
    have hp1 : 0 < 2 * (q - q_inv) := mul_pos (by norm_num) (sub_pos.mpr (lt_trans h_inv_lt1 hq_gt1))
    exact mul_pos (by norm_num) (add_pos (add_pos (add_pos hp7 hp5) hp3) hp1)
  have h_qbeta_slope_inc :
      0 < 4 * (N2 - Z - 1) * logDerivAsymQFactor q q_inv -
            4 * (N1 - Z - 1) * logDerivAsymQFactor q q_inv := by
    have hfac :
        4 * (N2 - Z - 1) * logDerivAsymQFactor q q_inv -
          4 * (N1 - Z - 1) * logDerivAsymQFactor q q_inv =
            4 * (N2 - N1) * logDerivAsymQFactor q q_inv := by
      ring
    rw [hfac]
    exact mul_pos (mul_pos (by norm_num) (sub_pos.mpr hN12)) h_asym_deriv_pos
  refine ⟨⟨by ring, by ring⟩, ⟨h_s2n_id D1, hD1_neg, hD_step⟩, ⟨?_, ?_, h_coul_deriv_pos, h_asym_deriv_pos, h_qbeta_slope_inc⟩⟩
  · unfold logDerivAsymQFactor; norm_num
  · unfold logDerivCoulombQFactor; norm_num

/-- Zero-instance premise carrier for Beans `qou-fu7d` & `qou-ihtw` (`selected = "none"`):
isolates full astrophysical r-process reaction-network & radiation-hydrodynamics yield transport
(connecting the proved `(N - Z)`-amplified `S_{2n}` and `Q_β` nuclear-chart `q`-sensitivities to
observed Reticulum II isotopic line centroids or GW170817 kilonova Sr II spectra). -/
class RProcessAstrophysicalYieldTransportPremise (R : Type*) [CommRing R] where
  /-- Maps local patch `q(x)` to predicted freeze-out isotopic abundance vector for element `Z`. -/
  freezeOutIsotopicYields : ℕ → R → R → List R

end QOU.EightfoldWay
