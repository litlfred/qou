import QCalculus.HabiroNewtonLadder

/-!
# QOU.BraidKnot.AJFigureEight

**The AJ conjecture at the QOU anchor knot, stated concretely.**

Part of the "AJ in QOU, fully and honestly" tranche
(`docs/audits/2026-07-03-aj-conjecture-dialog-assessment.md`).  The corpus's
existing AJ carrier (`QuantumAPolynomial` in
`stochastic-mechanics/phi-q-aj-machinery-identification.lean`) is a
degree-placeholder; with `coloredJones41` now a concrete Lean object
(`QOU.BraidKnot.HabiroNewtonLadder`, sorry-free), the AJ statement can be
made **content-bearing** for the figure-eight: an explicit q-difference
operator structure, the annihilation property against the actual colored
Jones tower, and the strong-AJ q→1 specialization against the explicit
classical A-polynomial
`A_{4₁}(L, M) = M⁴L² − (M⁸ − M⁶ − 2M⁴ − M² + 1)L + M⁴` (CCGLS tables).

## Honest status (§3b)

* The class `StrongAJFigureEight` carries the strong-AJ statement
  (Ref: [nguyen-tran-2021], strong AJ for 4₁) as content-bearing fields.
  **Every field is now machine-checked sorry-free**: the operator data,
  the q=1 specialization to the classical A-polynomial (meridian-squared
  convention), nontriviality (`6` a unit), unit nondegeneracy, and the
  general-`N` annihilation — proved in
  `QOU.BraidKnot.AJFigureEightAnnihilation` by the division-free
  qZeilberger certificate telescope (valid at every unit `q`, roots of
  unity included), which also hosts the instance.  This file holds the
  statement layer, the explicit operator, and the pointwise results.
* The derived theorems genuinely *derive* (∃-packaging, bar transport via
  the proved `coloredJones41_bar_symmetric`) — they do not merely project a
  class field (§3b-cond non-degeneracy).
* For the Borromean `𝓑₃` the AJ input stays OPEN, consistent with
  `phi-q-aj-machinery-identification.lean` (no instance there either).

## Base ring (§7c)

Generic `{K : Type*} [CommRing K]` throughout, with `q` a unit and
`Ring.inverse` for the inverses; no `ℝ`, no ordering, no archimedean
constructs.  The q→1 specialization is evaluation at `1 : K` — algebraic, not
a limit.  Nontriviality asks that `6` be a unit: over `ℤ`, where `±1` are the
only units, the top coefficient vanishes at every `m` when `q = 1`.
-/

namespace QOU.BraidKnot.AJFigureEight

open Finset
open QOU.BraidKnot.HabiroNewtonLadder

variable {K : Type*} [CommRing K]

/-- An (inhomogeneous) q-difference operator acting on color towers:
    `order`, coefficient functions `coeff j q m` of the deformation
    parameter `q` and the multiplication variable `m = q^N`, and an
    inhomogeneous part `rhs q m` (`0` for a homogeneous operator). -/
structure QDifferenceOperator (K : Type*) [CommRing K] where
  /-- The order (L̂-degree) of the operator. -/
  order : ℕ
  /-- Coefficient of the `j`-th shift, as a function of `(q, m)`. -/
  coeff : ℕ → K → K → K
  /-- Inhomogeneous right-hand side, as a function of `(q, m)`. -/
  rhs : K → K → K

/-- `op` annihilates the tower `J` at deformation parameter `q`:
    `∑_j coeff_j(q, q^N) · J(N+j) = rhs(q, q^N)` for every color `N`. -/
def Annihilates (op : QDifferenceOperator K) (q : K) (J : ℕ → K) : Prop :=
  ∀ N : ℕ,
    ∑ j ∈ Finset.range (op.order + 1), op.coeff j q (q ^ N) * J (N + j)
      = op.rhs q (q ^ N)

/-- Non-triviality of `op` at `q`: the top coefficient is not identically
    zero in `m`. -/
def NontrivialAt (op : QDifferenceOperator K) (q : K) : Prop :=
  ∃ m : K, op.coeff op.order q m ≠ 0

/-- A tower `J` is q-holonomic at `q` when some non-trivial q-difference
    operator annihilates it — the existence half of the AJ machinery
    (a THEOREM for all knots, Garoufalidis–Lê 2005; here stated as the
    target predicate). -/
def IsQHolonomic (q : K) (J : ℕ → K) : Prop :=
  ∃ op : QDifferenceOperator K, NontrivialAt op q ∧ Annihilates op q J

/-- The classical A-polynomial of the figure-eight knot, as an explicit
    two-variable polynomial function (CCGLS tables):
    `A_{4₁}(L, M) = M⁴L² − (M⁸ − M⁶ − 2M⁴ − M² + 1)L + M⁴`. -/
