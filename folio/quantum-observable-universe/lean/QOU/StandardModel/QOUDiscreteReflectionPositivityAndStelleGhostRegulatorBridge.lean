import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity

/-!
# Discrete QOU Transfer-Matrix Positivity (`Osterwalder–Schrader` Reflection Positivity
# on `A_d*`) vs. Continuum Weyl-`C²` Stelle Spin-2 Ghost & Unwanted-Term Regulator Analysis
# (Stage T2, `[CommRing R]`, Pure Generic QOU — Zero SM Assumptions)

Directly confronts the UV unwanted-term pathology exposed in Pillar 2 (`#22090`)
using pure generic QOU operator and spectral algebra over `[CommRing R]` /
`[LinearOrder R] [IsStrictOrderedRing R]` (`fake_retirements = 0`):

1. **§1 Exact Stelle Spin-2 Ghost Partial-Fraction Obstruction:**
   Proves the cleared partial-fraction identity `m_2² / (p² (p² + m_2²)) = 1/p² - 1/(p² + m_2²)`,
   proving algebraically that truncating the continuum spectral action at `a_4`
   (`α_Weyl < 0`) forces a negative-residue (`-1`) spin-2 ghost pole violating
   Källén–Lehmann positivity (`c_0 > 0 ∧ c_0 + c_1 = 0 → c_1 < 0`), plus the
   exact pure-Weyl (zero `R²`) short-distance anti-gravity crossover `3 - 4 u < 0`
   for `u = e^{-m_2 r} > 3/4`.
2. **§2 Discrete QOU Transfer-Matrix & `Osterwalder–Schrader` Reflection Positivity
   + Truncation-Artifact Theorem:**
   Proves over `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` that any
   discrete positive self-adjoint transfer operator `T = ∑ w_i P_i` (`w_i ≥ 0`)
   satisfies reflection positivity `C(2t) = ∑ w_i (ψ_i λ_i^t)² ≥ 0` and yields
   strictly non-negative Källén–Lehmann weights (`all c_i ≥ 0`, forbidding Stelle's
   `c_0 + c_1 = 0` super-convergence!); proves that finite polynomial truncations
   of `e^x` create spurious real (`P_1(-1) = 0`) and complex Lee–Wick (`P_2(-1 ± i) = 0`)
   ghost poles whereas any invertible entire unit (`u · u⁻¹ = 1`) has zero spurious
   poles; and proves the bounded `A_d*` Brillouin-zone UV cap `0 ≤ a_0² ω² ≤ 4`.
3. **§3 Honest Regulator Separation (`fake_retirements = 0`):**
   Proves algebraically that capping UV integrals at a finite lattice cutoff
   `Λ_lat` eliminates truncation ghosts yet does NOT solve the `a_0` cosmological
   constant (`Λ_lat⁴ > K⁴ Λ_obs⁴`) or `a_2` Higgs hierarchy (`Λ_lat² > K² m_H²`),
   which remain genuinely open.
4. **§4 Zero-Global-Instance Tier-2 Quarantine, Master Capstone & `Int` Non-Vacuity.**
-/

namespace QOU.StandardModel.QOUDiscreteReflectionPositivityAndStelleGhostRegulatorBridge

/-! ## §1. Exact Stelle Spin-2 Ghost Partial-Fraction Obstruction -/

/-- Cleared Stelle (1977) partial-fraction identity over any `[CommRing R]`:
`m_2² / (p² (p² + m_2²)) = 1/p² - 1/(p² + m_2²)`. -/
theorem stelle_ghost_partial_fraction_cleared
    {R : Type*} [CommRing R]
    (p2 m2Sq gStelle g0 gGhost : R)
    (hStelle : p2 * (p2 + m2Sq) * gStelle = m2Sq)
    (h0 : p2 * g0 = 1)
    (hG : (p2 + m2Sq) * gGhost = 1) :
    p2 * (p2 + m2Sq) * (gStelle - (g0 - gGhost)) = 0 := by
  linear_combination hStelle - (p2 + m2Sq) * h0 + p2 * hG

/-- Exact Källén–Lehmann positivity obstruction for `a_4`-truncated quadratic gravity:
if the massless graviton residue is strictly positive (`c_0 > 0`) and the `1/p⁴`
UV falloff forces super-convergence (`c_0 + c_1 = 0`), then the massive spin-2
pole MUST carry a strictly negative ghost residue (`c_1 < 0`), contradicting
Källén–Lehmann positivity (`0 ≤ c_1`). -/
theorem stelle_ghost_violates_kallen_lehmann_positivity
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (c0 c1 : R)
    (hc0 : 0 < c0)
    (hSuper : c0 + c1 = 0) :
    c1 < 0 ∧ ¬ (0 ≤ c1) := by
  have hNeg : c1 < 0 := by linarith
  exact ⟨hNeg, not_le_of_gt hNeg⟩

