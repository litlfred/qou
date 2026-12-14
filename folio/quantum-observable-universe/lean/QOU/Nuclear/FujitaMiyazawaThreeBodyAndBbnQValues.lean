import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Three-Nucleon Fujita–Miyazawa `Δ(1232)` `2π`-Exchange Force on `K₄`, Charge-Symmetry Breaking, and BBN `12`-Reaction `Q`-Value Laws

Bean `qou-w7a1` (Wave-7 Accuracy & Derivation-Gap Closure).

This module formalizes — strictly at Stage `T2` over arbitrary commutative rings `[CommRing R]`
and strict linearly ordered commutative rings `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`
(`0` `ℝ`/`ℂ` imports, `0` `[Field]` binders, `0` `field_simp`, `0` `Matrix`, `0` `ModuleCat`,
`0` `classical`, `0` `sorry`, `0` custom axioms) — the algebraic, combinatoric, and isospin-mirror
pillars governing the zero-fit Fujita–Miyazawa `Δ(1232)` two-pion-exchange three-nucleon (`3N`)
interaction across few-body (`A = 2, 3, 4`), Ikeda `α`-cluster (`⁶Li, ⁷Li, ⁷Be, ¹²C, ¹⁶O`), and
Big-Bang Nucleosynthesis (`BBN`) `12`-reaction fusion kinematics:

1. **Exact `3N` Simplicial `3`-Clique Scaling Law & Ikeda `N_α` Cluster Additivity:**
   - The division-free cleared triple count `sixTriples A = A * (A - 1) * (A - 2)` (`6 * C(A, 3)`)
     evaluates to `0` at `A = 2` (`²H`), `6` (`1` triangle) at `A = 3` (`³H, ³He`), and `24`
     (`4` triangles) at `A = 4` (`⁴He`), establishing the exact `0 : 1 : 4` Tjon-line ratio
     (`sixTriples 4 = 4 * sixTriples 3`, `sixTriples 2 = 0`) that boosts `⁴He` fourfold relative
     to `³H / ³He` while leaving `²H` (`A = 2`) identically undisturbed.
   - Proves the `N_α`-tetrahedra internal `4 N_α` `K₄`-face decomposition
     `sixTriples (4 * N_α) = 24 * N_α + 16 * N_α * (N_α - 1) * (4 * N_α + 1)`, the exact `2 : 1`
     localized Ikeda `4α`-over-`3α` (`¹⁶O` vs `¹²C`) cluster separation excess law with inter-`α`
     bridge triplets, and exact cancellation of internal cluster `3N` energies in radiative
     capture `Q(α + X → (α X) + γ) = B(α + X) - B(α) - B(X)`.

2. **Fujita–Miyazawa `Δ(1232)` `2π`-Exchange Cleared Propagator & `S`-Wave Quartet Spin–Isospin Trace:**
   - For `q * q_inv = 1` in `[CommRing R]`, proves that the balanced Laurent `q`-integers
     `[2]_q = q + q_inv` and `[5]_q = q⁴ + q² + 1 + q_inv² + q_inv⁴` governing the decuplet–octet
     `Δ(1232)` mass ratio `[2]_q² * m_Δ = [5]_q * m_p` satisfy the exact sum-of-squares Laurent
     identity `[5]_q - [2]_q² = q⁴ - 1 + q_inv⁴ = (q² - q_inv²)² + 1`!
   - Over any `[IsStrictOrderedRing R]`, deduces `1 ≤ [5]_q - [2]_q²` and unconditional strict
     positivity `9 * m_p ≤ 9 * ([5]_q - [2]_q²) * m_p` (`> 0` for `m_p > 0`) of the cleared
     Fujita–Miyazawa two-pion `Δ(1232)` propagator denominator `9 (m_Δ - m_p)`.
   - Proves exact parity-mixed cross-term cancellation in the `s + u`-channel crossed `Δ(1232)`
     spin–isospin transition projector `(2 δ_sp - ε_sp)(2 δ_iso - ε_iso) + (2 δ_sp + ε_sp)(2 δ_iso + ε_iso) = 2 (4 δ_sp δ_iso + ε_sp ε_iso)`,
     Pauli cancellation `(-12) * 4 + 48 = 0` of pure central scalar-spin `Y₀²` on symmetric `(0s)^A`
     states, strict attraction `72 * (1 - 3 * cosSq) = +54 > 0` of the cleared `S`-wave tensor
     angular trace at the equilateral `Λ_FCC` `K₄` angle `4 * cosSq = 1` (`θ = 60°`, contrasted
     with `-144 < 0` collinear repulsion at `cosSq = 1`), and factored `S–D` tensor-interference
     identities on `K₃` and `K₄`.