def aPolyFigureEight (L M : K) : K :=
  M ^ 4 * L ^ 2 - (M ^ 8 - M ^ 6 - 2 * M ^ 4 - M ^ 2 + 1) * L + M ^ 4

/-- **Strong AJ for the figure-eight (§3b class; literature theorem,
    instance not fabricated).**  Carries, as content-bearing fields, the
    statement proved in the literature (Ref: [nguyen-tran-2021]): an
    explicit order-2 inhomogeneous q-difference operator annihilates the
    colored Jones tower of `4₁` for every unit `q`, and its homogeneous part
    evaluated at `q = 1` equals the classical A-polynomial up to a nonzero
    unit factor `unit m`.  The sorry-free instance (explicit operator, all
    fields proved — general-`N` annihilation included) lives in
    `QOU.BraidKnot.AJFigureEightAnnihilation`; the empirical
    reconstruction is
    `computations/aj_figure_eight_operator_construct_verify.py`. -/
class StrongAJFigureEight (K : Type*) [CommRing K] where
  /-- The annihilating operator (explicit in the literature). -/
  op : QDifferenceOperator K
  /-- The inhomogeneous presentation has order 2. -/
  order_eq : op.order = 2
  /-- Non-trivial at every unit `q`. -/
  nontrivial : ∀ q : K, IsUnit q → NontrivialAt op q
  /-- Annihilates the (concrete, Lean-defined) colored Jones tower of `4₁`
      at every unit `q`. -/
  annihilates : ∀ q : K, IsUnit q →
    Annihilates op q (coloredJones41 q)
  /-- The strong-AJ unit factor relating the `q = 1` specialization to the
      classical A-polynomial.  For the actual operator it is
      `(M²−1)²(M²+1)/M¹⁶` — an L-free factor in `M`, vanishing at the
      degenerate meridians `M² = ±1`, so nondegeneracy (below) is the
      honest condition, not pointwise nonvanishing. -/
  unit : K → K
  /-- The unit factor is not identically zero (the classical limit is not
      the zero polynomial). -/
  unit_nondegenerate : ∃ m : K, IsUnit m ∧ unit m ≠ 0
  /-- **Specialization (the AJ content), meridian-squared convention**:
      at `q = 1`, with `m = M²` (the multiplication variable is the
      square of the meridian eigenvalue — the convention the corpus-side
      verification `aj_figure_eight_operator_construct_verify.py`
      identified; the naive `m = M` map does not match), the homogeneous
      part equals `unit M · A_{4₁}(L, M)`. -/
  specializes : ∀ L M : K, IsUnit M →
    op.coeff 2 1 (M ^ 2) * L ^ 2 + op.coeff 1 1 (M ^ 2) * L
        + op.coeff 0 1 (M ^ 2)
      = unit M * aPolyFigureEight L M

/-- **Derived (conditional on the literature class): the figure-eight
    colored Jones tower is q-holonomic at every unit `q`.**  Genuinely
    derived ∃-packaging of the class data (§3b-cond non-degenerate). -/
theorem coloredJones41_qholonomic [inst : StrongAJFigureEight K]
    {q : K} (hq : IsUnit q) :
    IsQHolonomic q (coloredJones41 q) :=
  ⟨inst.op, inst.nontrivial q hq, inst.annihilates q hq⟩

/-- **Bar transport of annihilators (unconditional — uses the PROVED bar
    symmetry of the tower).**  Any operator annihilating the figure-eight
    tower at `q⁻¹` annihilates the *same numerical tower* as at `q`: by
    `coloredJones41_bar_symmetric` the two towers coincide pointwise, so
    the bar involution moves annihilators without changing the annihilated
    object.  This is the operator-level face of the amphichirality of
    `4₁`. -/
theorem annihilates_bar_transport (op : QDifferenceOperator K)
    {q : K} (hq : IsUnit q)
    (h : Annihilates op (Ring.inverse q) (coloredJones41 (Ring.inverse q))) :
    Annihilates op (Ring.inverse q) (coloredJones41 q) := by
  intro N
  have hN := h N
  simpa only [coloredJones41_bar_symmetric hq] using hN

/-- **Derived (conditional): q-holonomicity transports across the bar
    involution** — the tower is q-holonomic at `q⁻¹` with the SAME tower
    values as at `q`. -/
theorem coloredJones41_qholonomic_bar [inst : StrongAJFigureEight K]
    {q : K} (hq : IsUnit q) :
    IsQHolonomic (Ring.inverse q) (coloredJones41 q) :=
  ⟨inst.op, inst.nontrivial _ hq.ringInverse,
    annihilates_bar_transport inst.op hq
      (inst.annihilates _ hq.ringInverse)⟩

