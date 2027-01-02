# A confined body seen from outside: what cancels, and what does not

Bean `qou-vwl3`. A research note. No page of the book, no number and no definition changes.

**Asked by** the owner, 2027-01-02, verbatim: *"what is FSC for?  observables?  so does not seen confined (e.q. quarks) we do not need to / should not go do sub-plank scale/filtration when doin the cap/cup calculations....if we did, like the averging it should all cancel out.  maybe need a theorem.... and this is why the 1/alpha sum is finite?"*

Lean: [`ConfinedFromOutside.lean`](../../folio/quantum-observable-universe/lean/QOU/Electromagnetism/ConfinedFromOutside.lean), in any braided monoidal category, over any commutative ring where numbers are needed.

## Answer

1. **Yes, it all cancels, and it is a theorem.** Let a probe go around a whole confined body, as often as you like, with anything happening inside in between. The diagram is a number that belongs to the inside, times the diagram of the body as one strand. The same number appears without the probe. So the ratio of the two does not see the inside, and nothing below the confinement level has to be calculated.
2. **For charge even less is needed.** If the probe goes around the whole by a number, the inside drops out whether the body is confined or not. Confinement is what makes the probe go around the whole.
3. **It fails for a probe that goes around a part.** Used once, such a probe sees a mean. Used twice, it sees what happened in between.
4. **It is not why the sum for 1/α is finite.** It is why no cut-off on the inside matters. The two sums the book has for 1/α are finite for other reasons (section 4).
5. **What the fine-structure constant is for:** the strength with which bodies of unit charge act on each other, seen from outside. The theorem says that what a charge probe reads depends on a body only through its total charge. It does not give the value, and the step from this reading to the constant is open.
6. **The photon is an operator, of a different kind from a charge.** A charge is one map on every object and commutes with everything. The photon rearranges strands. Between whole bodies the inside drops out as above. Inside one body, or beside it, conjugating by a photon changes nothing that is read from outside (section 5).

## 1. Going around the whole

`M` is the probe, `X` the strands of the body, `T : X → X` any process inside: crossings, caps and cups, a sum of them. `turn` is `M` going once around all of `X`.

| Statement | Lean |
|---|---|
| `turn`, then `T`, is the same as `T`, then `turn` | `turn_passes_inside` |
| the same when the probe is a pair that closes with a cap | `ForceOfAStrand.act_natural` (already there) |
| `T₁`, turn, `T₂`, turn, …, `Tₙ`, turn is `T₁T₂…Tₙ`, then `n` turns | `history_eq` |
| the charge seen by a line commutes with every process, and is a product over the parts | `ChargeLine.charge_natural`, `charge_tensor` (already there) |

*Why:* the probe is a loop around the whole bundle. Whatever the strands do inside the loop can be slid out of it. This needs no choice of basis, order or filtration, and the probe need not be a line.

## 2. A confined body

The body `B` enters its strands by `i : B → X` and leaves by `p : X → B`. *Confined at this level* means: what happens inside comes to a number, `i T₁…Tₙ p = c · 1`. Then, whatever comes before and after,

    (diagram with n turns and the inside)  =  c · (diagram with n turns around the single strand B)
    (the same without the turns)           =  c · (the diagram without turns)

This is `body_from_outside`. For a finite weighted sum over insides, all with the same `n`, both lines carry the same factor `Σ w c` (`sum_over_insides`). When it is a unit, the ratio does not contain it.

**This is the averaging, and it does cancel.** It cancels for every finite set of insides. So there is no cut-off to remove, and a sum over ever finer insides never has to be shown to converge: the ratio is the same at every stage.

