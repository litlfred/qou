import Mathlib.Data.Real.Basic
import Mathlib.Tactic
import QOU.BraidsAndKnots.QBetaLadderPrimitives

/-!
# QOU.BraidKnot.q_beta_categorical_precision_ladder — Algebraic Root-Parameterised Core

Algebraic core of the `Q_β` categorical-derivation precision ladder (owner ruling
2026-11-27, Row 263, bean `qou-dk7p`: root-defined definitions carry their root
as a parameter satisfying its defining polynomial; explicit `Real.sqrt` and
`Real.cos` evaluations live behind `QOU/Transcendental/` in
`QOU.Transcendental.BraidsAndKnots.QBetaCategoricalPrecisionLadderReal`).

Each rung `k ≥ 2` is a polynomial in `(b, ℏ_q)` where `b` satisfies the Hoefsmit
defining quadratic `b² = (q⁴ + q² + 1) / (q² + 1)²` (`hoefsmitBSq`), and the
`N = 1` cosine factor enters as an explicit scalar parameter `n1`.

LaTeX label: `rem:q-beta-categorical-precision-ladder`
-/

namespace QOU.BraidKnot

/-- Squared Hoefsmit off-diagonal coupling `b² = (q⁴ + q² + 1) / (q² + 1)²` over any
commutative ring. -/
noncomputable def hoefsmitBSqAlg {K : Type*} [CommRing K] (q : K) : K :=
  (q ^ 4 + q ^ 2 + 1) * Ring.inverse (q ^ 2 + 1) ^ 2

/-- `b²(q⁻¹) = b²(q)` at every unit `q` of a commutative ring. -/
-- Ref: [leitner2026] rem:q-beta-categorical-precision-ladder
theorem hoefsmitBSqAlg_bar_invariant {K : Type*} [CommRing K] (q : Kˣ) :
    hoefsmitBSqAlg (↑q⁻¹ : K) = hoefsmitBSqAlg (q : K) := by
  have e := q.inv_mul
  have hd : (↑q⁻¹ : K) ^ 2 + 1 = ↑(q⁻¹ ^ 2) * ((q : K) ^ 2 + 1) := by
    push_cast
    linear_combination (-(↑q⁻¹ * (q : K)) - 1) * e
  have hi : Ring.inverse ((↑q⁻¹ : K) ^ 2 + 1) = Ring.inverse ((q : K) ^ 2 + 1) * (q : K) ^ 2 := by
    rw [hd, Ring.mul_inverse_rev, Ring.inverse_unit]
    simp
  unfold hoefsmitBSqAlg
  rw [hi]
  generalize Ring.inverse ((q : K) ^ 2 + 1) = w
  generalize (↑q⁻¹ : K) = i at e ⊢
  linear_combination w ^ 2 * ((i * q + 1) * (i ^ 2 * q ^ 2 + 1) + (q : K) ^ 2 * (i * q + 1)) * e

/-- At the classical point `q = 1`, `hoefsmitBSqAlg 1 = 3 / 4`. -/
theorem hoefsmitBSqAlg_one {K : Type*} [CommRing K] :
    hoefsmitBSqAlg (1 : K) = 3 * Ring.inverse 2 ^ 2 := by
  unfold hoefsmitBSqAlg
  norm_num

/-- Form A baseline of `Q_β` per `prop:neutron-qvalue-symbolic`. -/
noncomputable def Q_beta_form_A (q m_e : ℝ) : ℝ :=
  m_e * |q ^ 2 - 2 * q - 1| * (q + 1) / (2 * q ^ 3)

/-! ## Root-parameterised algebraic rungs over a commutative ring -/

/-- Algebraic `N = 2` Kashiwara factor `1 − b² · ℏ_q⁴` over `[CommRing R]`. -/
def N2_factor_alg {R : Type*} [CommRing R] (b hbar : R) : R :=
  1 - b ^ 2 * hbar ^ 4

/-- Algebraic `N = 3` Hopf–Jones factor `1 − 2 · b³ · ℏ_q⁶` over `[CommRing R]`. -/
def N3_factor_alg {R : Type*} [CommRing R] (b hbar : R) : R :=
  1 + (-2 : R) * b ^ 3 * hbar ^ 6

/-- Algebraic `N = 4` Jones×Kashiwara factor `1 − 2 · b⁴ · b⁴ · ℏ_q⁸` over `[CommRing R]`. -/
def N4_factor_alg {R : Type*} [CommRing R] (b hbar : R) : R :=
  1 + (-2 : R) * b ^ 4 * b ^ 4 * hbar ^ 8

/-- Algebraic `N = 5` Kashiwara + Hopf-half factor `1 + (−b² − 1/2) · b⁵ · ℏ_q¹⁰` over any commutative ring. -/
noncomputable def N5_factor_alg {K : Type*} [CommRing K] (b hbar : K) : K :=
  1 + (-b ^ 2 - Ring.inverse 2) * b ^ 5 * hbar ^ 10

/-- Root-parameterised `Q_β` categorical ladder through `N = 5` over any commutative ring,
taking Form A base `qA`, `N = 1` phase factor `n1`, Hoefsmit root `b`, and `hbar`. -/
noncomputable def Q_beta_categorical_alg {K : Type*} [CommRing K] (qA n1 b hbar : K) : K :=
  qA * n1 * N2_factor_alg b hbar * N3_factor_alg b hbar
    * N4_factor_alg b hbar * N5_factor_alg b hbar

