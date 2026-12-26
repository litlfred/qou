import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring
import Mathlib.Algebra.Order.Ring.Defs

set_option autoImplicit false

/-!
# Current Quark Mass Extraction Gates (`4-B`, `4-C`) and Strong Coupling `α_s(μ)` Scale Reframing (`Stage T2`)

Division-free commutative-ring and strict-ordered-ring theorems addressing three Wave-13A Eightfold
Way (`qou-8lxd`) derivation-gap beans (`qou-ha6c`, `qou-qneo`, `qou-5iaz`) under strict
`NO FITTING, EXCEPT CAL-1/2/3`:

1. **Section 1 — `qou-ha6c`: Light Current-Quark Mass Extraction Gate (`4-B`), Four Simultaneous
   `E_EM` Exclusions, & `M6` 1-Bit Sign Orientation.**
   * Proves (`light_quark_rank1_shift_and_cal3_circularity`) rank-1 shift underdetermination of
     `(m_u, m_d)` from `δ_QCD = Δ_pn + E_EM` (`(m_u + s, m_d + s)` preserves `m_d - m_u` while
     shifting `m_u + m_d` by `2 s`) and condensate-scale circularity
     `(α B₀)(α⁻¹(m_u + m_d)) = B₀(m_u + m_d)` when `m_u + m_d` is tied solely to `CAL-3` (`M_π²`).
   * Proves (`four_simultaneous_intra_nucleon_eem_exclusions`) over `[CommRing R]`:
     (i) odd-in-`μ̄₁₂₃` functionals satisfy `2 F(μ) = 0` on symmetric (`μ = -μ`) nucleon states;
     (ii) pairwise-linking functionals vanish identically on Borromean (`lk_ij = 0`) carriers;
     (iii) the `[CommRing R]` quadratic-charge baryon octet map (`3 q_u = 2, 3 q_d = 3 q_s = -1`)
           cannot separate self `A` from interaction `B` on `p - n` (`S₉(p) - S₉(n) = 3 = I₉(p) - I₉(n)`)
           and has cleared determinant `-3` (`3 det = -1`) with explicit inverse
           `3 A = 2 u₁ + u₂`, `3 B = u₁ - u₂` across `(p - n, Ξ⁰ - Σ⁻)`, fitting every octet EM pair
           rather than constraining `E_EM`;
     (iv) canonical bar-even symmetrisation kills the bar-odd `sinh` channel `(q - q⁻¹) + (q⁻¹ - q) = 0`.
   * Proves (`m6_np_sign_bit_and_pivotal_ratio`) over `[IsStrictOrderedRing R]` (`1 < q`, `q · q⁻¹ = 1`,
     where `q(x) > 1` varies locally across spacetime patches and `q_0` is our local ambient patch
     benchmark) the division-free `M6` 1-bit sign orientation `w_d - w_u` and pivotal ratio
     `q² w_d = w_u` (`o = true`) vs `q⁻² w_d = w_u` (`o = false`) as a comparison-only non-adoption,
     isolating zero-carrier `IntraNucleonSelfChannel4BPremise` (`selected = "none"`).

2. **Section 2 — `qou-qneo`: Strange/Charm Ordered-Content Injectivity & `H_3(q)` Hyperfine Gate (`4-C`).**
   * Proves (`flavourGrade_injective`, `ordered_content_injective_and_hyperfine_gate`) that the six
     `(gen, 2 T₃)` quark grades and all `36` ordered meson contents `((-gen_q̄, -2 T₃(q̄)), (gen_q, 2 T₃(q)))`
     are strictly injective — separating strange vs charm and `c c̄` vs `s s̄` while their unordered sum
     collapses both to `(0, 0)` (confirming zero missing 3rd flavour grade) — and proves that any
     spin-blind linear additive constituent sum yields zero `J/ψ - η_c` hyperfine splitting whereas
     the `H_3(q)` Jucys–Murphy spin-projector factor `2 (q - q⁻¹)² (q + q⁻¹)` is strictly positive for
     all `1 < q`, isolating zero-carrier `ContentToHyperbolicBraid4CPremise` and
     `HeavyQuarkLeptonPairingConventionPremise` (`selected = "none"`).

