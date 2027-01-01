---
# qou-cjl3
$schema: bean/1.0.0
title: 'Conjecture backlog: lot of the N-table worker (ten conjectures) — triage and P/R work'
status: in-progress
type: task
priority: normal
created_at: 2027-01-01T03:32:50Z
updated_at: 2027-01-01T03:32:50Z

---

Claimed 2027-01-01T03:32:50Z by the N-table worker (https://claude.ai/code/session_01EucfRqfVRenZDWsqBJLfS1), swarm manager #2, on the owner's words of 2027-01-01 (relayed): "then drain math conjecture backlog".
Lot: conj:bar-parity-split, conj:averaging-resonance-rule, conj:joint-tower-sdp-confinement, conj:confinement-phase-boundaries, conj:q-plancherel-asymptotic-skeleton, conj:bring-equivariant-braid-labellings, conj:composite-crossing-parity, conj:palindromicity-orbital-type, conj:shell-space-is-self-square, conj:tilting-module-rigidity.

## Triage, first pass (blocks and co-located Lean read on main; beans of each conjecture NOT yet read; no Lean compiled)
| label | verdict | reason | next step |
|---|---|---|---|
| bar-parity-split | R | existential over an unspecified F and unspecified readouts; the block itself shows the identity-readout case needs a bar-odd Q_β functional and none on record is | state the two true statements as a proposition; card for the kind |
| averaging-resonance-rule | R | "resonant" is undefined; k_res is a definition with three decided instances; the two structural claims have no formal meaning | card: definition + remark |
| joint-tower-sdp-confinement | R | states an optimisation problem, not a claim; Lean is record types | card: definition of the programme |
| confinement-phase-boundaries | B | items 1 and 3 partly proved elsewhere; missing: strict complementarity / non-degeneracy at the aether parameter, and that feasibility is lost exactly on minor zero sets | none cheap |
| q-plancherel-asymptotic-skeleton | R + B | as stated it is satisfied by a one-point space K_q; clauses 1, 2 are published/proved; the intended clause 3 is an open research problem with its missing step already named | card: restate clause 3 with a fixed space |
| bring-equivariant-braid-labellings | B | (a) argued from cited braid-group theorems, induction not written out or formalised; (b) is an open question | check the induction; not cheap |
| composite-crossing-parity | S | the statement is a reading ("simultaneously determines…"); label, title and Lean disagree (Lean proves a parity fact about a crossing count) | card: split |
| palindromicity-orbital-type | B | Lean class has a free  field, so instances are vacuous; the NF histogram is not defined in Lean; finite range once it is | define the histogram, then decide |
| shell-space-is-self-square | S | the q-Clebsch–Gordan identity is proved for all n; "the orbital space is V⊗V" is an identification | card: identification |
| tilting-module-rigidity | R | "uniquely determined by", "generated exclusively by words" are undefined; Lean fields are bare Props | card: remark or bin |
This bean stays open while any conjecture of the lot is open.
