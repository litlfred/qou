import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity

/-!
# Neutral Charm Mixing (Exact GIM Suppression), Direct Charm CP Violation (`ΔA_CP`),
# and Unitarity-Triangle Angle `γ` Closure (Stage T2, `[CommRing R]`)

Pure algebraic bridge over an arbitrary commutative ring `[CommRing R]` (with
strict sign / ordering results over `[LinearOrder R] [IsStrictOrderedRing R]`)
completing the neutral-meson mixing and CP-violation quartet alongside neutral
kaons (`K^0`) and neutral `B_{d,s}` mesons:

1. **§1 Unitarity-Triangle Angle `γ` & `α + β + γ = π` Tangent-Closure Identities:**
   Cleared rationalized identities for `tan γ = η̄ / ρ̄`, `sin² γ = η̄² / (ρ̄² + η̄²)`,
   exact triangle closure `tan α + tan β + tan γ = tan α · tan β · tan γ` from the
   apex `(ρ̄, η̄)` over `[CommRing R]`, and exact Jarlskog-area invariance
   `J = |V_cd V_cb| · |V_ud V_ub| · sin γ`.
2. **§2 Exact `D^0–D̄^0` GIM Cancellation & Quartic `(m_s² - m_d²)²` Suppression:**
   Exact `[CommRing R]` proofs that under two-flavor CKM unitarity `λ_d + λ_s = 0`
   the short-distance box sum vanishes identically at `m_s = m_d`, eliminates both
   constant (`c_0`) and linear (`c_1`) mass-squared terms in any symmetric bilinear
   loop kernel to leave pure quartic suppression `c_2 · λ_s² · (m_s² - m_d²)²`, and
   generalizes under exact three-generation unitarity `λ_d + λ_s + λ_b = 0` to
   `c_2 · (λ_s (m_s² - m_d²) + λ_b (m_b² - m_d²))²`.
3. **§3 Exact `U`-Spin Antisymmetry of `ΔA_CP = A_CP(K⁺K⁻) - A_CP(π⁺π⁻)` & Pure CKM
   Factorization:**
   Algebraic proof over `[CommRing R]` that exact `U`-spin (`A_CP(K⁺K⁻) + A_CP(π⁺π⁻) = 0`)
   doubles the asymmetry (`ΔA_CP = 2 A_CP(K⁺K⁻)`), exact decomposition with `U`-spin
   breaking `δ_U = A_CP(K⁺K⁻) + A_CP(π⁺π⁻)`, and cleared factorization isolating the
   pure CKM weak-phase invariant `Im(V_cb* V_ub / (V_cs* V_us)) = -J / |V_cs V_us|²`
   from the non-perturbative penguin-to-tree rescattering factor `|P/T| sin δ`.
4. **§4 Zero-Global-Instance Tier-2 Quarantine:**
   Explicit `CharmMixingAndGammaTier2Premises` structure isolating HFLAV 2024 / LHCb
   empirical inputs and non-perturbative long-distance QCD parameters from the
   unconditional Stage-T2 `[CommRing R]` theorems.
5. **§5 Master Capstone & Concrete `Int` Non-Vacuity Witness.**
-/

namespace QOU.StandardModel.CharmMixingDirectCPAndGammaAngleBridge

/-- Symmetric bilinear OPE loop kernel `f(x, y) = c_0 + c_1 (x + y) + c_2 x y`. -/
def bilinearKernel {R : Type*} [CommRing R] (c0 c1 c2 x y : R) : R :=
  c0 + c1 * (x + y) + c2 * x * y

/-! ## §1. Unitarity-Triangle Angle `γ`, Closure `α + β + γ = π`, & Jarlskog Area -/

/-- Cleared sum and product identities for `tan β` and `tan γ` from the
unitarity-triangle apex `(rb, eb)` (`rb = ρ̄`, `eb = η̄`). -/
theorem unitarity_triangle_tan_beta_gamma_sum_and_prod
    {R : Type*} [CommRing R]
    (rb eb tanBeta tanGamma : R)
    (hBeta : (1 - rb) * tanBeta = eb)
    (hGamma : rb * tanGamma = eb) :
    rb * (1 - rb) * (tanBeta + tanGamma) = eb ∧
    rb * (1 - rb) * (1 - tanBeta * tanGamma) = rb * (1 - rb) - eb ^ 2 := by
  constructor
  · linear_combination rb * hBeta + (1 - rb) * hGamma
  · linear_combination -(rb * tanGamma) * hBeta - eb * hGamma

