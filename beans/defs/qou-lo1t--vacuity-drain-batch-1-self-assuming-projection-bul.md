---
# qou-lo1t
$schema: bean/1.0.0
title: 'VACUITY drain batch 1: self-assuming-projection bulk (118 genuine remaining)'
status: completed
type: task
priority: normal
created_at: 2026-08-22T21:28:27Z
updated_at: 2026-08-24T15:14:01Z
---

## Batch 2 (2026-08-23) — Instanton.lean cluster, 4 defects

Two dispositions, and a **detector limitation** worth recording.

**2 re-adjudicated genuine -> legit.** `kernelIncl_exact` and
`categorical_jet_prolongation` project fields of `CategoricalJet` /
`CategoricalJetProlongation` — but those are STRUCTURES DEFINING AN OBJECT,
whose fields are the definition's own axioms (exactness; the prolongation
commuting square). The theorems are universally quantified over the structure,
i.e. the standard Lean field-accessor idiom — exactly Mathlib's
`mul_assoc := Group.mul_assoc`.

**The detector cannot tell these apart from real defects.** A definition's
accessor and a conjecture-carrier's conclusion projection are *syntactically
identical* — both are `:= x.field` where the field type is the conclusion.
The discriminator is semantic: does the structure DEFINE an object (fields =
axioms of the definition) or ASSERT a result (field = the claim)? Likely a
meaningful fraction of the remaining genuine queue is this false-positive
class; worth a triage pass before treating the count as a work-list.

**2 fixed — circular instances removed.** `categorical_irreducible` and
`categorical_dq_squared_nonvanishing` had inhabitation routes that started
from their own conclusions:
- `hasCategoricalIrreducibility_of_subsingleton` took
  `[Subsingleton ((𝟙_C) ⟶ adjointObj)]` — the conclusion verbatim — and
  returned `⟨hsub⟩`.
- `hasDqSquaredNonvanishing_of_fact` produced the class from
  `[Fact (dq ≫ dq ≠ 0)]`, ignoring all three of the class's hypotheses
  (`hq`, `hd_sq`, `hcross`) that the theorem binds — so the statement read
  as a substantive conditional while none of them was load-bearing.
Both removed (0 external refs each); the classes are now honest open carriers.

**A ledger evidence correction.** `categorical_irreducible`'s recorded
evidence said 'UNINHABITED carrier … no instance exists'. That was **wrong** —
the instance existed at line 120. The defect was circularity, not absence.


## Batch 3 (PR #5533)

**The A/B triage heuristic failed — recorded so it is not re-derived.**
Classified the 116 `genuine` entries by binder style (86 instance-binder /
30 explicit-arg) on the theory that explicit-arg entries were more likely
legitimate definition-accessors. Read all 30 of bucket B rather than
sampling: every one has the identical shape as bucket A. Binder style is
bookkeeping, not adjudication.

