# Conjecture backlog — lot of the N-table worker: verdicts and evidence

Date 2027-01-01. Bean `qou-cjl3` (parent `qou-cj90`). Owner's words (relayed
by the swarm manager): "then drain math conjecture backlog".

This note changes no content block. Every "after" below is a proposal for the
owner's card; nothing is changed until it is relayed.

Verdict letters: P provable now, R false or not well posed, D already proved
or published, S mathematics mixed with a physical reading, B blocked,
X external conjecture.

## 1. What was checked and what was not

Read on main: the statement `.md` and the co-located Lean of all ten blocks.
Compiled: only the new file of §2.1 (Lean v4.35.0, lean-direct, exit 0).
Not done: the tracking beans of the individual conjectures were not read; the
co-located Lean of the ten blocks was read, not compiled; no literature
search beyond §4.

## 2. The four R verdicts

### 2.1 `conj:bar-parity-split` — not well posed

The statement asks for "a fibre element F … such that the binding trace is
read off the bar-even part of F and the Q_β residue is read off its bar-odd
part", without fixing the readout maps.

* With unconstrained readouts the claim holds for every F and every pair of
  targets: `parity_split_arbitrary_readout`. So it says nothing.
* With both readouts the identity, F exists if and only if the first target
  is bar-even and the second is bar-odd: `parity_split_identity_readout_iff`
  (un-normalised parts, no division by two, no 2-torsion assumed). This is the
  strongest true statement, and the block's own text already records that no
  Q_β functional on record is bar-odd, so the hypothesis fails on the record.

Lean: `folio/quantum-observable-universe/lean/QOU/Foundations/BarParitySplitIdentityReadout.lean`.
Axioms: `propext`, `Classical.choice`, `Quot.sound` for the first; none for the
second.

Proposed change (needs the owner's card):
* before — kind conjecture, statement as above;
* after — kind proposition: "Let σ be an additive involution of an abelian
  group with no element of order two. There is an F with F + σF = 2a and
  F − σF = 2b if and only if σa = a and σb = −b." followed by a remark: "No
  Q_β trace functional on record is bar-odd; each carries the factor
  h = q − q⁻¹. A split of the binding trace and the Q_β residue as the two
  parities of one element therefore needs readout maps other than the
  identity, and none has been specified."

### 2.2 `conj:averaging-resonance-rule` — not well posed

The block says itself that "resonant" is not defined and that its two
structural claims are heuristics. What is left is a definition,
k_res = ⌊n/2⌋ + wrap, and three evaluated cases.

One defect in the Lean, found by reading (not compiled): the class
`AveragingResonanceRule` indexes the wrap indicator by n alone and requires
`kRes 9 = 5`. The text says the proton and tritium both have n = 9 with wrap
1 and 0. Every instance of the class therefore has wrap 9 = 1, and the
tritium value 4 cannot be represented. No file outside the block uses the
class.

Proposed change (needs the owner's card):
* before — kind conjecture;
* after — kind definition (the averaging rung, with the wrap indicator a
  property of the braid), the two heuristics moved to a remark marked as
  unproved; the class in the Lean retired to fsh-guts, the function `kRes`
  and its three evaluations kept.

### 2.3 `conj:tilting-module-rigidity` — not well posed

"Uniquely determined by the tilting modules", "act as invariant tensor
structures" and "generated exclusively by words in q and q⁻¹" have no
definition in the paper. In the Lean, `RestrictsKernel` and `GeneratesWords`
are free `Prop` fields of the class, and the implication between them is
another field, so an instance with `GeneratesWords := True` satisfies it:
the lemma carries no information. Nothing outside the block uses it.

Proposed change (needs the owner's card), two options:
1. (recommended) kind remark, text "It is not known whether the extreme
   points of the collapsed spectrahedron are determined by the
   representation theory of the Cemetery group.", Lean retired to fsh-guts;
2. retire the block to fsh-guts.

### 2.4 `conj:joint-tower-sdp-confinement` — not a proposition

The block states an optimisation problem ("find … such that …"). It asserts
nothing, so it has no truth value. Its Lean holds the input data only; the
block's notes already say feasibility is not formalised (bean `qou-w8cg`).

Proposed change (needs the owner's card):
* before — kind conjecture;
* after — kind definition ("the joint mass-tower confinement programme"),
  same display. A conjecture, if wanted, would be the separate sentence "the
  programme is feasible for the atoms of the tower", which is open.

## 3. The other six (first pass; not worked yet)

| label | verdict | reason | missing step or next action |
|---|---|---|---|
| confinement-phase-boundaries | B | items 1 and 3 partly proved in `prop:confinement-phase-boundaries-semialgebraic` | non-degeneracy at the aether parameters |
| q-plancherel-asymptotic-skeleton | R + B | clauses 1–2 published or proved; clause 3 does not fix the limit space (to be checked) | q-deformed Kerov–Vershik convergence |
| bring-equivariant-braid-labellings | B | (a) from cited braid-group theorems, induction not formalised; (b) open for 10 ≤ n ≤ 29 | write out the induction |
| composite-crossing-parity | S | statement is a reading; title, label and Lean disagree | split: the parity fact (Lean has it) and a named identification |
| palindromicity-orbital-type | B | Lean class has a free histogram field and the conclusion as a field | define the histogram in Lean, then a finite check |
| shell-space-is-self-square | S | `qCG_self_square` proved for all n; "orbital space is V⊗V" is an identification | proposition + named identification |

## 4. Literature

Only the parity statement of §2.1 is new text here, and it is the standard
decomposition of a group with an involution into fixed and negated elements
away from the prime two; no source is needed and none was searched. No
literature search was made for the six conjectures of §3; that is owed before
any of them is worked.