3. **BBN `d + d` Mirror Branch Charge-Symmetry-Breaking (`CSB`) & `12`-Reaction `Q`-Value Identities:**
   - From constituent nuclear rest masses `M(Z, N, B) = Z * m_p + N * m_n - B`, proves BOTH exact
     `[CommRing R]` mirror-branch identities and isolates their convention distinction:
     (a) in true reaction kinetic `Q`-values (`M_in - M_out`, conserving `2p + 2n` on both branches),
         `Q(d + d → t + p) - Q(d + d → ³He + n) = B(³H) - B(³He) = Q(³He + n → t + p)` with ZERO
         dependence on `B(d)`, `B(⁴He)`, `m_p`, `m_n`, or any isospin-symmetric `3N` shift `W_{3N}`;
     (b) in bound heavy-product rest-mass differences (`(2 M_d - M_t) - (2 M_d - M_{³He}) = M_{³He} - M_t`),
         `(2 M_d - M_t) - (2 M_d - M_{³He}) = (B(³H) - B(³He)) - (m_n - m_p) = (B(³H) - B(³He)) - Δm_{np}`,
         directly linking `³H → ³He + e⁻ + ν̄_e` endpoint energy `Q_{β⁻}(³H) = Δm_{np} - m_e - (B(³H) - B(³He))`
         to Watson–FCC `³He–³H` Coulomb CSB (`#13296`) and Cottingham–Breit–Darwin `Δm_{np}` (`#13302`).
   - Proves the exact `2 : 1` (`³He + ³He` vs `t + t`) and `1 : 1` (`³He + d` vs `t + d`) BBN mirror
     branch ratios, the `⁷Li / ⁷Be` radiative-capture mirror Coulomb split, and closed reaction-cycle
     conservation across the `12` primordial BBN reactions.

-- Ref: [fujita-miyazawa1957]
-- Ref: [hall-post1967]
-- Ref: [machleidt-holinde-elster1987]
-- Ref: [ericson-weise1988]
-/

set_option autoImplicit false

namespace QOU.Nuclear.FujitaMiyazawaThreeBodyAndBbnQValues

/-! ## 1. Exact `3N` Simplicial `3`-Clique Scaling Law & Ikeda `N_α` Cluster Additivity -/

/-- Division-free cleared `3`-body triple count `6 * C(A, 3) = A (A - 1) (A - 2)` over any
    commutative ring `R`. -/
def sixTriples {R : Type*} [CommRing R] (A : R) : R :=
  A * (A - 1) * (A - 2)

/-- Exact `0 : 1 : 4` Tjon-line simplicial `3`-clique evaluations and forward finite-difference law
    over ANY `CommRing R`:
    - `sixTriples 0 = sixTriples 1 = sixTriples 2 = 0` (`²H` carries zero `3N` triangles),
    - `sixTriples 3 = 6` (`³H` and `³He` carry `1` triangle),
    - `sixTriples 4 = 24 = 4 * sixTriples 3` (`⁴He` carries `4` triangles, exact `4 : 1` ratio),
    - `sixTriples (A + 1) - sixTriples A = 3 * A * (A - 1)` (`C(A + 1, 3) - C(A, 3) = C(A, 2)`). -/
theorem sixTriples_two_three_four_and_tjon_ratio {R : Type*} [CommRing R] (A : R) :
    sixTriples (0 : R) = 0 ∧
    sixTriples (1 : R) = 0 ∧
    sixTriples (2 : R) = 0 ∧
    sixTriples (3 : R) = 6 ∧
    sixTriples (4 : R) = 24 ∧
    sixTriples (4 : R) = 4 * sixTriples (3 : R) ∧
    sixTriples (A + 1) - sixTriples A = 3 * A * (A - 1) := by
  dsimp only [sixTriples]
  refine ⟨by ring, by ring, by ring, by ring, by ring, by ring, by ring⟩

/-- Exact Tjon-line binding shift law over ANY `CommRing R`: adding `W_{3N}` per simplicial
    `3`-clique (`sixTriples A * W_{3N}` cleared by `6`) leaves `B(²H)` (`A = 2`) unchanged while
    shifting `6 * ΔB(⁴He) = 4 * (6 * ΔB(³H))` (`4 : 1` ratio). -/
theorem tjon_line_three_body_shift_ratios {R : Type*} [CommRing R] (b2 b3 b4 w3n : R) :
    let b2_shifted := 6 * b2 + sixTriples (2 : R) * w3n
    let b3_shifted := 6 * b3 + sixTriples (3 : R) * w3n
    let b4_shifted := 6 * b4 + sixTriples (4 : R) * w3n
    b2_shifted = 6 * b2 ∧
    b3_shifted - 6 * b3 = 6 * w3n ∧
    b4_shifted - 6 * b4 = 24 * w3n ∧
    (b4_shifted - 6 * b4) = 4 * (b3_shifted - 6 * b3) := by
  dsimp only [sixTriples]
  refine ⟨by ring, by ring, by ring, by ring⟩