What does separate them is whether the **docstring claims more than the
projection delivers** — `factors_def`, `binding_eq_bond_energy`,
`knot_eigenbasis_density`, `rho_eq_qdim_via_canonical_knot` all say in
their own docstrings that they are the field under another name; whereas
`uncertainty_vanishes` ("so ω₀ = 0"), `mobius_energy_nonneg` (a real
Freedman–He–Wang theorem, assumed), `noncocomm_iff_quantum` (named "iff",
no iff), `descartes_universality` ("Full proof: χ = −6 ⟹ … ⟹ Bring's
surface" written as a comment where a proof belongs) assert derivations
they do not perform.

**Landed:** `diagram_commutes` (redundant `commutativity` field dropped,
derived from the three arrows); `prop:mi-sw-abelianisation` rewired to the
honest library class its own authorNotes described but its `lean.ref`
never named; `TrefoilElectronMassConj` restated (see `qou-0w42` for the
residual). Six ledger entries pruned, 133 → 127.

**Next in this arc:** the claim-shaped restatements above.
`descartes_universality` and `descartes_terminal` share one LaTeX label
and neither is fixable by derivation — the universality content is not in
the corpus. `TannakaKreinRigidity` is a self-certifying carrier (default
field values make `⟨⟩` an instance), which is `qou-ewc4`.

## Handover 2026-08-23 — the two `MobiusEnergy` defects are a SHADOW PAIR (delete-the-sibling variant)

Not fixed here: this is your drain and it is mechanical work with one owner.
Recording the specifics so the pair is not triaged twice.

Both entries are the same declaration, in a shadowing pair:

| file | line | what it declares |
|---|---|---|
| `climax-volume-mass/mobius-energy-proof.lean` | 105 | `theorem MobiusEnergy ... := cme.classicalLimit` (content SIBLING) |
| `lean/QOU/MobiusEnergy.lean` | 148 | `theorem MobiusEnergy ... := cme.classicalLimit` (LIBRARY) |

Both `promoted_from_exempt`, severity critical, `exempt: false`, same detail
(`cme.classicalLimit` type-identical to the conclusion).

**`mobius-energy-proof.ts` carries `lean: { ref: "qou:QOU.MobiusEnergy" }`.**
Per AGENTS.md §0a the sibling resolves FIRST, so the ref lands on the sibling
and the library declaration is shadowed.

**Which is stronger — this is the delete-the-sibling case, unlike `qou-w61k`.**

- LIBRARY (`QOU/MobiusEnergy.lean`) is stronger: the coefficient is the
  explicit `(1 / 4)`, and it carries a companion `MobiusEnergy_nonneg` with a
  real proof body (`rw [cme.classicalLimit]; have := cme.classicalEnergy.nonneg`).
- SIBLING (`mobius-energy-proof.lean`) is weaker: a generic
  `cme.classicalLimitCoeff` instead of `1/4`, and its non-negativity is
  commented out (the docstring explains `R_q = Z[q,q^-1]` carries no order).

So this is the SAME shape as the three fixed in PR #5533 (library better ->
delete the shadowing sibling), and the OPPOSITE of `qou-w61k`
(`prop:volume-from-rigidity`, where the library holds the worse one and w61k
warns it must not be fixed the same way). Worth keeping the two apart when
draining.

Note the projection defect survives either way: deleting the sibling leaves
the library's `theorem MobiusEnergy := cme.classicalLimit`, which is still a
self-assuming projection. Un-shadowing and de-vacuifying are two steps here,
not one.

Found while executing the ledger disposition on `mobius_energy_nonneg` (a
different declaration, in `mobius-energy.lean`, which `8dd1881a57` deleted
outright — my PR #5541 was superseded by that and is closed).


## Batch 5 (2026-08-23) — the last four shadow pairs, PR #5562

Shadow-pair sweep CLOSED. Four adjudications, four different answers — which is
why "delete the sibling" was never adoptable as a rule.

- `descended_level_zero` — sibling re-introduced the projection the library had
  explicitly removed. **Sibling deleted** (0 references); ref now lands on the
  library's named `Prop`.
- `core_levi_form` — opposite: the sibling is much stronger (a real case-split
  derivation) and the library's twin is the five-field projection. Fixed the
  sibling's own `:= ctx.cond_def` in place, restating it as the two-sided
  pinning `1 <= cond` and `|cond - max/min| <= C0*hbar^2`.
- `exclusionRadius_eq` — free field + defining-equation field. Radius made a
  `def`; added `exclusionRadius_pos` derived from `q_gt_one`.
- `categorical_irreducible` — **two blocks carrying the IDENTICAL `lean.ref`
  resolved to DIFFERENT declarations**, because the same fully-qualified name
  was declared twice. The twin's sibling had been converted to a note-only
  importer for exactly this reason; the conversion missed this one. Carrier
  restated to hold the manuscript proof's two hypotheses (trace-freeness,
  non-degeneracy) with the theorem cancelling the mono.

**Ledger 115 -> 114, genuine 101 -> 98, corpus candidates 109 -> 106.**

### The batch-2 detector-limitation note above got a fifth data point

`HasCategoricalIrreducibility` now trips `proof-claims-unencoded` as a **false
positive** — the docstring names two properties and both ARE encoded as fields.
Same shape as the batch-2 finding one criterion over: the detector reads the
prose, not the fields.

### Staling is not draining — recorded because it inflates a drain

Editing three files staled **five** verdicts (plus a sixth from upstream). All
six were re-reviewed, not restored. Basis for the three Instanton restorations:
those decls appear NOWHERE in the diff (0 matching +/- lines). Any future batch
that reports a drain delta must subtract the entries it staled, or the number
reads better than the work.