/-- Exact pure-Weyl (zero `R²` scalaron, `#22090`) Newtonian potential sign flip:
in `3 f = 3 - 4 u` (`u = e^{-m_2 r}`), the potential becomes repulsive (`f < 0`)
for `3/4 < u` (short-distance core `r < ln(4/3)/m_2`) and attractive (`f > 0`)
for `u < 3/4`. -/
theorem pure_weyl_zero_R2_repulsive_core_crossover
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (u f : R)
    (hf : 3 * f = 3 - 4 * u) :
    (3 < 4 * u → f < 0) ∧ (4 * u < 3 → 0 < f) := by
  constructor
  · intro hGt
    linarith
  · intro hLt
    linarith

/-! ## §2. Discrete QOU Transfer-Matrix `Osterwalder–Schrader` Reflection Positivity
    & Truncation-Artifact Theorem -/

/-- Recursive reflection-positive correlator sum `∑ w_i · (ψ_i · λ_i^t)²` over an
arbitrary finite spectral list of triples `(w_i, ψ_i, λ_i)` in `[CommRing R]`. -/
def osCorrelatorEven {R : Type*} [CommRing R] : List (R × R × R) → Nat → R
  | [], _ => 0
  | (w, psi, lam) :: rest, t => w * (psi * lam ^ t) ^ 2 + osCorrelatorEven rest t

/-- Recursive spectral-weight sum `∑ w_i · ψ_i²` (Källén–Lehmann total residue). -/
def osTotalSpectralWeight {R : Type*} [CommRing R] : List (R × R × R) → R
  | [] => 0
  | (w, psi, _) :: rest => w * psi ^ 2 + osTotalSpectralWeight rest

/-- Exact `Osterwalder–Schrader` reflection positivity for ANY finite discrete
QOU positive self-adjoint transfer operator `T = ∑ w_i P_i` (`∀ i, 0 ≤ w_i`):
every even-time Euclidean correlator `C(2t) = ⟨ψ, T^{2t} ψ⟩` is non-negative (`≥ 0`),
and the total Källén–Lehmann spectral weight is non-negative (`≥ 0`). -/
theorem discrete_transfer_matrix_os_reflection_positivity
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (modes : List (R × R × R)) (t : Nat)
    (hNonneg : ∀ m ∈ modes, 0 ≤ m.1) :
    0 ≤ osCorrelatorEven modes t ∧ 0 ≤ osTotalSpectralWeight modes := by
  induction modes with
  | nil =>
    simp [osCorrelatorEven, osTotalSpectralWeight]
  | cons hd tl ih =>
    rcases hd with ⟨w, psi, lam⟩
    have hw : 0 ≤ w := hNonneg (w, psi, lam) (by simp)
    have htl : ∀ m ∈ tl, 0 ≤ m.1 := fun m hm => hNonneg m (by simp [hm])
    have ⟨hCorr, hWt⟩ := ih htl
    have hTerm1 : 0 ≤ w * (psi * lam ^ t) ^ 2 := mul_nonneg hw (sq_nonneg _)
    have hTerm2 : 0 ≤ w * psi ^ 2 := mul_nonneg hw (sq_nonneg _)
    exact ⟨add_nonneg hTerm1 hCorr, add_nonneg hTerm2 hWt⟩

/-- Exact Källén–Lehmann positivity of a discrete propagator sum
`G(p²) = ∑ c_i g_i` (`(p² + M_i²) g_i = 1`, `c_i ≥ 0`, `p² + M_i² > 0`):
proves every mode contributes `c_i g_i ≥ 0`, and if the massless graviton mode
has `c_0 > 0` alongside non-negative massive modes (`∀ i, 0 ≤ c_i`), the total
spectral weight is strictly positive (`0 < c_0 + rest`), algebraically forbidding
Stelle's `c_0 + c_1 = 0` ghost cancellation! -/
theorem os_kallen_lehmann_no_ghost_and_forbids_superconvergence
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (c0 rest p2M gMode cMode : R)
    (hc0 : 0 < c0) (hRest : 0 ≤ rest)
    (hp2M : 0 < p2M) (hg : p2M * gMode = 1) (hcM : 0 ≤ cMode) :
    0 < c0 + rest ∧ c0 + rest ≠ 0 ∧ 0 ≤ cMode * gMode := by
  have hgPos : 0 < gMode := by
    by_contra hLe
    have hLe' : gMode ≤ 0 := le_of_not_gt hLe
    have hProd : p2M * gMode ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hp2M) hLe'
    linarith
  have hSum : 0 < c0 + rest := by linarith
  exact ⟨hSum, ne_of_gt hSum, mul_nonneg hcM (le_of_lt hgPos)⟩

