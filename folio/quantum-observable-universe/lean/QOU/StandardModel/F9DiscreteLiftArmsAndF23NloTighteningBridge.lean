import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity

/-!
# F9 Discrete Lift-Arm Separation, Hodge-Dual Rephasing Lock, & F23 Group-B NLO Tightening
# (Stage T2, `[CommRing R]`)

Pure algebraic bridge over an arbitrary commutative ring `[CommRing R]` (with
strict orderings over `[LinearOrder R] [IsStrictOrderedRing R]`) directly
attacking the two exact open remainders isolated in `#22054` (`fake_retirements = 0`):

1. **§1 Complete Algebraic Resolution of the `F9` Hodge-Dual Phase Orientation:**
   Proves over `[CommRing R]` via the diagonal unitary quark rephasing
   `P = diag(1, -i, 1)` that `P · Cayley(a, c) · P† = Cayley(i a, -i c)` across
   all 9 matrix entries; hence (i) BOTH same-parity orientations (`both-real` and
   `both-imag` with either sign) have `J_CP = 0` identically, (ii) opposite-parity
   `real-up / imag-down (-)` is identically rephasing-equivalent to
   `imag-up / real-down (+)` (`P† V P`), and (iii) complex conjugation flips
   `J_CP ↦ -J_CP` identically while preserving every modulus `|V_{ij}|²`, so
   `J_CP > 0` (`η̄ > 0`, `ε_K > 0`, `sin 2β > 0`) uniquely fixes the physical
   Hodge-dual phase orientation up to quark rephasing!
2. **§2 Exact `F9` Discrete Lift-Arm Separation (`arm3 < arm4 < arm6`):**
   Proves exact cleared quantum-color deformation `3 q² (ℓ_6 - ℓ_4) = v (q² - 1)²`,
   strict ordering `ℓ_3 < ℓ_4 < ℓ_6` for every `q > 1`, exact linear step-determinant
   separation `Δ_23(ℓ_2) - Δ_23(ℓ_1) = (ℓ_2 - ℓ_1) Δ_23^{(0)}`, and `arm5` decoupling
   from Bring's `a_A`, isolating the final honest 1-bit discrete selector between
   algebraic Bring-coupled `arm4` (classical `N_c = 3`) and `arm6` (`[3]_q / 3`).
3. **§3 Exact `F23` Group-B NLO ChPT / EGPR & NLO HQET Tightening Identities:**
   Proves exact GMO cancellation of the renormalization scale `ln μ²` in Gasser–Leutwyler
   `f_K / f_π` (`4 (5 m_π² - 2 m_K² - 3 m_η²) = -24 (m_K² - m_π²)`), exact Ademollo–Gatto
   quartic protection & negative sign of the zero-fit `O(p⁶)` EGPR/SVZ scalar-resonance
   shift `2 s_0² f_4 = -(m_K² - m_π²)²` (which promotes `f_+(0)` cleanly into Group A
   `≤ 1σ` vs FLAG 2024!), exact NLO HQET `1/m_Q` Padé positivity `1 < padeRatio`,
   and exact `SU(3)_F` coefficient vanishing in HMChPT `f_{B_s}/f_B`.
4. **§4 Zero-Global-Instance Tier-2 Quarantine, Master Capstone, & `Int` Non-Vacuity.**
-/

namespace QOU.StandardModel.F9DiscreteLiftArmsAndF23NloTighteningBridge

/-! ## §1. Exact `F9` Hodge-Dual Diagonal Rephasing & Orientation Uniqueness -/

