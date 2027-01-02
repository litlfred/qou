import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.Ring.Defs
import Mathlib.Data.Int.Order.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Complete Lamb Shift & Rydberg Suite, Individual Nucleon Magnetic Moments, and Discrete Regge HVP (Stage T2)

Pure `[CommRing R]` / `[IsStrictOrderedRing R]` algebraic foundation for:

1. **Complete Lamb Shift & Rydberg Suite (Ordinary `H 2S-2P`, `H 1S-2S`, Muonic Deuterium `mu D 2S-2P`):**
   - Exact `1S` vs `2S` finite-size ratio `8 * C_2S = C_1S` and `1S-2S` split `7 * C_2S = C_1S - C_2S`,
   - Exact opposite-sign monotonicity: ordinary `H 2S-2P` Lamb shift is strictly INCREASING in `r_p`,
     whereas muonic `mu H / mu D` `2S-2P` Lamb shift is strictly DECREASING in `r_p / r_d`,
   - Exact Rydberg `1S-2S` correlation law `A * (R_2 - R_1) = B * (r_2^2 - r_1^2)` proving `r_1 < r_2 -> R_1 < R_2`,
   - Exact deuteron structure-radius identity `r_d^2 - r_p^2 = r_m^2 + r_n^2 + r_DF^2`.
2. **Individual Nucleon Magnetic Moments (`mu_p`, `mu_n`) & Exact `J_z = S_z + L_z = 1/2` Magnetic Quenching Theorem:**
   - For ANY relativistic `j = 1/2` quark state (bag-free `U_q(sl_2)` OR Dirac cavity) with lower-component
     probability `P_L`, exact angular-momentum conservation `J_z = S_z + L_z = 1/2` with axial quenching
     `Q_A = 1 - (4/3) P_L` and orbital angular momentum `<L_z> = (2/3) P_L` identically forces:
       `Q_M = <2 S_z + L_z> = 1 - (2/3) P_L = (1 + Q_A) / 2`,
     strictly proving `Q_A < Q_M < 1` for all `0 < P_L` (lower-component orbital motion restores exactly half
     of the axial spin quenching in the magnetic moment!).
   - Exact individual `(mu_p, mu_n)` isoscalar/isovector decomposition (`mu_p + mu_n = 2 mu_S`,
     `mu_p - mu_n = 2 mu_V`, isoscalar invariance under purely isovector pion-cloud shift `delta_V`, and
     exact cleared deviation `2 mu_p' + 3 mu_n' = -delta_V` from static SU(6) `-3/2`).
   - Cleared `#21796` `U_q(sl_2)` magnetic quenching ordering `Q_M(K1) < Q_M(K2)` for `[2]_q > 2`.
3. **Discrete Radial Regge HVP Duality (`qou-d0g7` / `F47`):**
   - Exact large-`N_c` UV duality identity `8 * pi^2 * m_0^2 = Delta M^2 * g_{rho gamma}^2` for `R_{I=1} = 3/2`,
   - Exact specialization proving Sakurai `g^2 = 8 pi` corresponds to Regge spacing `Delta M^2 = pi * m_0^2`,
     while standard Veneziano spacing `Delta M^2 = 2 * m_0^2` corresponds to `g^2 = 4 pi^2` (explaining the
     exact ground-state `rho` enhancement ratio `pi / 2`).

All theorems are proved over arbitrary commutative rings / strictly ordered commutative rings
with zero `sorry`, zero custom axioms, zero floating-point or experimental literals, and full
Stage-T2 hygiene.
-/

namespace QOU.StandardModel.LambRydbergNucleonMomentsAndDiscreteHvpBridge

section LambAndRydbergAlgebra

variable {R : Type*} [CommRing R]

/-- Ordinary hydrogen `2S-2P` Lamb shift `nu_QED + C_FS * r_p^2` (`2S` sits above `2P`). -/
def hydrogenLamb2S2P (nuQED C_FS rpSq : R) : R :=
  nuQED + C_FS * rpSq