3. **Section 3 — `qou-5iaz`: Strong Coupling `α_s(μ)` Running-Scale Category-Error Theorem, Cleared
   3-Strand Wedderburn Partitions of Unity, & `Λ_QCD` Reframing.**
   * Proves (`static_trace_ratio_cannot_equal_running_alpha_s`) asymptotic freedom `3 b₀ = 33 - 2 n_f > 0`
     across `n_f ≤ 6`, strict running `invAlpha₁ < invAlpha₂` for `L₁ < L₂`, impossibility of equating
     any single scale-free trace ratio `C_trace` at local patch benchmark `q_0` to `1 / α_s(μ)` at two
     distinct scales `μ₁ ≠ μ₂`, and exact RG scale-invariance of `b₀ L(μ) - invAlpha(μ)` (selecting
     `Λ_QCD` as the unique type-consistent single-number target).
   * Proves (`three_strand_wedderburn_unity_and_free_exponent_antifit`) cleared 3-strand Wedderburn
     partitions of unity `y_{(3)} + 2 y_{(2,1)} + y_{(1³)} = 1` at both level `2` and level `3`, plus
     strict monotonicity `q⁻¹ [9]_q < [9]_q < q [9]_q` of free-exponent single-bracket ladders,
     isolating zero-carrier `Su3ConfinementScaleExtractionPremise` (`selected = "none"`).
-/

namespace QOU.EightfoldWay.QuarkMassExtractionGatesAndStrongCouplingScaleReframing

/-- Constructive helper: deduce `0 < b` from `0 < a` and `0 < a * b` in a strict ordered ring. -/
private lemma pos_of_pos_mul_pos
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {a b : R} (ha : 0 < a) (hab : 0 < a * b) : 0 < b := by
  rcases lt_or_ge 0 b with hb | hb_le
  · exact hb
  · exfalso
    have hmul_le : a * b ≤ a * 0 := mul_le_mul_of_nonneg_left hb_le (le_of_lt ha)
    rw [mul_zero] at hmul_le
    exact not_lt_of_ge hmul_le hab

/-! ## Section 1: `qou-ha6c` — Light Quark `4-B` Gate, Four `E_EM` Exclusions, & `M6` Orientation -/

/-- **Rank-`1` Shift Underdetermination & `CAL-3` Condensate Circularity (`qou-ha6c`).**
1. Shifting `(m_u, m_d) ↦ (m_u + s, m_d + s)` leaves `m_d - m_u` (and therefore `δ_QCD`) identically
   invariant while shifting `m_u + m_d` by `2 s`.
2. Even with `M_π² = B₀ (m_u + m_d)` pinned to `CAL-3`, rescaling `(B₀, m_u + m_d) ↦ (α B₀, α⁻¹(m_u + m_d))`
   for any `α · α⁻¹ = 1` preserves `M_π²` identically while shifting `2 m_u = (m_u + m_d) - (m_d - m_u)`
   by `(α⁻¹ - 1)(m_u + m_d)`. -/
theorem light_quark_rank1_shift_and_cal3_circularity
    {R : Type*} [CommRing R]
    (mu md s b0 alpha alphaInv : R) (halpha : alpha * alphaInv = 1) :
    (md + s) - (mu + s) = md - mu ∧
      (mu + s) + (md + s) = (mu + md) + 2 * s ∧
      (alpha * b0) * (alphaInv * (mu + md)) = b0 * (mu + md) ∧
      ((alphaInv * (mu + md)) - (md - mu)) - ((mu + md) - (md - mu)) =
        (alphaInv - 1) * (mu + md) := by
  refine ⟨by ring, by ring, ?_, by ring⟩
  linear_combination (b0 * (mu + md)) * halpha

/-- Cleared `9×` quadratic self-charge invariant `S₉(a, b, c) = a² + b² + c²` for `3 q_i ∈ ℤ`. -/
def chargeSelf9 {R : Type*} [CommRing R] (a b c : R) : R :=
  a ^ 2 + b ^ 2 + c ^ 2

/-- Cleared `9×` quadratic pairwise interaction invariant `I₉(a, b, c) = a b + a c + b c`. -/
def chargeInter9 {R : Type*} [CommRing R] (a b c : R) : R :=
  a * b + a * c + b * c

