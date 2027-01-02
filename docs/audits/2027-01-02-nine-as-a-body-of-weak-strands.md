# Equal weights, what physics says, and a body of weak strands

Date: 2027-01-02. Status: research note, draft. Work item `qou-vwl3`. No page text, no measured value.
It continues `2027-01-02-nine-as-ticks-of-the-clock.md`.

Owner, 2027-01-02: "1. Why add up the ticks, each with the same weight? its the weight associated to charachter?  in SM trivial weights? Why do quarks tick with the pair W W*? resolve...maybe gap in book.  what are implications.  what does phys say?
Leptons tick too, with q^4. They mustn't just be left out. same. Why does the clock stop after 3? SM axiom? then OK. The 10 and the factor q are still open. other symmetr at play?"

So N = 3 is accepted as an axiom (S2) and is no longer an objection.

## 1. Rules, fixed before the checks

- **P1, weights.** Equal weight is *derived* from S2 if every sum over generations that S2 allows has it, and the ticks T^n survive the same requirement. If S2 only permits it, it is *consistent*.
- **P2, physics.** The step of a generation is *supported* if it contradicts neither the absence of flavour change by gluons nor the equal gauge charges of the generations.
- **P3, leptons.** One rule for quarks and leptons, with the whole sum written out.
- **P4, a body of n weak strands in the symmetric state** (new reading, no ticks; from the swarm manager). It is *derived* only if the axioms give: the symmetric state; n = rN and no other number; the lepton doublets in or out by the same rule; one process with the value 1/([n][n+1]); and one factor q in the normalisation of S1.

Known before this commit: the identity [n]^2 - [n-1][n+1] = 1, and by hand the outline of the answers to P1 and P4. The checks came after.

The rules were committed in 87c9b2d796. They are not a blind test, since the outline was known.

## 2. Answers

| Question | Answer |
|---|---|
| Equal weights | P1: **derived**, if the weight must not change when the copies are exchanged. S2 permits that exchange but does not demand it of every weight. But the same axiom gives every copy the same T, so it speaks against the ticks. |
| Why W with W* | P2: **not supported** by physics. The model has no gap here: it says that generations are equal copies. |
| Leptons | P3: one rule is possible, a tick of V. It gives [3][3]_(q^2) for a colour strand, **not [9]**. |
| Another symmetry | P4: **selected**, and later excluded for quarks by the owner's principle that the coupling does not see inside confined bodies (`2027-01-02-what-the-photon-sees.md`). A body of nine weak strands gives 9, 10 and the division together. Why this body is open. |

## 3. Equal weights and S2

S2 says M = G + G + G, with the same strands and charges. Two things follow (by hand).

- A weight for the sum over generations that does not change when the copies are exchanged is the same number for each. So equal weight is derived. In the language of characters it is the trivial one.
- T is natural, so on M it is the same T on every copy. The sum over generations is then N times one copy: the number 3, not [3].

The ticks need the map diag(1, T, T^2). It exists, but it treats the copies differently, so S2 alone never gives it. Equal weights and ticks do not both follow from S2.

*Another character.* With weights z^n, z of order 3, the sum is (1 - q^(sN))/(1 - z q^s) for a step q^s and N = 3. This is not [3] up to a power of q.

## 4. What physics says about the step

Textbook facts, from memory:

- Gluons, photon and Z do not change the generation (no flavour-changing neutral currents at leading order). In the mass basis only the charged weak current does, through the mixing matrices.
- All generations have the same colour, weak and electric charge. They differ only in the coupling to the Higgs field, that is, in mass.

If the step were a *process* through W and W*, gluons would change the generation. That is excluded.
If the step is only a *label*, no generation changes. But then the three generations would meet colour with different factors, 1, q^6, q^12. Colour would act on them differently, against the second fact. The same holds for a tick of V. So neither tick has support as a property of the gauge forces.

*A way out.* The label could belong to the mass side only, the coupling to the Higgs strand. That is where the book puts the lepton words. Then it does not enter a count of charges.