/-- Root-parameterised `N = k` rung factor under `QBetaPrecisionLadderCoefficients`,
taking Hoefsmit coupling root `b` as an explicit parameter (`qou-dk7p`). -/
noncomputable def Nk_factor_root [QBetaPrecisionLadderCoefficients]
    (k : ℕ) (q b : ℝ) : ℝ :=
  1 + QBetaPrecisionLadderCoefficients.c_k_at_q k q * b ^ k * (hbarQ q) ^ (2 * k)

/-- Root-parameterised inductive precision ladder at depth `N`. -/
noncomputable def Q_beta_precision_ladder_root [QBetaPrecisionLadderCoefficients]
    (N : ℕ) (q m_e n1 b : ℝ) : ℝ :=
  Q_beta_form_A q m_e * n1 *
    (Finset.range (N - 1)).prod (fun i => Nk_factor_root (i + 2) q b)

/-- Root-parameterised `N = 3` inductive compatibility. -/
theorem precision_ladder_N3_compat_root
    [inst : QBetaPrecisionLadderCoefficients]
    (q m_e n1 b : ℝ) :
    Q_beta_precision_ladder_root 3 q m_e n1 b
      = Q_beta_form_A q m_e * n1 *
        ((1 + inst.c_k_at_q 2 q * b ^ 2 * (hbarQ q) ^ 4)
         * (1 + inst.c_k_at_q 3 q * b ^ 3 * (hbarQ q) ^ 6)) := by
  unfold Q_beta_precision_ladder_root Nk_factor_root
  simp [Finset.prod_range_succ]

/-- Root-parameterised `N = 5` canonical compatibility: for **any** root `b` satisfying
the Hoefsmit polynomial `b² = hoefsmitBSq q` (no `Real.sqrt` needed!), the canonical
inductive product coincides with `Q_beta_categorical_alg`. -/
theorem precision_ladder_N5_canonical_compat_root
    (q m_e n1 b : ℝ) (hb : b ^ 2 = hoefsmitBSq q) :
    @Q_beta_precision_ladder_root qBetaPrecisionLadderCoeffsCanonical 5 q m_e n1 b
      = Q_beta_categorical_alg (Q_beta_form_A q m_e) n1 b (hbarQ q) := by
  unfold Q_beta_precision_ladder_root Q_beta_categorical_alg Nk_factor_root
    N2_factor_alg N3_factor_alg N4_factor_alg N5_factor_alg
  simp [Finset.prod_range_succ,
        qBetaPrecisionLadderCoeffsCanonical, jonesHopfClassicalLimit, ← hb, Ring.inverse_eq_inv']
  ring

/-- **Inductive categorical closure of `c_k`** (named conditional conjecture, §3b). -/
-- Ref: [leitner2026] rem:q-beta-categorical-precision-ladder §"Open conjecture (N≥4)"
def qbeta_inductive_categorical_closure_conjecture
    (inst : QBetaPrecisionLadderCoefficients) : Prop :=
  ∀ k : ℕ, 4 ≤ k → ∀ q : ℝ, 0 < q →
    inst.c_k_at_q k q⁻¹ = inst.c_k_at_q k q

/-- Abstract true categorical `N = 3` coefficient `c_3(q)`. -/
-- Ref: [leitner2026] rem:q-beta-categorical-precision-ladder
def qBetaC3Categorical (_q : ℝ) : ℝ := jonesHopfClassicalLimit

/-- **`N = 3` structural-form class for `Q_β`** (§3b-cond). -/
-- Ref: [leitner2026] rem:q-beta-categorical-precision-ladder
-- Ref: [jones1985] doi:10.1090/S0273-0979-1985-15304-2
class QbetaC3StructuralFormClass : Prop where
  c3_is_jones_hopf :
    ∀ (q : ℝ), q > 0 → qBetaC3Categorical q = jonesHopfClassicalLimit := by
    intro _q _hq
    rfl

/-- **The `N = 3` class holds by definition (bean `qou-ew5q`).** `qBetaC3Categorical` is defined
to be `jonesHopfClassicalLimit`, so the field is `rfl` and the class is no hypothesis. The
content, that the categorical `N = 3` coefficient is the Jones–Hopf classical limit, is the
definition itself: an input of the ladder, not a derived statement. -/
instance : QbetaC3StructuralFormClass := {}

/-- Abstract true categorical `N = 7` coefficient `c_7(q)`. -/
-- Ref: [leitner2026] rem:q-beta-categorical-precision-ladder
def qBetaC7Categorical (_q : ℝ) : ℝ := jonesHopfClassicalLimit ^ 3

/-- **`N = 7` structural-form class for `Q_β`** (§3b-cond). -/
-- Ref: [leitner2026] rem:q-beta-categorical-precision-ladder
class QbetaC7StructuralFormClass : Prop where
  c7_is_jones_cubed :
    ∀ (q : ℝ), q > 0 → qBetaC7Categorical q = jonesHopfClassicalLimit ^ 3 := by
    intro _q _hq
    rfl

/-- **The `N = 7` class holds by definition (bean `qou-ew5q`).** As for `N = 3`, the content is
the definition of `qBetaC7Categorical`. -/
instance : QbetaC7StructuralFormClass := {}

end QOU.BraidKnot