/-- Sanity: the classical A-polynomial reference is the stated explicit
    polynomial (definitional anchor for reviewers diffing against CCGLS). -/
theorem aPolyFigureEight_def (L M : K) :
    aPolyFigureEight L M
      = M ^ 4 * L ^ 2 - (M ^ 8 - M ^ 6 - 2 * M ^ 4 - M ^ 2 + 1) * L + M ^ 4 :=
  rfl

/-! ## The explicit operator — transcription of the verified reconstruction

Coefficients transcribed verbatim from the corpus-side reconstruction
(`computations/aj_figure_eight_operator_construct_verify.py`, witness
`aj-figure-eight-operator-construct-verify.witness.json`): the canonical
minimal-window (m-degrees `[-8..-1]`, nullity 1) order-2 inhomogeneous
annihilator of the figure-eight colored Jones tower, verified there by
exact symbolic annihilation for `N = 1..12` and by the `q → 1`
specialization to the classical A-polynomial. -/

/-- Coefficient functions of the explicit 4₁ annihilator (`j, q, m`). -/
noncomputable def feCoeff : ℕ → K → K → K
  | 0, q, m => (m - 1) * (m ^ 2 * q ^ 3 - 1) * Ring.inverse (m ^ 6)
  | 1, q, m => -((m * q - 1) ^ 2 * (m * q + 1)
      * (m ^ 4 * q ^ 4 - m ^ 3 * q ^ 3 - m ^ 2 * q ^ 3 - m ^ 2 * q - m * q + 1))
      * Ring.inverse (m ^ 8 * q ^ 2)
  | 2, q, m => (m * q ^ 2 - 1) * (m ^ 2 * q - 1) * Ring.inverse (m ^ 6)
  | _ + 3, _, _ => 0

/-- Inhomogeneous part of the explicit 4₁ annihilator. -/
noncomputable def feRhs (q m : K) : K :=
  (m * q + 1) * (m ^ 2 * q - 1) * (m ^ 2 * q ^ 3 - 1) * Ring.inverse (m ^ 7 * q)

/-- The explicit annihilator of the 4₁ tower, as a `QDifferenceOperator`. -/
noncomputable def figureEightOperator : QDifferenceOperator K where
  order := 2
  coeff := feCoeff
  rhs := feRhs

/-- The strong-AJ unit factor of the `q = 1` specialization:
    `(M⁶ − M⁴ − M² + 1)/M¹⁶ = (M²−1)²(M²+1)/M¹⁶`. -/
noncomputable def feUnit (M : K) : K := (M ^ 6 - M ^ 4 - M ^ 2 + 1) * Ring.inverse (M ^ 16)

/-- **Specialization, proved**: at `q = 1` under the meridian-squared
    convention the homogeneous part of the explicit operator equals
    `feUnit M · A_{4₁}(L, M)`. -/
theorem figureEightOperator_specializes (L M : K) (hM : IsUnit M) :
    (figureEightOperator (K := K)).coeff 2 1 (M ^ 2) * L ^ 2
        + (figureEightOperator (K := K)).coeff 1 1 (M ^ 2) * L
        + (figureEightOperator (K := K)).coeff 0 1 (M ^ 2)
      = feUnit M * aPolyFigureEight L M := by
  show feCoeff 2 1 (M ^ 2) * L ^ 2 + feCoeff 1 1 (M ^ 2) * L
      + feCoeff 0 1 (M ^ 2) = feUnit M * aPolyFigureEight L M
  have e : M ^ 4 * Ring.inverse M ^ 4 = 1 := by
    rw [← mul_pow, Ring.mul_inverse_cancel M hM, one_pow]
  simp only [feCoeff, feUnit, aPolyFigureEight, one_pow, mul_one, ← pow_mul, ← Ring.inverse_pow]
  linear_combination -(M ^ 6 - M ^ 4 - M ^ 2 + 1) * Ring.inverse M ^ 12 * (L ^ 2 + 1) * e

/-- The unit factor is not identically zero (witness `M = 2`, value `45/2¹⁶`). -/
theorem feUnit_nondegenerate (h2 : IsUnit (2 : K)) (h45 : (45 : K) ≠ 0) :
    ∃ m : K, IsUnit m ∧ feUnit (K := K) m ≠ 0 := by
  refine ⟨2, h2, fun h => h45 ?_⟩
  have h' := (h2.pow 16).ringInverse.mul_left_eq_zero.mp h
  linear_combination h'