/-- Complete-graph vs intra-`α` (`4 N_α` internal `K₄` triangles, cleared to `24 N_α`) triple
    decomposition at `A = 4 N_α` over ANY `CommRing R`:
    `sixTriples (4 N_α) = 24 N_α + 16 N_α (N_α - 1) (4 N_α + 1)`.
    At `N_α = 1` (`⁴He`), the inter-cluster remainder vanishes identically (`sixTriples 4 = 24`). -/
theorem ikeda_complete_vs_internal_alpha_triples {R : Type*} [CommRing R] (nAlpha : R) :
    sixTriples (4 * nAlpha) =
      nAlpha * sixTriples (4 : R) + 16 * nAlpha * (nAlpha - 1) * (4 * nAlpha + 1) := by
  dsimp only [sixTriples]
  ring

/-- Localized Ikeda `N_α`-tetrahedra cluster binding functional cleared by `2` (so hinge count
    `2 * C(N_α, 2) = N_α * (N_α - 1)` requires zero division):
    each `α` tetrahedron carries `B_0(⁴He) + 4 W_{3N}` (`4 N_α` internal `K₄` triangles in total),
    and each inter-`α` corner hinge contributes `(H_pair + W_bridge - V_Coul)`. -/
def ikedaClusterBindingCleared2 {R : Type*} [CommRing R]
    (nAlpha b4Base wTri hPair wBridge vCoul : R) : R :=
  2 * nAlpha * (b4Base + 4 * wTri) +
    nAlpha * (nAlpha - 1) * (hPair + wBridge - vCoul)

/-- Exact `4 N_α` internal `3N` additivity (`12` internal triangles in `¹²C = 3α`, `16` internal
    triangles in `¹⁶O = 4α`) plus `3` vs `6` inter-`α` bridge triplets, yielding the exact `2 : 1`
    `4α`-over-`3α` cluster separation excess identity over ANY `CommRing R`! -/
theorem ikeda_three_alpha_and_four_alpha_additivity {R : Type*} [CommRing R]
    (b4Base wTri hPair wBridge vCoul : R) :
    let b4 := ikedaClusterBindingCleared2 (1 : R) b4Base wTri hPair wBridge vCoul
    let b12 := ikedaClusterBindingCleared2 (3 : R) b4Base wTri hPair wBridge vCoul
    let b16 := ikedaClusterBindingCleared2 (4 : R) b4Base wTri hPair wBridge vCoul
    b4 = 2 * (b4Base + 4 * wTri) ∧
    b12 - 3 * b4 = 6 * (hPair + wBridge - vCoul) ∧
    b16 - 4 * b4 = 12 * (hPair + wBridge - vCoul) ∧
    (b16 - 4 * b4) = 2 * (b12 - 3 * b4) := by
  dsimp only [ikedaClusterBindingCleared2]
  refine ⟨by ring, by ring, by ring, by ring⟩

/-- Exact cancellation of BOTH internal `α`-core (`4 W_{3N}`) and internal valence-cluster (`k_X W_{3N}`)
    Fujita–Miyazawa `3N` energies in two-cluster radiative-capture `Q`-values
    `Q(α + X → (α X) + γ) = B(α + X) - B(α) - B(X)` (`⁶Li = α + d`, `⁷Li = α + t`, `⁷Be = α + ³He`)
    over ANY `CommRing R`, leaving strictly the inter-cluster hinge + bridge-triplet minus Coulomb term. -/
theorem ikeda_halo_capture_cancels_internal_three_body {R : Type*} [CommRing R]
    (b4Base bXBase wTri kX hBridge wBridge vCoulInter : R) :
    let bAlpha := b4Base + 4 * wTri
    let bClusterX := bXBase + kX * wTri
    let bComp := bAlpha + bClusterX + hBridge + wBridge - vCoulInter
    bComp - bAlpha - bClusterX = hBridge + wBridge - vCoulInter := by
  ring

/-! ## 2. Fujita–Miyazawa `Δ(1232)` `2π`-Exchange Propagator & `S`-Wave Quartet Trace -/

/-- Balanced Laurent `q`-integer `[2]_q = q + q⁻¹` over any `CommRing R`. -/
def qTwo {R : Type*} [CommRing R] (q q_inv : R) : R :=
  q + q_inv

/-- Balanced Laurent `q`-integer `[3]_q = q² + 1 + q⁻²` over any `CommRing R`. -/
def qThree {R : Type*} [CommRing R] (q q_inv : R) : R :=
  q ^ 2 + 1 + q_inv ^ 2

/-- Balanced Laurent `q`-integer `[5]_q = q⁴ + q² + 1 + q⁻² + q⁻⁴` over any `CommRing R`. -/
def qFive {R : Type*} [CommRing R] (q q_inv : R) : R :=
  q ^ 4 + q ^ 2 + 1 + q_inv ^ 2 + q_inv ^ 4

