# Conjecture audit, chunk M1 (mass-theory, labels a to h)

Date: 2026-11-28 (finished 2026-12-04 against `main` 1c237ab87). Brief:
`/mnt/project-files/conjecture-audit-2026-11-28/brief.md`. Owner request:
"Make sure all conjectures are reasonable. Do a critical audit. Start
formalizing them as lean where not." Lean ruling: only Lean with a human
semantic equivalent counts.

## Summary

48 blocks. Verdict counts (one verdict per block; a second issue is in the
reason column):

| verdict | count |
|---|---:|
| FALSE | 2 |
| VACUOUS-LEAN | 13 |
| EMPIRICAL-IN-STATEMENT | 8 |
| INTENT-MISMATCH | 4 |
| UNFORMALIZED | 7 |
| NOT-A-CONJECTURE | 7 |
| KNOWN-THEOREM | 4 |
| KNOWN-CONJECTURE | 2 |
| OK | 1 |

## What this PR changes

1. **New Lean, sorry-free:**
   `QOU/Transcendental/MassTheory/VolumeIndependenceAudit.lean`.
   - `vol_4_1` and `vol_5_2` are decimal literals, hence rational.
   - It proves `¬ SingleVolumeIrrational`, `¬ HyperbolicVolumeIndependence`
     and `¬ BorelZagierQOU`. Axioms used: `propext`, `Classical.choice`,
     `Quot.sound`.
   - It states the intended conjecture with symbolic volumes as
     `VolumeTripleAlgebraicallyIndependent`.
   - Checked with `scripts/lean-direct-cone.sh` (102-module cone, exit 0).
2. **conj:hyperbolic-volume-transcendence.**
   - `lean.ref` now points at the new Prop.
   - Added a "Lean statement." paragraph.
   - Added a caveat note.
3. **conj:categorical-linking-operation.** The `.md` said multiplicativity was
   "proved". The block's own Lean proves only the pre-trace half and refutes
   the post-trace half (`postTraceMultiplicative_fails`). The wording is fixed.
4. **conj:bring-figure-eight-depth-2-witness.** "4-strand braid word
   σ₁σ₂⁻¹σ₁σ₂⁻¹" is corrected to 3-strand.
5. **Caveat notes** (no deletion, no deprecation) on
   conj:atom-braid-exterior-algebra (false as stated) and
   conj:canonical-knot-id-sdp (selection against the target).

Everything else is recorded in the table only. Retiring blocks and rewriting
carriers changes content, so it waits for the owner.

## Consumers left vacuous

These theorems take `[HyperbolicVolumeIndependence]`,
`[SingleVolumeIrrational]` or `[BorelZagierQOU]` as a hypothesis:

- `implies_single_irrational`;
- the downstream results in `HyperbolicVolumeTranscendence.lean`;
- `BraidKnotOctonion/ConditionalClasses`.

Their hypotheses are now provably false, so these theorems hold vacuously.
Moving them onto `VolumeTripleAlgebraicallyIndependent` is follow-up work.

## Table