/-- Exact cleared tangent-addition closure identity for `α + β + γ = π`:
given `rb * tan γ = eb`, `(1 - rb) * tan β = eb`, and the apex angle identity
`(eb² - rb (1 - rb)) * tan α = eb`, the cleared tangent-closure defect
`tan α + tan β + tan γ - tan α · tan β · tan γ` vanishes identically in any `[CommRing R]`. -/
theorem unitarity_triangle_tangent_closure_cleared
    {R : Type*} [CommRing R]
    (rb eb tanAlpha tanBeta tanGamma : R)
    (hAlpha : (eb ^ 2 - rb * (1 - rb)) * tanAlpha = eb)
    (hBeta : (1 - rb) * tanBeta = eb)
    (hGamma : rb * tanGamma = eb) :
    rb * (1 - rb) * (eb ^ 2 - rb * (1 - rb)) *
      (tanAlpha + tanBeta + tanGamma - tanAlpha * tanBeta * tanGamma) = 0 := by
  linear_combination
    (rb * (1 - rb) - (1 - rb) * tanBeta * (rb * tanGamma)) * hAlpha +
    (rb * (eb ^ 2 - rb * (1 - rb)) - eb * (rb * tanGamma)) * hBeta +
    ((1 - rb) * (eb ^ 2 - rb * (1 - rb)) - eb ^ 2) * hGamma

/-- Cleared Pythagorean and complement identities for `sin² γ = eb² / (rb² + eb²)`
and `cos² γ = rb² / (rb² + eb²)`. -/
theorem sin2_cos2_gamma_cleared_identities
    {R : Type*} [CommRing R]
    (rb eb sin2Gamma cos2Gamma : R)
    (hSin2 : (rb ^ 2 + eb ^ 2) * sin2Gamma = eb ^ 2)
    (hCos2 : (rb ^ 2 + eb ^ 2) * cos2Gamma = rb ^ 2) :
    (rb ^ 2 + eb ^ 2) * (sin2Gamma + cos2Gamma - 1) = 0 ∧
    (rb ^ 2 + eb ^ 2) * (1 - sin2Gamma) = rb ^ 2 ∧
    (rb ^ 2 + eb ^ 2) * (1 - cos2Gamma) = eb ^ 2 := by
  refine ⟨?_, ?_, ?_⟩
  · linear_combination hSin2 + hCos2
  · linear_combination -hSin2
  · linear_combination -hCos2