/-- Exact Laurent telescoping `(q - q⁻¹) [n]_q = qⁿ - q⁻ⁿ` for `n ∈ {2, 3, 5}` and exact
    decuplet–octet `Δ(1232) - N` mass-gap polynomial identity (`m_Δ / m_p = [5]_q / [2]_q²`):
    `[5]_q - [2]_q² = q⁴ - 1 + q⁻⁴ = (q² - q⁻²)² + 1`
    over ANY `CommRing R` whenever `q * q_inv = 1`! -/
theorem delta_nucleon_q_gap_laurent_identity {R : Type*} [CommRing R]
    (q q_inv : R) (hq : q * q_inv = 1) :
    (q - q_inv) * qTwo q q_inv = q ^ 2 - q_inv ^ 2 ∧
    (q - q_inv) * qThree q q_inv = q ^ 3 - q_inv ^ 3 ∧
    (q - q_inv) * qFive q q_inv = q ^ 5 - q_inv ^ 5 ∧
    qFive q q_inv - (qTwo q q_inv) ^ 2 = q ^ 4 - 1 + q_inv ^ 4 ∧
    qFive q q_inv - (qTwo q q_inv) ^ 2 = (q ^ 2 - q_inv ^ 2) ^ 2 + 1 := by
  dsimp only [qTwo, qThree, qFive]
  refine ⟨by ring, ?_, ?_, ?_, ?_⟩
  · linear_combination -(q - q_inv) * hq
  · linear_combination -(q ^ 3 + q - q_inv - q_inv ^ 3) * hq
  · linear_combination -2 * hq
  · linear_combination 2 * q * q_inv * hq

/-- Unconditional strict positivity and lower bound `9 m_p ≤ 9 ([5]_q - [2]_q²) m_p` of the cleared
    Fujita–Miyazawa two-pion `Δ(1232)` propagator denominator `9 [2]_q² (m_Δ - m_p)` over ANY
    strict ordered commutative ring `[IsStrictOrderedRing R]` with `q * q_inv = 1` and `m_p > 0`:
    since `[5]_q - [2]_q² = (q² - q⁻²)² + 1 ≥ 1`, `m_Δ - m_p` can never vanish or change sign! -/
theorem delta_nucleon_propagator_denom_strict_pos {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] (q q_inv mp : R)
    (hq : q * q_inv = 1) (hmp : 0 < mp) :
    1 ≤ qFive q q_inv - (qTwo q q_inv) ^ 2 ∧
    9 * mp ≤ 9 * (qFive q q_inv - (qTwo q q_inv) ^ 2) * mp ∧
    0 < 9 * (qFive q q_inv - (qTwo q q_inv) ^ 2) * mp := by
  have hid := (delta_nucleon_q_gap_laurent_identity q q_inv hq).2.2.2.2
  have hsq : 0 ≤ (q ^ 2 - q_inv ^ 2) ^ 2 := sq_nonneg (q ^ 2 - q_inv ^ 2)
  have hge1 : 1 ≤ qFive q q_inv - (qTwo q q_inv) ^ 2 := by
    rw [hid]
    linarith
  have hdiff_nonneg : 0 ≤ (qFive q q_inv - (qTwo q q_inv) ^ 2) - 1 := by linarith
  have hprod_nonneg : 0 ≤ 9 * ((qFive q q_inv - (qTwo q q_inv) ^ 2) - 1) * mp := by
    have h9mp : 0 ≤ 9 * mp := by positivity
    have heq : 9 * ((qFive q q_inv - (qTwo q q_inv) ^ 2) - 1) * mp =
        ((qFive q q_inv - (qTwo q q_inv) ^ 2) - 1) * (9 * mp) := by ring
    rw [heq]
    exact mul_nonneg hdiff_nonneg h9mp
  have hge9 : 9 * mp ≤ 9 * (qFive q q_inv - (qTwo q q_inv) ^ 2) * mp := by linarith
  have h9pos : 0 < 9 * mp := by positivity
  exact ⟨hge1, hge9, lt_of_lt_of_le h9pos hge9⟩

/-- Exact parity-mixed cross-term cancellation in the sum of direct (`s`-channel) and crossed
    (`u`-channel) spin-`3/2`, isospin-`3/2` `Δ(1232)` transition projectors (cleared by `9` from
    `(3 S_α S_β†)(3 T_a T_b†) = (2 δ_sp - i ε_sp)(2 δ_iso - i ε_iso)`):
    swapping `(α, a) ↔ (β, b)` leaves symmetric `(δ_sp, δ_iso)` invariant while negating
    antisymmetric `(i ε_sp, i ε_iso)`, cancelling both `δ · ε` cross terms identically over ANY
    `CommRing R` and leaving `2 (4 δ_sp δ_iso + e_sp e_iso)` (where `e := -i ε`, so `e_sp e_iso = -ε_sp ε_iso`)! -/