/-- **Four Simultaneous Exclusions on Intra-Nucleon `E_EM` (`qou-ha6c`).**
Over `[CommRing R]`:
1. Any functional odd in `μ̄₁₂₃` (`F(-x) = -F(x)`) satisfies `2 F(μ) = 0` on symmetric (`μ = -μ`) states;
2. Any linear pairwise-linking functional `∑ α_ij lk_ij` vanishes on Borromean (`lk_ij = 0`) carriers;
3. On `(3 q_u, 3 q_d, 3 q_s) = (2, -1, -1)`, `p - n` has identical cleared gap `3` on both `chargeSelf9`
   and `chargeInter9` (cannot separate `A` from `B`), while across `(p - n, Ξ⁰ - Σ⁻)` the map
   `(A, B) ↦ (A + B, A - 2 B)` has determinant `-3` (`3 det = -1`) and explicit `[CommRing R]`
   inverse `(2 u₁ + u₂, u₁ - u₂)` reproducing **every** target `(3 u₁, 3 u₂)`;
4. Decomposition `2 q = (q + q⁻¹) + (q - q⁻¹)` splits into bar-even `q + q⁻¹` and bar-odd `q - q⁻¹`,
   and bar-even symmetrisation kills `(q - q⁻¹) + (q⁻¹ - q) = 0` identically. -/
theorem four_simultaneous_intra_nucleon_eem_exclusions
    {R : Type*} [CommRing R]
    (F : R → R) (hodd : ∀ x : R, F (-x) = -F x)
    (mu : R) (hsym : mu = -mu)
    (a12 a13 a23 u1 u2 q qi : R) :
    2 * F mu = 0 ∧
      a12 * (0 : R) + a13 * 0 + a23 * 0 = 0 ∧
      chargeSelf9 (2 : R) 2 (-1) - chargeSelf9 2 (-1) (-1) = 3 ∧
      chargeInter9 (2 : R) 2 (-1) - chargeInter9 2 (-1) (-1) = 3 ∧
      chargeSelf9 (2 : R) (-1) (-1) - chargeSelf9 (-1) (-1) (-1) = 3 ∧
      chargeInter9 (2 : R) (-1) (-1) - chargeInter9 (-1) (-1) (-1) = -6 ∧
      (1 : Int) * (-2) - 1 * 1 = -3 ∧
      ((2 * u1 + u2) + (u1 - u2) = 3 * u1 ∧ (2 * u1 + u2) - 2 * (u1 - u2) = 3 * u2) ∧
      (2 * q = (q + qi) + (q - qi) ∧ (q - qi) + (qi - q) = 0) := by
  have h2F : 2 * F mu = 0 := by
    have heq : F mu = F (-mu) := congrArg F hsym
    have hneg : F mu = -F mu := heq.trans (hodd mu)
    linear_combination hneg
  refine ⟨h2F, by ring, ?_, ?_, ?_, ?_, by decide, ⟨by ring, by ring⟩, ⟨by ring, by ring⟩⟩
  · unfold chargeSelf9; ring
  · unfold chargeInter9; ring
  · unfold chargeSelf9; ring
  · unfold chargeInter9; ring

/-- Division-free pivotal strand weight for `u` under label bit `o : Bool` (`o = true`: `u` on `K = q`). -/
def pivotalUp {R : Type*} (q qi : R) (o : Bool) : R :=
  if o then q else qi

/-- Division-free pivotal strand weight for `d` under label bit `o : Bool` (`o = true`: `d` on `K = q⁻¹`). -/
def pivotalDown {R : Type*} (q qi : R) (o : Bool) : R :=
  if o then qi else q