*Implication for the book.* No page needs the pair W W*. The quark page, which records the generation on the strand, agrees with S2 and with these facts.

## 5. One rule for quarks and leptons

Let every strand V tick by q^4. Then, up to powers of q:

- a colour strand in the quark doublet: [3] x [3]_(q^2), with weights 6, 4, 2, 2, 0, -2, -2, -4, -6. This is not [9];
- the quark doublet: [3] x [6]; the lepton doublet: [2] x [3]_(q^2) = [6];
- strands without V: 2 x 3 x [3] for quarks and 3 for the charged singlet.

At q = 1 this is again 45. No [9] appears. With section 4, this closes the reading by ticks.

## 6. Another symmetry: a body of nine weak strands

*The symmetric state has a reason.* Left-handed quarks carry a doublet V, r colours and N generations, so rN inner states. Put rN of them into one body, one in each inner state, with equal spin. By the Pauli principle the inner part is the determinant of the rN states.
The body then has no colour and singles out no generation, and its weak part is symmetric. This state occurs exactly once (q = 1; exact count for n = 2, 3, 6, 9, 12, and for every n because all strands "up" is one state). So for r = N = 3:

- the body of nine strands has weak spin 9/2 and **[10]** states;
- with one strand removed, the weak part of eight symmetric strands has **[9]** states.

This holds for the weak part only (pointed out by the independent checker). The body of nine is neutral inside. The body of eight is not: its inner part is the 8th exterior power of the nine inner states, of dimension 9, an antitriplet of colour times three for the generations. At q = 1 it has 9 x 9 = 81 states in all.

*The division comes with it.* The cup and cap that joins the body of n strands, the body of n - 1 strands and one V has the value 1/([n][n+1]) (`2027-01-02-cup-cap-and-the-number-eight.md`, section 6). For n = 9 this is 1/([9][10]). It is the value of the weak strands alone. No tenth strand is needed: one of the nine leaves or returns.
The same number is the difference of two steps of the symmetriser, [n]/[n+1] - [n-1]/[n] = 1/([n][n+1]) (exact, n up to 13). The Lean statement `SplittingOrder.inv_mul_succ` is a relative of it, with terms weighted by powers of q, not the same identity.

So the weak part of one body gives [rN], [rN + 1] and the division, for all r and N. None of the earlier readings did that.

*What is missing.*

1. **Why this body.** The same rule gives n = 3 for the quarks of one generation or for the three lepton doublets, and n = 12 for all doublets: [3][4] and [12][13]. "Only strands with colour" leaves the leptons out by a choice. Nine quarks of three generations in one body are not a particle of the book.
2. **Equal spin** of the nine is a choice. Other spins allow other weak states.
3. **The generations.** The determinant over generations uses the symmetry between the copies, which S2 allows. Off q = 1 that symmetry carries no q. I did not prove that the quantum version selects the same state.
4. **Why this symbol is the coupling of the photon.** The photon belongs to electric charge, and this body speaks of the weak strand.
5. **The inner part.** The removed quark and the eight that stay carry colour and generation. Why these do not enter the value is open. Counted in, they change it.
6. **The factor q.** In the symmetric state one crossing acts by q only without normalisation. With the trivial determinant of S1 it acts by q^(1/2), and one full meeting acts by q. So one meeting of two strands gives one factor q. Why there is exactly one is open. Across all eight other strands it would be q^8.

*What would close it:* a page of the book that takes the determinant over colour and generation as the source of the electric coupling, and one meeting of the leaving strand with one other. It would also have to say what happens to colour and generation when a strand leaves.

## 7. Limits

Script: `scripts/weak_body_check.py`, exact. General statements by hand, not in Lean. The physics in section 4 is from memory. The text search found pages on rare neutral currents (`proton-decay-and-rare-fcnc-falsifiers`), which I did not read.
The number of quark flavour parameters, N^2 + 1 = 10, is a count only and is not used.