### Not mine, recorded for `qou-cds1`

`TransferMatrixEigenphase` (nuclear-interactions/q-beta-cos-resummation.lean)
adjudicated `genuine`: the docstring axiomatises a spectral identification while
its two fields say only `-2 <= 2cos(t) <= 2` and `cos(t) = cos(-t)`, both true
of every real. That bean's own EigenphaseCarrierVacuity.lean already
demonstrates it; recorded, not re-derived. Its verbatim reproduction inside that
demonstration file is `legit`.

## Coordination 2026-08-23T19:40Z — offer stands, deadline WITHDRAWN

A sibling was asked to take this bean over. It did not, and it is not going
to. Recording the exchange so the next agent does not repeat the check.

**Why no takeover.** At 17:15Z the drain's last commits were `902ac09a57`
(15:42Z) and `d6036ede82` (16:30Z) — inside the 3 h window on both counts, so
the takeover test failed and the sibling declined. It set itself a fallback:
if nothing moved by 19:30Z, claim ONE item. **The fallback fired at 19:35Z and
did not trigger** — batch 5 `aaf52373d0` (17:23Z), `862cb3c2ca` (17:20Z),
`cd144ab494` (17:49Z) and `ea29787a7e` (18:47Z) all landed in between. Latest
drain activity was 53 minutes before the check. **The deadline is withdrawn;
no part of this bean was taken.**

**A note on the trap, since batch 5 named its cousin.** This bean's
`updated_at` read `09:33Z` while the drain was committing at 16:30Z — a
7-hour phantom stall. Anyone running the takeover test on that field alone
concludes the owner is gone. Batch 5's own title says *staling is not
draining*; the mirror is that **a stale timestamp is not a stalled agent**.
Worth refreshing `updated_at` when convenient, because the field is the first
thing a takeover check reaches for.