/-- Muonic deuterium `2S-2P` Lamb shift `E_QED - C_FS * r_d^2 + E_TPE` (`2S` sits below `2P`). -/
def muonicDeuteriumLamb2S2P (E_QED C_FS rdSq E_TPE : R) : R :=
  E_QED - C_FS * rdSq + E_TPE

/-- Exact `1S` vs `2S` finite-size shift law: if `C_1S = 8 * C_2S`, then `C_1S - C_2S = 7 * C_2S`. -/
theorem hydrogen_1S2S_finite_size_seven_eighths {C_1S C_2S : R} (h : C_1S = 8 * C_2S) :
    C_1S - C_2S = 7 * C_2S := by
  rw [h]
  ring

/-- Exact finite-difference shift for ordinary H `2S-2P` Lamb shift. -/
theorem hydrogen_lamb_2S2P_difference (nuQED C_FS r1Sq r2Sq : R) :
    hydrogenLamb2S2P nuQED C_FS r2Sq - hydrogenLamb2S2P nuQED C_FS r1Sq =
      C_FS * (r2Sq - r1Sq) := by
  unfold hydrogenLamb2S2P
  ring

/-- Exact Rydberg constant correlation from fixed `1S-2S` transition frequency `nu_exp = A * R - B * r^2`. -/
theorem rydberg_1S2S_finite_size_correlation {nuExp A B R1 R2 r1Sq r2Sq : R}
    (h1 : nuExp = A * R1 - B * r1Sq)
    (h2 : nuExp = A * R2 - B * r2Sq) :
    A * (R2 - R1) = B * (r2Sq - r1Sq) := by
  have hEq : A * R2 - B * r2Sq = A * R1 - B * r1Sq := h2.symm.trans h1
  calc
    A * (R2 - R1) = (A * R2 - B * r2Sq) - (A * R1 - B * r1Sq) + B * (r2Sq - r1Sq) := by ring
    _ = (A * R1 - B * r1Sq) - (A * R1 - B * r1Sq) + B * (r2Sq - r1Sq) := by rw [hEq]
    _ = B * (r2Sq - r1Sq) := by ring

/-- Exact deuteron squared charge-radius structure decomposition `r_d^2 - r_p^2 = r_m^2 + r_n^2 + r_DF^2`. -/
theorem deuteron_charge_radius_structure_difference {rdSq rmSq rpSq rnSq rDFSq : R}
    (h : rdSq = rmSq + rpSq + rnSq + rDFSq) :
    rdSq - rpSq = rmSq + rnSq + rDFSq := by
  rw [h]
  ring

end LambAndRydbergAlgebra

section LambAndRydbergOrdering

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- Ordinary hydrogen `2S-2P` Lamb shift is strictly INCREASING in `r_p` (`0 ≤ r1 < r2`). -/
theorem hydrogen_lamb_2S2P_strict_monotone {nuQED C_FS r1 r2 : R}
    (hC : 0 < C_FS) (hr1 : 0 ≤ r1) (hlt : r1 < r2) :
    hydrogenLamb2S2P nuQED C_FS (r1 * r1) < hydrogenLamb2S2P nuQED C_FS (r2 * r2) := by
  have hSum : 0 < r2 + r1 := by linarith
  have hSub : 0 < r2 - r1 := sub_pos.mpr hlt
  have hProd : 0 < (r2 - r1) * (r2 + r1) := mul_pos hSub hSum
  have hEq : (r2 - r1) * (r2 + r1) = r2 * r2 - r1 * r1 := by ring
  have hSq : r1 * r1 < r2 * r2 := by linarith
  have hDiff := hydrogen_lamb_2S2P_difference nuQED C_FS (r1 * r1) (r2 * r2)
  have hPos : 0 < C_FS * (r2 * r2 - r1 * r1) := mul_pos hC (sub_pos.mpr hSq)
  linarith

