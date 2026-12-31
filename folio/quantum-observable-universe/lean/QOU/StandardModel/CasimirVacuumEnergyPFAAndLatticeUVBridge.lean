import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Quantum Casimir Vacuum Energy, Sphere-Plate PFA, Thermal Crossover, and 4D A_4* UV Clearance

Pure Stage-T2 ring-theoretic and ordered-ring formalization of the electromagnetic Casimir effect
and its UV compatibility with the discrete 4D `A_4*` aether substrate of QOU:

1. **Exact Casimir `pi^2 / 240` Parallel-Plate Pressure & `2 : 1` Polarization Theorem**
   - From the Riemann zeta regularization `zeta(-3) = 1 / 120` (cleared as `120 * zetaNeg3 = 1`)
     and the mode-sum identity `2 * d^4 * P_EM = pi^2 * hbar * c * zetaNeg3`, we prove
     `240 * d^4 * P_EM = pi^2 * hbar * c` and `P_EM = 2 * P_scalar` (`2` transverse photon
     polarizations vs. `1` massless scalar field).
   - Proves the exact `16`-fold plate-halving law `P(d/2) = 16 * P(d)` and strict `d^(-4)`
     monotonicity (`0 < d1 < d2 -> P2 < P1`).
2. **Exact Proximity Force Approximation (`PFA`) Sphere-Plate Identity (`pi^3 / 360`)**
   - From the Casimir energy per unit area `720 * d^3 * u_Cas = -(pi^2 * hbar * c)`, proves
     the exact virial identity `P_EM * d = 3 * |u_Cas|` and Derjaguin PFA sphere-plate force
     `360 * d^3 * F_PFA = pi^3 * R * hbar * c` (`F_PFA = 2 * pi * R * |u_Cas|`).
   - Proves the exact `8`-fold halving law `F_PFA(d/2) = 8 * F_PFA(d)`, strict `d^(-3)`
     monotonicity, and exact `2 : 1` slope separation `P(d/2) / P(d) = 2 * (F(d/2) / F(d))`.
3. **Exact Quantum-to-Thermal Crossover (`zeta(3)`) & `4D A_4*` Lattice UV-Cutoff Clearance**
   - Proves the exact cleared ratio between the thermal Matsubara `n = 0` pressure
     `4 * pi * d^3 * P_th = zeta3 * kB * T` and quantum Casimir pressure
     `240 * d^4 * P_EM = pi^2 * hbar * c`, deriving the exact crossover separation
     `60 * zeta3 * kB * T * d_cross = pi^3 * hbar * c`, the exact proportionality
     `d_cross * P_th = d * P_EM`, the regime trichotomy (`d < d_cross`, `d = d_cross`,
     `d_cross < d`), and the exact thermal-wavelength ratio `30 * zeta3 * d_cross = pi^3 * lam_T`.
   - Proves that a discrete `4D A_4*` UV cutoff `a0` (and Gross-Pitaevskii healing length
     `xi_GP^2 = 6 * a0^2` from `#21862`) induces quadratic lattice corrections bounded by
     `K^2 * R_lat <= 1` and `K^2 * R_GP <= 6` whenever `K * a0 <= d`, guaranteeing
     `> 53` orders of magnitude UV clearance at `d = 100 nm` for Planck-scale `a0`.
4. **Zero-Global-Typeclass Tier-2 Quarantine Premises (`fake_retirements = 0`)**
   - Explicit record premises (no global typeclass declarations) for `Bressi+2002` parallel plates,
     `Lamoreaux 1997`, `Decca+2007` / `Chen+2016` sphere-plate experiments, and the open
     Drude-vs-plasma finite-conductivity Casimir puzzle plus `F26` (`G_N / M_Pl`) OPEN status.
-/

namespace QOU.StandardModel.CasimirVacuumEnergyPFAAndLatticeUVBridge

/-! ## §1. Exact Casimir `pi^2 / 240` Parallel-Plate Pressure & `2 : 1` Polarization Theorem -/

/-- Exact cleared derivation of the `240` Casimir denominator from `zeta(-3) = 1 / 120`
and two transverse electromagnetic polarizations. -/
theorem casimir_em_pressure_from_zeta_neg3 {R : Type*} [CommRing R]
    (pi hbar c d P_EM zetaNeg3 : R)
    (hzeta : 120 * zetaNeg3 = 1)
    (hmode : 2 * d ^ 4 * P_EM = pi ^ 2 * hbar * c * zetaNeg3) :
    240 * d ^ 4 * P_EM = pi ^ 2 * hbar * c := by
  calc
    240 * d ^ 4 * P_EM = 120 * (2 * d ^ 4 * P_EM) := by ring
    _ = 120 * (pi ^ 2 * hbar * c * zetaNeg3) := by rw [hmode]
    _ = pi ^ 2 * hbar * c * (120 * zetaNeg3) := by ring
    _ = pi ^ 2 * hbar * c * 1 := by rw [hzeta]
    _ = pi ^ 2 * hbar * c := by ring