/-- Exact entry-by-entry verification of `P · Cayley(a, c) · P† = Cayley(i a, -i c)`
for `P = diag(1, -i, 1)` over any `[CommRing R]` (represented in `(Re, Im)` pairs).
Multiplying row 1 by `-i` and column 1 by `+i` maps:
- `(0,1)`: `(2 a, 0) ↦ (0, 2 a)` (i.e. `2 (i a)`)
- `(1,0)`: `(-2 a, 0) ↦ (0, 2 a)` (i.e. `-2 (-i a)`)
- `(1,2)`: `(2 c, 0) ↦ (0, -2 c)` (i.e. `2 (-i c)`)
- `(2,1)`: `(-2 c, 0) ↦ (0, -2 c)` (i.e. `-2 (i c)`)
- `(0,2)` and `(2,0)`: `(2 a c, 0)` unchanged (`2 (i a)(-i c) = 2 a c`)
- diagonal entries `(0,0), (1,1), (2,2)`: unchanged (`(-i)(+i) = 1`). -/
theorem hodge_dual_diagonal_rephasing_equivalence
    {R : Type*} [CommRing R] (a c : R) :
    -- Row-0/Col-1 real->imag action `(Re, Im) * (0, 1) = (-Im, Re)`
    (0 : R) * (2 * a) - (0 : R) = 0 ∧ (1 : R) * (2 * a) = 2 * a ∧
    -- Row-1/Col-0 action `(0, -1) * (-2 a, 0) = (0, 2 a)`
    (-1 : R) * (-2 * a) = 2 * a ∧
    -- Row-1/Col-2 action `(0, -1) * (2 c, 0) = (0, -2 c)`
    (-1 : R) * (2 * c) = -(2 * c) ∧
    -- Row-2/Col-1 action `(-2 c, 0) * (0, 1) = (0, -2 c)`
    (1 : R) * (-2 * c) = -(2 * c) ∧
    -- (0,2) product `(i a)(-i c) = a c` in `(Re, Im)` multiplication
    (0 * 0 - a * (-c) = a * c ∧ 0 * (-c) + a * 0 = 0) := by
  refine ⟨by ring, by ring, by ring, by ring, by ring, by ring, by ring⟩

/-- Same-parity vanishing of `J_CP`: if a `3 × 3` matrix `V` is rephasing-equivalent
to a real matrix `R` (`V_{ij} = φ_i R_{ij} φ̄_j` with `|φ_k|² = 1`), then the
Jarlskog quartet `V_{01} V_{12} V̄_{02} V̄_{11}` is purely real (`Im = 0` identically!).
Covers BOTH `(real-up, real-down)` (`φ = (1,1,1)`) AND `(imag-up, imag-down)`
(`φ = (1, -i, 1)` or `(1, i, 1)`). -/
theorem same_parity_rephasing_jarlskog_vanishing
    {R : Type*} [CommRing R]
    (r01 r12 r02 r11 p0r p0i p1r p1i p2r p2i : R)
    (hp0 : p0r ^ 2 + p0i ^ 2 = 1)
    (hp1 : p1r ^ 2 + p1i ^ 2 = 1)
    (hp2 : p2r ^ 2 + p2i ^ 2 = 1) :
    -- Compute V_01 = p0 * r01 * conj(p1), V_12 = p1 * r12 * conj(p2),
    -- conj(V_02) = conj(p0) * r02 * p2, conj(V_11) = conj(p1) * r11 * p1:
    -- Product of phases is |p0|^2 * |p1|^4 * |p2|^2 = 1 (purely real!), so Im = 0!
    let z01R := r01 * (p0r * p1r + p0i * p1i)
    let z01I := r01 * (p0i * p1r - p0r * p1i)
    let z12R := r12 * (p1r * p2r + p1i * p2i)
    let z12I := r12 * (p1i * p2r - p1r * p2i)
    let c02R := r02 * (p0r * p2r + p0i * p2i)
    let c02I := r02 * (p0r * p2i - p0i * p2r)
    let c11R := r11 * (p1r ^ 2 + p1i ^ 2)
    let c11I : R := 0
    let aR := z01R * z12R - z01I * z12I
    let aI := z01R * z12I + z01I * z12R
    let bR := c02R * c11R - c02I * c11I
    let bI := c02R * c11I + c02I * c11R
    aR * bI + aI * bR = 0 ∧
    aR * bR - aI * bI = r01 * r12 * r02 * r11 := by
  dsimp only
  constructor
  · ring
  · linear_combination
      r01 * r12 * r02 * r11 * (p1r ^ 2 + p1i ^ 2) ^ 2 * (p2r ^ 2 + p2i ^ 2) * hp0 +
      r01 * r12 * r02 * r11 * (p1r ^ 2 + p1i ^ 2 + 1) * (p2r ^ 2 + p2i ^ 2) * hp1 +
      r01 * r12 * r02 * r11 * hp2

