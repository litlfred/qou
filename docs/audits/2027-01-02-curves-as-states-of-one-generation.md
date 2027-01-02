# The curves as states of one generation

Date: 2027-01-02. Status: research note, draft. Work item `qou-vwl3`. No page text, no measured value.
Follows `2027-01-02-coherently-bound-strands-and-the-chain.md`.

Owner, verbatim, relayed by the swarm manager: "V+W*?  keep going", "keep pushing, find the q^2 between neighbouring quark curves", "thrpough borrromeann reconfiug?".

## 1. Rules, fixed before the checks

- **S1.** Under the sum field the 20 curves are the ten states of Λ²(V + W) and their antiparticles only if charge and hypercharge agree for all 20, and the mirror image takes each to its antiparticle. The sign of each curve is listed. If the sign depends on the numbering of the letters, say so.
- **S2.** Sum field on E8, on the ninth curve, and its relation to the constant field of nine curves.
- **S3.** "Only the V–W curves" counts as named only by a property that is not the wish for the chain.
- **S4.** The full turn of two neighbouring curves as states. "The q² between neighbours" holds only if all neighbours in the chain have it and it separates them from curves that do not meet. Count the exceptions over all pairs.
- **S5.** The signs of meetings in the chain have a meaning only if they do not depend on the orientation of single curves, or if the states give an orientation that does not depend on the numbering of the letters.
- **S6.** Inside a triple with a fixed shared letter: does the Hecke algebra with ratio q² act, on how many strands, and does the Borromean word appear as a process on the chain? Two triples count as nine strands only if one algebra H_9 acts.
- **S7.** If only the triples have q²: state the formula that follows, with no comparison.
- **S8.** Count the choices.

## 2. Answer

1. **The shortest curves carry the ten, and the next ones the five.** Under the sum field the 20 shortest curves are the states with two letters: quark doublet, up antiquark, positron. The 30 curves of the next length are exactly the states with one letter. The mirror image of the surface takes each state to its antiparticle.
2. **There is a q² between neighbouring quark curves, at every link of the chain.** Each link has the two factors q² and −1. It is the same for a shared letter of V and of W because V and W are coherent.
3. **It does not last.** After one crossing the next neighbours can have no common letter, and then the relation fails. So the chain of quark curves does not carry one Hecke algebra, and the formula with [9][10] does not follow from it.
4. The Borromean word does not reconfigure the chain.
5. No choice falls. Nine are left, as in the note before.

| Rule | Result |
|---|---|
| S1, 20 curves = 10 + 10* | **holds**, mirror image = antiparticle |
| S2, E8, ninth curve, constant field | ninth curve is a single letter; no exclusion of E8 |
| S3, what names the V–W curves | half |
| S4, q² between neighbours | **holds at each link, fails for the chain** |
| S5, signs | have a meaning, but another one |
| S6, Borromean word | **fails** |
| S7, formula from triples | no [9][10] |

## 3. States on curves (S1, S2, S3)

Exact: `states_on_curves.py`. **Lean**: `QOU/Electromagnetism/StatesOnCurves.lean`.

*Direction.* A curve can be passed in two directions, and a charge on it changes its sign. Turn each curve a → b so that the difference field has the value e_a − e_b. Then the sum field has the value e_a + e_b − 2/5, and two curves cross by δ_ad − δ_bc (`natural_cross`). Even permutations of the letters keep these directions, and odd ones turn *all* curves round. So the directions are natural up to one common sign, and only under even permutations. An exchange of two colours is odd, so they are not natural under all permutations of the colours.

*The states.* With the charges 1, 0 on V and −1/3 on W (`sum_charge`):

| Letters | Curves | Charge | State (`prop:even-strand-generation`) |
|---|---|---|---|
| two of V | 2 | 1 | positron |
| one of V, one of W | 12 | 2/3 and −1/3 | quark doublet |
| two of W | 6 | −2/3 | up antiquark |

Each state has two curves, a → b and b → a. Passed the other way a curve is the antiparticle. **The mirror image** sends a → b to the curve b → a, passed the other way (all 20, computed on the surface). So it changes the sign of the sum charge and keeps the difference. This statement is about the two fields and needs no directions. The mirror image is not the only such map: every odd permutation of the letters, for instance the exchange of two colours, also takes the states to antiparticles, and it keeps the sense of the surface. In this reading the chain of eight is quark, quark, quark, ..., and not quark and antiquark in turn. An alternation appears only if the directions follow the numbering of the letters.