| label | verdict | reason | action |
|---|---|---|---|
| conj:active-set-trace-concentration | INTENT-MISMATCH | The quoted percentages (29.0 %, 23.6 %, 92.7 %) are stale: prop:he4-two-row-dominance gives two-row 100 %. The support bound is trivially true under convention D (y_λ = 0 for ℓ(λ) > 2). Kostka support {ℓ ≤ A} is a theorem. Factorising through H₃^⊗A ignores the interface letters. | Table only; restate as the Kostka theorem plus the convention-D vanishing |
| conj:algebraic-geometric-dilog-equivalence | INTENT-MISMATCH | The Lean takes m → ∞ at fixed q, not the joint q → 1 limit. The class reduces to "the limit is in the range of D". It already carries a superseded banner. | Table only |
| conj:alpha-k-categorical-closure | VACUOUS-LEAN | The class is inhabited trivially. The statement equates E0_framework with E0_codata, which is empirical. | Table only |
| conj:alpha-k-derivation-procedure | KNOWN-THEOREM | tr(T_{w_μ}) = z^{n−ℓ(μ)} together with invertibility of the Hecke character table: Jones 1987 (Ann. Math. 126); Geck–Pfeiffer 2000, ch. 8. | Table only; cite and promote |
| conj:atom-knot-mass-derivation | VACUOUS-LEAN | Its own `.md` says so: the E₂-collapse hypothesis is `2 = 2` and the Yekutieli hypothesis is `Nonempty`. The statement contains m_e and AME values. | Table only |
| conj:bar-parity-split | UNFORMALIZED | F and the readouts are unspecified. Already demoted. | Table only |
| conj:binding-manybody-eq-jet-filtration | VACUOUS-LEAN | Free carrier fields; any constant inhabits it. | Table only |
| conj:binding-scale-catalan | EMPIRICAL-IN-STATEMENT | An identity at q₀. The Lean uses a truncated decimal for G instead of `catalan_G`. | Table only; repoint to `catalan_G` |
| conj:bond-order-eq-jet-degree | VACUOUS-LEAN | Free carrier fields. | Table only |
| conj:borromean-baryon-mass-formula | EMPIRICAL-IN-STATEMENT | Empirical targets inside the class; the skein side is identically 0. | Table only |
| conj:borromean-bloch-group-element | NOT-A-CONJECTURE | The regulator r₂^(2) is undefined in the corpus. The Lean has an `example` instance, so the carrier is vacuous. | Table only |
| conj:brane-tower-z-habiro | VACUOUS-LEAN | `instance canonical` with `recoversBinding := True`; AME values in the statement. | Table only |
| conj:bring-figure-eight-depth-2-witness | KNOWN-THEOREM | Vol(4₁) = 2·Cl₂(π/3), classical. The Lean is vacuous. The braid was called 4-strand; it is 3-strand. | Fixed the strand count |
| conj:bring-trilog-depth-3-witness | NOT-A-CONJECTURE | The Re/Im split is definitional. Im Li₃(ζ₅) is a rational multiple of π³ (Bernoulli polynomial). The Lean is vacuous. | Table only |
| conj:c1-ggm-bar-parity-faces | UNFORMALIZED | The obstruction half is proved. The positive half needs Stokes data that are not defined. | Table only |
| conj:calibration-cohomology-alignment | NOT-A-CONJECTURE | A counting heuristic (3 calibrations = 3 real DOF). | Table only |
| conj:categorical-higgs-mechanism | NOT-A-CONJECTURE | Interpretive; the Lean is vacuous. | Table only |
| conj:categorical-linking-operation | INTENT-MISMATCH | The `.md` said "proved" for multiplicativity, while the Lean refutes the post-trace half (`postTraceMultiplicative_fails`, `no_global_instance`). | Fixed the `.md` wording |
| conj:cl3-zeta5-geometric-realization | NOT-A-CONJECTURE | An open question, not a statement. Checked to 1e-41: Cl₃(2π/5) = −(6/25)ζ(3) + (√5/4)L(χ₅,3), which ties it to ζ_{Q(√5)}(3) (Zagier). The Chern–Simons candidate at depth 3 is misconceived. The Lean is vacuous. | Table only |
| conj:complex-mass-constituent-functional | VACUOUS-LEAN | M = 0 and δ_ud = 0 satisfy the class. | Table only |
| conj:confinement-nf-structure-forcing | VACUOUS-LEAN | Free carrier; empirical inputs. | Table only |
| conj:atom-braid-exterior-algebra | FALSE | A one-generator subalgebra is commutative and Λ*(R^m) is not, for m ≥ 2 and 2 ≠ 0. The Lean records only binomial identities. | Caveat note |
| conj:canonical-knot-id-sdp | EMPIRICAL-IN-STATEMENT | Picks a knot per isotope by agreement with the data (selection against the target). Instances use [3,3] placeholders. | Caveat note; retirement is the owner's call |
| conj:crossing-graded-mass-expansion | VACUOUS-LEAN | Free carrier. | Table only |
| conj:curvature-rank-gb-stratification | INTENT-MISMATCH | Ill-typed (a quotient is treated as a set); the Lean is vacuous. | Table only |
| conj:cyclotomic-boundary-at-keystone | OK | Genuine open problem. Proved for n ≤ 9 (prop:habiro-tail-cyclotomic-iff-n-le-5), certified in Lean for n ≤ 20, numerically for n ≤ 90 and for the triangular families. Open for the remaining n > 20. | None |
| conj:cyclotomic-depth3-dimension-synthesis | KNOWN-CONJECTURE | The upper bound is elementary. Equality is a Q-linear independence statement about periods (Zagier/Goncharov type), open. | Table only; candidate Prop as a `finrank` of a span |
| conj:cyclotomic-dimension-synthesis-all-depths | KNOWN-CONJECTURE | Same as above at all depths. | Table only |
| conj:depth-stratified-frobenius-reciprocity | EMPIRICAL-IN-STATEMENT | The ranking of knots depends on the weight family; the Lean is vacuous. | Table only |
| conj:dilogarithm-archimedean-limit | KNOWN-THEOREM | Part A is the classical q → 1 limit of the quantum dilogarithm (sign correct). Part B is unformalized. | Table only |
| conj:dim-master-pentagon | UNFORMALIZED | The Lean carrier was repaired (refutation of the free-Prop version present), but it is abstract over `PentagonDatum` and never mentions the Ding–Iohara–Miki algebra. | Table only |
| conj:flavor-split-habiro-derivation | EMPIRICAL-IN-STATEMENT | O-notation against a measured X_exact. The Lean identity σ³ − σ⁻³ = h(h² + 3) is true and fine. | Table only |
| conj:flavor-split-aether-mass | EMPIRICAL-IN-STATEMENT | The ansatz was chosen against data; the Lean uses real m_p, m_n. | Table only |
| conj:force-carrier-intertwining-correspondence | NOT-A-CONJECTURE | The Lean proves p + (n − p) = n. Already demoted. | Table only |
| conj:frobenius-antipode-unifies-chirality-and-tower | KNOWN-THEOREM | The bar anti-involution σᵢ ↦ σᵢ⁻¹, q ↦ q⁻¹ is Kazhdan–Lusztig 1979. The Lean group-level statement (inversion is an anti-homomorphism) is trivial; the "unifies" part is interpretation. | Table only |
| conj:gb-depth-period-correspondence | VACUOUS-LEAN | Opaque types. | Table only |
| conj:geom-yekutieli-alignment | UNFORMALIZED | No precise statement. | Table only |
| conj:gs-archimedean-agreement-residue | EMPIRICAL-IN-STATEMENT | A class with a free ε. | Table only |
| conj:gs-archimedean-agreement-trace | EMPIRICAL-IN-STATEMENT | A class with a free ε. | Table only |
| conj:gs-graded-markov-trace-existence | UNFORMALIZED | "Confinement level" is not defined. | Table only |
| conj:gs-residue-at-root-existence | UNFORMALIZED | The projection exists; the rest is not formalized. | Table only |
| conj:gs-spectral-decomposition-existence | VACUOUS-LEAN | Inhabited at levelBound = 0. | Table only |
| conj:gs-spectral-sum-finite | VACUOUS-LEAN | A tautology over `Fin`. | Table only |
| conj:hecke-mass-trace | VACUOUS-LEAN | Context class with free fields. | Table only |
| conj:hecke-monodromy-step-two | UNFORMALIZED | q = 1 is proved; the deformation is open and not stated in Lean. | Table only |
| conj:hoefsmit-scattering-pipeline | VACUOUS-LEAN | The hypotheses in `BraidKnotOctonion/ConditionalClasses` are trivially true, and the theorem is full − trunc = tail. | Table only |
| conj:hook-weight-derivation | NOT-A-CONJECTURE | β₄ is a definition (β₄(q₀) ≈ −0.0830). Already carries a status note. | Table only |
| conj:hyperbolic-volume-transcendence | FALSE | The mathematics is a known open conjecture, but the Lean carrier was false (rational literals). | Refuted in Lean; symbolic Prop added; ref repointed |

The Lean carriers `SingleVolumeIrrational` and `BorelZagierQOU` belong to
conj:single-volume-irrationality and conj:borel-zagier-qou-volumes, which are
outside this chunk. Both carriers are refuted here too.

## Literature

- Jones, *Hecke algebra representations of braid groups and link
  polynomials*, Ann. Math. 126 (1987).
- Geck–Pfeiffer, *Characters of finite Coxeter groups and Iwahori–Hecke
  algebras* (2000).
- Kazhdan–Lusztig, Invent. Math. 53 (1979).
- Zagier, *Polylogarithms, Dedekind zeta functions and the algebraic
  K-theory of fields* (1991).
- Thurston's notes, and Adams 1985, for the volumes.
