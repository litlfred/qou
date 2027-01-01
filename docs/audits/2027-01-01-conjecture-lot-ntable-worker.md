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

One defect in the Lean, now proved in the block's own file
(`AveragingResonanceRule.wrap_nine`, `kRes_nine_ne_four`; compiled standalone): the class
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

## 3. The other six

| label | verdict | reason | missing step or next action |
|---|---|---|---|
| q-plancherel-asymptotic-skeleton | P (convergence) + D/R (identification) | see §3.1 | owner's card on the wording; literature check of the identification |
| composite-crossing-parity | D + S | the displayed decomposition is quantum Schur–Weyl duality (already noted by the 2026-11-28 conjecture audit, chunk C, citing Jimbo 1986); "simultaneously determines…" is a reading; the Lean proves an unrelated parity fact (`crossing_parity_eq_Z`) used by `rem:crossing-parity-test` | split; see §3.2 |
| shell-space-is-self-square | S | `qCG_self_square` is proved for every n; "the orbital space of shell n is V⊗V" is an identification, not a statement with a proof obligation | see §3.2 |
| confinement-phase-boundaries | B | items 1 and 3 partly proved in `prop:confinement-phase-boundaries-semialgebraic` | non-degeneracy at the aether parameters |
| bring-equivariant-braid-labellings | B | (a) from cited braid-group theorems, induction not formalised; (b) open for 10 ≤ n ≤ 29 | write out the induction |
| palindromicity-orbital-type | B | Lean class has a free histogram field and the conclusion as a field | define the histogram in Lean, then a finite check |

### 3.1 `conj:q-plancherel-asymptotic-skeleton`, clause 3

Clause 3 has two halves.

*Convergence.* As written the space K_q and the maps ι_n are free, so a
one-point space satisfies it. With the natural choice it is a corollary of a
result the paper already proves. Take K the non-increasing sequences in
[0,1] with the product topology and ι_n(λ) = (λ_i / n). For real q with
0 < q < 1, `thm:q-plancherel-row-law` gives, for every N,
E Σ_{i ≤ N} (λ_i/n − (1−q)q^{i−1})² ≤ 4q / ((1−q²) n).
The right side does not depend on N, so letting N → ∞ gives
E ‖ι_n(λ) − α(q)‖² ≤ 4q / ((1−q²) n) in the ℓ² norm, with
α(q) = ((1−q)q^{i−1})_i. Hence ι_n(λ) → α(q) in mean square in ℓ², every
coordinate converges in probability, and the pushforwards converge weakly to
the point mass at α(q) (K is closed in [0,1]^ℕ, so compact and metrizable).
The rate is the ℓ² bound; the product topology carries none.

For q > 1 the statement is about the column map ι′_n(λ) = (λ′_j / n): its
pushforwards converge to the point mass at α(1/q). Under the row map the
limit for q > 1 is the point mass at 0. A corollary must therefore name the
map for each range of q, or use Thoma coordinates: (α(q); 0) for q < 1 and
(0; α(1/q)) for q > 1. The case q = 1 is excluded (the bound is infinite
there); it is clause 1.

Review: an independent agent rederived the bound, checked it by exact
rational computation for q = 0.1, 0.5, 0.9 and n ≤ 24, and passed the
argument; the three corrections it asked for (the column map for q > 1, the
ℓ² form of the rate, the excluded q = 1) are in the text above. Weak
convergence is not formalised in Lean; the inequality it rests on is
(`mean_sq_rows_le`). That a one-point space satisfies the clause as written
is proved in `QOU/Transcendental/OnePointLimitSpace.lean`.

*Identification.* "μ_∞ is identified with a measure on π_GNS(H_∞(q))" is not
a defined statement. The defined statement nearest to it is that α(q) is the
Thoma parameter of the character of the infinite symmetric group attached to
the Markov trace on H_∞(q). A web search on 2027-01-01 gave a lead and no more: the abstract of
P.-L. Méliot, arXiv:1105.0091 (characters of the infinite symmetric group and
of the infinite Hecke algebra), says it treats the measures attached to every
point of the Thoma simplex, reproves the Kerov–Vershik law of large numbers
and covers the Hecke-algebra traces. Neither that paper nor Kerov–Vershik has
been read for this lot; the statement must be located in one of them, with
theorem number, before it is cited.

Proposed change (needs the owner's card):
* before — clause 3 conjectural, "isolating two open problems";
* after — clause 3 split: a corollary (kind corollary of the row law) stating
  the weak convergence to the point mass at α(q) with the rate above; and a
  remark stating the Thoma-parameter reading, as a citation if the literature
  check confirms it, otherwise as an open question. The conjecture block then
  has no conjectural clause left and would become a theorem-with-citations
  or be retired in favour of the corollary.

### 3.2 The two S items

`conj:shell-space-is-self-square` — before: conjecture "the orbital state
space of shell n is V_{j_n} ⊗ V_{j_n}". After: the block becomes a definition
or identification ("the orbital object of shell n is taken to be
V_{j_n} ⊗ V_{j_n}"), and the consequences stay where they already are, in
`prop:shell-capacity-self-square`. Nothing new to prove.

`conj:composite-crossing-parity` — before: as on main. After: (i) a cited
statement of quantum Schur–Weyl duality for the displayed decomposition;
(ii) the parity proposition n_K(A(Z,N)) ≡ Z (mod 2), which the Lean proves,
under a label and title that say so; (iii) the sentence about nuclear shell
structure and phase behaviour as a remark marked as a reading. The title
"Sublimation from shell-filling representation theory" matches none of the
three.

## 4. Literature

Only the parity statement of §2.1 is new text here, and it is the standard
decomposition of a group with an involution into fixed and negated elements
away from the prime two; no source is needed and none was searched. No
literature search was made for the six conjectures of §3. For §3.1 the two
sources named there are recalled, not consulted; that check is owed before
the wording changes.