*The next curves.* The 30 curves of the next length have the values ±(e_m − 1/5), **six curves for each letter m** (the two-letter states have two curves each), with the difference value e_a + e_b − e_c − e_d for the other four letters. So they carry the single letters: lepton doublet and down antiquark, with their antiparticles. The ninth curve of the chain is one of them. Its letter is the one of W that is missing in its difference value, with charge ±1/3 (`ninth_state`). Together: 10 and 5*, one generation without the neutrino ν^c, which has no letter. That curve length orders them is an observation and not a mass.

*E8.* The sum field is not zero on any of the 20 curves, so it excludes nothing. *The constant field* of nine curves is a flux through the hole. Both charge fields live on the closed surface and do not see it.

*S3.* No curve is neutral now. The V–W curves are named as the only ones that carry both V and W, that is, all three forces. This is a property from the pages. That light should follow just these is not: the photon sees every charge.

## 4. The q² between neighbours (S4)

Exact: `quark_links.py`. Two quarks cross by the product of the crossing of their V letters and of their W letters, up to one number for the unlike strands. The factors are q², −1, −1 and q^-2. If the two quarks have a letter in common, its part is symmetric, and only **q² and −1** are left (**Lean** `link_ratio`). That the same number comes for a common letter of V and of W is the coherence of axiom S0 (`sm-axioms-account`, "Why one q"). In the chain all seven links have a common letter, and the relation (x − q²)(x + 1) = 0 holds at each.

*Why this is not enough.* Quarks always carry H_n(q²) twice, once for V and once for W. What fails is the single relation for the product.

- **It is not stable.** Let the first two quarks of the chain cross. Then the second and the third have no letter in common, and the relation fails at their link. An algebra H_m(q²) on the chain would need all links at all times.
- **Where it is stable:** quarks that all have the same letter of V, or all the same letter of W. Checked for three quarks with one V letter and three colours. This is the case of like strands of the note before.
- **Sharing is not meeting.** Of the 120 pairs of curves with one common letter, 60 meet and 60 do not (`shared_letter`). So the form A is not the table of full turns.
- **Curves as states are strands and not crossings.** Eight quark curves are eight strands. Their crossings form a chain of seven. So the formula would be 1/(q[8][9]) for the next strand, and that strand would not be a quark. The reading of the curves as crossings gives nine strands. The two readings must not be mixed.

## 5. The Borromean word (S5, S6, S7)

*Signs.* In the natural directions the seven meetings have the signs − − + + + − −. They do not depend on the numbering of the letters. They say whether the two arrows stand head to tail or the other way. They do not say whether a crossing is over or under. In the surface of the chain all twists have the same sense, otherwise the action is not V + tV^T.

*The process.* The chain is 13 | 32 24 52 | 15 31 14 | 42, and each triple has one letter of V and all three colours. On three quarks with one V letter H_3(q²) acts, so the Borromean word exists as an operator on their colours. But three curves are not three strands with two crossings, if curves are crossings. And as twists along two neighbouring curves, for all seven links, both signs, the word and its cube: only 4 or 5 of the eight curves of the chain go to arrows (test proposed and run by the independent reader, repeated in the script; homology is enough for this "no"). So they do not take the chain to another chain of shortest curves.

*If only the triples have q²:* three strands, and for one more strand the change 1/(q[3][4]). Two triples give this twice. There is no [9] and no [10].

## 6. The ends, and matter against antimatter

The note `2027-01-02-charge-field-and-chain-response.md`, section 13, says: if the order follows the charge, the two charges see different strengths. This depends on what "antiparticle" means. *Turning all curves round on the same surface*, or exchanging two colours, leaves V as it is, and so the share. Then matter and antimatter see the same at the same end, and the objection falls. *The mirror image* of section 3 exchanges V and V^T. Then the share at the same end changes by −q/([9][10]) and not by 1/(q[9][10]), and the objection stays. Both maps change the sign of the charge. No page says which one is the charge conjugation of the model.

With this the ends have another meaning. They are 13 and 42: a quark with charge 2/3 and one with charge −1/3. Which of them is the source stays a choice. Chirality (W3) is asked of one strand at a time and names no end.

*Length.* Nothing in the response names a length at which it holds. This is open, and no length may be chosen from the number.

## 7. Choices (S8)

The list of the note before, with nine entries, does not change. What is new is a better picture for the curves, and one door that is closed: the q² between quark curves does not replace the premise of like strands.

## 8. Limits

The crossing of two quarks is taken with one scalar for the unlike strands, scaled to q² on equal quarks. The values on the 30 curves are in homology. That these are 30 curves of one family, and that the ninth curve is one of them, was confirmed geometrically by the independent reader. The Borromean test uses twists on homology. The independent reader found that "antiparticle" has two meanings here and that the first Borromean test was not the right one; the text is corrected. The target was known. No measured value was used.
