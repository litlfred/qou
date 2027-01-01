# Is the unified mass formula false as stated? (Stage A)

- **Date:** 2026-12-31
- **Subject:** `conj:knot-mass-formula-unified`
  (`folio/meqou-standard-model/mass-archimedean-realisation/knot-mass-formula-unified.md`).
- **Lean:** `folio/quantum-observable-universe/lean/QOU/LiftingDescent/UnifiedMassFormulaNotMass.lean`
  (lean-direct, Lean v4.35, exit 0, no `sorry`; axioms `propext`, `Classical.choice`, `Quot.sound`).
- **Scope:** the formula as stated. No paper text is changed here. The status change is the
  owner's decision (§6).
- **Fitting:** none. No measured value enters; `m_e` is a symbol throughout.

## 1. Verdict

**Read as a statement about the categorical mass, the formula is false at the unknot.** The block
says "the categorical mass of the vortex is exactly" the three-term expression. The categorical
mass (`def:mass-identity`) of the unknot is `1`. On one strand the expression is `1 + m_e`, for
every choice of dilogarithm, coupling and tower values. So it holds there only if `m_e = 0`, and
then the third term is zero for every knot.

What is and is not shown, by reading of the statement:

| Reading | Result | Kind |
|---|---|---|
| R1. The left side is the categorical mass; `m_e` is a constant of the ring | False unless `m_e = 0` (one strand). On two strands it forces `|z| + 2 m_e ≤ 1` when the dilogarithm term is not positive. | proved in Lean |
| R2. Everything is in units of `m_e`, so the third term has coefficient `1` | False at the unknot on one strand (`2 ≠ 1`) and on two strands (for any dilogarithm whose term is not positive). | proved in Lean |
| R3. The left side is defined by the formula (a model on a braid word, not the categorical mass) | Then it is a definition, not a conjecture, and the question is whether it depends only on the vortex. Exactly: on a fixed number of strands it is constant on a conjugacy class only if the tower is. That the tower is not is recorded numerically (F3, F5), not proved exactly. | reduction proved; non-invariance numerical |

## 2. What the corpus already had

Searched: `docs/audits/` (including the audits moved on 2026-12-27), the five paper folders,
`computations/`, `docs/coordination/owner-rulings.md`, `beans/defs/`, block QA verdicts. Not
searched: the Recycle Bin branch, GitHub issues.

- **Not recorded anywhere found:** that the conjecture as stated is false; any comparison of the
  formula with `def:mass-identity` at the unknot; that the co-Casimir term's dependence on the
  number of strands conflicts with invariance of the mass.
- **Recorded, narrower:**
  - `docs/audits/2026-08-27-unified-knot-mass-class-is-unsatisfiable.md` and bean `qou-7ase`
    (completed 2026-09-03): a defect of the old Lean class (two fields pinned to zero stubs). It is
    about the Lean carrier, was fixed, and says nothing about the formula.
  - `ident:mass-endomorphism-tower`, caveat of 2026-12-07, and
    `docs/audits/2026-11-30-mtower-consistency-audit.md` §I10: the per-generator tower is not
    conjugation-invariant (F3) and not Markov-invariant (F5); both are numerical probes at `q₀`.
    The conjecture's own text repeats this in its last sentence while still saying "is exactly".
  - `thm:frobenius-codim-universal`: at the paper's Markov parameter `z = q³/(q² + 1)` the
    co-Casimir element is not defined on `H_n` for `n ≥ 3` (a central idempotent has trace zero);
    what is used there is a formal sum over all partitions. A 2026-11-15 review, now archived off
    main, tied this to the unified formula.
- **Lean of the block:** the sibling `knot-mass-formula-unified.lean` defines a structure whose
  fields are the three terms as free real numbers and assumes the formula as a field; its theorem
  rewrites those fields. It does not test the formula against anything. Its `partitionInverseDimSum`
  is `0` at `n = 1` (the list of hook dimensions is empty there), whereas the sum over the one
  partition of `1` is `1`.

## 3. The statements proved