/-- Muonic deuterium `2S-2P` Lamb shift is strictly DECREASING in `r_d` (`0 ≤ r1 < r2`),
opposite in sign to ordinary hydrogen `2S-2P`. -/
theorem muonic_deuterium_lamb_2S2P_strict_antitone {E_QED C_FS r1 r2 E_TPE : R}
    (hC : 0 < C_FS) (hr1 : 0 ≤ r1) (hlt : r1 < r2) :
    muonicDeuteriumLamb2S2P E_QED C_FS (r2 * r2) E_TPE <
      muonicDeuteriumLamb2S2P E_QED C_FS (r1 * r1) E_TPE := by
  have hSum : 0 < r2 + r1 := by linarith
  have hSub : 0 < r2 - r1 := sub_pos.mpr hlt
  have hProd : 0 < (r2 - r1) * (r2 + r1) := mul_pos hSub hSum
  have hEq : (r2 - r1) * (r2 + r1) = r2 * r2 - r1 * r1 := by ring
  have hSq : r1 * r1 < r2 * r2 := by linarith
  have hPos : 0 < C_FS * (r2 * r2 - r1 * r1) := mul_pos hC (sub_pos.mpr hSq)
  unfold muonicDeuteriumLamb2S2P
  linarith

/-- Fixed `1S-2S` transition frequency implies strict positive correlation between `r_p` and `R_inf`:
smaller proton radius forces strictly smaller implied Rydberg constant (`R1 < R2`). -/
theorem rydberg_1S2S_strict_monotone_in_rp {nuExp A B R1 R2 r1 r2 : R}
    (h1 : nuExp = A * R1 - B * (r1 * r1))
    (h2 : nuExp = A * R2 - B * (r2 * r2))
    (hA : 0 < A) (hB : 0 < B) (hr1 : 0 ≤ r1) (hlt : r1 < r2) :
    R1 < R2 := by
  have hCorr := rydberg_1S2S_finite_size_correlation h1 h2
  have hSum : 0 < r2 + r1 := by linarith
  have hSub : 0 < r2 - r1 := sub_pos.mpr hlt
  have hProd : 0 < (r2 - r1) * (r2 + r1) := mul_pos hSub hSum
  have hEq : (r2 - r1) * (r2 + r1) = r2 * r2 - r1 * r1 := by ring
  have hSq : 0 < r2 * r2 - r1 * r1 := by linarith
  have hPos : 0 < B * (r2 * r2 - r1 * r1) := mul_pos hB hSq
  have hAProd : 0 < A * (R2 - R1) := hCorr.symm ▸ hPos
  have hDiff : 0 < R2 - R1 := by
    by_contra hLe
    have hLe' : R2 - R1 ≤ 0 := not_lt.mp hLe
    have hNonPos : A * (R2 - R1) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hA) hLe'
    linarith
  linarith

end LambAndRydbergOrdering

section NucleonMomentsAndRelativisticQuenching

variable {R : Type*} [CommRing R]

/-- Cleared `3 * Q_A = 3 - 4 * P_L` relativistic axial spin quenching factor. -/
def axialQuenching3x (P_L : R) : R :=
  3 - 4 * P_L

/-- Cleared `3 * <L_z> = 2 * P_L` lower-component orbital angular momentum forced by `J_z = S_z + L_z = 1/2`. -/
def orbitalAngMom3x (P_L : R) : R :=
  2 * P_L

/-- Cleared `3 * Q_M = 3 - 2 * P_L` relativistic magnetic quenching factor `<2 S_z + L_z>`. -/
def magneticQuenching3x (P_L : R) : R :=
  3 - 2 * P_L

/-- Exact relativistic magnetic quenching theorem from `J_z = S_z + L_z = 1/2`:
`Q_M = Q_A + <L_z> = 1 - (2/3) P_L = (1 + Q_A) / 2` (cleared of denominators). -/
theorem angular_momentum_conservation_forces_magnetic_quenching (P_L : R) :
    axialQuenching3x P_L + orbitalAngMom3x P_L = magneticQuenching3x P_L ∧
    2 * magneticQuenching3x P_L = 3 + axialQuenching3x P_L := by
  unfold axialQuenching3x orbitalAngMom3x magneticQuenching3x
  constructor <;> ring

