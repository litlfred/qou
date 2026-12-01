# τ lepton (m_τ/m_e): the tie-breaker and the Koide bridge (F3e, 2026-12-01)

Front F3e (epic `qou-mfx2`). Owner (2026-12-01, ~08:53Z), via the lead: *"Assign siblings"*, for the open
dashboard rows; F3e is the τ row. Pre-registered with the lead before any change. **No content, scorecard or
ACCURACY change is made by this note**; it records what the corpus already decides and what it does not.

## The row

`ACCURACY.md` Table 3.1a: m_τ/m_e = `3477.442306`, `+61.06 ppm` / `+0.92σ` (CODATA 2022), `+22.16 ppm` / `+0.44σ`
(PDG 2024). Status **Conditional**. The status text names two dependencies and one gap:

1. `KoideTopologicalProtectionHypothesis` (`< 1σ`);
2. the muon-ratio relation m_μ/m_e = Vol(4₁)/ℏ_q² (ruled a calibration), which feeds the scored resolvent `R2a`;
3. "no record says why `R2a` is scored over the measured-m_μ resolvent `R1`".

The value is the classical Koide resolvent (Q = 2/3) welded to (m_e, m_μ). The two resolvents differ only in the
m_μ input (witness `gap2b-mtau-s3-circulant-koide-probe.witness.json`): `R1` (measured CODATA m_μ) gives
`3477.441636` (`+60.86 ppm`); `R2a` (m_μ^QOU from the proton-pinned q₀) gives `3477.442306` (`+61.06 ppm`). They
are 0.19 ppm apart; the `+61 ppm` is the Koide relation's own residual, not the muon relation's.

## 1. The tie-breaker is decided by an existing ruling (corpus-derived)

`skills/local/precision-goals.md` §"q₀ anchor convention" records the owner's proton-default directive
(2026-08-07; reaffirmed 2026-08-15: *"we want proton unless for an explicit reason (like comparison on proton vs
muon results). otherwise pin proton"*; sharpened 2026-08-30: *"it should be proton unless it is an explicit
comparison / discussion on CAL 123 math ideal or so."*). Exactly two exceptions exist: (E1) an explicit
proton-vs-muon comparison, (E2) the ideal CAL-1/2/3 mathematical layer.

The τ row evaluates an observable. It is neither E1 nor E2. So q₀ is proton-pinned and m_μ is the model's
prediction m_e·Vol(4₁)/ℏ_{q₀}², which is `R2a`. Feeding the measured m_μ (`R1`) would add a second anchor in the
evaluation layer, which the directive excludes. **The record the row says is missing exists: it is this ruling.**
The muon-ratio relation is the CAL-2 proxy itself (an admissible calibration), so it does not by itself keep the
row Conditional.

Proposed fix (corpus-derived, not yet applied): in `scripts/generate-accuracy-scorecard.py`, replace "no record
says why `R2a` is scored over … `R1`" with a citation of the proton-default directive (E1/E2 test), then
regenerate `ACCURACY.md`.

## 2. The remaining condition is a selection premise, not a missing small proof

`KoideTopologicalProtectionHypothesis` was narrowed (bean `qou-kptp`, PR #10054;
`docs/audits/2026-11-28-koide-topological-protection-and-whitehead-bridge.md`) to the zero-instance class
`UntwistedYukawaProjectorBridge` (`QOU/StandardModel/KoideIdempotentRankProtectionAndWhiteheadBridge.lean`):
the lepton root-mass vector's S₃-singlet and S₃-doublet norms are weighted by the **untwisted** projector traces
Tr(Π_sym) = Tr(Π_mixed) = 4 D₃(q) on V₁^⊗3 (ranks; equal for all q), rather than the **K^⊗3-twisted Markov**
traces (quantum dimensions; Q(q₀) = 0.65953808, excluded at −1402.6σ, `KoideFiniteQSectorDriftExclusion.lean`).
Given the bridge, Q = 2/3 at every q is proved (`untwisted_projector_rank_forces_koide_all_q`).

Checked, as pre-registered, whether the corpus already forces the untwisted weights:

| Candidate reason | Verdict |
|---|---|
| A paper definition fixes the generation measure as a trace on a multiplicity space | **Not stated.** The paper uses Koide in ten blocks: the conditional Q = 2/3 singlet–doublet equipartition resolvent for m_τ, in `conj:lepton-mass-tower-canonical`, `prose:sm-params-lepton-masses`, `rem:m-tau-knot-prediction`, the terminal-resolution table (`observations/terminal-resolution-cz`), `predicted-spectra/topology-geometry-boundary`, the intro key results, `intro-sm-26-parameters` and three tables. None of them states which trace (untwisted rank or K^⊗3-twisted Markov) weights the generation norms, so the bridge is not fixed by a definition. (Corrected 2026-12-01: an earlier draft said no block defines Koide at all; that search covered only the `.ts` files.) |
| Rank protection (the trace of an idempotent is its rank, constant in q) | Proved, but it explains why Q is q-independent *given* the untwisted trace; it does not select that trace. |
| Positivity / faithfulness | Does not select: the convention-D Markov trace is also positive and faithful at real q > 0 (Wenzl), so both candidates qualify. |
| The closed-link mass identity (def:mass-identity uses the Markov trace) | Points the other way: closed-link observables carry the twisted trace, which is the falsified alternative. |

So **no small derivation discharges the bridge from the existing definitions.** It needs a new premise: that the
generation norm lives on the open-strand Hilbert space, whose trace is the ordinary one. One caution on status:
the untwisted trace was isolated after the twisted one failed against measurement. Adopting it by ruling is an
owner choice, and whether that row then reads Derived (a defining premise) or Selected (a choice made against
the measurement) is itself the owner's call under `glossary-estimate-status`.

## 3. Reduction of the bridge to one premise (Lean, 2026-12-01)

Owner: *"can we prove open strand hilbeert trace?"* `QOU/StandardModel/OpenStrandTraceUniqueness.lean` (sorry-free,
standard axioms) proves that a trace on a full matrix algebra is unique up to scale (`tracial_eq_smul_trace`). It
also proves that the Markov functional trace(K₈(q)·) is tracial on End(V₁^⊗3) only when q⁶ = 1 and q² = 1
(`pivotalK_tracial_forces`). Finally, every tracial weight balances Π_sym and Π_mixed at every q
(`tracial_weight_balance`), which is the bridge's assumption. The bridge therefore reduces to one premise: **the
generation weight is tracial on all open-strand operators**, not only on the braid centraliser. Owner card
(2026-12-01): *"Record reduction, stay Conditional"*. The row stays Conditional on that premise.

## Outcome

- Tie-breaker: **decided by ruling** (corpus-derived); text fix proposed, not applied.
- Conditional → Derived: **not achievable by a small derivation**; the row stays Conditional on
  `UntwistedYukawaProjectorBridge` unless the owner rules a premise.
- Bridge reduced (Lean) to the traciality premise; recorded, row stays Conditional (owner).
- Value: unchanged (no fitting).
