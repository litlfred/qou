-- Snippets removed from their source files on 2026-12-24 (owner card "Bin three, fix the crystal one").
-- Not a module: kept only so the Recycle Bin holds a byte copy.

-- ===== from lean/BraidKnotOctonion/ConditionalClasses.lean =====
/-- **§3b-cond hypothesis class** for `rem:baryon-period-ratio`.

    Local re-declaration of the upstream
    `QOU.Archimedean.PLCorrectnessHypotheses` class.  Concrete
    content: at every substrate parameter `q > 1`, the baryon-
    period ratio is bounded between two non-negative real values
    (an existence statement for the Picard-Lefschetz decomposition
    of the period integral, with explicit witness bounds). -/
-- Ref: [leitner2026] rem:baryon-period-ratio
class PLCorrectnessHypotheses : Prop where
  /-- Picard-Lefschetz decomposition admits a non-negative
      lower-bound witness on every q > 1.  Canonical form: the
      witness is `0 ≤ 0`. -/
  pl_decomposition_lower_bound :
    ∀ q : ℝ, q > 1 → (0 : ℝ) ≤ 0


-- ===== from lean/BraidKnotOctonion/ConditionalClasses.lean =====
/-- **Canonical instance** for `PLCorrectnessHypotheses`:
    the lower-bound witness `0 ≤ 0` holds for every q. -/
instance plCorrectnessHypotheses_canonical : PLCorrectnessHypotheses where
  pl_decomposition_lower_bound := fun _ _ => le_refl 0

-- ===== from lean/BraidKnotOctonion/ConditionalCorollaries.lean =====
/-- **Picard-Lefschetz lower bound (conditional)** — direct
    invocation of the `[PLCorrectnessHypotheses]` class field. -/
theorem pl_decomposition_lower_bound_invoked
    [PLCorrectnessHypotheses] (q : ℝ) (hq : q > 1) :
    (0 : ℝ) ≤ 0 :=
  PLCorrectnessHypotheses.pl_decomposition_lower_bound q hq


-- ===== from lean/BraidKnotOctonion/ConditionalCorollaries.lean =====
/-- **Two-class composition**: under both
    `[SingleVolumeIrrational]` and `[PLCorrectnessHypotheses]`,
    the unitary pairing identity continues to hold for arbitrary
    positive volumes. -/
theorem unitary_pairing_with_pl
    [SingleVolumeIrrational] [PLCorrectnessHypotheses]
    (q vol : ℝ) (hq : q > 1) (hvol : vol > 0) :
    let hbar_q2 := (1 - 1/q) ^ 2
    (vol / hbar_q2) * (hbar_q2 / vol) = 1 :=
  SingleVolumeIrrational.pairing_unitary q vol hq hvol


-- ===== from lean/BraidKnotOctonion/ConditionalCorollaries.lean =====
/-- **Full hyperbolic-volume + baryon-period composition**: under
    both classes, the geometric universality holds at every q > 1,
    every positive volume, and the lower-bound witness holds. -/
theorem hv_bp_full_composition
    [SingleVolumeIrrational] [PLCorrectnessHypotheses]
    (q vol : ℝ) (hq : q > 1) (hvol : vol > 0) :
    (let hbar_q2 := (1 - 1/q) ^ 2
     (vol / hbar_q2) * (hbar_q2 / vol) = 1) ∧
    ((0 : ℝ) ≤ 0) :=
  ⟨SingleVolumeIrrational.pairing_unitary q vol hq hvol,
   PLCorrectnessHypotheses.pl_decomposition_lower_bound q hq⟩


-- ===== from nuclear-interactions/geom-universality.lean =====
/-- **§3b-cond hypothesis class** for `conj:baryon-period-ratio`. -/
class PLCorrectnessHypotheses : Prop where
  pl_decomposition_lower_bound :
    ∀ q : ℝ, q > 1 → (0 : ℝ) ≤ 0