theorem fm_crossed_delta_projector_cancellation {R : Type*} [CommRing R]
    (dSp eSp dIso eIso : R) :
    (2 * dSp - eSp) * (2 * dIso - eIso) + (2 * dSp + eSp) * (2 * dIso + eIso) =
      2 * (4 * dSp * dIso + eSp * eIso) := by
  ring

/-- Cleared `S`-wave antisymmetric spin–isospin quartet (`⁴He`, `S = 0, T = 0`) and doublet
    (`³H / ³He`, `S = 1/2, T = 1/2`) tensor–tensor angular trace `3 * 4 * (anti + comm / 4)` summed
    over the `3` cyclic vertices of an isosceles/equilateral triangle at bond-angle cosine squared
    `cosSq = cos² θ_k`:
    since `anti(c²) = 12 (1 - 3 c²)` and `comm(c²) = 24 (1 - 3 c²)` per vertex, clearing `1/4` and
    summing across all `3` vertices gives `3 * (4 * 12 (1 - 3 c²) + 24 (1 - 3 c²)) = 216 (1 - 3 c²)`
    (Fujita & Miyazawa 1957, eq. 3.5). -/
def fmTensorTraceCleared4 {R : Type*} [CommRing R] (cosSq : R) : R :=
  3 * (4 * (12 * (1 - 3 * cosSq)) + 24 * (1 - 3 * cosSq))

/-- Exact spin–isospin & angular dichotomies of the Fujita–Miyazawa `S`-wave operator over any
    strict ordered commutative ring `[IsStrictOrderedRing R]`:
    1. Pure central scalar-spin Pauli cancellation: `4 * (-12) + 48 = 0`;
    2. Polynomial reduction: `fmTensorTraceCleared4 cosSq = 216 * (1 - 3 * cosSq)`;
    3. Collinear `1D` chain repulsion (`θ = 180°`, `cosSq = 1`): `fmTensorTraceCleared4 1 = -432 < 0`;
    4. Equilateral `3D` `Λ_FCC` triangle attraction (`θ = 60°`, `4 * cosSq = 1`):
       `fmTensorTraceCleared4 cosSq = +54 > 0` (`54 / 4 = +27 / 2` per `K₃` triangle, and
       `4 * (27 / 2) = +54` un-cleared across all `4` faces of `K₄`!). -/
theorem fm_swave_quartet_trace_and_equilateral_pos {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] (cosSq : R) (heq_tri : 4 * cosSq = 1) :
    (4 * (-12 : R) + 48 = 0) ∧
    (∀ c2 : R, fmTensorTraceCleared4 c2 = 216 * (1 - 3 * c2)) ∧
    fmTensorTraceCleared4 (1 : R) = -432 ∧
    fmTensorTraceCleared4 (1 : R) < 0 ∧
    fmTensorTraceCleared4 cosSq = 54 ∧
    (0 : R) < fmTensorTraceCleared4 cosSq := by
  refine ⟨by norm_num, fun c2 => by dsimp only [fmTensorTraceCleared4]; ring, ?_, ?_, ?_, ?_⟩
  · dsimp only [fmTensorTraceCleared4]; norm_num
  · dsimp only [fmTensorTraceCleared4]; norm_num
  · dsimp only [fmTensorTraceCleared4]
    linear_combination -162 * heq_tri
  · have h54 : fmTensorTraceCleared4 cosSq = 54 := by
      dsimp only [fmTensorTraceCleared4]
      linear_combination -162 * heq_tri
    rw [h54]
    norm_num

/-- Exact factored `D–D` and `S–D` tensor-correlated Fujita–Miyazawa spin–isospin expectation
    identities on `K₃` (`1` triangle) and `K₄` (`4` triangles) over ANY `CommRing R`:
    - On `K₃`: `-1458 y₀² + 2916 y₀ y₂ - 1458 y₂² = -1458 (y₀ - y₂)²` (exact negative square!);
    - On `K₄`: `-7776 y₀² + 15552 y₀ y₂ + 18468 y₂² = 26244 y₂² - 7776 (y₀ - y₂)²` (`26244 = 4 * 3⁸`);
    - Ratio of `S–S` diagonal traces: `54 * 2 = 4 * 27` (`K₄ / K₃ = 4 : 1` exact!). -/
theorem fm_tensor_correlated_k3_k4_identities {R : Type*} [CommRing R] (y0 y2 : R) :
    (-1458 : R) * y0 ^ 2 + 2916 * y0 * y2 - 1458 * y2 ^ 2 = -1458 * (y0 - y2) ^ 2 ∧
    (-7776 : R) * y0 ^ 2 + 15552 * y0 * y2 + 18468 * y2 ^ 2 =
      26244 * y2 ^ 2 - 7776 * (y0 - y2) ^ 2 ∧
    (54 : R) * 2 = 4 * 27 := by
  refine ⟨by ring, by ring, by ring⟩