/-- **Nontriviality, proved** (`6` a unit): for every unit `q` the top
    coefficient is nonzero somewhere — witness `m = −1/q²` generically,
    `m = −2/q²` when `q³ = 1`. -/
theorem figureEightOperator_nontrivial [Nontrivial K] (h6 : IsUnit (6 : K)) {q : K}
    (hq : IsUnit q) : NontrivialAt (figureEightOperator (K := K)) q := by
  have h2 : IsUnit (2 : K) := isUnit_of_dvd_unit ⟨3, by norm_num⟩ h6
  have h3 : IsUnit (3 : K) := isUnit_of_dvd_unit ⟨2, by norm_num⟩ h6
  have e := Ring.mul_inverse_cancel q hq
  have hp := hq.ringInverse
  set p := Ring.inverse q
  have e3 : q ^ 3 * p ^ 3 = 1 := by rw [← mul_pow, e, one_pow]
  by_cases h1 : q ^ 3 = 1
  · refine ⟨-2 * p ^ 2, ?_⟩
    show feCoeff 2 q (-2 * p ^ 2) ≠ 0
    have hm : IsUnit (-2 * p ^ 2) := h2.neg.mul (hp.pow 2)
    have hp3 : p ^ 3 = 1 := by linear_combination e3 - p ^ 3 * h1
    have hA : -2 * p ^ 2 * q ^ 2 - 1 = -3 := by linear_combination -2 * (q * p + 1) * e
    have hB : (-2 * p ^ 2) ^ 2 * q - 1 = 3 := by linear_combination 4 * p ^ 3 * e + 4 * hp3
    simp only [feCoeff]
    rw [hA, hB]
    exact ((h3.neg.mul h3).mul (hm.pow 6).ringInverse).ne_zero
  · refine ⟨-p ^ 2, ?_⟩
    show feCoeff 2 q (-p ^ 2) ≠ 0
    have hm : IsUnit (-p ^ 2) := (hp.pow 2).neg
    have hA : -p ^ 2 * q ^ 2 - 1 = -2 := by linear_combination -(q * p + 1) * e
    have hB : (-p ^ 2) ^ 2 * q - 1 = p ^ 3 - 1 := by linear_combination p ^ 3 * e
    simp only [feCoeff]
    rw [hA, hB]
    intro h
    have h' := h2.neg.mul_right_eq_zero.mp ((hm.pow 6).ringInverse.mul_left_eq_zero.mp h)
    exact h1 (by linear_combination e3 - q ^ 3 * h')

/-- The 4₁ qZeilberger certificate, factored form (poles at `y = x, qx`):
    `Cert(q,x,y) = −y(qx+1)(qx²−1)(q³x²−1)(1−x)(1−qx)/(q·x⁷·(y−x)(y−qx))`.
    Computed and verified corpus-side
    (`computations/aj_figure_eight_certificate.py`). -/
noncomputable def feCert (q x y : K) : K :=
  -(y * (q * x + 1) * (q * x ^ 2 - 1) * (q ^ 3 * x ^ 2 - 1)
      * (1 - x) * (1 - q * x))
    * Ring.inverse (q * x ^ 7 * (y - x) * (y - q * x))

/-- **Boundary identity, proved (fraction form)**: the operator's
    inhomogeneous part is the certificate's boundary value,
    `rhs(q,x) = −Cert(q,x,1)` — the content is the cancellation of the
    `(1−x)(1−qx)` factors, hence the hypotheses. -/
theorem feCert_boundary (q x : K) (hq : IsUnit q) (hx : IsUnit x)
    (h1x : IsUnit (1 - x)) (hqx : IsUnit (1 - q * x)) :
    feRhs q x = -feCert q x 1 := by
  have hu : IsUnit ((1 - x) * (1 - q * x)) := h1x.mul hqx
  have hd : q * x ^ 7 * (1 - x) * (1 - q * x) = x ^ 7 * q * ((1 - x) * (1 - q * x)) := by ring
  have e := Ring.mul_inverse_cancel _ hu
  simp only [feRhs, feCert]
  rw [hd, Ring.mul_inverse_rev (x ^ 7 * q)]
  linear_combination -(x * q + 1) * (x ^ 2 * q - 1) * (x ^ 2 * q ^ 3 - 1)
    * Ring.inverse (x ^ 7 * q) * e

/-!
The sorry-free instance `StrongAJFigureEight K` lives in
`QOU.BraidKnot.AJFigureEightAnnihilation`, where the general-`N`
annihilation is **proved** (`figureEightOperator_annihilates`) via the
division-free qZeilberger certificate telescope — valid at every unit `q`,
roots of unity included.  A cited-`sorry` instance formerly lived here;
it is superseded.
-/

end QOU.BraidKnot.AJFigureEight