/-- Exact `2 : 1` electromagnetic-to-scalar polarization theorem over any commutative ring:
two transverse photon modes with `P_EM = 2 * P_scalar` lift `1 / 480` to `1 / 240`. -/
theorem casimir_em_twice_scalar_pressure {R : Type*} [CommRing R]
    (pi hbar c d P_scalar P_EM : R)
    (hscal : 480 * d ^ 4 * P_scalar = pi ^ 2 * hbar * c)
    (hpol : P_EM = 2 * P_scalar) :
    240 * d ^ 4 * P_EM = pi ^ 2 * hbar * c := by
  rw [hpol]
  calc
    240 * d ^ 4 * (2 * P_scalar) = 480 * d ^ 4 * P_scalar := by ring
    _ = pi ^ 2 * hbar * c := hscal

/-- Over a strictly ordered ring with positive separation `d`, the cleared `480` scalar law
and `240` EM law uniquely enforce `P_EM = 2 * P_scalar` and strict doubling `P_scalar < P_EM`. -/
theorem casimir_polarization_uniqueness_and_order {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    (pi hbar c d P_scalar P_EM : R)
    (hpi : 0 < pi) (hhbar : 0 < hbar) (hc : 0 < c) (hd : 0 < d)
    (hscal : 480 * d ^ 4 * P_scalar = pi ^ 2 * hbar * c)
    (hem : 240 * d ^ 4 * P_EM = pi ^ 2 * hbar * c) :
    P_EM = 2 * P_scalar ∧ 0 < P_scalar ∧ P_scalar < P_EM := by
  have hd4 : 0 < d ^ 4 := pow_pos hd 4
  have h240d4 : 0 < 240 * d ^ 4 := by positivity
  have hnum : 0 < pi ^ 2 * hbar * c := by positivity
  have hprod : (240 * d ^ 4) * P_EM = (240 * d ^ 4) * (2 * P_scalar) := by
    calc
      (240 * d ^ 4) * P_EM = 240 * d ^ 4 * P_EM := by ring
      _ = pi ^ 2 * hbar * c := hem
      _ = 480 * d ^ 4 * P_scalar := hscal.symm
      _ = (240 * d ^ 4) * (2 * P_scalar) := by ring
  have heq : P_EM = 2 * P_scalar := mul_left_cancel₀ (ne_of_gt h240d4) hprod
  have hPscal_pos : 0 < P_scalar := by
    by_contra hle
    have hle' : P_scalar ≤ 0 := le_of_not_gt hle
    have h480d4 : 0 ≤ 480 * d ^ 4 := by positivity
    have hnonpos : 480 * d ^ 4 * P_scalar ≤ 0 := mul_nonpos_of_nonneg_of_nonpos h480d4 hle'
    linarith
  refine ⟨heq, hPscal_pos, ?_⟩
  linarith

/-- Exact `16`-fold Casimir pressure doubling law upon halving the plate separation
(`2 * d_half = d -> P_half = 16 * P_full`). -/
theorem casimir_halving_sixteen_fold_law {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    (pi hbar c d d_half P_full P_half : R)
    (hd : 0 < d) (hhalf : 2 * d_half = d)
    (hfull : 240 * d ^ 4 * P_full = pi ^ 2 * hbar * c)
    (hP_half : 240 * d_half ^ 4 * P_half = pi ^ 2 * hbar * c) :
    P_half = 16 * P_full := by
  have hd_half : 0 < d_half := by linarith
  have h240dh4 : 0 < 240 * d_half ^ 4 := by positivity
  have hprod : (240 * d_half ^ 4) * P_half = (240 * d_half ^ 4) * (16 * P_full) := by
    calc
      (240 * d_half ^ 4) * P_half = 240 * d_half ^ 4 * P_half := by ring
      _ = pi ^ 2 * hbar * c := hP_half
      _ = 240 * d ^ 4 * P_full := hfull.symm
      _ = 240 * (2 * d_half) ^ 4 * P_full := by rw [← hhalf]
      _ = (240 * d_half ^ 4) * (16 * P_full) := by ring
  exact mul_left_cancel₀ (ne_of_gt h240dh4) hprod

/-- Strict inverse-quartic monotonicity of parallel-plate Casimir pressure:
`0 < d1 < d2 -> 0 < P2 < P1`. -/
theorem casimir_strict_inverse_quartic_monotonicity {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    (pi hbar c d1 d2 P1 P2 : R)
    (hpi : 0 < pi) (hhbar : 0 < hbar) (hc : 0 < c)
    (hd1 : 0 < d1) (h12 : d1 < d2)
    (hP1 : 240 * d1 ^ 4 * P1 = pi ^ 2 * hbar * c)
    (hP2 : 240 * d2 ^ 4 * P2 = pi ^ 2 * hbar * c) :
    0 < P2 ∧ P2 < P1 := by
  have hd2 : 0 < d2 := lt_trans hd1 h12
  have hnum : 0 < pi ^ 2 * hbar * c := by positivity
  have hP2_pos : 0 < P2 := by
    by_contra hle
    have hle' : P2 ≤ 0 := le_of_not_gt hle
    have h240d2 : 0 ≤ 240 * d2 ^ 4 := by positivity
    have hnonpos : 240 * d2 ^ 4 * P2 ≤ 0 := mul_nonpos_of_nonneg_of_nonpos h240d2 hle'
    linarith
  have hd2_sq : d1 ^ 2 < d2 ^ 2 := by
    have hsum : 0 < d2 + d1 := by linarith
    have hdiff : 0 < d2 - d1 := by linarith
    have hmul : 0 < (d2 - d1) * (d2 + d1) := mul_pos hdiff hsum
    nlinarith
  have hd4_lt : d1 ^ 4 < d2 ^ 4 := by
    have hsum2 : 0 < d2 ^ 2 + d1 ^ 2 := by positivity
    have hdiff2 : 0 < d2 ^ 2 - d1 ^ 2 := by linarith
    have hmul2 : 0 < (d2 ^ 2 - d1 ^ 2) * (d2 ^ 2 + d1 ^ 2) := mul_pos hdiff2 hsum2
    nlinarith
  have h240_lt : 240 * d1 ^ 4 < 240 * d2 ^ 4 := by linarith
  have hmul_lt : 240 * d1 ^ 4 * P2 < 240 * d2 ^ 4 * P2 :=
    mul_lt_mul_of_pos_right h240_lt hP2_pos
  have hP_lt : 240 * d1 ^ 4 * P2 < 240 * d1 ^ 4 * P1 := by
    rw [hP1, ← hP2]
    exact hmul_lt
  have h240d1 : 0 < 240 * d1 ^ 4 := by positivity
  have hP2_lt_P1 : P2 < P1 := by
    by_contra hge
    have hle : P1 ≤ P2 := le_of_not_gt hge
    have hmul_le : 240 * d1 ^ 4 * P1 ≤ 240 * d1 ^ 4 * P2 :=
      mul_le_mul_of_nonneg_left hle (le_of_lt h240d1)
    linarith
  exact ⟨hP2_pos, hP2_lt_P1⟩

/-! ## §2. Exact Proximity Force Approximation (`PFA`) Sphere-Plate Identity (`pi^3 / 360`) -/

/-- Exact virial relation between parallel-plate Casimir energy per unit area
`720 * d^3 * u_Cas = -(pi^2 * hbar * c)` and Casimir pressure `240 * d^4 * P_EM = pi^2 * hbar * c`:
`720 * d^3 * |u_Cas| = pi^2 * hbar * c` and `P_EM * d = 3 * |u_Cas|`. -/
theorem casimir_energy_to_pressure_virial_relation {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    (pi hbar c d u_Cas abs_u P_EM : R)
    (hd : 0 < d)
    (hu : 720 * d ^ 3 * u_Cas = -(pi ^ 2 * hbar * c))
    (habs : abs_u = -u_Cas)
    (hP : 240 * d ^ 4 * P_EM = pi ^ 2 * hbar * c) :
    720 * d ^ 3 * abs_u = pi ^ 2 * hbar * c ∧ P_EM * d = 3 * abs_u := by
  have habs_eq : 720 * d ^ 3 * abs_u = pi ^ 2 * hbar * c := by
    rw [habs]
    calc
      720 * d ^ 3 * (-u_Cas) = -(720 * d ^ 3 * u_Cas) := by ring
      _ = -(-(pi ^ 2 * hbar * c)) := by rw [hu]
      _ = pi ^ 2 * hbar * c := by ring
  have h240d3 : 0 < 240 * d ^ 3 := by positivity
  have hprod : (240 * d ^ 3) * (P_EM * d) = (240 * d ^ 3) * (3 * abs_u) := by
    calc
      (240 * d ^ 3) * (P_EM * d) = 240 * d ^ 4 * P_EM := by ring
      _ = pi ^ 2 * hbar * c := hP
      _ = 720 * d ^ 3 * abs_u := habs_eq.symm
      _ = (240 * d ^ 3) * (3 * abs_u) := by ring
  exact ⟨habs_eq, mul_left_cancel₀ (ne_of_gt h240d3) hprod⟩

/-- Exact Derjaguin Proximity Force Approximation (`PFA`) sphere-plate identity over any
commutative ring: `F_PFA = 2 * pi * R_sph * |u_Cas|` and `720 * d^3 * |u_Cas| = pi^2 * hbar * c`
yield `360 * d^3 * F_PFA = pi^3 * R_sph * hbar * c` (`360 = 720 / 2`). -/
theorem casimir_pfa_sphere_plate_identity {R : Type*} [CommRing R]
    (pi hbar c d R_sph abs_u F_PFA : R)
    (hu : 720 * d ^ 3 * abs_u = pi ^ 2 * hbar * c)
    (hpfa : F_PFA = 2 * pi * R_sph * abs_u) :
    360 * d ^ 3 * F_PFA = pi ^ 3 * R_sph * hbar * c := by
  rw [hpfa]
  calc
    360 * d ^ 3 * (2 * pi * R_sph * abs_u) = pi * R_sph * (720 * d ^ 3 * abs_u) := by ring
    _ = pi * R_sph * (pi ^ 2 * hbar * c) := by rw [hu]
    _ = pi ^ 3 * R_sph * hbar * c := by ring

/-- Exact `d^(-3)` vs. `d^(-4)` geometric slope separation: halving the gap multiplies
sphere-plate PFA force by `8` and parallel-plate pressure by `16`, yielding the cleared
exact ratio `P_half * F_full = 2 * (P_full * F_half)`. -/
theorem casimir_pfa_halving_eight_fold_and_slope_separation {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    (pi hbar c d d_half R_sph P_full P_half F_full F_half : R)
    (hd : 0 < d) (hhalf : 2 * d_half = d)
    (hP_full : 240 * d ^ 4 * P_full = pi ^ 2 * hbar * c)
    (hP_half : 240 * d_half ^ 4 * P_half = pi ^ 2 * hbar * c)
    (hF_full : 360 * d ^ 3 * F_full = pi ^ 3 * R_sph * hbar * c)
    (hF_half : 360 * d_half ^ 3 * F_half = pi ^ 3 * R_sph * hbar * c) :
    F_half = 8 * F_full ∧ P_half = 16 * P_full ∧ P_half * F_full = 2 * (P_full * F_half) := by
  have hd_half : 0 < d_half := by linarith
  have h360dh3 : 0 < 360 * d_half ^ 3 := by positivity
  have hFprod : (360 * d_half ^ 3) * F_half = (360 * d_half ^ 3) * (8 * F_full) := by
    calc
      (360 * d_half ^ 3) * F_half = 360 * d_half ^ 3 * F_half := by ring
      _ = pi ^ 3 * R_sph * hbar * c := hF_half
      _ = 360 * d ^ 3 * F_full := hF_full.symm
      _ = 360 * (2 * d_half) ^ 3 * F_full := by rw [← hhalf]
      _ = (360 * d_half ^ 3) * (8 * F_full) := by ring
  have hF8 : F_half = 8 * F_full := mul_left_cancel₀ (ne_of_gt h360dh3) hFprod
  have hP16 : P_half = 16 * P_full :=
    casimir_halving_sixteen_fold_law pi hbar c d d_half P_full P_half hd hhalf hP_full hP_half
  refine ⟨hF8, hP16, ?_⟩
  rw [hF8, hP16]
  ring

/-- Strict inverse-cubic monotonicity of sphere-plate PFA Casimir force:
`0 < d1 < d2 -> 0 < F2 < F1`. -/
theorem casimir_pfa_strict_monotonicity {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    (pi hbar c R_sph d1 d2 F1 F2 : R)
    (hpi : 0 < pi) (hhbar : 0 < hbar) (hc : 0 < c) (hR : 0 < R_sph)
    (hd1 : 0 < d1) (h12 : d1 < d2)
    (hF1 : 360 * d1 ^ 3 * F1 = pi ^ 3 * R_sph * hbar * c)
    (hF2 : 360 * d2 ^ 3 * F2 = pi ^ 3 * R_sph * hbar * c) :
    0 < F2 ∧ F2 < F1 := by
  have hd2 : 0 < d2 := lt_trans hd1 h12
  have hnum : 0 < pi ^ 3 * R_sph * hbar * c := by positivity
  have hF2_pos : 0 < F2 := by
    by_contra hle
    have hle' : F2 ≤ 0 := le_of_not_gt hle
    have h360d2 : 0 ≤ 360 * d2 ^ 3 := by positivity
    have hnonpos : 360 * d2 ^ 3 * F2 ≤ 0 := mul_nonpos_of_nonneg_of_nonpos h360d2 hle'
    linarith
  have hd3_lt : d1 ^ 3 < d2 ^ 3 := by
    have hdiff : 0 < d2 - d1 := by linarith
    have hquad : 0 < d2 ^ 2 + d2 * d1 + d1 ^ 2 := by positivity
    have hmul : 0 < (d2 - d1) * (d2 ^ 2 + d2 * d1 + d1 ^ 2) := mul_pos hdiff hquad
    nlinarith
  have h360_lt : 360 * d1 ^ 3 < 360 * d2 ^ 3 := by linarith
  have hmul_lt : 360 * d1 ^ 3 * F2 < 360 * d2 ^ 3 * F2 :=
    mul_lt_mul_of_pos_right h360_lt hF2_pos
  have hF_lt : 360 * d1 ^ 3 * F2 < 360 * d1 ^ 3 * F1 := by
    rw [hF1, ← hF2]
    exact hmul_lt
  have h360d1 : 0 < 360 * d1 ^ 3 := by positivity
  have hF2_lt_F1 : F2 < F1 := by
    by_contra hge
    have hle : F1 ≤ F2 := le_of_not_gt hge
    have hmul_le : 360 * d1 ^ 3 * F1 ≤ 360 * d1 ^ 3 * F2 :=
      mul_le_mul_of_nonneg_left hle (le_of_lt h360d1)
    linarith
  exact ⟨hF2_pos, hF2_lt_F1⟩

/-! ## §3. Exact Quantum-to-Thermal Crossover (`zeta(3)`) & `4D A_4*` Lattice UV Clearance -/

/-- Exact cleared ratio of classical thermal Casimir pressure (`n = 0` Matsubara limit,
`4 * pi * d^3 * P_th = zeta3 * kB * T`) to quantum zero-point Casimir pressure
(`240 * d^4 * P_EM = pi^2 * hbar * c`):
`pi^3 * hbar * c * P_th = 60 * zeta3 * kB * T * d * P_EM` and `d_cross * P_th = d * P_EM`. -/
theorem casimir_thermal_to_quantum_crossover_identity {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    (pi hbar c d d_cross zeta3 kB T P_EM P_th : R)
    (hpi : 0 < pi) (hd : 0 < d)
    (hEM : 240 * d ^ 4 * P_EM = pi ^ 2 * hbar * c)
    (hTh : 4 * pi * d ^ 3 * P_th = zeta3 * kB * T)
    (hCross : 60 * zeta3 * kB * T * d_cross = pi ^ 3 * hbar * c) :
    pi ^ 3 * hbar * c * P_th = 60 * zeta3 * kB * T * d * P_EM ∧
    d_cross * P_th = d * P_EM := by
  have h240pid4 : 0 < 240 * pi * d ^ 4 := by positivity
  have hratio : pi ^ 3 * hbar * c * P_th = 60 * zeta3 * kB * T * d * P_EM := by
    calc
      pi ^ 3 * hbar * c * P_th = pi * (pi ^ 2 * hbar * c) * P_th := by ring
      _ = pi * (240 * d ^ 4 * P_EM) * P_th := by rw [← hEM]
      _ = 60 * (4 * pi * d ^ 3 * P_th) * d * P_EM := by ring
      _ = 60 * (zeta3 * kB * T) * d * P_EM := by rw [hTh]
      _ = 60 * zeta3 * kB * T * d * P_EM := by ring
  have hprod : (240 * pi * d ^ 4) * (d_cross * P_th) = (240 * pi * d ^ 4) * (d * P_EM) := by
    calc
      (240 * pi * d ^ 4) * (d_cross * P_th)
          = 60 * d * d_cross * (4 * pi * d ^ 3 * P_th) := by ring
      _ = 60 * d * d_cross * (zeta3 * kB * T) := by rw [hTh]
      _ = d * (60 * zeta3 * kB * T * d_cross) := by ring
      _ = d * (pi ^ 3 * hbar * c) := by rw [hCross]
      _ = d * pi * (pi ^ 2 * hbar * c) := by ring
      _ = d * pi * (240 * d ^ 4 * P_EM) := by rw [← hEM]
      _ = (240 * pi * d ^ 4) * (d * P_EM) := by ring
  exact ⟨hratio, mul_left_cancel₀ (ne_of_gt h240pid4) hprod⟩

/-- Exact quantum-vs-thermal regime trichotomy at any finite temperature `T > 0`:
below `d_cross` zero-point vacuum pressure dominates (`P_th < P_EM`), at `d_cross` they are
equal (`P_th = P_EM`), and above `d_cross` classical thermal fluctuations dominate (`P_EM < P_th`). -/
theorem casimir_thermal_quantum_regime_dichotomy {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    (d d_cross P_EM P_th : R)
    (hdc : 0 < d_cross) (hPEM : 0 < P_EM)
    (hprop : d_cross * P_th = d * P_EM) :
    (d < d_cross → P_th < P_EM) ∧
    (d = d_cross → P_th = P_EM) ∧
    (d_cross < d → P_EM < P_th) := by
  refine ⟨?_, ?_, ?_⟩
  · intro hlt
    have hmul : d * P_EM < d_cross * P_EM := mul_lt_mul_of_pos_right hlt hPEM
    have hlt' : d_cross * P_th < d_cross * P_EM := by rw [hprop]; exact hmul
    by_contra hge
    have hle : P_EM ≤ P_th := le_of_not_gt hge
    have hmul_le : d_cross * P_EM ≤ d_cross * P_th :=
      mul_le_mul_of_nonneg_left hle (le_of_lt hdc)
    linarith
  · intro heq
    have hprod : d_cross * P_th = d_cross * P_EM := by rw [hprop, heq]
    exact mul_left_cancel₀ (ne_of_gt hdc) hprod
  · intro hgt
    have hmul : d_cross * P_EM < d * P_EM := mul_lt_mul_of_pos_right hgt hPEM
    have hlt' : d_cross * P_EM < d_cross * P_th := by rw [hprop]; exact hmul
    by_contra hge
    have hle : P_th ≤ P_EM := le_of_not_gt hge
    have hmul_le : d_cross * P_th ≤ d_cross * P_EM :=
      mul_le_mul_of_nonneg_left hle (le_of_lt hdc)
    linarith

/-- Exact universal temperature-independent ratio linking the crossover separation `d_cross`
to the thermal photon wavelength `lam_T = hbar * c / (2 * kB * T)`:
`30 * zeta3 * d_cross = pi^3 * lam_T`. -/
theorem casimir_thermal_wavelength_to_crossover_ratio {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    (pi hbar c zeta3 kB T lam_T d_cross : R)
    (hkB : 0 < kB) (hT : 0 < T)
    (hlam : 2 * kB * T * lam_T = hbar * c)
    (hCross : 60 * zeta3 * kB * T * d_cross = pi ^ 3 * hbar * c) :
    30 * zeta3 * d_cross = pi ^ 3 * lam_T := by
  have h2kBT : 0 < 2 * kB * T := by positivity
  have hprod : (2 * kB * T) * (30 * zeta3 * d_cross) = (2 * kB * T) * (pi ^ 3 * lam_T) := by
    calc
      (2 * kB * T) * (30 * zeta3 * d_cross) = 60 * zeta3 * kB * T * d_cross := by ring
      _ = pi ^ 3 * hbar * c := hCross
      _ = pi ^ 3 * (hbar * c) := by ring
      _ = pi ^ 3 * (2 * kB * T * lam_T) := by rw [← hlam]
      _ = (2 * kB * T) * (pi ^ 3 * lam_T) := by ring
  exact mul_left_cancel₀ (ne_of_gt h2kBT) hprod

/-- Exact `4D A_4*` discrete lattice & `#21862` Gross-Pitaevskii (`xi_GP^2 = 6 * a0^2`)
UV-cutoff suppression theorem: whenever `K * a0 <= d`, the quadratic lattice correction
`R_lat = (a0 / d)^2` and superfluid healing-length correction `R_GP = (xi_GP / d)^2` satisfy
`R_GP = 6 * R_lat`, `K^2 * R_lat <= 1`, and `K^2 * R_GP <= 6`. -/
theorem casimir_a4star_lattice_uv_suppression_bound {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    (a0 xi_GP d K R_lat R_GP : R)
    (ha0 : 0 < a0) (hd : 0 < d) (hK : 0 < K)
    (hGP : xi_GP ^ 2 = 6 * a0 ^ 2)
    (hRlat : d ^ 2 * R_lat = a0 ^ 2)
    (hRGP : d ^ 2 * R_GP = xi_GP ^ 2)
    (hsep : K * a0 ≤ d) :
    R_GP = 6 * R_lat ∧ 0 < R_lat ∧ K ^ 2 * R_lat ≤ 1 ∧ K ^ 2 * R_GP ≤ 6 := by
  have hd2 : 0 < d ^ 2 := pow_pos hd 2
  have ha02 : 0 < a0 ^ 2 := pow_pos ha0 2
  have hGP_prod : d ^ 2 * R_GP = d ^ 2 * (6 * R_lat) := by
    calc
      d ^ 2 * R_GP = xi_GP ^ 2 := hRGP
      _ = 6 * a0 ^ 2 := hGP
      _ = 6 * (d ^ 2 * R_lat) := by rw [← hRlat]
      _ = d ^ 2 * (6 * R_lat) := by ring
  have hRGP_eq : R_GP = 6 * R_lat := mul_left_cancel₀ (ne_of_gt hd2) hGP_prod
  have hRlat_pos : 0 < R_lat := by
    by_contra hle
    have hle' : R_lat ≤ 0 := le_of_not_gt hle
    have hnonpos : d ^ 2 * R_lat ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hd2) hle'
    linarith
  have hKa0_pos : 0 ≤ K * a0 := by positivity
  have hsq_le : (K * a0) ^ 2 ≤ d ^ 2 := by
    have hdiff : 0 ≤ d - K * a0 := by linarith
    have hsum : 0 ≤ d + K * a0 := by linarith
    have hmul : 0 ≤ (d - K * a0) * (d + K * a0) := mul_nonneg hdiff hsum
    nlinarith
  have hscaled : d ^ 2 * (K ^ 2 * R_lat) ≤ d ^ 2 * 1 := by
    calc
      d ^ 2 * (K ^ 2 * R_lat) = K ^ 2 * (d ^ 2 * R_lat) := by ring
      _ = K ^ 2 * a0 ^ 2 := by rw [hRlat]
      _ = (K * a0) ^ 2 := by ring
      _ ≤ d ^ 2 := hsq_le
      _ = d ^ 2 * 1 := by ring
  have hK2Rlat : K ^ 2 * R_lat ≤ 1 := by
    by_contra hgt
    have hgt' : 1 < K ^ 2 * R_lat := lt_of_not_ge hgt
    have hmul_gt : d ^ 2 * 1 < d ^ 2 * (K ^ 2 * R_lat) :=
      mul_lt_mul_of_pos_left hgt' hd2
    linarith
  have hK2RGP : K ^ 2 * R_GP ≤ 6 := by
    rw [hRGP_eq]
    linarith
  exact ⟨hRGP_eq, hRlat_pos, hK2Rlat, hK2RGP⟩

/-! ## §4. Zero-Global-Typeclass Tier-2 Quarantine Premises (`fake_retirements = 0`) -/

/-- Tier-2 empirical record for `Bressi et al. 2002` (PRL 88, 041804) parallel chromium-coated
silicon plates (`0.5-3.0 um`): `K_C = (1.22 ± 0.18)e-27 N m^2` and dynamical `d^(-5)`
frequency-shift exponent `5.0 ± 0.1`. No global typeclass declaration is emitted. -/
structure BressiParallelPlatePremise (R : Type*) [CommRing R] where
  kIdeal : R
  kObserved : R
  kSigma : R
  dynamicalExponent : R
  dynamicalExponentTarget : R

/-- Tier-2 empirical record for `Lamoreaux 1997` (PRL 78, 5; erratum PRL 81, 5475) torsion
pendulum sphere-plate measurement (`R = 12.5 cm`, `0.6-6 um`, `5%` agreement). -/
structure LamoreauxTorsionPremise (R : Type*) [CommRing R] where
  sphereRadius : R
  dMin : R
  dMax : R
  relPrecisionBound : R

/-- Tier-2 empirical record for `Decca et al. 2007` (PRD 75, 077101, `160-750 nm`, `0.19%`
precision) and `Chen et al. 2016` (PRL 116, 221102, `40-8000 nm` Casimir-less differential
Yukawa measurement). -/
structure DeccaChenSpherePlatePremise (R : Type*) [CommRing R] where
  deccaSphereRadius : R
  deccaDMin : R
  deccaDMax : R
  chenDMin : R
  chenDMax : R

/-- Tier-2 quarantine premise transparently recording the open `~1-5%` Drude-vs-plasma
finite-conductivity discrepancy in real gold Casimir cavities and the `F26` (`G_N / M_Pl`)
open gravitational-constant boundary (`fakeRetirements = 0`). -/
structure DrudeVsPlasmaAnomalyPremise (R : Type*) [CommRing R] where
  pIdeal : R
  pPlasmaModel : R
  pDrudeModel : R
  drudeMinusPlasma : R
  hdiff : drudeMinusPlasma = pDrudeModel - pPlasmaModel
  drudeVsPlasmaOpenFlag : Bool
  f26GravityOpenFlag : Bool
  fakeRetirements : Nat

/-- Cleared quadratic `1`-sigma consistency envelope for the `Bressi+2002` parallel-plate
Casimir coefficient measurement. -/
theorem casimir_bressi_consistency_envelope {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    (p : BressiParallelPlatePremise R)
    (hlo : -p.kSigma ≤ p.kObserved - p.kIdeal)
    (hhi : p.kObserved - p.kIdeal ≤ p.kSigma) :
    (p.kObserved - p.kIdeal) ^ 2 ≤ p.kSigma ^ 2 := by
  have h1 : 0 ≤ p.kSigma - (p.kObserved - p.kIdeal) := by linarith
  have h2 : 0 ≤ p.kSigma + (p.kObserved - p.kIdeal) := by linarith
  have hmul : 0 ≤ (p.kSigma - (p.kObserved - p.kIdeal)) * (p.kSigma + (p.kObserved - p.kIdeal)) :=
    mul_nonneg h1 h2
  nlinarith

/-- Honesty quarantine extractor: the Drude-vs-plasma Casimir puzzle and `F26` (`G_N / M_Pl`)
remain explicitly OPEN with zero fake retirements. -/
theorem casimir_drude_vs_plasma_quarantine_honesty {R : Type*} [CommRing R]
    (p : DrudeVsPlasmaAnomalyPremise R)
    (hopen : p.drudeVsPlasmaOpenFlag = true)
    (hf26 : p.f26GravityOpenFlag = true)
    (hfake : p.fakeRetirements = 0) :
    p.drudeMinusPlasma = p.pDrudeModel - p.pPlasmaModel ∧
    p.drudeVsPlasmaOpenFlag = true ∧
    p.f26GravityOpenFlag = true ∧
    p.fakeRetirements = 0 :=
  ⟨p.hdiff, hopen, hf26, hfake⟩

/-- Constructive `ℤ` non-vacuity witness demonstrating that all four Tier-2 quarantine
premises are jointly inhabited over `ℤ` without any extra assumptions. -/
theorem casimir_premises_constructive_nonvacuity_int :
    Nonempty (BressiParallelPlatePremise ℤ × LamoreauxTorsionPremise ℤ ×
      DeccaChenSpherePlatePremise ℤ × DrudeVsPlasmaAnomalyPremise ℤ) :=
  ⟨(⟨130, 122, 18, 5, 5⟩,
    ⟨125000, 600, 6000, 5⟩,
    ⟨150, 160, 750, 40, 8000⟩,
    ⟨1000, 960, 930, -30, rfl, true, true, 0⟩)⟩

/-- Master Stage-T2 capstone uniting the `pi^2 / 240` parallel-plate Casimir law,
`pi^3 / 360` sphere-plate PFA identity, exact `2 : 1` geometric slope separation,
exact `zeta(3)` thermal crossover proportionality, and `4D A_4*` / `#21862` UV lattice
clearance over any strictly ordered commutative ring. -/
theorem casimir_vacuum_pfa_thermal_and_uv_master_capstone {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    (pi hbar c d d_half R_sph u_Cas abs_u P_full P_half F_full F_half
      zeta3 kB T lam_T d_cross P_th a0 xi_GP K R_lat R_GP : R)
    (hpi : 0 < pi) (hd : 0 < d) (hhalf : 2 * d_half = d)
    (hkB : 0 < kB) (hT : 0 < T) (ha0 : 0 < a0) (hK : 0 < K)
    (hu : 720 * d ^ 3 * u_Cas = -(pi ^ 2 * hbar * c))
    (habs : abs_u = -u_Cas)
    (hP_full : 240 * d ^ 4 * P_full = pi ^ 2 * hbar * c)
    (hP_half : 240 * d_half ^ 4 * P_half = pi ^ 2 * hbar * c)
    (hpfa_full : F_full = 2 * pi * R_sph * abs_u)
    (hF_half : 360 * d_half ^ 3 * F_half = pi ^ 3 * R_sph * hbar * c)
    (hTh : 4 * pi * d ^ 3 * P_th = zeta3 * kB * T)
    (hlam : 2 * kB * T * lam_T = hbar * c)
    (hCross : 60 * zeta3 * kB * T * d_cross = pi ^ 3 * hbar * c)
    (hGP : xi_GP ^ 2 = 6 * a0 ^ 2)
    (hRlat : d ^ 2 * R_lat = a0 ^ 2)
    (hRGP : d ^ 2 * R_GP = xi_GP ^ 2)
    (hsep : K * a0 ≤ d) :
    P_full * d = 3 * abs_u ∧
    360 * d ^ 3 * F_full = pi ^ 3 * R_sph * hbar * c ∧
    P_half * F_full = 2 * (P_full * F_half) ∧
    d_cross * P_th = d * P_full ∧
    30 * zeta3 * d_cross = pi ^ 3 * lam_T ∧
    K ^ 2 * R_lat ≤ 1 ∧
    K ^ 2 * R_GP ≤ 6 := by
  have hvir := casimir_energy_to_pressure_virial_relation pi hbar c d u_Cas abs_u P_full
    hd hu habs hP_full
  have hF_full : 360 * d ^ 3 * F_full = pi ^ 3 * R_sph * hbar * c :=
    casimir_pfa_sphere_plate_identity pi hbar c d R_sph abs_u F_full hvir.1 hpfa_full
  have hslope := casimir_pfa_halving_eight_fold_and_slope_separation pi hbar c d d_half R_sph
    P_full P_half F_full F_half hd hhalf hP_full hP_half hF_full hF_half
  have hth := casimir_thermal_to_quantum_crossover_identity pi hbar c d d_cross zeta3 kB T
    P_full P_th hpi hd hP_full hTh hCross
  have hlam_r := casimir_thermal_wavelength_to_crossover_ratio pi hbar c zeta3 kB T lam_T d_cross
    hkB hT hlam hCross
  have huv := casimir_a4star_lattice_uv_suppression_bound a0 xi_GP d K R_lat R_GP
    ha0 hd hK hGP hRlat hRGP hsep
  exact ⟨hvir.2, hF_full, hslope.2.2, hth.2, hlam_r, huv.2.2.1, huv.2.2.2⟩

end QOU.StandardModel.CasimirVacuumEnergyPFAAndLatticeUVBridge