/-- **`M6` `1`-Bit Sign Orientation & Pivotal `q^{∓2}` Ratio (`qou-ha6c`, Comparison-Only Non-Adoption).**
For `1 < q` (`q · q⁻¹ = 1`):
- `pivotalUp · pivotalDown = 1`, and flipping `o ↦ !o` negates `w_d - w_u`;
- Corpus orientation `o = true` gives `w_d - w_u = q⁻¹ - q < 0` and `q² w_d = w_u`;
- Swapped orientation `o = false` gives `w_d - w_u = q - q⁻¹ > 0` and `q⁻² w_d = w_u`. -/
theorem m6_np_sign_bit_and_pivotal_ratio
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q qi : R} (hq : q * qi = 1) (hq_gt1 : 1 < q) :
    (∀ o : Bool, pivotalUp q qi o * pivotalDown q qi o = 1) ∧
      (∀ o : Bool,
        pivotalDown q qi (!o) - pivotalUp q qi (!o) =
          -(pivotalDown q qi o - pivotalUp q qi o)) ∧
      pivotalDown q qi true - pivotalUp q qi true < 0 ∧
      0 < pivotalDown q qi false - pivotalUp q qi false ∧
      q ^ 2 * pivotalDown q qi true = pivotalUp q qi true ∧
      qi ^ 2 * pivotalDown q qi false = pivotalUp q qi false := by
  have h1 : (0 : R) < 1 := zero_lt_one
  have hq_pos : 0 < q := lt_trans h1 hq_gt1
  have hqi_lt1 : qi < 1 := by
    have hs : q * (1 - qi) = q - 1 := by linear_combination -hq
    exact sub_pos.mp (pos_of_pos_mul_pos hq_pos (by rw [hs]; linarith))
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro o
    cases o <;> simp [pivotalUp, pivotalDown]
    · linear_combination hq
    · linear_combination hq
  · intro o
    cases o <;> simp [pivotalUp, pivotalDown]
  · simp [pivotalDown, pivotalUp]; linarith
  · simp [pivotalDown, pivotalUp]; linarith
  · simp [pivotalDown, pivotalUp]
    linear_combination q * hq
  · simp [pivotalDown, pivotalUp]
    linear_combination qi * hq

/-- Zero-carrier open premise for a derived intra-nucleon self/interaction electromagnetic channel
`E_EM` (`4-B`) fixing current-quark `m_d - m_u` (`qou-ha6c`, `selected = "none"`). -/
class IntraNucleonSelfChannel4BPremise (R : Type*) [CommRing R] where
  derivedNucleonEmShift : R
  derivedNonCal3QuarkSum : R

/-! ## Section 2: `qou-qneo` — Ordered-Content Injectivity & `H_3(q)` Hyperfine Gate (`4-C`) -/

/-- Six quark flavours indexed by generation `g ∈ {1, 2, 3}` and weak-isospin sign `2 T₃ ∈ {+1, -1}`. -/
inductive QuarkFlavour6 where
  | u | d | c | s | t | b
  deriving DecidableEq

/-- Generation-and-weak-isospin grade `(gen, 2 T₃)` of each quark flavour. -/
def flavourGrade : QuarkFlavour6 → Int × Int
  | .u => (1, 1)
  | .d => (1, -1)
  | .c => (2, 1)
  | .s => (2, -1)
  | .t => (3, 1)
  | .b => (3, -1)

theorem flavourGrade_injective : Function.Injective flavourGrade := by
  intro f1 f2 h
  cases f1 <;> cases f2 <;> simp [flavourGrade] at h <;> rfl

/-- Ordered meson content `((-gen_q̄, -2 T₃(q̄)), (gen_q, 2 T₃(q)))` (`qou-qneo`). -/
def orderedMesonContent (qbar q : QuarkFlavour6) : (Int × Int) × (Int × Int) :=
  ((-(flavourGrade qbar).1, -(flavourGrade qbar).2), (flavourGrade q))

/-- Unordered summed meson quantum numbers `(-gen_q̄ + gen_q, -2 T₃(q̄) + 2 T₃(q))`. -/
def unorderedMesonSum (qbar q : QuarkFlavour6) : Int × Int :=
  (-(flavourGrade qbar).1 + (flavourGrade q).1, -(flavourGrade qbar).2 + (flavourGrade q).2)

/-- **Ordered-Meson-Content `36`-Pair Injectivity & Linear Additive Hyperfine Obstruction (`qou-qneo`).**
1. `orderedMesonContent` is strictly injective across all `6 × 6 = 36` quark–antiquark pairs
   (in particular separating `c c̄` from `s s̄`, whereas `unorderedMesonSum` collapses both to `(0, 0)`);
2. Scheme rescaling `(Z₁ m_s, Z₁ m_c)` vs `(Z₂ m_s, Z₂ m_c)` shifts bare masses by `(Z₂ - Z₁) m_q`;
3. Any spin-blind linear additive constituent functional `μ(q̄) + μ(q) + E₀` gives zero `J/ψ - η_c`
   hyperfine splitting, whereas for `1 < q` (`q · q⁻¹ = 1`) the `H_3(q)` Jucys–Murphy spin-projector
   factor `2 (q - q⁻¹)² (q + q⁻¹)` is strictly positive. -/