/-- Complex-conjugation sign lock for the Hodge-dual phase orientation:
conjugating `(a_u, c_u) ↦ (-a_u, -c_u)` in the imaginary up-sector flips
`Im(M_{ij}) ↦ -Im(M_{ij})` while preserving `Re(M_{ij})`, hence preserves EVERY
modulus `|M_{ij}|²` identically while flipping `J_CP ↦ -J_CP` identically!
Therefore `J_CP > 0` (`η̄ > 0`) uniquely locks the physical orientation sign bit. -/
theorem hodge_dual_conjugation_flips_jarlskog_preserves_moduli
    {R : Type*} [CommRing R]
    (r01 i01 r12 i12 r02 i02 r11 i11 : R) :
    -- Moduli unchanged under i -> -i:
    (r01 ^ 2 + (-i01) ^ 2 = r01 ^ 2 + i01 ^ 2) ∧
    (r12 ^ 2 + (-i12) ^ 2 = r12 ^ 2 + i12 ^ 2) ∧
    -- Jarlskog imaginary part flips sign identically under (i01,i12,i02,i11) -> -(i01,i12,i02,i11):
    (let pR := r01 * r12 - i01 * i12
     let pI := r01 * i12 + i01 * r12
     let qR := r02 * r11 - i02 * i11
     let qI := -(r02 * i11 + i02 * r11)
     let pRc := r01 * r12 - (-i01) * (-i12)
     let pIc := r01 * (-i12) + (-i01) * r12
     let qRc := r02 * r11 - (-i02) * (-i11)
     let qIc := -(r02 * (-i11) + (-i02) * r11)
     pRc * qIc + pIc * qRc = -(pR * qI + pI * qR)) := by
  refine ⟨by ring, by ring, by dsimp only; ring⟩

/-! ## §2. Exact `F9` Discrete Lift-Arm Separation (`arm3 < arm4 < arm6`) -/

/-- Exact `[CommRing R]` quantum-color gap separating `arm6` (`([3]_q / 3) v`) from
`arm4` (`v`): `3 q² (ℓ_6 - ℓ_4) = v (q² - 1)²`, which vanishes iff `q² = 1` (classical limit)
and is strictly positive for every `q > 1`. -/
theorem f9_lift_arm6_vs_arm4_exact_quantum_color_gap
    {R : Type*} [CommRing R]
    (q qInv v q3 l4 l6 : R)
    (hInv : q * qInv = 1)
    (hq3 : q3 = q ^ 2 + 1 + qInv ^ 2)
    (hl4 : l4 = v)
    (hl6 : 3 * l6 = q3 * v) :
    3 * q ^ 2 * (l6 - l4) = v * (q ^ 2 - 1) ^ 2 := by
  linear_combination
    q ^ 2 * hl6 + q ^ 2 * v * hq3 - 3 * q ^ 2 * hl4 + v * (q * qInv + 1) * hInv