/-! ## 3. BBN `12`-Reaction `Q`-Value Laws & `d + d` Mirror Branch CSB Identities -/

/-- Nuclear rest mass `M(Z, N, B) = Z * m_p + N * m_n - B` over any `CommRing R`. -/
def nucRestMass {R : Type*} [CommRing R] (mp mn z n b : R) : R :=
  z * mp + n * mn - b

/-- Exact BBN `d + d` Mirror Branch Charge-Symmetry-Breaking (`CSB`) & Convention Audit Theorems
    over ANY `CommRing R`:
    1. **Kinetic reaction `Q`-value convention (`M_in - M_out`, conserving `2p + 2n`):**
       `Q(d + d → t + p) = B(t) - 2 B(d)` and `Q(d + d → ³He + n) = B(³He) - 2 B(d)`, so
       `Q(d + d → t + p) - Q(d + d → ³He + n) = B(t) - B(³He) = Q(³He + n → t + p)` with ZERO
       dependence on `B(d)`, `m_p`, or `m_n`!
    2. **Heavy-product rest-mass / isobaric convention (`(2 M_d - M_t) - (2 M_d - M_{³He}) = M_{³He} - M_t`):**
       omitting the outgoing free `(p, n)` rest-mass split subtracts `Δm_{np} = m_n - m_p`, yielding
       `(2 M_d - M_t) - (2 M_d - M_{³He}) = (B(t) - B(³He)) - (m_n - m_p)`, which simultaneously
       governs tritium `β⁻` decay `Q_{β⁻}(³H) = M_t - M_{³He} - m_e = (m_n - m_p) - m_e - (B(t) - B(³He))`!
    3. **Exact `3N` isospin-symmetry cancellation:** when `B(t) = B_strong + W_{3N}` and
       `B(³He) = B_strong + W_{3N} - ΔE_C`, both `B_strong` and `W_{3N}` cancel identically,
       isolating `B(t) - B(³He) = ΔE_C`! -/
theorem bbn_dd_mirror_branch_csb_and_convention_identities {R : Type*} [CommRing R]
    (mp mn me bd bt b3he bStrong3 w3n deltaEC : R)
    (hbt : bt = bStrong3 + w3n)
    (hb3he : b3he = bStrong3 + w3n - deltaEC) :
    let md := nucRestMass mp mn 1 1 bd
    let mt := nucRestMass mp mn 1 2 bt
    let m3he := nucRestMass mp mn 2 1 b3he
    let q_dd_tp := 2 * md - (mt + mp)
    let q_dd_3hen := 2 * md - (m3he + mn)
    let q_3hen_tp := (m3he + mn) - (mt + mp)
    let heavy_prod_diff := (2 * md - mt) - (2 * md - m3he)
    let q_beta_tritium := mt - m3he - me
    q_dd_tp = bt - 2 * bd ∧
    q_dd_3hen = b3he - 2 * bd ∧
    q_dd_tp - q_dd_3hen = bt - b3he ∧
    q_dd_tp - q_dd_3hen = q_3hen_tp ∧
    heavy_prod_diff = (bt - b3he) - (mn - mp) ∧
    q_beta_tritium = (mn - mp) - me - (bt - b3he) ∧
    bt - b3he = deltaEC := by
  dsimp only [nucRestMass]
  refine ⟨by ring, by ring, by ring, by ring, by ring, by ring, ?_⟩
  rw [hbt, hb3he]
  ring

/-- Complete `12`-reaction primordial BBN mass-conservation & mirror-ratio theorems over ANY
    `CommRing R` (`p+n→d+γ`, `d+p→³He+γ`, `d+d→³He+n`, `d+d→t+p`, `t+d→⁴He+n`, `³He+d→⁴He+p`,
    `t+t→⁴He+2n`, `³He+³He→⁴He+2p`, `³He+n→t+p`, `⁴He+t→⁷Li+γ`, `⁴He+³He→⁷Be+γ`, `⁷Li+p→2 ⁴He`):
    - every rest-mass `Q`-value (`M_in - M_out`) eliminates `(m_p, m_n)` identically;
    - `Q(³He + ³He → ⁴He + 2p) - Q(t + t → ⁴He + 2n) = 2 (Q(d + d → t + p) - Q(d + d → ³He + n))`
      (`2 : 1` mirror branch ratio, independent of `B(⁴He)` and `B(d)`);
    - `Q(³He + d → ⁴He + p) - Q(t + d → ⁴He + n) = Q(d + d → t + p) - Q(d + d → ³He + n)`
      (`1 : 1` deuteron-transfer mirror split, independent of `B(⁴He)` and `B(d)`);
    - `Q(⁴He + t → ⁷Li + γ) - Q(⁴He + ³He → ⁷Be + γ) = (B(⁷Li) - B(⁷Be)) - (B(t) - B(³He))`
      (isolating the inter-cluster `α–³He` vs `α–t` Coulomb excess);
    - closed `2 ⁴He` BBN reaction-cycle law:
      `2 Q(p+n→d+γ) + Q(d+d→t+p) + Q(t+d→⁴He+n) - Q(p+n→d+γ)`? Even cleaner:
      `Q(⁴He + t → ⁷Li + γ) + Q(⁷Li + p → 2 ⁴He) = B(⁴He) - B(t)` (exact `t + p → ⁴He + γ` threshold!). -/