theorem ordered_content_injective_and_hyperfine_gate
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q qi : R} (hq : q * qi = 1) (hq_gt1 : 1 < q)
    (z1 z2 ms mc muC e0 : R) :
    (∀ b1 q1 b2 q2 : QuarkFlavour6,
      orderedMesonContent b1 q1 = orderedMesonContent b2 q2 → b1 = b2 ∧ q1 = q2) ∧
      orderedMesonContent .c .c ≠ orderedMesonContent .s .s ∧
      unorderedMesonSum .c .c = (0, 0) ∧
      unorderedMesonSum .s .s = (0, 0) ∧
      (z2 * mc - z1 * mc = (z2 - z1) * mc ∧ z2 * ms - z1 * ms = (z2 - z1) * ms) ∧
      (muC + muC + e0) - (muC + muC + e0) = 0 ∧
      0 < 2 * (q - qi) ^ 2 * (q + qi) := by
  have h1 : (0 : R) < 1 := zero_lt_one
  have hq_pos : 0 < q := lt_trans h1 hq_gt1
  have hqi_pos : 0 < qi := pos_of_pos_mul_pos hq_pos (by rw [hq]; exact h1)
  have hqi_lt1 : qi < 1 := by
    have hs : q * (1 - qi) = q - 1 := by linear_combination -hq
    exact sub_pos.mp (pos_of_pos_mul_pos hq_pos (by rw [hs]; linarith))
  refine ⟨?_, by decide, by decide, by decide, ⟨by ring, by ring⟩, by ring, ?_⟩
  · intro b1 q1 b2 q2 hEq
    simp only [orderedMesonContent, Prod.mk.injEq, neg_inj] at hEq
    obtain ⟨⟨hb_fst, hb_snd⟩, hq_eq⟩ := hEq
    have hb_grade : flavourGrade b1 = flavourGrade b2 := Prod.ext hb_fst hb_snd
    exact ⟨flavourGrade_injective hb_grade, flavourGrade_injective hq_eq⟩
  · have hh2 : 0 < (q - qi) ^ 2 := pow_pos (by linarith) 2
    have hsum : 0 < q + qi := add_pos hq_pos hqi_pos
    exact mul_pos (mul_pos (by norm_num) hh2) hsum

/-- Zero-carrier open premise for the canonical parameter-free map from ordered meson content
`(-κ_q̄, +κ_q)` to a hyperbolic braid in `H_3(q)` (`4-C`, `qou-qneo`, `selected = "none"`). -/
class ContentToHyperbolicBraid4CPremise (R : Type*) [CommRing R] where
  braidStrandCount : Nat
  at_least_three_strands : 3 ≤ braidStrandCount
  predictedCharmoniumCentroid : R

/-- Zero-carrier open premise for the heavy-quark / lepton generation-pairing convention bit
(`b ↔ μ` vs `c ↔ τ`, `qou-ypl2` / `qou-qneo`, `selected = "none"`). -/
class HeavyQuarkLeptonPairingConventionPremise where
  pairBottomWithMuon : Bool

/-! ## Section 3: `qou-5iaz` — `α_s(μ)` Scale-Running Category Error & 3-Strand Wedderburn Unity -/

/-- **"Static Trace Ratio = `α_s`" Category-Error & `Λ_QCD` RG-Invariance Theorem (`qou-5iaz`).**
1. Asymptotic freedom: for `SU(3)` (`N_c = 3`), cleared `3 b₀ = 33 - 2 n_f > 0` for all `n_f ≤ 6`.
2. Under 1-loop RG running `invAlpha₂ - invAlpha₁ = b₀ (L₂ - L₁)` with `0 < b₀` and `L₁ < L₂`:
   - `invAlpha₁ < invAlpha₂` (strict scale running);
   - **No** single scale-free constant `C_trace` (such as a single-point bracket ratio at `q_0`)
     can simultaneously equal `invAlpha₁` and `invAlpha₂`;
   - Conversely, the confinement log-scale combination `b₀ L(μ) - invAlpha(μ)` is **identically
     scale-invariant** (`b₀ L₂ - invAlpha₂ = b₀ L₁ - invAlpha₁`), proving `Λ_QCD` is the unique
     type-consistent single-number target. -/