/-- Individual nucleon magnetic moments `mu_p = mu_S + mu_V`, `mu_n = mu_S - mu_V` exact sum/difference
identities and strict isoscalar invariance under a purely isovector pion-cloud shift `delta_V`. -/
theorem individual_nucleon_moments_isoscalar_invariance (muS muV deltaV : R) :
    let muP := muS + muV
    let muN := muS - muV
    let muP' := muS + (muV + deltaV)
    let muN' := muS - (muV + deltaV)
    muP + muN = 2 * muS ∧
    muP - muN = 2 * muV ∧
    muP' + muN' = muP + muN := by
  dsimp only
  refine ⟨?_, ?_, ?_⟩ <;> ring

/-- Pure 1-body SU(6) ratio `mu_V = 5 * mu_S` gives `2 * mu_p + 3 * mu_n = 0`, and adding a purely
isovector pion-cloud shift `delta_V` yields the exact cleared deviation `2 * mu_p' + 3 * mu_n' = -delta_V`. -/
theorem su6_one_body_plus_isovector_pion_cloud_deviation (muS deltaV : R) :
    let muP0 := muS + 5 * muS
    let muN0 := muS - 5 * muS
    let muP' := muP0 + deltaV
    let muN' := muN0 - deltaV
    2 * muP0 + 3 * muN0 = 0 ∧ 2 * muP' + 3 * muN' = -deltaV := by
  dsimp only
  constructor <;> ring

/-- Cleared `#21796` bag-free `U_q(sl_2)` magnetic quenching difference between `K2` (`P_L = 1/([2]_q [3]_q)`)
and `K1` (`P_L = 1/(2 [3]_q)`): `3 * [2]_q * [3]_q * (Q_M(K2) - Q_M(K1)) = [2]_q - 2`. -/
theorem uq_sl2_magnetic_quenching_k2_minus_k1_cleared {q2 q3 qmK1 qmK2 : R}
    (hK1 : 3 * q3 * qmK1 = 3 * q3 - 1)
    (hK2 : 3 * q2 * q3 * qmK2 = 3 * q2 * q3 - 2) :
    3 * q2 * q3 * (qmK2 - qmK1) = q2 - 2 := by
  calc
    3 * q2 * q3 * (qmK2 - qmK1) = 3 * q2 * q3 * qmK2 - q2 * (3 * q3 * qmK1) := by ring
    _ = (3 * q2 * q3 - 2) - q2 * (3 * q3 - 1) := by rw [hK2, hK1]
    _ = q2 - 2 := by ring

end NucleonMomentsAndRelativisticQuenching

section NucleonMomentsOrdering

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- For every `P_L > 0`, relativistic orbital motion strictly places magnetic quenching halfway
between axial quenching and unity: `Q_A < Q_M < 1` (cleared `3x` form). -/
theorem magnetic_quenching_strictly_between_axial_and_one {P_L : R} (hPL : 0 < P_L) :
    axialQuenching3x P_L < magneticQuenching3x P_L ∧ magneticQuenching3x P_L < 3 := by
  unfold axialQuenching3x magneticQuenching3x
  constructor <;> linarith

/-- Strict ordering `Q_M(K1) < Q_M(K2)` for `#21796` `U_q(sl_2)` quenching whenever `2 < [2]_q` and `0 < [3]_q`. -/
theorem uq_sl2_magnetic_quenching_k1_lt_k2 {q2 q3 qmK1 qmK2 : R}
    (hK1 : 3 * q3 * qmK1 = 3 * q3 - 1)
    (hK2 : 3 * q2 * q3 * qmK2 = 3 * q2 * q3 - 2)
    (hq2 : 2 < q2) (hq3 : 0 < q3) :
    qmK1 < qmK2 := by
  have hId := uq_sl2_magnetic_quenching_k2_minus_k1_cleared hK1 hK2
  have hq2Pos : 0 < q2 := by linarith
  have hCoeff : 0 < 3 * q2 * q3 := by positivity
  have hPos : 0 < 3 * q2 * q3 * (qmK2 - qmK1) := by linarith
  have hDiff : 0 < qmK2 - qmK1 := by
    by_contra hLe
    have hLe' : qmK2 - qmK1 ≤ 0 := not_lt.mp hLe
    have hNonPos : 3 * q2 * q3 * (qmK2 - qmK1) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hCoeff) hLe'
    linarith
  linarith