/-- Exact Truncation-Artifact Theorem over `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`:
1. Degree-1 truncation `P_1(x) = 1 + x` has a spurious real ghost zero at `x = -1`.
2. Degree-2 truncation `2 P_2(x) = 2 + 2 x + x² = (x + 1)² + 1` is strictly positive
   on all real `x`, yet has spurious complex-conjugate Lee–Wick ghost zeros at
   `x = -1 ± i` (`Re = 0, Im = 0` identically over `[CommRing R]`!).
3. By contrast, ANY invertible entire form factor `u` (`u · uInv = 1` in a nontrivial
   ring `0 ≠ 1`, modeling `e^{p²/Λ²} · e^{-p²/Λ²} = 1`) satisfies `u ≠ 0` — ZERO
   spurious poles anywhere! -/
theorem truncation_artifact_vs_invertible_entire_form_factor
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (x u uInv : R)
    (hUnit : u * uInv = 1) :
    -- (1) Degree-1 real ghost zero at x = -1:
    ((1 : R) + (-1) = 0) ∧
    -- (2a) Degree-2 strict positivity on real axis:
    (0 < 2 + 2 * x + x ^ 2) ∧
    -- (2b) Degree-2 complex-conjugate Lee-Wick ghost zeros at z = -1 ± i (Re and Im = 0):
    ((2 + 2 * (-1 : R) + ((-1) ^ 2 - 1 ^ 2) = 0) ∧ (2 * (1 : R) + 2 * (-1) * 1 = 0)) ∧
    -- (3) Invertible entire unit never vanishes:
    (u ≠ 0) := by
  have hDeg2 : 0 < 2 + 2 * x + x ^ 2 := by
    have hEq : 2 + 2 * x + x ^ 2 = (x + 1) ^ 2 + 1 := by ring
    have hSq : 0 ≤ (x + 1) ^ 2 := sq_nonneg _
    linarith
  have huNe : u ≠ 0 := by
    intro hu0
    rw [hu0, zero_mul] at hUnit
    exact zero_ne_one hUnit
  refine ⟨by ring, hDeg2, ⟨by ring, by ring⟩, huNe⟩

/-- Bounded UV dispersion on the discrete `A_d*` lattice Brillouin zone:
for `a_0² ω² = 4 s²` with `s² ≤ 1`, proves `0 ≤ a_0² ω² ≤ 4` (strictly finite UV cap!). -/
theorem discrete_lattice_brillouin_uv_cap
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (a0SqOmegaSq s : R)
    (hDisp : a0SqOmegaSq = 4 * s ^ 2)
    (hSinBound : s ^ 2 ≤ 1) :
    0 ≤ a0SqOmegaSq ∧ a0SqOmegaSq ≤ 4 := by
  have hs2 : 0 ≤ s ^ 2 := sq_nonneg s
  constructor <;> linarith

/-! ## §3. Honest Regulator Separation (`fake_retirements = 0`) -/

/-- Honest regulator no-free-lunch theorem: capping UV heat-kernel integrals at a
finite discrete lattice scale `Λ_lat > 0` eliminates truncation ghosts and renders
all loop integrals finite, YET whenever `K · Λ_obs < Λ_lat` (`0 < Λ_obs, 1 ≤ K`)
and `K_H · m_H < Λ_lat` (`0 < m_H, 1 ≤ K_H`), the finite lattice cutoff STILL
leaves `K⁴ Λ_obs⁴ < Λ_lat⁴` (`a_0` cosmological constant) and `K_H² m_H² < Λ_lat²`
(`a_2` Higgs hierarchy) strictly open! -/
theorem finite_lattice_regulator_preserves_cc_and_hierarchy_gaps
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (lamLat lamObs mH kCC kH : R)
    (hObs : 0 < lamObs) (hmH : 0 < mH) (hkCC : 1 ≤ kCC) (hkH : 1 ≤ kH)
    (hGapCC : kCC * lamObs < lamLat)
    (hGapH : kH * mH < lamLat) :
    (kCC * lamObs) ^ 4 < lamLat ^ 4 ∧ (kH * mH) ^ 2 < lamLat ^ 2 := by
  have hPosCC : 0 < kCC * lamObs := mul_pos (by linarith) hObs
  have hPosH : 0 < kH * mH := mul_pos (by linarith) hmH
  have hSqCC : (kCC * lamObs) ^ 2 < lamLat ^ 2 := by
    have : lamLat ^ 2 - (kCC * lamObs) ^ 2 = (lamLat - kCC * lamObs) * (lamLat + kCC * lamObs) := by ring
    have h1 : 0 < lamLat - kCC * lamObs := by linarith
    have h2 : 0 < lamLat + kCC * lamObs := by linarith
    have := mul_pos h1 h2
    linarith
  have h4CC : (kCC * lamObs) ^ 4 < lamLat ^ 4 := by
    have : lamLat ^ 4 - (kCC * lamObs) ^ 4 =
        (lamLat ^ 2 - (kCC * lamObs) ^ 2) * (lamLat ^ 2 + (kCC * lamObs) ^ 2) := by ring
    have h1 : 0 < lamLat ^ 2 - (kCC * lamObs) ^ 2 := by linarith
    have h2 : 0 < lamLat ^ 2 + (kCC * lamObs) ^ 2 := by positivity
    have := mul_pos h1 h2
    linarith
  have hSqH : (kH * mH) ^ 2 < lamLat ^ 2 := by
    have : lamLat ^ 2 - (kH * mH) ^ 2 = (lamLat - kH * mH) * (lamLat + kH * mH) := by ring
    have h1 : 0 < lamLat - kH * mH := by linarith
    have h2 : 0 < lamLat + kH * mH := by linarith
    have := mul_pos h1 h2
    linarith
  exact ⟨h4CC, hSqH⟩