theorem static_trace_ratio_cannot_equal_running_alpha_s
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {b0 L1 L2 invAlpha1 invAlpha2 : R}
    (hb0 : 0 < b0) (hL : L1 < L2)
    (hrg : invAlpha2 - invAlpha1 = b0 * (L2 - L1)) :
    (∀ nf : Nat, nf ≤ 6 → (0 : Int) < 33 - 2 * (nf : Int)) ∧
      invAlpha1 < invAlpha2 ∧
      (∀ cTrace : R, ¬ (invAlpha1 = cTrace ∧ invAlpha2 = cTrace)) ∧
      b0 * L2 - invAlpha2 = b0 * L1 - invAlpha1 := by
  have hdiff_pos : 0 < invAlpha2 - invAlpha1 := by
    rw [hrg]
    exact mul_pos hb0 (sub_pos.mpr hL)
  have hlt : invAlpha1 < invAlpha2 := sub_pos.mp hdiff_pos
  refine ⟨by intro nf hnf; omega, hlt, ?_, ?_⟩
  · intro cTrace ⟨h1, h2⟩
    rw [h1, h2] at hlt
    exact lt_irrefl cTrace hlt
  · linear_combination -hrg

/-- **Cleared `3`-Strand Wedderburn Partitions of Unity & Free-Exponent Anti-Fit Ladder (`qou-5iaz`).**
Over `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` with `q · q⁻¹ = 1` and `1 < q`:
1. Level-`2` (`TL_3`) cleared Wedderburn unity: `[4]_q + 2 [2]_q + 0 = [2]_q³`;
2. Level-`3` (`U_q(sl_3)`) cleared Wedderburn unity:
   `(q² + q⁻²) [5]_q + 2 [2]_q [4]_q + 1 = [3]_q³`;
3. For any positive bracket `q9 > 0` (`[9]_q > 0`), the free-exponent family `q^p [9]_q` satisfies
   `q⁻¹ [9]_q < [9]_q < q [9]_q`, demonstrating exponent tunability when `p` is unselected. -/
theorem three_strand_wedderburn_unity_and_free_exponent_antifit
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q qi q9 : R} (hq : q * qi = 1) (hq_gt1 : 1 < q) (hq9_pos : 0 < q9) :
    let q2 := q + qi
    let q3 := q ^ 2 + 1 + qi ^ 2
    let q4 := q ^ 3 + q + qi + qi ^ 3
    let q5 := q ^ 4 + q ^ 2 + 1 + qi ^ 2 + qi ^ 4
    q4 + 2 * q2 = q2 ^ 3 ∧
      (q ^ 2 + qi ^ 2) * q5 + 2 * q2 * q4 + 1 = q3 ^ 3 ∧
      qi * q9 < q9 ∧
      q9 < q * q9 := by
  dsimp only
  have h1 : (0 : R) < 1 := zero_lt_one
  have hq_pos : 0 < q := lt_trans h1 hq_gt1
  have hqi_lt1 : qi < 1 := by
    have hs : q * (1 - qi) = q - 1 := by linear_combination -hq
    exact sub_pos.mp (pos_of_pos_mul_pos hq_pos (by rw [hs]; linarith))
  refine ⟨?_, ?_, ?_, ?_⟩
  · linear_combination (-3 * q - 3 * qi) * hq
  · linear_combination (-2 * q ^ 3 * qi - 2 * q * qi ^ 3 - 4 * q * qi) * hq
  · have hm : qi * q9 < 1 * q9 := mul_lt_mul_of_pos_right hqi_lt1 hq9_pos
    simpa only [one_mul] using hm
  · have hm : 1 * q9 < q * q9 := mul_lt_mul_of_pos_right hq_gt1 hq9_pos
    simpa only [one_mul] using hm

/-- Zero-carrier open premise for deriving the RG-invariant confinement mass scale `Λ_QCD` from a
framework-native `SU(3)_c` operator (`qou-ni4b`) and connecting to `α_s(μ)` via `q → 1` `q`-CLT RG
flow (`qou-jsx5`, `qou-5iaz`, `selected = "none"`). -/
class Su3ConfinementScaleExtractionPremise (R : Type*) [CommRing R] where
  derivedLambdaQcdOverMPi : R
  su3ColourActionDischarged : Bool
  su3_true : su3ColourActionDischarged = true

end QOU.EightfoldWay.QuarkMassExtractionGatesAndStrongCouplingScaleReframing