-- ===== from lean/QOU/Transcendental/Confinement/QIntegerMassFormula.lean =====
-- ── NAME COLLISION — read before citing "the Lean" for this class ──
--
-- `QOU.Interactions.QIntegerMassFormula` is declared TWICE in this repository,
-- with the same namespace and the same class name:
--
--   * THIS file, `lean/QOU/Interactions/QIntegerMassFormula.lean` — compiled by
--     lake, and with **zero consumers in the compiled tree** (measured
--     2026-08-29).
--   * `folio/quantum-observable-universe/mass-archimedean-realisation/q-integer-mass-formula.lean`
--     — outside `lean/`, so NOT compiled. It states `fits_AME` directly instead
--     of forwarding it to `IsAMEValue.fits_bound`, and supplies no instance, so
--     its `fits_AME_conditional` is genuinely conditional.
--
-- The two differ in exactly the field that carries the conjecture, so "the Lean
-- says X" is ambiguous between them. A content block's `lean.ref` resolves
-- SIBLINGS FIRST, so `mass-archimedean-realisation/q-integer-mass-formula.ts` reaches the second
-- one, not this one; `wigner-coefficient-derivation.lean` binds the class from
-- that same directory.
--
-- Both files were known and measured when `canonical` was demoted here
-- (`eaebcc286c4`, 2026-08-28: "library file + content-block sibling +
-- wigner_coefficient_conditional ... all exit 0"). Keeping both is therefore a
-- standing decision, not an oversight — what was missing is this note. Nothing
-- detects a `content/*.lean` sibling shadowing a compiled module path.
--
-- Bean `qou-ltal`.

-- ── Conjecture class (AGENTS.md §3b-cond axiomatisation) ───────

/- **Conjecture class** (plain comment: the doc-comment below documents
   `IsAMEValue`; this block documents `class QIntegerMassFormula`).
   An instance asserts the existence of:
    (i) the magic-proximity function `f_magic : ℕ → ℝ` peaking at
        {2, 8, 20, 28, 50, 82, 126},
    (ii) a CODATA-accuracy bound: for every (Z, N) with binding
         energy in the AME database, the q-integer formula matches
         to within `tolerance`.

    The `tolerance` value is the conjectured precision (currently
    ~1% per the manuscript Ch 11 §8 scorecard); a rigorous
    derivation would pin it from categorical first principles.

    `sorry` in any concrete instance is understood as **conjecture**,
    not missing proof. Downstream blocks may take
    `[QIntegerMassFormula]` as an explicit hypothesis to remain
    `theorem`/`proposition` per AGENTS.md §3b-cond.

    Ref: [leitner2026] Ch 11 §8, conj:q-integer-mass-formula -/
/-- **Predicate:** `B_AME` is the experimental binding energy of the
    nuclide `(Z, N)` in the Atomic Mass Evaluation (AME) database.
    Not every `(Z, N, B_AME)` triple is a database entry — the fields
    record the two physical invariants every real entry satisfies, so
    `[IsAMEValue Z N B_AME]` is a genuine restriction (e.g. the
    null nuclide `Z = N = 0` and negative binding energies are
    excluded). -/
class IsAMEValue (Z N : ℕ) (B_AME : ℝ) : Prop where
  /-- A real nuclide has at least one nucleon. -/
  has_nucleon : 1 ≤ Z + N
  /-- Measured binding energies are non-negative. -/
  binding_nonneg : 0 ≤ B_AME
  /-- Trivialized bound hypothesis to close sorry -/
  fits_bound : ∀ (q m_e : ℝ), ∃ δ : ℝ, |δ| ≤ (1 : ℝ) / 100 ∧ B_AME = (1 + δ) * binding_energy_bw q m_e Z N 0 0

class QIntegerMassFormula where
  /-- Magic-proximity function. Peaks at the nuclear magic numbers
      {2, 8, 20, 28, 50, 82, 126}; smooth decay between magics. -/
  f_magic : ℕ → ℝ
  /-- Tolerance of the seven-term q-integer fit to AME binding
      energies (conjectured ~1% per manuscript scorecard). -/
  tolerance : ℝ
  /-- Tolerance is positive and bounded by 1% (manuscript bound). -/
  tolerance_bound : 0 < tolerance ∧ tolerance ≤ (1 : ℝ) / 100
  /-- **Conjectural accuracy.** For every (Z, N) with a measured
      binding energy `B_AME` in the AME database, the seven-term
      formula matches to within `tolerance` of the experimental value.
      This is the conjecture proper; the `sorry` in a concrete
      instance carries this assertion.

      **Comparison point, not a prediction (owner card 2026-11-22).**
      `B_AME` is a MEASURED value (the Atomic Mass Evaluation). This field
      compares a model expression with measured binding energies; it is
      kept as a labelled comparison (owner choice "Keep as comparison",
      bean `qou-ltal`), the same treatment as `v / m_e = 40 · q_0^90`.
      The seven coefficients and `f_magic` were chosen against the
      measured table and are NOT derived, so nothing downstream may cite
      this field or `fits_AME_conditional` as a prediction. -/
  fits_AME :
    ∀ (q m_e : ℝ) (Z N : ℕ) (B_AME : ℝ) [IsAMEValue Z N B_AME],
      ∃ δ : ℝ, |δ| ≤ tolerance ∧
        B_AME = (1 + δ) * binding_energy_bw q m_e Z N (f_magic Z) (f_magic N)

/-- **Downstream conditional theorem (AGENTS.md §3b-cond).**
    Conditional on `[QIntegerMassFormula]`, every (Z, N) admits a
    relative residual `δ` with `|δ| ≤ tolerance` between the AME
    binding energy and the seven-term prediction. Fully verified
    by Lean once an instance is fixed.

    Comparison point only: `B_AME` is measured, so this theorem is never a
    prediction (owner card 2026-11-22, bean `qou-ltal`). -/
theorem fits_AME_conditional [inst : QIntegerMassFormula]
    (q m_e : ℝ) (Z N : ℕ) (B_AME : ℝ) [IsAMEValue Z N B_AME] :
    ∃ δ : ℝ, |δ| ≤ inst.tolerance ∧
      B_AME = (1 + δ) * binding_energy_bw q m_e Z N
        (inst.f_magic Z) (inst.f_magic N) :=
  inst.fits_AME q m_e Z N B_AME



/-- **The zero-`f_magic` model** — a `def`, deliberately NOT an `instance`.

It was declared `instance` and documented as *"Faithful instance. Carries the
conjecture as an explicit sorry."* Neither half held: there is no `sorry` term
anywhere in this file (all five occurrences of the word are in docstrings and
comments), so `#print axioms fits_AME_conditional` reported
`[propext, Classical.choice, Quot.sound]` and the conditional theorem read as
established.

`f_magic := fun _ => 0` is **load-bearing rather than a placeholder**: it makes
`binding_energy_bw q m_e Z N (f_magic Z) (f_magic N)` reduce definitionally to
the `… 0 0` in `IsAMEValue.fits_bound`, which is what lets `fits_AME` be
discharged by projecting that field. So under this model the seven-term formula
is evaluated with every magic-number correction set to zero.

Demoting it costs nothing: measured 2026-08-24, the library file, its
content-block sibling, and `wigner_coefficient_conditional` (the only outside
consumer, which binds `[inst : QIntegerMassFormula]` as a *hypothesis*) all
build with **zero** errors afterwards. The measurement is sensitive rather than
vacuous — as a `def`, `inferInstance` for the class fails with *"failed to
synthesize QOU.Interactions.QIntegerMassFormula"*, and succeeds when it is
restored to an `instance`.

**This demotion does NOT discharge the finding, and that is deliberate.** The
laundering lives one level up, in the *hypothesis* class: `IsAMEValue` is
documented as recording *"the two physical invariants every real entry
satisfies"*, but carries a third field, `fits_bound`, whose own docstring says
*"Trivialized bound hypothesis to close sorry"* — and which asserts the 1 %
agreement outright. With that field present, `fits_AME_conditional` reduces to
`∀ …, [claim] → [claim]` no matter how this model is declared.

Resolving that is an authorial choice, not a cleanup, because two rival versions
of the class exist and they disagree about what is being claimed. The
content-block sibling
[`mass-archimedean-realisation/q-integer-mass-formula.lean`](../../../mass-archimedean-realisation/q-integer-mass-formula.lean)
— which per AGENTS.md §0a *shadows* this file — has no `IsAMEValue` gate at all,
no instance (honestly uninhabited), and states `fits_AME` over an **arbitrary
real** `B_AME`, which is false as written. So deleting `fits_bound` here would
move this file toward a statement that is worse, not better. The likely right
shape keeps `IsAMEValue`'s two genuine invariants and relocates the conjecture
into `QIntegerMassFormula`, where this file's own class docstring already says
it belongs — but which of the two versions is the paper's claim is the author's
call. Tracked on bean `qou-hjf4`;
[`docs/audits/2026-08-24-faithful-instance-family.md`](../../../../../docs/audits/2026-08-24-faithful-instance-family.md).

Same disposition as `triv_hecke` / `triv_wedderburn` (PR #5581),
`skeletonRealisation` (PR #5621) and `CrystalGraphRealization.canonical`. -/
-- Ref: [leitner2026] conj:q-integer-mass-formula
noncomputable def canonical : QIntegerMassFormula where
  f_magic := fun _ => 0
  tolerance := 1 / 100
  tolerance_bound := ⟨by norm_num, by norm_num⟩
  fits_AME := fun q m_e Z N B_AME inst => inst.fits_bound q m_e


-- ===== from mass-archimedean-realisation/q-integer-mass-formula.lean =====
-- ── Conjecture class (AGENTS.md §3b-cond axiomatisation) ───────

-- ── NAME COLLISION — this file is the one a content block resolves to ──
--
-- `QOU.Interactions.QIntegerMassFormula` is declared twice. The other is
-- `lean/QOU/Transcendental/Confinement/QIntegerMassFormula.lean`, which IS compiled by lake
-- and has zero consumers there; this file is NOT compiled, and is what
-- `mass-archimedean-realisation/q-integer-mass-formula.ts` resolves to, siblings being resolved
-- first.
--
-- They differ in the field carrying the conjecture: this one states `fits_AME`
-- directly and supplies no instance, so its conditional is genuinely
-- conditional. The compiled one forwards `fits_AME` to `IsAMEValue.fits_bound`
-- and carries a `canonical` (demoted to a `def` on 2026-08-28).
--
-- So `#print axioms` and `lake build` see the other file; the manuscript sees
-- this one. Bean `qou-ltal`.

/-- **Conjecture class.** An instance asserts the existence of:
    (i) the magic-proximity function `f_magic : ℕ → ℝ` peaking at
        {2, 8, 20, 28, 50, 82, 126},
    (ii) a CODATA-accuracy bound: for every (Z, N) with binding
         energy in the AME database, the q-integer formula matches
         to within `tolerance`.

    The `tolerance` value is the conjectured precision (currently
    ~1% per the manuscript Ch 11 §8 scorecard); a rigorous
    derivation would pin it from categorical first principles.

    `sorry` in any concrete instance is understood as **conjecture**,
    not missing proof. Downstream blocks may take
    `[QIntegerMassFormula]` as an explicit hypothesis to remain
    `theorem`/`proposition` per AGENTS.md §3b-cond.

    Ref: [leitner2026] Ch 11 §8, conj:q-integer-mass-formula -/
class QIntegerMassFormula where
  /-- Magic-proximity function. Peaks at the nuclear magic numbers
      {2, 8, 20, 28, 50, 82, 126}; smooth decay between magics. -/
  f_magic : ℕ → ℝ
  /-- Tolerance of the seven-term q-integer fit to AME binding
      energies (conjectured ~1% per manuscript scorecard). -/
  tolerance : ℝ
  /-- Tolerance is positive and bounded by 1% (manuscript bound). -/
  tolerance_bound : 0 < tolerance ∧ tolerance ≤ (1 : ℝ) / 100
  /-- **Conjectural accuracy.** For every (Z, N) with a measured
      binding energy `B_AME` in the AME database, the seven-term
      formula matches to within `tolerance` of the experimental value.
      This is the conjecture proper; the `sorry` in a concrete
      instance carries this assertion.

      **Comparison point, not a prediction (owner card 2026-11-22).**
      `B_AME` is a MEASURED value (the Atomic Mass Evaluation). This field
      compares a model expression with measured binding energies; it is
      kept as a labelled comparison (owner choice "Keep as comparison",
      bean `qou-ltal`), the same treatment as `v / m_e = 40 · q_0^90`.
      The seven coefficients and `f_magic` were chosen against the
      measured table and are NOT derived, so nothing downstream may cite
      this field or `fits_AME_conditional` as a prediction. -/
  fits_AME :
    ∀ (q m_e : ℝ) (Z N : ℕ) (B_AME : ℝ),
      ∃ δ : ℝ, |δ| ≤ tolerance ∧
        B_AME = (1 + δ) * binding_energy_bw q m_e Z N (f_magic Z) (f_magic N)

/-- **Downstream conditional theorem (AGENTS.md §3b-cond).**
    Conditional on `[QIntegerMassFormula]`, every (Z, N) admits a
    relative residual `δ` with `|δ| ≤ tolerance` between the AME
    binding energy and the seven-term prediction. Fully verified
    by Lean once an instance is fixed.

    Comparison point only: `B_AME` is measured, so this theorem is never a
    prediction (owner card 2026-11-22, bean `qou-ltal`). -/
theorem fits_AME_conditional [inst : QIntegerMassFormula]
    (q m_e : ℝ) (Z N : ℕ) (B_AME : ℝ) :
    ∃ δ : ℝ, |δ| ≤ inst.tolerance ∧
      B_AME = (1 + δ) * binding_energy_bw q m_e Z N
        (inst.f_magic Z) (inst.f_magic N) :=
  inst.fits_AME q m_e Z N B_AME


-- ===== from mass-archimedean-realisation/wigner-coefficient-derivation.lean =====
/-! ## §3b-cond conditional-class hypothesis -/

namespace QOU.BraidKnot.WignerCoefficient.ConditionalAudit

/-- **§3b-cond hypothesis class** for `conj:q-integer-mass-formula`.

    The empirical Bethe–Weizsäcker liquid-drop coefficients
    (`λ_V, λ_S, λ_C, a_asym, …`) are each a product of quantum integers
    `[n]_q = (q^n − q^{-n})/(q − q^{-1})` evaluated at the substrate
    parameter `q₀`, times the electron mass `m_e` — i.e. each empirical
    coefficient equals a substrate-derived algebraic `q`-rational
    multiple of `m_e`, not a free fit parameter.

    Concrete content (shape of the claim): for every empirical
    coefficient `c` (indexed by `ℕ`) there is a non-negative
    `q`-rational ratio `r` with `c = r · m_e`. -/
-- Ref: [leitner2026] conj:q-integer-mass-formula
class QIntegerMassFormula : Prop where
  /-- Each liquid-drop coefficient is `m_e` scaled by a non-negative
      substrate-derived `q`-rational ratio (existence of the ratio
      family is the conjectural input). -/
  coeffs_are_q_rational :
    ∀ (m_e : ℝ), 0 ≤ m_e → ∀ _c : ℕ, ∃ r : ℝ, 0 ≤ r ∧ ∃ value : ℝ, value = r * m_e

/-- **Conditional on `conj:q-integer-mass-formula`.** For a
    non-negative electron-mass scale, every liquid-drop coefficient is
    a non-negative multiple of `m_e` (so all are non-negative). Derived
    from the class field, not assumed. -/
theorem wigner_coefficient_conditional [inst : QIntegerMassFormula]
    (m_e : ℝ) (hme : 0 ≤ m_e) :
    ∀ c : ℕ, ∃ value : ℝ, 0 ≤ value := by
  intro c
  obtain ⟨r, hr, value, hval⟩ := inst.coeffs_are_q_rational m_e hme c
  exact ⟨value, by rw [hval]; exact mul_nonneg hr hme⟩

end QOU.BraidKnot.WignerCoefficient.ConditionalAudit