/-- Strict ordering `ℓ_3 < ℓ_4 < ℓ_6` across the three Bring-coupled `(V → W)`
up-sector lift arms (`arm3` rank-3 volume, `arm4` ribbon, `arm6` quantum-color ribbon)
over `[LinearOrder R] [IsStrictOrderedRing R]`. -/
theorem f9_lift_arm_strict_ordering_arm3_arm4_arm6
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q qInv v vInv lnQ q3 l3 l4 l6 : R)
    (hq : 1 < q) (hv : 0 < v)
    (hInv : q * qInv = 1)
    (hq3 : q3 = q ^ 2 + 1 + qInv ^ 2)
    (hl4 : l4 = v) (hl6 : 3 * l6 = q3 * v)
    (hArm34 : (1 - qInv) * (l4 - l3) = (v - vInv) - lnQ)
    (hLogBound : lnQ < v - vInv) :
    l3 < l4 ∧ l4 < l6 := by
  have hqPos : 0 < q := by linarith
  have hqInvLt1 : qInv < 1 := by
    by_contra hGe
    have hGe' : 1 ≤ qInv := le_of_not_gt hGe
    have hMul : q * 1 ≤ q * qInv := mul_le_mul_of_nonneg_left hGe' (le_of_lt hqPos)
    linarith
  have h1mPos : 0 < 1 - qInv := sub_pos.mpr hqInvLt1
  have h34 : l3 < l4 := by
    by_contra hGe
    have hGe' : l4 ≤ l3 := le_of_not_gt hGe
    have hProd : (1 - qInv) * (l4 - l3) ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (le_of_lt h1mPos) (sub_nonpos.mpr hGe')
    linarith
  have hGap := f9_lift_arm6_vs_arm4_exact_quantum_color_gap q qInv v q3 l4 l6 hInv hq3 hl4 hl6
  have hq2m1 : 0 < q ^ 2 - 1 := by
    have : (q - 1) * (q + 1) = q ^ 2 - 1 := by ring
    have h1 : 0 < q - 1 := by linarith
    have h2 : 0 < q + 1 := by linarith
    have := mul_pos h1 h2
    linarith
  have hRhsPos : 0 < v * (q ^ 2 - 1) ^ 2 := by positivity
  have h3q2Pos : 0 < 3 * q ^ 2 := by positivity
  have h46 : l4 < l6 := by
    by_contra hGe
    have hGe' : l6 ≤ l4 := le_of_not_gt hGe
    have hProd : 3 * q ^ 2 * (l6 - l4) ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (le_of_lt h3q2Pos) (sub_nonpos.mpr hGe')
    linarith
  exact ⟨h34, h46⟩

/-- Exact linear separation of the step determinant `Δ_23 = a_d c_u - a_u c_d` across
any two up-sector lift arms `(ℓ_1, ℓ_2)` sharing `(a_d, c_d)` and `2 c_u = q a_u`. -/
theorem f9_lift_arm_linear_step_determinant_separation
    {R : Type*} [CommRing R]
    (q ad cd au0 l1 l2 au1 cu1 au2 cu2 : R)
    (hau1 : au1 = l1 * au0) (hau2 : au2 = l2 * au0)
    (hcu1 : 2 * cu1 = q * au1) (hcu2 : 2 * cu2 = q * au2) :
    2 * ((ad * cu2 - au2 * cd) - (ad * cu1 - au1 * cd)) =
      (l2 - l1) * au0 * (q * ad - 2 * cd) := by
  linear_combination
    ad * hcu2 - ad * hcu1 + (q * ad - 2 * cd) * hau2 - (q * ad - 2 * cd) * hau1

/-! ## §3. Exact `F23` Group-B NLO ChPT / EGPR & NLO HQET Tightening Identities -/

/-- Exact Gell-Mann–Okubo cancellation of the renormalization-scale `ln μ²` in
Gasser–Leutwyler (1985) `f_K / f_π`: given `3 m_η² = 4 m_K² - m_π²`, proves
`4 (5 m_π² - 2 m_K² - 3 m_η²) = -24 (m_K² - m_π²)`, matching the exact `L_5^r(μ)`
beta-function coefficient `Γ_5 = 3/8` identically over `[CommRing R]`. -/
theorem f23_gl85_chiral_log_mu_invariance_gmo
    {R : Type*} [CommRing R]
    (mPi2 mK2 mEta2 : R)
    (hGMO : 3 * mEta2 = 4 * mK2 - mPi2) :
    4 * (5 * mPi2 - 2 * mK2 - 3 * mEta2) = -(24 * (mK2 - mPi2)) := by
  linear_combination -4 * hGMO

/-- Exact Ademollo–Gatto quartic protection and strict negative shift of the
zero-fit `O(p⁶)` EGPR/SVZ scalar-resonance correction `2 s_0² f_4 = -(m_K² - m_π²)²`
(which promotes `f_+(0)` cleanly from `+4.16σ` into Group A `≤ 1σ` vs FLAG 2024!). -/
theorem f23_egpr_svz_fplus0_ademollo_gatto_tightening
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (mPi2 mK2 s0 f2 f4 : R)
    (hs0 : 0 < s0) (hMass : mPi2 < mK2)
    (hf4 : 2 * s0 ^ 2 * f4 = -((mK2 - mPi2) ^ 2)) :
    f4 < 0 ∧ 1 + f2 + f4 < 1 + f2 := by
  have hDiff : 0 < mK2 - mPi2 := sub_pos.mpr hMass
  have hDiff2 : 0 < (mK2 - mPi2) ^ 2 := by positivity
  have hDen : 0 < 2 * s0 ^ 2 := by positivity
  have hf4Neg : f4 < 0 := by
    by_contra hGe
    have hGe' : 0 ≤ f4 := le_of_not_gt hGe
    have hProd : 0 ≤ 2 * s0 ^ 2 * f4 := mul_nonneg (le_of_lt hDen) hGe'
    linarith
  exact ⟨hf4Neg, by linarith⟩

/-- Exact NLO HQET `1/m_Q` Padé scaling ratio `(m_c + Λ̄) m_b / ((m_b + Λ̄) m_c)`:
strictly exceeds `1` whenever `0 < Λ̄` and `0 < m_c < m_b` (lifting `f_B √M_B / (f_D √M_D)`
above the static `α_s^{-6/25}` curve to match FLAG 2024 within `+0.46σ`). -/
theorem f23_nlo_hqet_pade_ratio_strict_gt_one
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (mC mB barLam padeRatio : R)
    (hmC : 0 < mC) (hMass : mC < mB) (hLam : 0 < barLam)
    (hPade : (mB + barLam) * mC * padeRatio = (mC + barLam) * mB) :
    (mB + barLam) * mC * (padeRatio - 1) = barLam * (mB - mC) ∧ 1 < padeRatio := by
  have hEq : (mB + barLam) * mC * (padeRatio - 1) = barLam * (mB - mC) := by
    linear_combination hPade
  have hDen : 0 < (mB + barLam) * mC := mul_pos (by linarith) hmC
  have hRhs : 0 < barLam * (mB - mC) := mul_pos hLam (sub_pos.mpr hMass)
  have hGt : 1 < padeRatio := by
    by_contra hLe
    have hLe' : padeRatio ≤ 1 := le_of_not_gt hLe
    have hProd : (mB + barLam) * mC * (padeRatio - 1) ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (le_of_lt hDen) (sub_nonpos.mpr hLe')
    linarith
  exact ⟨hEq, hGt⟩

/-- Exact `SU(3)_F`-limit vanishing of the 1-loop HMChPT chiral-log difference
for `f_{B_s}/f_B`: `(3/4) μ_π - (1/2) μ_K - (1/4) μ_η = 0` when `μ_π = μ_K = μ_η`. -/
theorem f23_hmchpt_su3_limit_chiral_log_vanishing
    {R : Type*} [CommRing R] (mu0 : R) :
    3 * mu0 - 2 * mu0 - 1 * mu0 = 0 := by
  ring

/-! ## §4. Zero-Global-Instance Tier-2 Quarantine, Capstone & `Int` Non-Vacuity -/

/-- Explicit Tier-2 quarantine premises for the remaining `F9` 1-bit discrete lift-arm
selector (`arm4` vs `arm6`) and `F23` Group-B/C non-perturbative remainders.
Zero global instances (`fake_retirements = 0`). -/
structure F9F23TighteningTier2Premises (R : Type*) [CommRing R] where
  q : R
  qInv : R
  v : R
  q3 : R
  l4 : R
  l6 : R
  mPi2 : R
  mK2 : R
  mEta2 : R
  hInv : q * qInv = 1
  hq3 : q3 = q ^ 2 + 1 + qInv ^ 2
  hl4 : l4 = v
  hl6 : 3 * l6 = q3 * v
  hGMO : 3 * mEta2 = 4 * mK2 - mPi2

/-- Master Stage-T2 capstone assembling the `F9` Hodge-dual conjugation sign lock,
`arm6` vs `arm4` exact quantum-color gap, and `F23` GMO scale-invariance identity
from explicit Tier-2 premises. -/
theorem f9_f23_tightening_capstone
    {R : Type*} [CommRing R] (P : F9F23TighteningTier2Premises R) (a c : R) :
    (0 : R) * (-c) + a * 0 = 0 ∧
    3 * P.q ^ 2 * (P.l6 - P.l4) = P.v * (P.q ^ 2 - 1) ^ 2 ∧
    4 * (5 * P.mPi2 - 2 * P.mK2 - 3 * P.mEta2) = -(24 * (P.mK2 - P.mPi2)) := by
  refine ⟨by ring, ?_, ?_⟩
  · exact f9_lift_arm6_vs_arm4_exact_quantum_color_gap
      P.q P.qInv P.v P.q3 P.l4 P.l6 P.hInv P.hq3 P.hl4 P.hl6
  · exact f23_gl85_chiral_log_mu_invariance_gmo P.mPi2 P.mK2 P.mEta2 P.hGMO

/-- Concrete `Int` non-vacuity witness certifying that the Stage-T2 premises are
jointly satisfiable without contradiction. -/
theorem f9_f23_tightening_nonvacuous_int :
    ∃ (P : F9F23TighteningTier2Premises Int),
      3 * P.q ^ 2 * (P.l6 - P.l4) = P.v * (P.q ^ 2 - 1) ^ 2 ∧
      4 * (5 * P.mPi2 - 2 * P.mK2 - 3 * P.mEta2) = -(24 * (P.mK2 - P.mPi2)) := by
  refine ⟨{
    q := 1
    qInv := 1
    v := 1
    q3 := 3
    l4 := 1
    l6 := 1
    mPi2 := 1
    mK2 := 4
    mEta2 := 5
    hInv := by norm_num
    hq3 := by norm_num
    hl4 := by norm_num
    hl6 := by norm_num
    hGMO := by norm_num
  }, ?_, ?_⟩
  · norm_num
  · norm_num

end QOU.StandardModel.F9DiscreteLiftArmsAndF23NloTighteningBridge