**For a charge.** If the probe goes around `X` by the number `a`, then `n` turns give `aⁿ` times the inside (`charge_from_outside`). Neither `B` nor `c` is used. The line `L` of the book is such a probe: it goes around the strands `V` and `W` by numbers. What it reads is the hypercharge. The electric charge also has a weak part, which is not one number on `V`. It is read by the charge symmetry of [#22840](https://github.com/litlfred/qou/pull/22840), which commutes with every process too. So the inside drops out again, and the reading is a number when all states of the body have the same electric charge.

**Hypotheses, openly.**

- The probe goes around all strands of the body, each time.
- The inside comes to a number on `B`. The book does not prove this for a nucleon; on the flavour label alone a nucleon has two inner states ([note](https://github.com/litlfred/qou/pull/22783)). For the charge it is not needed.
- The factor of the inside is a unit, if one wants the ratio.
- No strand that leaves the inside winds around the probe. A loop of charged strands out of the vacuum that encircles the probe is not inside the body.

## 3. Where it fails

- **Two charges in one body.** If the inside gives weight `x` to the charge `a` and `y` to `b`, the weights drop out for all `x` and `y` only if `a = b` (`mixed_charge_iff`). A state mixed from proton and neutron is not one body for the charge. Processes cannot cause this: they commute with the charge.
- **A probe of one part, used once.** It sees the mean of the charge turn over the body. An exchange of two places before or after changes nothing (`part_once`).
- **A probe of one part, used twice.** In the smallest model, two places with the values `g₁`, `g₂`, an exchange in between changes the sum by `(g₁ − g₂)²` (`part_twice`). So the inside is seen, to second order in the difference of the charges. In a proton the quarks have charges 2/3 and −1/3, so they differ.

This is the line between long and short waves. A long wave cannot be put around one quark. A short one can.

## 4. Is this why the sum for 1/α is finite?

No. There are two sums, and each is finite for its own reason.

| Sum | Why it is finite | Does the theorem enter? |
|---|---|---|
| the chosen formula `q[9][10]` of the [two-loop conjecture](../../folio/meqou-empirics/observations/alpha-em-two-loop-bloch-schwinger.md), with its three further terms | `[9]` and `[10]` are finite sums of powers of `q` by definition. The further terms are three in number, as the conjecture states it. Whether more terms would follow is a separate question | no |
| the response of a charged strand, `Σ (n+1) aₙ xⁿ⁺²` ([note of 2026-12-29](2026-12-29-charged-strand-response.md)) | the strand has a rest term `2(q + q⁻¹ − 2)`, which is positive for `q > 1`, so `x < 1/10`. As `q → 1` it grows without bound, like a logarithm | no: these loops are in the vacuum, not inside a body |

What the theorem does give: **the number a probe reads does not change when more of the inside is taken into account.** In particular two bodies with the same total charge turn in the same way, whatever they are made of. That is the sense in which the coupling belongs to the charge and not to the body.

Open: whether the vacuum loops of confined strands can be grouped into bodies, so that the theorem applies to them. And still open from before: the step from a turn to a coupling.

## 5. The photon as an operator

The owner, 2027-01-02: *"photon is an operator on QU"*. In the book it acts by conjugation, `ψ ↦ e^w ψ e^(−w)`, with `w` in the span of `σ₀`, `σ₁`, `σ₀σ₁⁻¹` in `H₃` ([observation](../../folio/meqou-foundations/quantum-observable-universes/observation.md), [its probe space](../../folio/meqou-foundations/quantum-observable-universes/observation-photon-probe.md)).

**Two kinds of operators.**

| | One map on every object, commuting with every process | Made of crossings |
|---|---|---|
| Examples | the clock, the charge symmetry, a closed strand carried around | the photon |
| On a body with only numbers as processes | one number, fixed by the kind of body | a number that depends on how the body is inserted |

**What is proved** (`F` says how a probe sees an object: next to it, or three copies of it).

| Where the photon acts | What is read from outside | Lean |
|---|---|---|
| between three equal bodies | the photon of the three bodies as three strands, times the numbers of the insides | `photon_on_bodies`, `photon_natural` |
| inside a body, by conjugation | nothing changes, for every probe that commutes with the processes | `conj_outside_blind` |
| on strands beside the body, by conjugation | the body does not change | `conj_beside` |
| any such probes in any order, with processes in between | the probes acting on the body itself | `natural_history` |

*Consequence.* Conjugation preserves every trace, so a response needs a second observable. If that observable is read from outside, there is no response. So a coupling seen from outside cannot come from a photon that conjugates inside one body. It has to come from crossings between bodies.

**The proposed theorem "from outside, the photon acts as its central part, one number for each kind of body" is not true as it stands.** One crossing already has two numbers on two strands, `q` and `−q⁻¹`, by the way the body is inserted (`choice_of_insertion`). It becomes true in this form, by hand:

- *Hypothesis:* the closed state is summed over all ways to insert the body, so it is a number times the projection on the whole block. Then the photon gives its trace on the block.
- On the block (2,1) of `H₃` the trace of `1 + φ₀σ₀ + φ₁σ₁ + φ₀₁σ₀σ₁⁻¹` is `2 + (φ₀+φ₁)h − φ₀₁(1+h²)`. This is the manager's number times the dimension 2.
- A conjugacy class has one such number per block for readings that are linear in the photon. Its powers give more, for example the determinant on (2,1).

**Is it an operator on the whole universe?**

- *At a fixed place:* yes. On every product of three or more strands it acts on three chosen neighbours, and adding strands changes nothing. The three strands must be copies of one object, or the four terms cannot be added.
- *As one map on every object, commuting with every process:* no. It does not commute with the crossings.
- *Without a chosen place:* the book has no such operator. Its definition of an observation fixes the number of strands. A candidate that needs no new number is the sum over all places of the commutator with the photon there. On a process of `n` strands only finitely many places count, since the others do not touch it. Taking it would be a new choice, and that is the owner's.

## 6. The counterpart in physics

The low-energy theorem for the scattering of light (Low; Gell-Mann and Goldberger, both 1954, Physical Review 96) says that at the lowest frequency the amplitude depends only on the total charge and the mass of the body: the Thomson amplitude. It also holds for composite bodies. At short wavelengths light does resolve quarks.

- *The same:* only the total charge is left, whatever the inside.
- *Different:* the mass enters there, and the theorem is about a limit of long waves. Here there is no wavelength and no mass. "Goes around the whole" takes the place of the limit.

*Source of this section:* summaries of a literature search and general knowledge. The papers could not be opened from here, so the exact statement and its order in the frequency are **not checked**.

## Checks

- The statements were fixed in the request for this note, before the proofs. That charge needs no confinement, and that a part is seen only from the second use on, came out during the work.
- Lean: compiled directly, no `sorry`, standard axioms only.
- By hand: section 5 from "The proposed theorem" on, apart from `choice_of_insertion`; the trace on (2,1) was also computed exactly at `q = 3/2`.
- Also by hand: that the line `L` goes around `V` and `W` by numbers is taken from the earlier notes of this bean.
- Searched first: `ChargeLine`, `ForceOfAStrand`, the averaging note of #22783, the response note, the pages on the coupling. The separation itself is ordinary naturality of the braiding. New is the statement for a confined body and for sums of insides.