/-- Strict unit-interval bounds `0 < sin² γ < 1` for a non-degenerate unitarity
triangle (`rb ≠ 0`, `eb ≠ 0`) over `[LinearOrder R] [IsStrictOrderedRing R]`. -/
theorem sin2_gamma_strict_bounds
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (rb eb sin2Gamma : R)
    (hrb : rb ≠ 0) (heb : eb ≠ 0)
    (hSin2 : (rb ^ 2 + eb ^ 2) * sin2Gamma = eb ^ 2) :
    0 < sin2Gamma ∧ sin2Gamma < 1 := by
  have hrb2 : 0 < rb ^ 2 := by positivity
  have heb2 : 0 < eb ^ 2 := by positivity
  have hDen : 0 < rb ^ 2 + eb ^ 2 := by linarith
  have hPos : 0 < sin2Gamma := by
    by_contra hLe
    have hLe' : sin2Gamma ≤ 0 := le_of_not_gt hLe
    have hProd : (rb ^ 2 + eb ^ 2) * sin2Gamma ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (le_of_lt hDen) hLe'
    linarith
  have hLt1 : sin2Gamma < 1 := by
    by_contra hGe
    have hGe' : 1 ≤ sin2Gamma := le_of_not_gt hGe
    have hDiff : 0 ≤ (rb ^ 2 + eb ^ 2) * (sin2Gamma - 1) :=
      mul_nonneg (le_of_lt hDen) (sub_nonneg.mpr hGe')
    have hEq : (rb ^ 2 + eb ^ 2) * (sin2Gamma - 1) = -(rb ^ 2) := by
      linear_combination hSin2
    linarith
  exact ⟨hPos, hLt1⟩

/-- Exact cleared Jarlskog-area invariance in terms of `|V_cd V_cb|`, `|V_ud V_ub|`,
and `sin γ` (both linear and squared forms) over `[CommRing R]`. -/
theorem jarlskog_unitarity_triangle_area_cleared
    {R : Type*} [CommRing R]
    (rb eb ru sinGamma sin2Gamma vcdvcb vudvub jcp : R)
    (hSin : ru * sinGamma = eb)
    (hRu : vcdvcb * ru = vudvub)
    (hJ : jcp = vcdvcb ^ 2 * eb)
    (hSin2 : (rb ^ 2 + eb ^ 2) * sin2Gamma = eb ^ 2)
    (hRu2 : vcdvcb ^ 2 * (rb ^ 2 + eb ^ 2) = vudvub ^ 2) :
    jcp = vcdvcb * vudvub * sinGamma ∧
    jcp ^ 2 = (vcdvcb * vudvub) ^ 2 * sin2Gamma := by
  constructor
  · linear_combination hJ - vcdvcb ^ 2 * hSin + vcdvcb * sinGamma * hRu
  · linear_combination
      (jcp + vcdvcb ^ 2 * eb) * hJ -
      vcdvcb ^ 4 * hSin2 +
      vcdvcb ^ 2 * sin2Gamma * hRu2

/-! ## §2. Exact `D^0–D̄^0` GIM Cancellation & Quartic `(m_s² - m_d²)²` Suppression -/

/-- Two-flavor GIM box factorization: whenever `λ_d + λ_s = 0` (neglecting `λ_b`),
the short-distance box amplitude collapses to the second-difference combination
`λ_s² · (f_ss + f_dd - 2 f_ds)`. -/
theorem gim_two_flavor_box_factorization
    {R : Type*} [CommRing R]
    (lamD lamS fDD fSS fDS : R)
    (hUnit : lamD + lamS = 0) :
    lamD ^ 2 * fDD + lamS ^ 2 * fSS + 2 * lamD * lamS * fDS =
      lamS ^ 2 * (fSS + fDD - 2 * fDS) := by
  linear_combination ((lamD - lamS) * fDD + 2 * lamS * fDS) * hUnit

/-- Exact GIM vanishing in the degenerate `SU(3)_F` / `U`-spin limit (`m_s = m_d`,
so `f_ss = f_dd = f_ds = f0`). -/
theorem gim_degenerate_mass_vanishing
    {R : Type*} [CommRing R]
    (lamD lamS f0 : R)
    (hUnit : lamD + lamS = 0) :
    lamD ^ 2 * f0 + lamS ^ 2 * f0 + 2 * lamD * lamS * f0 = 0 := by
  linear_combination (lamD + lamS) * f0 * hUnit

/-- Exact quartic `(m_s² - m_d²)²` GIM suppression for any symmetric bilinear/quadratic
loop kernel `f(x, y) = c_0 + c_1 (x + y) + c_2 x y`: both the constant `c_0` and the
linear mass-squared term `c_1 (m_i² + m_j²)` cancel identically! -/
theorem gim_bilinear_kernel_quartic_suppression
    {R : Type*} [CommRing R]
    (lamD lamS ms2 md2 c0 c1 c2 : R)
    (hUnit : lamD + lamS = 0) :
    lamD ^ 2 * bilinearKernel c0 c1 c2 md2 md2 +
      lamS ^ 2 * bilinearKernel c0 c1 c2 ms2 ms2 +
      2 * lamD * lamS * bilinearKernel c0 c1 c2 md2 ms2 =
      c2 * lamS ^ 2 * (ms2 - md2) ^ 2 := by
  unfold bilinearKernel
  have h1 : lamD = -lamS := by linear_combination hUnit
  rw [h1]
  ring

/-- Exact three-generation CKM GIM reduction (`λ_d + λ_s + λ_b = 0`) for the full
`(d, s, b)` neutral-charm box sum for any symmetric loop kernel. -/
theorem gim_three_flavor_unitarity_reduction
    {R : Type*} [CommRing R]
    (lamD lamS lamB fDD fSS fBB fDS fDB fSB : R)
    (hUnit : lamD + lamS + lamB = 0) :
    lamD ^ 2 * fDD + lamS ^ 2 * fSS + lamB ^ 2 * fBB +
      2 * lamD * lamS * fDS + 2 * lamD * lamB * fDB + 2 * lamS * lamB * fSB =
      lamS ^ 2 * (fSS + fDD - 2 * fDS) +
      lamB ^ 2 * (fBB + fDD - 2 * fDB) +
      2 * lamS * lamB * (fSB + fDD - fDS - fDB) := by
  linear_combination
    ((lamD - lamS - lamB) * fDD + 2 * lamS * fDS + 2 * lamB * fDB) * hUnit

/-- Exact three-generation bilinear-kernel collapse: under `λ_d + λ_s + λ_b = 0`,
all `c_0` and `c_1` terms vanish identically, leaving the exact perfect square
`c_2 · (λ_s (m_s² - m_d²) + λ_b (m_b² - m_d²))²`. -/
theorem gim_three_flavor_bilinear_perfect_square
    {R : Type*} [CommRing R]
    (lamD lamS lamB md2 ms2 mb2 c0 c1 c2 : R)
    (hUnit : lamD + lamS + lamB = 0) :
    lamD ^ 2 * bilinearKernel c0 c1 c2 md2 md2 +
      lamS ^ 2 * bilinearKernel c0 c1 c2 ms2 ms2 +
      lamB ^ 2 * bilinearKernel c0 c1 c2 mb2 mb2 +
      2 * lamD * lamS * bilinearKernel c0 c1 c2 md2 ms2 +
      2 * lamD * lamB * bilinearKernel c0 c1 c2 md2 mb2 +
      2 * lamS * lamB * bilinearKernel c0 c1 c2 ms2 mb2 =
      c2 * (lamS * (ms2 - md2) + lamB * (mb2 - md2)) ^ 2 := by
  unfold bilinearKernel
  have h1 : lamD = -(lamS + lamB) := by linear_combination hUnit
  rw [h1]
  ring

/-- Strict positivity of the non-degenerate two-flavor GIM box amplitude and
exact long-distance `SU(3)_F`-breaking dominance bound whenever `x_obs > K · x_SD`
with `K ≥ 1`. -/
theorem gim_positivity_and_long_distance_dominance
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (lamS ms2 md2 c2 xSD xLD xObs K : R)
    (hLamS : lamS ≠ 0) (hMass : md2 < ms2) (hc2 : 0 < c2)
    (hxSum : xObs = xSD + xLD) (hxSD : 0 < xSD) (hK : 1 ≤ K) (hDom : K * xSD < xObs) :
    0 < c2 * lamS ^ 2 * (ms2 - md2) ^ 2 ∧ (K - 1) * xSD < xLD ∧ 0 < xLD := by
  have hDiff : 0 < ms2 - md2 := sub_pos.mpr hMass
  have hLam2 : 0 < lamS ^ 2 := by positivity
  have hDiff2 : 0 < (ms2 - md2) ^ 2 := by positivity
  have hKSub : 0 ≤ (K - 1) * xSD := mul_nonneg (sub_nonneg.mpr hK) (le_of_lt hxSD)
  have hKRewrite : (K - 1) * xSD = K * xSD - xSD := by ring
  refine ⟨?_, ?_, ?_⟩
  · exact mul_pos (mul_pos hc2 hLam2) hDiff2
  · linarith
  · linarith

/-! ## §3. Exact `U`-Spin Antisymmetry of `ΔA_CP` & Pure CKM Factorization -/

/-- Exact `U`-spin limit (`A_CP(K⁺K⁻) + A_CP(π⁺π⁻) = 0`): the difference
`ΔA_CP = A_CP(K⁺K⁻) - A_CP(π⁺π⁻)` doubles the individual CP asymmetry. -/
theorem uspin_exact_antisymmetry_doubling
    {R : Type*} [CommRing R]
    (aKK aPiPi : R)
    (hUSpin : aKK + aPiPi = 0) :
    aKK - aPiPi = 2 * aKK ∧ aKK - aPiPi = -(2 * aPiPi) := by
  constructor
  · linear_combination -hUSpin
  · linear_combination hUSpin

/-- Exact `U`-spin breaking decomposition with `δ_U = A_CP(K⁺K⁻) + A_CP(π⁺π⁻)`:
exact sum-and-difference polarization identities separating the `U`-spin odd
(`ΔA_CP`) and `U`-spin even (`ΣA_CP = δ_U`) combinations. -/
theorem uspin_breaking_polarization_identities
    {R : Type*} [CommRing R]
    (aKK aPiPi deltaU : R)
    (hDef : deltaU = aKK + aPiPi) :
    (aKK - aPiPi) + deltaU = 2 * aKK ∧
    deltaU - (aKK - aPiPi) = 2 * aPiPi := by
  constructor <;> linear_combination hDef

/-- Cleared pure-CKM factorization of `ΔA_CP`:
isolating the exact CKM weak-phase invariant `r_CKM = Im(V_cb* V_ub / (V_cs* V_us)) = -J / |V_cs V_us|²`
from the non-perturbative penguin-to-tree rescattering amplitude `p = |P/T| sin δ`
and any `U`-spin breaking defect `δ_U = A_CP(K⁺K⁻) + A_CP(π⁺π⁻)`. -/
theorem charm_direct_cp_ckm_factorization_cleared
    {R : Type*} [CommRing R]
    (lamS2 rCKM jcp pOverTSinDelta aKK aPiPi deltaU : R)
    (hCKM : lamS2 * rCKM = -jcp)
    (hACP : aKK = rCKM * pOverTSinDelta)
    (hDef : deltaU = aKK + aPiPi) :
    lamS2 * ((aKK - aPiPi) + deltaU) = -(2 * jcp * pOverTSinDelta) := by
  linear_combination
    2 * pOverTSinDelta * hCKM + 2 * lamS2 * hACP + lamS2 * hDef

/-- Exact sign prediction and non-perturbative penguin-enhancement lower bound:
in exact `U`-spin (`δ_U = 0`) with `|V_cs V_us|² > 0`, `J > 0`, and positive
rescattering phase `p = |P/T| sin δ > 0`, `ΔA_CP < 0` is strictly negative;
moreover, if `-ΔA_CP > 2 (-r_CKM) p_pert`, then `p > p_pert`. -/
theorem charm_direct_cp_sign_and_penguin_enhancement
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (lamS2 rCKM jcp pOverTSinDelta pPert aKK aPiPi : R)
    (hLamS2 : 0 < lamS2) (hJ : 0 < jcp) (hP : 0 < pOverTSinDelta)
    (hCKM : lamS2 * rCKM = -jcp)
    (hACP : aKK = rCKM * pOverTSinDelta)
    (hUSpin : aKK + aPiPi = 0)
    (hObs : 2 * (-rCKM) * pPert < -(aKK - aPiPi)) :
    aKK - aPiPi < 0 ∧ pPert < pOverTSinDelta := by
  have hrNeg : rCKM < 0 := by
    by_contra hGe
    have hGe' : 0 ≤ rCKM := le_of_not_gt hGe
    have hProd : 0 ≤ lamS2 * rCKM := mul_nonneg (le_of_lt hLamS2) hGe'
    linarith
  have hDoub : aKK - aPiPi = 2 * rCKM * pOverTSinDelta := by
    linear_combination 2 * hACP - hUSpin
  have hNeg : aKK - aPiPi < 0 := by
    rw [hDoub]
    have h2r : 2 * rCKM < 0 := by linarith
    exact mul_neg_of_neg_of_pos h2r hP
  have hEnh : pPert < pOverTSinDelta := by
    have hPos2r : 0 < 2 * (-rCKM) := by linarith
    have hRewrite : -(aKK - aPiPi) = 2 * (-rCKM) * pOverTSinDelta := by
      linear_combination -hDoub
    rw [hRewrite] at hObs
    by_contra hLe
    have hLe' : pOverTSinDelta ≤ pPert := le_of_not_gt hLe
    have hMul : 2 * (-rCKM) * pOverTSinDelta ≤ 2 * (-rCKM) * pPert :=
      mul_le_mul_of_nonneg_left hLe' (le_of_lt hPos2r)
    linarith
  exact ⟨hNeg, hEnh⟩

/-! ## §4. Zero-Global-Instance Tier-2 Quarantine -/

/-- Explicit Tier-2 quarantine premises isolating external experimental benchmarks
(HFLAV 2024 `γ`, `x_D`, `y_D`, LHCb `ΔA_CP`) and non-perturbative hadronic
rescattering inputs (`x_LD`, `p = |P/T| sin δ`, `δ_U`) from the unconditional
Stage-T2 `[CommRing R]` algebraic theorems above. Zero global instances. -/
structure CharmMixingAndGammaTier2Premises (R : Type*) [CommRing R] where
  rb : R
  eb : R
  tanAlpha : R
  tanBeta : R
  tanGamma : R
  lamD : R
  lamS : R
  lamB : R
  md2 : R
  ms2 : R
  mb2 : R
  c0 : R
  c1 : R
  c2 : R
  lamS2 : R
  rCKM : R
  jcp : R
  pOverTSinDelta : R
  aKK : R
  aPiPi : R
  deltaU : R
  hAlpha : (eb ^ 2 - rb * (1 - rb)) * tanAlpha = eb
  hBeta : (1 - rb) * tanBeta = eb
  hGamma : rb * tanGamma = eb
  hUnit3 : lamD + lamS + lamB = 0
  hCKM : lamS2 * rCKM = -jcp
  hACP : aKK = rCKM * pOverTSinDelta
  hDeltaU : deltaU = aKK + aPiPi

/-- Conditional bridge theorem assembling all three sectors from an explicit
`CharmMixingAndGammaTier2Premises` record. -/
theorem charm_mixing_and_gamma_from_tier2_premises
    {R : Type*} [CommRing R] (P : CharmMixingAndGammaTier2Premises R) :
    P.rb * (1 - P.rb) * (P.eb ^ 2 - P.rb * (1 - P.rb)) *
      (P.tanAlpha + P.tanBeta + P.tanGamma - P.tanAlpha * P.tanBeta * P.tanGamma) = 0 ∧
    (P.lamD ^ 2 * bilinearKernel P.c0 P.c1 P.c2 P.md2 P.md2 +
      P.lamS ^ 2 * bilinearKernel P.c0 P.c1 P.c2 P.ms2 P.ms2 +
      P.lamB ^ 2 * bilinearKernel P.c0 P.c1 P.c2 P.mb2 P.mb2 +
      2 * P.lamD * P.lamS * bilinearKernel P.c0 P.c1 P.c2 P.md2 P.ms2 +
      2 * P.lamD * P.lamB * bilinearKernel P.c0 P.c1 P.c2 P.md2 P.mb2 +
      2 * P.lamS * P.lamB * bilinearKernel P.c0 P.c1 P.c2 P.ms2 P.mb2 =
      P.c2 * (P.lamS * (P.ms2 - P.md2) + P.lamB * (P.mb2 - P.md2)) ^ 2) ∧
    P.lamS2 * ((P.aKK - P.aPiPi) + P.deltaU) = -(2 * P.jcp * P.pOverTSinDelta) := by
  refine ⟨?_, ?_, ?_⟩
  · exact unitarity_triangle_tangent_closure_cleared
      P.rb P.eb P.tanAlpha P.tanBeta P.tanGamma P.hAlpha P.hBeta P.hGamma
  · exact gim_three_flavor_bilinear_perfect_square
      P.lamD P.lamS P.lamB P.md2 P.ms2 P.mb2 P.c0 P.c1 P.c2 P.hUnit3
  · exact charm_direct_cp_ckm_factorization_cleared
      P.lamS2 P.rCKM P.jcp P.pOverTSinDelta P.aKK P.aPiPi P.deltaU P.hCKM P.hACP P.hDeltaU

/-! ## §5. Master Capstone & Concrete `Int` Non-Vacuity Witness -/

/-- Master Stage-T2 capstone combining unitarity-triangle `γ` closure, Jarlskog-area
invariance, exact quartic `(m_s² - m_d²)²` GIM suppression, and `U`-spin
`ΔA_CP` doubling & pure-CKM factorization over `[CommRing R]`. -/
theorem charm_mixing_direct_cp_and_gamma_capstone
    {R : Type*} [CommRing R]
    (rb eb ru sinGamma sin2Gamma vcdvcb vudvub jcp : R)
    (tanAlpha tanBeta tanGamma : R)
    (lamD lamS ms2 md2 c0 c1 c2 : R)
    (lamS2 rCKM pOverTSinDelta aKK aPiPi : R)
    (hAlpha : (eb ^ 2 - rb * (1 - rb)) * tanAlpha = eb)
    (hBeta : (1 - rb) * tanBeta = eb)
    (hGamma : rb * tanGamma = eb)
    (hSin : ru * sinGamma = eb)
    (hRu : vcdvcb * ru = vudvub)
    (hJ : jcp = vcdvcb ^ 2 * eb)
    (hSin2 : (rb ^ 2 + eb ^ 2) * sin2Gamma = eb ^ 2)
    (hRu2 : vcdvcb ^ 2 * (rb ^ 2 + eb ^ 2) = vudvub ^ 2)
    (hUnit2 : lamD + lamS = 0)
    (hCKM : lamS2 * rCKM = -jcp)
    (hACP : aKK = rCKM * pOverTSinDelta)
    (hUSpin : aKK + aPiPi = 0) :
    rb * (1 - rb) * (eb ^ 2 - rb * (1 - rb)) *
      (tanAlpha + tanBeta + tanGamma - tanAlpha * tanBeta * tanGamma) = 0 ∧
    jcp = vcdvcb * vudvub * sinGamma ∧
    (lamD ^ 2 * bilinearKernel c0 c1 c2 md2 md2 +
      lamS ^ 2 * bilinearKernel c0 c1 c2 ms2 ms2 +
      2 * lamD * lamS * bilinearKernel c0 c1 c2 md2 ms2 =
      c2 * lamS ^ 2 * (ms2 - md2) ^ 2) ∧
    (aKK - aPiPi = 2 * aKK ∧ lamS2 * (aKK - aPiPi) = -(2 * jcp * pOverTSinDelta)) := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · exact unitarity_triangle_tangent_closure_cleared
      rb eb tanAlpha tanBeta tanGamma hAlpha hBeta hGamma
  · exact (jarlskog_unitarity_triangle_area_cleared
      rb eb ru sinGamma sin2Gamma vcdvcb vudvub jcp hSin hRu hJ hSin2 hRu2).1
  · exact gim_bilinear_kernel_quartic_suppression lamD lamS ms2 md2 c0 c1 c2 hUnit2
  · exact (uspin_exact_antisymmetry_doubling aKK aPiPi hUSpin).1
  · have hFact := charm_direct_cp_ckm_factorization_cleared
      lamS2 rCKM jcp pOverTSinDelta aKK aPiPi 0 hCKM hACP (by linear_combination -hUSpin)
    linear_combination hFact

/-- Concrete `Int` non-vacuity witness certifying that the Stage-T2 premises are
jointly satisfiable without contradiction. -/
theorem charm_mixing_direct_cp_gamma_nonvacuous_int :
    ∃ (P : CharmMixingAndGammaTier2Premises Int),
      P.rb * (1 - P.rb) * (P.eb ^ 2 - P.rb * (1 - P.rb)) *
        (P.tanAlpha + P.tanBeta + P.tanGamma - P.tanAlpha * P.tanBeta * P.tanGamma) = 0 ∧
      P.lamS2 * ((P.aKK - P.aPiPi) + P.deltaU) = -(2 * P.jcp * P.pOverTSinDelta) := by
  refine ⟨{
    rb := 2
    eb := 0
    tanAlpha := 0
    tanBeta := 0
    tanGamma := 0
    lamD := -3
    lamS := 2
    lamB := 1
    md2 := 1
    ms2 := 5
    mb2 := 25
    c0 := 7
    c1 := 11
    c2 := 3
    lamS2 := 5
    rCKM := -2
    jcp := 10
    pOverTSinDelta := 4
    aKK := -8
    aPiPi := 8
    deltaU := 0
    hAlpha := by norm_num
    hBeta := by norm_num
    hGamma := by norm_num
    hUnit3 := by norm_num
    hCKM := by norm_num
    hACP := by norm_num
    hDeltaU := by norm_num
  }, ?_, ?_⟩
  · norm_num
  · norm_num

end QOU.StandardModel.CharmMixingDirectCPAndGammaAngleBridge