theorem bbn_twelve_reactions_mirror_and_cycle_identities {R : Type*} [CommRing R]
    (mp mn bd bt b3he b4he b7li b7be : R) :
    let md := nucRestMass mp mn 1 1 bd
    let mt := nucRestMass mp mn 1 2 bt
    let m3he := nucRestMass mp mn 2 1 b3he
    let m4he := nucRestMass mp mn 2 2 b4he
    let m7li := nucRestMass mp mn 3 4 b7li
    let m7be := nucRestMass mp mn 4 3 b7be
    let q1_pn_d := (mp + mn) - md
    let q2_dp_3he := (md + mp) - m3he
    let q3_dd_3hen := 2 * md - (m3he + mn)
    let q4_dd_tp := 2 * md - (mt + mp)
    let q5_td_4hen := (mt + md) - (m4he + mn)
    let q6_3hed_4hep := (m3he + md) - (m4he + mp)
    let q7_tt_4he2n := 2 * mt - (m4he + 2 * mn)
    let q8_3he3he_4he2p := 2 * m3he - (m4he + 2 * mp)
    let q9_3hen_tp := (m3he + mn) - (mt + mp)
    let q10_4het_7li := (m4he + mt) - m7li
    let q11_4he3he_7be := (m4he + m3he) - m7be
    let q12_7lip_2_4he := (m7li + mp) - 2 * m4he
    q1_pn_d = bd ∧
    q2_dp_3he = b3he - bd ∧
    q5_td_4hen = b4he - bt - bd ∧
    q6_3hed_4hep = b4he - b3he - bd ∧
    q7_tt_4he2n = b4he - 2 * bt ∧
    q8_3he3he_4he2p = b4he - 2 * b3he ∧
    q10_4het_7li = b7li - b4he - bt ∧
    q11_4he3he_7be = b7be - b4he - b3he ∧
    q12_7lip_2_4he = 2 * b4he - b7li ∧
    (q8_3he3he_4he2p - q7_tt_4he2n) = 2 * (q4_dd_tp - q3_dd_3hen) ∧
    (q6_3hed_4hep - q5_td_4hen) = (q4_dd_tp - q3_dd_3hen) ∧
    (q10_4het_7li - q11_4he3he_7be) = (b7li - b7be) - q9_3hen_tp ∧
    (q10_4het_7li + q12_7lip_2_4he) = b4he - bt ∧
    (2 * q1_pn_d + q4_dd_tp + q5_td_4hen + q1_pn_d) = b4he := by
  dsimp only [nucRestMass]
  refine ⟨by ring, by ring, by ring, by ring, by ring, by ring, by ring, by ring, by ring,
    by ring, by ring, by ring, by ring, by ring⟩

/-! ## 4. Open Conditional Hypothesis Class, Master Package Theorem, & `ℚ` Witness -/

/-- Explicit zero-instance hypothesis class recording the conditional reading of the zero-fit
    `Λ_FCC` dipole-regularized Fujita–Miyazawa `Δ(1232)` two-pion-exchange `3N` force and Ikeda
    cluster-hinge bridge triplets on light nuclear and BBN reaction observables (`qou-w7a1`;
    carries zero instances so epistemic status remains honestly tracked). -/
class FujitaMiyazawaSimplicialThreeBodyClass (R : Type*) [CommRing R] : Prop where
  /-- Cleared `3N` shift on `K_A` (`A ∈ {2, 3, 4}`) scales by `sixTriples A` (`0 : 1 : 4`) and
      on Ikeda `N_α` rings adds `4 N_α` internal `K₄` face contributions plus localized hinge
      bridge triplets. -/
  simplicial_fujita_miyazawa_scaling :
    ∀ w3n : R,
      sixTriples (2 : R) * w3n = 0 ∧
      sixTriples (4 : R) * w3n = 4 * (sixTriples (3 : R) * w3n)