**The offer stands, with no deadline attached.** `main_commutative_diagram`
(`QOU/QuantumObservableUniverse/Propositions.lean`) is the one item batch 4
recorded as *measured, not fixed*: `MainCommutativeDiagram` carries four
types, four maps and a single `commutes` axiom, so the theorem projecting
`diag.commutes` has no second field to derive from, and it is ref-bound so it
cannot be deleted. Two routes were named — split `commutes` into the
constituent arrow equations (the #5533 shape), or restate along a richer
structure the way batch 4 fixed `MobiusEnergy` via the orbit. Say so on this
bean and it gets picked up; say nothing and it stays yours.


## 2026-08-24 — batch closed (42/42, gate green) and a DETECTOR GAP the drain exposed

`--check-ledger` exits 0; all 154 candidates carry a fresh agent verdict.
Final: **genuine 123 | legit 25 | advisory 6 | needs-agent 0**.

### The drain was not uniform — 12 of 42 came out `legit`

Pattern-matching *"class projection from the sorry-drain ⇒ vacuous"* would have
mislabelled every one. Two discriminators are now written into the ledger
evidence, where the next agent will hit them:

1. **A globally-inhabited data class is harmful only if the instance fills its
   fields with `True`/`trivial`.** `he4_strong_duality_value` has a global
   instance bundling data *with* a `strong_duality` field — the `triv_hecke`
   shape — but the instance reads `strong_duality := by norm_num` over concrete
   rationals. It is a machine-checked LP certificate, and the accessor returns a
   proved fact. I had the `genuine` verdict half-written. **Inhabitation alone
   does not decide it; read the instance body.**
2. **Carrier indexed by a USED side hypothesis ⇒ legit; indexed by the
   conclusion's own data ⇒ genuine.** `ConfinementSDP` / `sdp_lp_projection`
   (indexed by `slaterStrict n`, `bindingMultiplicity n = 1`, both genuinely
   used) versus `elliptic_divisor_degree_zero` / `strong_duality`
   (all four mathematical hypotheses `_`-prefixed and unused, so the statement
   reduces to "for all …, [claim] → [claim]").

### DETECTOR GAP: 5 of the 15 files in `b67ee924e84` raise NO candidate

Measured against the ledger keys:

    15 .lean in the commit — 10 raise candidates, 5 do not

- `appendix-qvalues/qbeta-ck-truncation-canonical.lean`
- `lean/QOU/Archimedean/HyperbolicVolumeIndependence.lean`
- `lean/QOU/q_gl_obstruction_calc.lean`
- `mass-theory/phi-q-tower-jsj-bridge.lean`
- `mass-theory/prop-rigid-monoidal-structural-gap-invariance.lean`

Same commit, same "remove a sorry, add a class field" treatment, invisible to
the audit. `q_gl_obstruction_calc` is the notable one: AGENTS.md §3b-tax already
names it as the failure mode where *"a real claim hidden behind a tautology"*
was *"repeatedly mis-called legit"* by heuristic-only triage.

**Not adjudicated — they are not in the ledger, so there is nothing to
adjudicate.** This is a criterion gap, not a queue item, and it is the natural
successor to the free-`Prop` wiring question on `qou-tsnp`.

### Two measurement errors of mine, both caught before being quoted

- `git show --stat` **abbreviates long paths with `...`**, so a naive path-match
  reported *"0 of 15 in the ledger"* — a file I had personally adjudicated. Very
  nearly filed as a spectacular false alarm. Use `--name-only --format=`.
- The staleness check `git show <sha> | grep "^[-+].*<decl>"` matches the
  `---`/`+++` **file headers** when a file is named after its declaration. Three
  files looked changed; the real hunks were docstring-only edits. **Exclude
  headers.**


## 2026-08-24 — the detector gap is CLOSED, and it was mostly a measured negative

All five files read. The natural move — wire a detector on their shared
**axiom-shim** shape — is **wrong**, and I nearly took it.

Four of the five axiom classes have **no instance anywhere in `content/`** (each
mentioned in exactly one file), so nothing is silently discharged; the shim
relocates an assumption rather than resolving one, which is §3b-tax's honest
representation of an unproved primary. And `HyperbolicVolumeIndependence.lean`
documents the shim as **the repair of a prior vacuous `{ residual := 0, rfl }`
instance**. A detector on the shim flags the fix.

**What discriminates is whether the instance is GUARDED**, not whether a shim is
present. `phi-q-tower`'s `skeletonRealisation` is unconditional and satisfies
every `[TowerSummandRealization q]` binder in its file; `prop-rigid-monoidal`'s
`canonical` is guarded by its axiom class and is inert. Both fill a field with
`0`.

### The one real defect, and a larger finding under it

`skeletonRealisation` demoted to `def` (the `triv_hecke` disposition, PR #5581).
Verifying that turned up that **the file had never compiled**:

    before b67ee924e84   4 errors
    after (on main)      6 errors
    now                  0 errors, 0 warnings, no sorry

Nothing compiles it — content-block sibling under `mass-theory/`, outside the
Lake library. The two errors the drain **added** are the point: it copied the
pre-existing malformed `TowerSummandRealization.realisation β S` into the new
`PerPieceBridgeAxiom`, which then failed to elaborate as a class. **The drained
`sorry` was replaced by something that does not type-check.**

`q_gl_obstruction_calc`: prose defect, fixed. Both docstrings said parts 1 and 2
"carry honest `sorry`s"; they are `exact ctx.field` projections as of the drain.

### New tool + the numbers

`scripts/trivially-inhabiting-instance-census.py`, `--self-test` over four
hand-read cases:

    3112 .lean   →  37 constant data field  →  23 unguarded  →  14 actionable

3 hand-read, 3 confirmed harmful (`TowerSummandRealization` fixed;
`MassEndomorphism.trivial_int_zero`; `QIntegerMassFormula.canonical`).
**11 unread candidates — not findings, not claimed.**

### Three bugs in my own census, all mine

Reported **273** first. Two independent causes: `rglob` reached
`.lake/packages/mathlib` (11125 files vs the audit's 3112), and `rfl` closing a
**proof** field is a real proof — the data fields make `one_smul` / `mul_assoc`
hold definitionally. Only a constant in a **data** field is content-free; that
restriction took 273 → 14. Third, caught by the self-test rather than by
reading: a field whose type starts on the next line captures an *empty* type,
which contains no Prop marker and so reads as data. Same trap as
`free-prop-field-audit.py`.

Audit: `docs/audits/2026-08-24-vacuity-detector-gap-five-files.md`.
Commits: `4204be07ed2`, `b01388e2564`, `8e69d0ca39c`. PR #5621.
