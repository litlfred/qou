# What the photon sees, and which free body could supply n

Date: 2027-01-02. Status: research note, draft. Work item `qou-vwl3`. No page text, no measured value.
It continues `2027-01-02-nine-as-a-body-of-weak-strands.md`.

Owner, 2027-01-02: "what is FSC for?  observables?  so does not seen confined (e.q. quarks) we do not need to / should not go do sub-plank scale/filtration when doin the cap/cup calculations....if we did, like the averging it should all cancel out."

## 1. Rules, fixed before the checks

- **F1, cancel.** Find the exact sense in which an average over the inside of the cup and cap cancels, for every n. Say what then happens to 1/([n][n+1]).
- **F2, total charge.** Find what the charge line sees of a body made of several strands.
- **F3, consequence.** From F1 and F2, decide if a count of confined strands can enter. State it as an argument with its hypotheses.
- **F4, free bodies.** List the free objects that the book itself gives (photon, charged leptons, neutrinos, weak bosons, Higgs strand) and the number n of weak strands or braid strands of each. The list is made from the pages, not by looking for 9. If none has n = 9, say so.

Known before this commit: the value 1/([n][n+1]) and, by hand, the identity expected in F1.

The rules were committed in ee23d4af51.

## 2. Answer

**The owner's principle excludes the quark reading of 9, as an argument from physics.** F1 and F2 are exact identities. That they describe the inside of a confined body is a reading, not a proof. (The independent checker corrected a first version on this point and on the charge in F2.) No free body in the book supplies n = 9.
What remains is the form q[n][n+1] for a symmetric body of n weak strands, with n unexplained.

## 3. F1: the average cancels, exactly and for every n

Write [k] for the closed value of k - 1 symmetric strands. The cup and cap with a strands on one side and b on the other has the value 1/([a+1][b+1]) for each inner edge x. The average over the inside is the sum over all x in V_a x V_b with weight [x+1]:

> sum over x of [x+1]/([a+1][b+1]) = 1.

This is the orthogonality of the 6j symbols with one trivial edge (exact for a, b up to 10; for all a, b it is [a+1][b+1] = sum of [x+1]).
For a = 8 and b = 9 the inner edge runs through x = 1, 3, ..., 17. The edge V is x = 1 and alone gives [2]/([9][10]).

A second average gives the same. One V added to b strands leads to b + 1 or b - 1 strands, with shares [b+2]/([2][b+1]) and [b]/([2][b+1]). They add up to 1 (exact, b up to 13).

So the owner's "it should all cancel out" has an exact form in this very symbol, whatever n is. **The pair [9][10] is left only if the inner edge is fixed.**

The inner edge x is the strand that passes between the two bodies. To call it "the inside of a confined body" is a reading.

## 4. F2: the charge line sees the total line charge

One turn of a charge line round a body of several strands is the product of the turns round each (hexagon axioms). For lines the exponents add (**Lean** `line_turn_adds`, in `QOU/Observations/FullTurnReadsCharge.lean`). So two bodies with the same total line charge look the same to the line, up to roots of 1 from the strands V and W, whatever their colour, generations or number of strands.
Strands inside a body of line charge 0 add nothing, up to the same roots.

This is the charge of the line L, hypercharge, and **not the electric charge** (the header of the cited file says so). For example, the line does see a left-handed neutrino. Electric charge also contains a part of the weak strand.

## 5. F3: the argument against counting quarks

Hypotheses:

- **H1.** The coupling in question is the one at long distance, where it is measured on free bodies.
- **H2.** At long distance a confined body acts only through its total electric charge, and its inside is averaged. This is assumed from physics. F2 shows the like for the line charge only, and F1 is an analogue, so neither proves H2.
- **H3.** The coupling is the same for all free bodies, also where no nucleus is present (electron alone, muonium).

Then a number of confined strands cannot enter the formula. By H3 the 9 would have to be there for a free electron, which has no quarks. By H2 it would drop out even for a nucleon.
So n = 3 colours x 3 generations is excluded as a source of [9] **under these hypotheses**. This covers the body of nine quarks and every other count of quark strands. This is an argument, not a theorem: H1 to H3 are physics, not axioms of the book.

*One remark from physics, from memory.* Quarks do change the coupling between short and long distance, through vacuum polarisation. That is a running with the squares of the charges, and it dies out at long distance. It is no count in the value at long distance.

## 6. F4: the free bodies of the book

| Free object | Braid strands | Word or closure | Weak strands V |
|---|---|---|---|
| photon | 3 | 1 + three terms; the bare one is 1 | 0 |
| electron | 3 | s_0 s_1 s_0, 3 crossings, Hopf link | 1 in the left-handed doublet |
| muon | 3 | s_0^4 s_1^-1, 5 crossings | 1 |
| tau | 3 | s_0^6 s_1^-1, 7 crossings | 1 |
| neutrino | 1 | unknot | 1 |
| W | 2 | s_0^4, 4 crossings | 2 (V with V*) |
| Z | 2 | s_0^6, 6 crossings | 2 |
| Higgs | 2 | s_0^8, 8 crossings | 1 (and one that is not weak) |

With the rule "n symmetric strands" the free bodies give n = 1, 2 or 3, so [1][2], [2][3] or [3][4]. All three lepton doublets together give 3. **None gives 9**, and no number of crossings in the table is 9.

*Outside this argument.* N76 takes 9 and 10 as crossing numbers of the two torus knots of genus 4. They belong to the surface and not to confined strands, so the principle does not exclude them. They stay an assumption. By F1 one would also have to say why they survive an average.

## 7. What would close it

A free, observable body of nine symmetric weak strands, or a reason why one inner edge is seen in every measurement of the coupling. I found neither in the book.

## 8. Limits

Script: `scripts/photon_sees_check.py`, exact. General statements by hand, except `line_turn_adds`. Pages read: `def:photon`, `def:electron-knot`, `def:muon`, `def:charged-lepton-braids`, `def:w-boson`, `def:z-boson`, `def:higgs-boson`, `def:bodies-by-turns`, and the definition line of the neutrino. Composite free bodies (nuclei, atoms) are covered by section 5, not listed.