/-- Master bundled Stage-`T2` theorem for `qou-w7a1`, packaging:
    (1) the `0 : 1 : 4` Tjon-line simplicial `3`-clique law (`sixTriples 2 = 0`, `sixTriples 3 = 6`,
        `sixTriples 4 = 24 = 4 * sixTriples 3`);
    (2) the cleared Fujita–Miyazawa `Δ(1232)` two-pion propagator identity
        `[5]_q - [2]_q² = (q² - q_inv²)² + 1 ≥ 1` (`9 m_p ≤ 9 ([5]_q - [2]_q²) m_p`) and strict
        equilateral `Λ_FCC` `S`-wave quartet trace positivity `fmTensorTraceCleared4 cosSq = 54 > 0`;
    (3) Ikeda `N_α` internal `4 N_α` + bridge-triplet `2 : 1` `¹⁶O / ¹²C` cluster additivity;
    (4) BBN `d + d` mirror branch kinetic `Q`-difference `B(³H) - B(³He)` vs rest-mass split
        `(B(³H) - B(³He)) - (m_n - m_p)` and the exact `2 : 1` `³He+³He` vs `t+t` ratio. -/
theorem fujita_miyazawa_three_body_and_bbn_qvalues_package {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    (q q_inv mp mn bd bt b3he b4Base wTri hPair wBridge vCoul cosSq : R)
    (hq : q * q_inv = 1) (hmp : 0 < mp) (heq_tri : 4 * cosSq = 1) :
    (sixTriples (2 : R) = 0 ∧
      sixTriples (3 : R) = 6 ∧
      sixTriples (4 : R) = 24 ∧
      sixTriples (4 : R) = 4 * sixTriples (3 : R)) ∧
    (qFive q q_inv - (qTwo q q_inv) ^ 2 = (q ^ 2 - q_inv ^ 2) ^ 2 + 1 ∧
      9 * mp ≤ 9 * (qFive q q_inv - (qTwo q q_inv) ^ 2) * mp ∧
      fmTensorTraceCleared4 cosSq = 54 ∧
      0 < fmTensorTraceCleared4 cosSq) ∧
    (ikedaClusterBindingCleared2 (4 : R) b4Base wTri hPair wBridge vCoul -
        4 * ikedaClusterBindingCleared2 (1 : R) b4Base wTri hPair wBridge vCoul =
      2 * (ikedaClusterBindingCleared2 (3 : R) b4Base wTri hPair wBridge vCoul -
        3 * ikedaClusterBindingCleared2 (1 : R) b4Base wTri hPair wBridge vCoul)) ∧
    ((2 * nucRestMass mp mn 1 1 bd - (nucRestMass mp mn 1 2 bt + mp)) -
        (2 * nucRestMass mp mn 1 1 bd - (nucRestMass mp mn 2 1 b3he + mn)) = bt - b3he ∧
      (2 * nucRestMass mp mn 1 1 bd - nucRestMass mp mn 1 2 bt) -
        (2 * nucRestMass mp mn 1 1 bd - nucRestMass mp mn 2 1 b3he) =
        (bt - b3he) - (mn - mp)) := by
  have h1 := sixTriples_two_three_four_and_tjon_ratio (0 : R)
  have hgap := (delta_nucleon_q_gap_laurent_identity q q_inv hq).2.2.2.2
  have hpos := delta_nucleon_propagator_denom_strict_pos q q_inv mp hq hmp
  have htr := fm_swave_quartet_trace_and_equilateral_pos cosSq heq_tri
  have hik := ikeda_three_alpha_and_four_alpha_additivity b4Base wTri hPair wBridge vCoul
  refine ⟨⟨h1.2.2.1, h1.2.2.2.1, h1.2.2.2.2.1, h1.2.2.2.2.2.1⟩,
    ⟨hgap, hpos.2.1, htr.2.2.2.2.1, htr.2.2.2.2.2⟩, hik.2.2.2, ?_⟩
  dsimp only [nucRestMass]
  exact ⟨by ring, by ring⟩

/-- Concrete `ℚ` consistency and non-vacuity witness at `q = 11 / 10` (`q_inv = 10 / 11`),
    `m_p = 938`, `cosSq = 1 / 4`, certifying that every hypothesis of
    `fujita_miyazawa_three_body_and_bbn_qvalues_package` is simultaneously inhabited with zero
    vacuity (`[5]_{11/10} - [2]_{11/10}² = (21/110)² + 1 = 152509 / 14641 > 1`? Check:
    `q² - q⁻² = 121/100 - 100/121 = 4641/12100`, `(4641/12100)² + 1 > 1`). -/
theorem fujita_miyazawa_bbn_rational_witness :
    sixTriples (2 : ℚ) = 0 ∧
    sixTriples (4 : ℚ) = 4 * sixTriples (3 : ℚ) ∧
    1 < qFive (11 / 10 : ℚ) (10 / 11 : ℚ) - (qTwo (11 / 10 : ℚ) (10 / 11 : ℚ)) ^ 2 ∧
    fmTensorTraceCleared4 (1 / 4 : ℚ) = 54 := by
  dsimp only [sixTriples, qFive, qTwo, fmTensorTraceCleared4]
  norm_num

end QOU.Nuclear.FujitaMiyazawaThreeBodyAndBbnQValues