`unifiedRHS m t v z F mE c` is the right-hand side for a word with `m = n − 1` generator slots:
`|t| − (Σ_i F(−|v_i|) + z² Σ_{i<j} F(−|v_i v_j|)) + mE·c`, over any linearly ordered commutative
ring, with `F` an arbitrary function in the place of `Li₂^q`.

| Name | Statement |
|---|---|
| `unifiedRHS_zero_slots` | one strand: the value is `|t| + mE·c` |
| `one_strand_unknot_forces_mE_zero` | `t = 1`, `c = 1`, value `1` ⇒ `mE = 0` |
| `one_strand_unknot_not_unit` | with `mE = 1` the value is not `1` |
| `two_strand_unknot_bound` | for `σ` on two strands (`tr σ = z`, `c = 2`, mass `1` by `TwoStrandTrace.mass_unknot`): if `F(−|v₀|) ≤ 0` and the formula gives the mass, then `|z| + 2 mE ≤ 1` |
| `two_strand_unknot_not_unit` | with `mE = 1` and `F(−|v₀|) ≤ 0` the formula does not give the mass |
| `unknot_presentations_agree_iff` | the values on `1 ∈ B₁` and `σ ∈ B₂` agree iff `F(−|v₀|) = |z| + mE − 1` |
| `unifiedRHS_eq_iff_tower_eq` | same slots, same trace: the values agree iff the towers agree |

Inputs taken from the corpus rather than re-proved: the Markov trace of the identity is `1` and
of `σ` is `z` (`TwoStrandTrace`); the mass of the closure of `σ` is `1` (`mass_unknot`); the
co-Casimir trace is `Σ_λ 1/dim_q(λ)` (`thm:frobenius-codim-universal`), which is `1` for `n = 1`
and `2` for `n = 2`. The hypothesis `F(−|v₀|) ≤ 0` holds for the symmetric q-dilogarithm
`Li₂^q(x) = Σ x^n/(n[n]_q)` at `x ∈ [−1, 0]` and `q > 0`, where the series alternates with
decreasing terms; that is not proved in this module.

## 4. Limits

- **The one-strand argument needs `n = 1` in the domain.** `def:mass-identity` includes it
  ("braids on any number of strands"; the trivial braid on one strand closes to the unknot). The
  conjecture does not state a domain. If `n ≥ 2` is meant, the exact result is the two-strand
  bound, which depends on the sign of the dilogarithm term.
- **It depends on the normalisation `tr 1 = 1` of the first term.** With an arbitrary
  normalisation of the first term there is no refutation from the unknot alone: one constant can
  absorb `m_e`. A statement that survives any normalisation is `unifiedRHS_eq_iff_tower_eq`, and
  turning it into a refutation needs an exact case of tower non-invariance under conjugation,
  which requires the definition of the slot values `V̂_i` in Lean. That is not done.
- **Units.** The first two terms are dimensionless and the third carries `m_e`. R1 and R2 are the
  two ways to read that; both fail.

## 5. What is not affected

`thm:frobenius-codim-universal` (the trace of the co-Casimir element as a sum of inverse quantum
dimensions) and the dilogarithm identities used for the tower are untouched. Nothing here says
that a co-Casimir term or a dilogarithm cannot appear in a mass formula; it says this combination
is not the categorical mass.

## 6. For the owner (before / after)

- **Before:** `conj:knot-mass-formula-unified`, a conjecture: "The categorical mass of the vortex
  is exactly: [three terms]".
- **After, options:** (a) mark it refuted as stated, with this audit as the reason, and move the
  block to the Recycle Bin once the replacement (Stage B, mass-tower thread) exists; (b) keep the
  block but restate it as a model defined on a braid word, not as the categorical mass, without
  "is exactly"; (c) leave it as a conjecture and record the unknot evaluation as a caveat.

## 7. Literature

- V. F. R. Jones, *Hecke algebra representations of braid groups and link polynomials*, Ann. of
  Math. 126 (1987): the Markov trace, its normalisation and behaviour under stabilisation.
- C. Kassel, *Quantum Groups*, GTM 155, Springer 1995, Ch. X, XII: Hecke algebras and traces.
- L. D. Faddeev, R. M. Kashaev, *Quantum dilogarithm*, Mod. Phys. Lett. A 9 (1994): the function
  whose symmetric series form is used in the tower.