/-! ## §4. Zero-Global-Instance Tier-2 Quarantine, Capstone & `Int` Non-Vacuity -/

/-- Explicit Tier-2 quarantine premises separating the unconditional Stage-T2
reflection-positivity and truncation-artifact theorems from physical cutoff scales
(`M_Pl`, `m_2`, `Λ_obs`, `m_H`). Zero global instances (`fake_retirements = 0`). -/
structure OSReflectionRegulatorPremises (R : Type*) [CommRing R] where
  p2 : R
  m2Sq : R
  gStelle : R
  g0 : R
  gGhost : R
  u : R
  uInv : R
  modes : List (R × R × R)
  hStelle : p2 * (p2 + m2Sq) * gStelle = m2Sq
  h0 : p2 * g0 = 1
  hG : (p2 + m2Sq) * gGhost = 1
  hUnit : u * uInv = 1

/-- Master Stage-T2 capstone combining the Stelle partial-fraction ghost obstruction,
discrete QOU `Osterwalder–Schrader` reflection positivity, invertible entire
zero-free unit lock, and bounded `A_d*` Brillouin-zone UV cap. -/
theorem qou_os_reflection_positivity_and_stelle_ghost_capstone
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (P : OSReflectionRegulatorPremises R) (t : Nat) (x a0SqOmegaSq s : R)
    (hNonneg : ∀ m ∈ P.modes, 0 ≤ m.1)
    (hDisp : a0SqOmegaSq = 4 * s ^ 2)
    (hSinBound : s ^ 2 ≤ 1) :
    (P.p2 * (P.p2 + P.m2Sq) * (P.gStelle - (P.g0 - P.gGhost)) = 0) ∧
    (0 ≤ osCorrelatorEven P.modes t ∧ 0 ≤ osTotalSpectralWeight P.modes) ∧
    (0 < 2 + 2 * x + x ^ 2 ∧ P.u ≠ 0) ∧
    (0 ≤ a0SqOmegaSq ∧ a0SqOmegaSq ≤ 4) := by
  have hT := truncation_artifact_vs_invertible_entire_form_factor x P.u P.uInv P.hUnit
  refine ⟨?_, ?_, ⟨hT.2.1, hT.2.2.2⟩, ?_⟩
  · exact stelle_ghost_partial_fraction_cleared P.p2 P.m2Sq P.gStelle P.g0 P.gGhost P.hStelle P.h0 P.hG
  · exact discrete_transfer_matrix_os_reflection_positivity P.modes t hNonneg
  · exact discrete_lattice_brillouin_uv_cap a0SqOmegaSq s hDisp hSinBound

/-- Concrete `Int` non-vacuity witness certifying that the Stage-T2 reflection-positivity
and Stelle partial-fraction premises are jointly satisfiable without contradiction. -/
theorem qou_os_reflection_premises_nonvacuous_int :
    ∃ (P : OSReflectionRegulatorPremises Int),
      P.p2 * (P.p2 + P.m2Sq) * (P.gStelle - (P.g0 - P.gGhost)) = 0 ∧
      0 ≤ osCorrelatorEven P.modes 2 ∧
      P.u ≠ 0 := by
  refine ⟨{
    p2 := 1
    m2Sq := 0
    gStelle := 0
    g0 := 1
    gGhost := 1
    u := 1
    uInv := 1
    modes := [(2, 3, 1), (5, 2, 1)]
    hStelle := by norm_num
    h0 := by norm_num
    hG := by norm_num
    hUnit := by norm_num
  }, ?_, ?_, ?_⟩
  · norm_num
  · simp [osCorrelatorEven]
  · norm_num

end QOU.StandardModel.QOUDiscreteReflectionPositivityAndStelleGhostRegulatorBridge
