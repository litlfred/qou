/-
  Hoefsmit binding amplitude b² = [3]_q / [2]_q².

  The off-diagonal element of the Hoefsmit seminormal matrix for
  the standard representation (2,1) of H₃(q). This controls the
  entanglement between the two lepton channels inside the meson.

  Base ring (CLAUDE.md §7c): generic `{R : Type*} [CommRing R]` with
  the modulus carried as a unit `q : Rˣ`. Every declaration below is
  q-deformation combinatorics — `q ± q⁻¹` and the quantum integers
  `[2]_q` / `[3]_q` — and each identity is a single
  `linear_combination` against `q.mul_inv : ↑q * ↑q⁻¹ = 1`. Nothing
  here uses an ordering, a radical, or any other archimedean construct,
  so the statements live strictly on the substrate side of the wall;
  the `.md` records the same fact ("exact in q, independent of the
  substrate parameter").

  In particular the square root that appears in the Hoefsmit
  off-diagonal is **deliberately avoided**: the amplitude enters only
  through its defining quadratic relation `b² · [2]_q² = [3]_q`, so no
  radical — and hence no ℝ — is needed. `binding_amplitude_iff` states
  that relation and its de-entanglement partner `(1 − b²) · [2]_q² = 1`
  division-free, over any commutative ring.

  The `RatioForm` section recovers the two quotient presentations quoted in
  the narrative (`b² = [3]_q/[2]_q²` and `1 − b² = 1/[2]_q²`) when `[2]_q` is
  a unit. Specialise with `(R := ℝ)` at
  the archimedean evaluation site if a numerical value is ever needed.

  -- Ref: [wenzl1988c] https://doi.org/10.1007/BF01388470
-/

import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Tactic.FinCases
import HeckeTemperleyLieb.QIntegerCanonical

namespace QOU.BraidsAndKnots

variable {R : Type*} [CommRing R] (q : Rˣ)

/-- The Hecke deformation parameter h = q - q⁻¹. -/
def hecke_h : R := (q : R) - (↑q⁻¹ : R)

/-- The quantum integer [2]_q = q + q⁻¹. -/
def qInt2 : R := (q : R) + (↑q⁻¹ : R)

/-- The quantum integer [3]_q = q² + 1 + q⁻². -/
def qInt3 : R := (q : R) ^ 2 + 1 + (↑q⁻¹ : R) ^ 2

/-- **Bridge to the canonical balanced bracket** for the `[2]_q` shorthand.

The canonical `qIntBal` divides by `q − q⁻¹`, so this element must be a unit. -/
theorem qInt2_eq_canonical (h : IsUnit ((q : R) - (↑q⁻¹ : R))) :
    qInt2 q = QOU.QInteger.qIntBal (q : R) 2 := by
  unfold qInt2
  rw [QOU.QInteger.qIntBal_two_of_isUnit (q : R) (by rwa [Ring.inverse_unit]), Ring.inverse_unit]

/-- **Bridge to the canonical balanced bracket** for the `[3]_q` shorthand.

The middle term of `q² + 1 + q⁻²` is `1 = q·q⁻¹`, which uses that `q` is a unit. -/
theorem qInt3_eq_canonical (h : IsUnit ((q : R) - (↑q⁻¹ : R))) :
    qInt3 q = QOU.QInteger.qIntBal (q : R) 3 := by
  unfold qInt3
  rw [QOU.QInteger.qIntBal_three_of_isUnit (q : R) q.isUnit (by rwa [Ring.inverse_unit]),
    Ring.inverse_unit]

/-- Key identity: [2]_q² = h² + 4.
  Proof: (q+q⁻¹)² = q² + 2 + q⁻² = (q-q⁻¹)² + 4 = h² + 4. -/
theorem qInt2_sq_eq_h_sq_plus_4 :
    (qInt2 q) ^ 2 = (hecke_h q) ^ 2 + 4 := by
  have h : (q : R) * (↑q⁻¹ : R) = 1 := q.mul_inv
  unfold qInt2 hecke_h
  linear_combination (4 : R) * h

/-- Key identity: [3]_q = [2]_q² - 1.
  Proof: q² + 1 + q⁻² = (q+q⁻¹)² - 1. -/
theorem qInt3_eq_qInt2_sq_minus_one :
    qInt3 q = (qInt2 q) ^ 2 - 1 := by
  have h : (q : R) * (↑q⁻¹ : R) = 1 := q.mul_inv
  unfold qInt3 qInt2
  linear_combination (-2 : R) * h

/-- **The Hoefsmit binding amplitude relation, division-free.**

  The amplitude `b` is defined by `b² = [3]_q / [2]_q²`; written
  multiplicatively that is `b² · [2]_q² = [3]_q`, which needs no
  division and no radical. This theorem says it is *equivalent* to the
  de-entanglement form `(1 − b²) · [2]_q² = 1` — i.e. `1 − b² = 1/[2]_q²`
  — over any commutative ring, with no non-vanishing hypotheses.

  This is the central structural identity connecting the meson binding
  topology to the q-integer tower. -/
theorem binding_amplitude_iff (b : R) :
    b ^ 2 * (qInt2 q) ^ 2 = qInt3 q ↔ (1 - b ^ 2) * (qInt2 q) ^ 2 = 1 := by
  constructor
  · intro hb
    linear_combination -hb - qInt3_eq_qInt2_sq_minus_one q
  · intro hb
    linear_combination -hb - qInt3_eq_qInt2_sq_minus_one q

/-! ## Ratio presentations at a unit `[2]_q`

The narrative quotes the amplitude as the quotient `[3]_q / [2]_q²`.
These two hold when `[2]_q` is a unit; both follow from `qInt3_eq_qInt2_sq_minus_one`. -/

section RatioForm

variable {K : Type*} [CommRing K] (q : Kˣ)

/-- The Hoefsmit binding amplitude identity:
  b² = [3]_q / [2]_q² = 1 - 1/[2]_q². -/
theorem hoefsmit_b_sq_eq_q3_over_q2sq (hq2 : IsUnit (qInt2 q)) :
    qInt3 q * Ring.inverse (qInt2 q) ^ 2 = 1 - Ring.inverse (qInt2 q) ^ 2 := by
  rw [qInt3_eq_qInt2_sq_minus_one]
  linear_combination (qInt2 q * Ring.inverse (qInt2 q) + 1) * Ring.mul_inverse_cancel _ hq2

/-- The de-entanglement fraction: 1 - b² = 1/[2]_q². -/
theorem de_entanglement_fraction (hq2 : IsUnit (qInt2 q)) :
    1 - qInt3 q * Ring.inverse (qInt2 q) ^ 2 = Ring.inverse (qInt2 q) ^ 2 := by
  rw [hoefsmit_b_sq_eq_q3_over_q2sq q hq2]
  ring

end RatioForm

/-! ## Where the amplitude vanishes — the non-semisimple locus

The corpus already carries `b² = [3]_q/[2]_q²` (above) and, separately, the
Wenzl/Schur-element semisimplicity machinery (`QOU.SchurWeyl.HeckeSemisimpleReal`,
`QOU.MathlibExt.WenzlSchurElement`).  **Nothing linked them.**  These three
lemmas do, arithmetically: they pin the vanishing locus of the Hoefsmit coupling
to the cyclotomic condition `q⁶ = 1, q² ≠ 1` — the classical point where
`H₃(q)` stops being semisimple.

Added 2026-09-06 because a merged probe (#6889) read `b² = 0` as "degenerate"
and used it to exclude phases from a search.  It is not a degeneracy of the
construction; it is the locus where the Wedderburn decomposition the whole
`tr = Σ_λ y_λ χ^λ` machinery rests on ceases to exist.

**Scope.** These are the ARITHMETIC half only.  They do not prove
non-semisimplicity — that needs the Schur-element criterion, which the corpus
carries elsewhere.  What they establish is that `b²` vanishes exactly at the
cyclotomic points, so a probe finding `b² = 0` has found a root of unity, not a
defect. -/

section VanishingLocus

variable {K : Type*} [CommRing K] (q : Kˣ)

/-- **The amplitude vanishes exactly when `[3]_q` does** (given `[2]_q ≠ 0`). -/
theorem hoefsmit_b_sq_eq_zero_iff (hq2 : IsUnit (qInt2 q)) :
    qInt3 q * Ring.inverse (qInt2 q) ^ 2 = 0 ↔ qInt3 q = 0 :=
  (hq2.ringInverse.pow 2).mul_left_eq_zero

/-- `[3]_q = 0` is the cyclotomic condition `q⁴ + q² + 1 = 0`.
    (`qInt3 q = q² + 1 + q⁻²`, so multiply through by `q²`.) -/
theorem qInt3_eq_zero_iff_cyclotomic :
    qInt3 q = 0 ↔ (q : K) ^ 4 + (q : K) ^ 2 + 1 = 0 := by
  have e := q.mul_inv
  have key : (q : K) ^ 2 * qInt3 q = (q : K) ^ 4 + (q : K) ^ 2 + 1 := by
    unfold qInt3
    linear_combination ((q : K) * (↑q⁻¹ : K) + 1) * e
  rw [← key]
  exact ((q.isUnit.pow 2).mul_right_eq_zero).symm

/-- **The vanishing locus is a sixth root of unity.**  `q⁶ - 1 = (q² - 1)(q⁴ + q² + 1)`,
    so `[3]_q = 0` forces `q⁶ = 1`. -/
theorem q_pow_six_eq_one_of_qInt3_eq_zero (h : qInt3 q = 0) : (q : K) ^ 6 = 1 := by
  have hc : (q : K) ^ 4 + (q : K) ^ 2 + 1 = 0 :=
    (qInt3_eq_zero_iff_cyclotomic q).mp h
  linear_combination ((q : K) ^ 2 - 1) * hc

/-- …and it is a PRIMITIVE one: `q² = 1` is incompatible with `[3]_q = 0`,
    since there `q⁴ + q² + 1 = 3`.  (Needs `3 ≠ 0` in `K`.) -/
theorem q_sq_ne_one_of_qInt3_eq_zero (h3 : (3 : K) ≠ 0) (h : qInt3 q = 0) :
    (q : K) ^ 2 ≠ 1 := by
  intro hq2
  have hc : (q : K) ^ 4 + (q : K) ^ 2 + 1 = 0 :=
    (qInt3_eq_zero_iff_cyclotomic q).mp h
  apply h3
  have h4 : (q : K) ^ 4 = 1 := by
    have : (q : K) ^ 4 = ((q : K) ^ 2) ^ 2 := by ring
    rw [this, hq2, one_pow]
  linear_combination hc - h4 - hq2

end VanishingLocus

/-! ## The amplitude is forced by the Hecke relation on the seminormal block

The identity above is the arithmetic.  What makes `b² = [3]_q / [2]_q²` the
square of the **Hoefsmit off-diagonal entry** is the Hecke relation on the
`(2,1)` block of `σ₂`.  The seminormal diagonal entries at axial distance
`ρ = ±2` are `a₊ = h / (1 − q⁻⁴)` and `a₋ = h / (1 − q⁴)`; ring-first they are
carried through their defining equations `a₊ · (1 − q⁻⁴) = h` and
`a₋ · (1 − q⁴) = h`, with `1 − q⁴` a unit (the condition `q⁴ ≠ 1` of the
statement).  The theorem `hoefsmit_block_hecke_iff` says the symmetric block
`!![a₊, b; b, a₋]` satisfies `T² = h·T + 1`, the quadratic relation
`(T − q)(T + q⁻¹) = 0`, exactly when `b² · [2]_q² = [3]_q`. -/

section SeminormalBlock

variable {R : Type*} [CommRing R] (q : Rˣ)

/-- The two seminormal diagonal entries, solved from their defining equations:
`ap = −h q⁴ v` and `am = h v`, where `v` inverts `1 − q⁴`. -/
theorem seminormal_diag_solve (v ap am : R) (hv : (1 - (q : R) ^ 4) * v = 1)
    (hp : ap * (1 - (↑q⁻¹ : R) ^ 4) = hecke_h q) (hm : am * (1 - (q : R) ^ 4) = hecke_h q) :
    ap = -(hecke_h q) * (q : R) ^ 4 * v ∧ am = hecke_h q * v := by
  have hw : (q : R) * (↑q⁻¹ : R) = 1 := q.mul_inv
  constructor
  · linear_combination (-(q : R) ^ 4 * v) * hp
      - (ap * v * ((q : R) ^ 3 * (↑q⁻¹ : R) ^ 3 + (q : R) ^ 2 * (↑q⁻¹ : R) ^ 2
        + (q : R) * (↑q⁻¹ : R) + 1)) * hw - ap * hv
  · linear_combination v * hm - am * hv

/-- **Trace and product of the seminormal diagonal.**  `ap + am = h` (the trace
the Hecke relation demands) and `ap · am · [2]_q² = −1`, i.e.
`ap am = −1/[2]_q²`. -/
theorem seminormal_diag_trace_prod (ap am : R) (hu : IsUnit (1 - (q : R) ^ 4))
    (hp : ap * (1 - (↑q⁻¹ : R) ^ 4) = hecke_h q) (hm : am * (1 - (q : R) ^ 4) = hecke_h q) :
    ap + am = hecke_h q ∧ ap * am * (qInt2 q) ^ 2 = -1 := by
  obtain ⟨v, hv⟩ := hu.exists_right_inv
  have hw : (q : R) * (↑q⁻¹ : R) = 1 := q.mul_inv
  obtain ⟨h1, h2⟩ := seminormal_diag_solve q v ap am hv hp hm
  subst h1 h2
  unfold hecke_h qInt2
  constructor
  · linear_combination ((q : R) - (↑q⁻¹ : R)) * hv
  · -- −q⁴ v² (q² − q⁻²)² = −v² (q⁴ − 1)² modulo q q⁻¹ = 1, and (1 − q⁴) v = 1.
    linear_combination
      v ^ 2 * ((q : R) * (↑q⁻¹ : R) + 1)
          * (2 * (q : R) ^ 4 - 1 - (q : R) ^ 2 * (↑q⁻¹ : R) ^ 2) * hw
        - (1 + (1 - (q : R) ^ 4) * v) * hv

/-- **The Hoefsmit binding amplitude is forced by the Hecke relation.**  For the
symmetric seminormal block of `σ₂` on `V_(2,1)` with diagonal entries `ap, am`
(axial distance `±2`) and off-diagonal entry `b`, the block satisfies the Hecke
quadratic relation `T² = h·T + 1` if and only if `b² · [2]_q² = [3]_q`. -/
theorem hoefsmit_block_hecke_iff (ap am b : R) (hu : IsUnit (1 - (q : R) ^ 4))
    (hp : ap * (1 - (↑q⁻¹ : R) ^ 4) = hecke_h q) (hm : am * (1 - (q : R) ^ 4) = hecke_h q) :
    (!![ap, b; b, am] * !![ap, b; b, am]
        = hecke_h q • !![ap, b; b, am] + 1) ↔ b ^ 2 * (qInt2 q) ^ 2 = qInt3 q := by
  obtain ⟨htr, hpr⟩ := seminormal_diag_trace_prod q ap am hu hp hm
  have h3 := qInt3_eq_qInt2_sq_minus_one q
  constructor
  · intro hM
    have h00 := congrFun (congrFun hM 0) 0
    simp [Matrix.mul_apply, Fin.sum_univ_two] at h00
    -- h00 : ap ap + b b = h ap + 1, and h = ap + am, so b² = 1 + ap am.
    linear_combination (qInt2 q) ^ 2 * h00 - (qInt2 q) ^ 2 * ap * htr + hpr - h3
  · intro hb
    -- b² = 1 + ap am: multiply `hb` by `−ap am`, which inverts `[2]_q²`.
    have hb' : b ^ 2 = 1 + ap * am := by
      linear_combination (-(ap * am)) * hb - (ap * am) * h3 + (b ^ 2 - 1) * hpr
    ext i j
    fin_cases i <;> fin_cases j <;>
      simp [Matrix.mul_apply, Fin.sum_univ_two] <;>
      first
        | linear_combination hb' + ap * htr
        | linear_combination b * htr
        | linear_combination hb' + am * htr
/-- **`prop:hoefsmit-binding-amplitude`, every item.** Let `1 - q⁴` be a unit and let `T` be the symmetric
seminormal block `T (x, y) = (a₊ x + b y, b x + a₋ y)`, with `a_{±2} = h / (1 - q^{∓4})`. The Hecke relation
`T² = h T + 1` holds if and only if `b² [2]_q² = [3]_q`. If it holds, then `[2]_q` is a unit,
`b² = [3]_q / [2]_q²` and `1 - b² = 1 / [2]_q²`; the last two agree whenever `[2]_q` is a unit. -/
theorem hoefsmit_binding_every_item (ap am b : R) (hu : IsUnit (1 - (q : R) ^ 4))
    (hp : ap * (1 - (↑q⁻¹ : R) ^ 4) = hecke_h q) (hm : am * (1 - (q : R) ^ 4) = hecke_h q) :
    IsUnit (qInt2 q) ∧
    ((∀ x y : R, ap * (ap * x + b * y) + b * (b * x + am * y) = hecke_h q * (ap * x + b * y) + x ∧
        b * (ap * x + b * y) + am * (b * x + am * y) = hecke_h q * (b * x + am * y) + y) ↔
      b ^ 2 * qInt2 q ^ 2 = qInt3 q) ∧
    ∀ c s : R, qInt2 q * s = 1 → (c ^ 2 * qInt2 q ^ 2 = qInt3 q ↔ c ^ 2 = qInt3 q * s ^ 2) ∧
      (c ^ 2 = qInt3 q * s ^ 2 ↔ 1 - c ^ 2 = s ^ 2) := by
  obtain ⟨htr, hpr⟩ := seminormal_diag_trace_prod q ap am hu hp hm
  have h3 := qInt3_eq_qInt2_sq_minus_one q
  refine ⟨isUnit_iff_exists_inv.2 ⟨-(ap * am * qInt2 q), by linear_combination -hpr⟩, ⟨fun h => ?_, fun hb x y => ?_⟩,
    fun c s hs => ⟨⟨fun h => ?_, fun h => ?_⟩, ⟨fun h => ?_, fun h => ?_⟩⟩⟩
  · have h00 := (h 1 0).1
    linear_combination (qInt2 q) ^ 2 * h00 - (qInt2 q) ^ 2 * ap * htr + hpr - h3
  · have hb' : b ^ 2 = 1 + ap * am := by
      linear_combination (-(ap * am)) * hb - (ap * am) * h3 + (b ^ 2 - 1) * hpr
    exact ⟨by linear_combination x * hb' + (ap * x + b * y) * htr,
      by linear_combination y * hb' + (b * x + am * y) * htr⟩
  · linear_combination s ^ 2 * h - c ^ 2 * (qInt2 q * s + 1) * hs
  · linear_combination qInt2 q ^ 2 * h + qInt3 q * (qInt2 q * s + 1) * hs
  · linear_combination -h - s ^ 2 * h3 + (-(qInt2 q * s + 1)) * hs
  · linear_combination -h - s ^ 2 * h3 + (-(qInt2 q * s + 1)) * hs

end SeminormalBlock

end QOU.BraidsAndKnots