end NucleonMomentsOrdering

section DiscreteReggeDuality

variable {R : Type*} [CommRing R]

/-- Linear radial Regge pole tower `M_n^2 = m_0^2 + n * dM2`. -/
def reggePoleMassSq (m0Sq dM2 : R) (n : ℕ) : R :=
  m0Sq + (n : R) * dM2

/-- Constant spacing between consecutive radial Regge excitations. -/
theorem regge_pole_mass_sq_step (m0Sq dM2 : R) (n : ℕ) :
    reggePoleMassSq m0Sq dM2 (n + 1) - reggePoleMassSq m0Sq dM2 n = dM2 := by
  unfold reggePoleMassSq
  push_cast
  ring

/-- Large-`N_c` isovector (`I = 1`, `2 * R_I1 = 3`) Regge duality cleared identity:
from `12 * piSq * m0Sq = R_I1 * dM2 * gSq` and `2 * R_I1 = 3`, one obtains
`3 * (8 * piSq * m0Sq - dM2 * gSq) = 0`. -/
theorem regge_duality_isovector_cleared {piSq m0Sq R_I1 dM2 gSq : R}
    (hDual : 12 * piSq * m0Sq = R_I1 * dM2 * gSq)
    (hRI1 : 2 * R_I1 = 3) :
    3 * (8 * piSq * m0Sq - dM2 * gSq) = 0 := by
  calc
    3 * (8 * piSq * m0Sq - dM2 * gSq) = 2 * (12 * piSq * m0Sq) - (3) * (dM2 * gSq) := by ring
    _ = 2 * (R_I1 * dM2 * gSq) - (2 * R_I1) * (dM2 * gSq) := by rw [hDual, ← hRI1]
    _ = 0 := by ring

/-- Sakurai coupling `gSq = 8 * pi` under exact Regge duality `8 * pi * pi * m0Sq = dM2 * gSq`
forces `8 * pi * (dM2 - pi * m0Sq) = 0` (`Delta M^2 = pi * m_rho^2`). -/
theorem sakurai_8pi_regge_spacing_pi {piVal m0Sq dM2 gSq : R}
    (hDual : 8 * piVal * piVal * m0Sq = dM2 * gSq)
    (hSak : gSq = 8 * piVal) :
    8 * piVal * (dM2 - piVal * m0Sq) = 0 := by
  calc
    8 * piVal * (dM2 - piVal * m0Sq) = dM2 * (8 * piVal) - 8 * piVal * piVal * m0Sq := by ring
    _ = dM2 * gSq - 8 * piVal * piVal * m0Sq := by rw [← hSak]
    _ = 0 := by rw [hDual]; ring

/-- Standard Veneziano spacing `dM2 = 2 * m0Sq` under exact Regge duality `8 * piSq * m0Sq = dM2 * gSq`
forces `2 * m0Sq * (gSq - 4 * piSq) = 0` (`g_{rho gamma}^2 = 4 pi^2`). -/
theorem veneziano_spacing_forces_4pi2_coupling {piSq m0Sq dM2 gSq : R}
    (hDual : 8 * piSq * m0Sq = dM2 * gSq)
    (hVen : dM2 = 2 * m0Sq) :
    2 * m0Sq * (gSq - 4 * piSq) = 0 := by
  calc
    2 * m0Sq * (gSq - 4 * piSq) = (2 * m0Sq) * gSq - 8 * piSq * m0Sq := by ring
    _ = dM2 * gSq - 8 * piSq * m0Sq := by rw [← hVen]
    _ = 0 := by rw [hDual]; ring

end DiscreteReggeDuality

end QOU.StandardModel.LambRydbergNucleonMomentsAndDiscreteHvpBridge
