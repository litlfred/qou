# Is 9 the number of charged particle types?

Date: 2027-01-02. Status: research note, draft. Work item `qou-vwl3`. No page text, no measured value.

Owner, 2027-01-02: "9 from the 3 generations and types of charges allowed?" and "or something from Furey?"

General setting: colour strand W of degree r, weak strand V of degree 2, N generations. The reading found before this note: r nonzero sizes of charge times N generations, 9 = 3 x 3, and
[rN]_q = [r]_q [N]_(q^r). It was found after the number 9, so it counts only if the structure asks for it.

## 1. Rules, fixed before the checks

Lead A, generations and charge types, is **derived** only if all hold, for general r and N:

- **A1.** The r charge sizes form a string with step q (weights q^(2k)) under an operation of the axioms, with the determinants trivial (S1).
- **A2.** One generation costs r such steps (weights q^(2r)) under an operation of the axioms.
- **A3.** A rule counts a colour level once and leaves out the neutral level; and the same rule puts it back for the second factor [rN + 1].
- **A4.** N is not an input.

If A1 or A2 fails the factor is not [rN], and the lead is **refuted as a derivation**. If only A3 or A4 fails it is **selected**.

Lead B, Furey's r^2 bilinears of the ladder operators, is **derived** only if the axioms give the q-integer [r^2] and a reason for [r^2 + 1].

No result is compared with the measured coupling.

Two more leads of the owner the same day, rules added before their checks: "phtoon interacting as cap/cup ... is like a lens on the strnads... hence the tangent.... its how we are cmoing in on the
tetraheda", and "generations = holonomies count?,   degree = | character |?"

Lead C, direction functions: the pair [l][l+1] as the cost of a function of degree l of the direction, with l = 9 the first function that changes sign under all mirrors of a tetrahedron with its mirror image.
It is **derived** only if:

- **C1.** The axioms or definitions of the book give this figure and no other.
- **C2.** They give this sign behaviour and no other, in particular for the photon.
- **C3.** The choice of l holds at generic q and not only at q = 1.

Lead D, generations as holonomies: it is **derived** only if:

- **D1.** An operation of the axioms has order N on the generation object and is seen by leptons too.
- **D2.** Its step is q^(2r), so that the second factor is [N]_(q^r) and not the number N.

The rules for A and B were committed in f09365b3c4, those for C and D in 48a60ac3b1, before the checks below.

## 2. Answer

**None of the four leads derives the 9.** Each reaches 9 with at least one choice that the axioms do not make.

| Lead | Verdict | What fails |
|---|---|---|
| A. 3 sizes of charge x 3 generations | refuted as a derivation of [9]; the plain count 3 x 3 = 9 is true | A2, A3, A4; A1 under S1 |
| B. Furey's r^2 = 9 bilinears | refuted as a source of [9]; the plain count 8 + 1 = 9 is true | [r]^2 is not [r^2]; nothing gives the 10 |
| C. Direction function of degree 9 | selected at q = 1 | C1, C2, C3 |
| D. Generations as holonomies | refuted as a source of [9]; for the number 3 it is a choice | D1, D2 |

What is new and true: the pair [l][l+1] has a third source, the q-Casimir (section 5).

## 3. Lead A: charge sizes times generations

*The count.* The letters have Q = -1/r (r times), 1 and 0. Over the even half the sizes |Q| are exactly 0, 1/r, ..., 1 (exact, r = 2, 3, 4, 5, 7). So there are r nonzero sizes, and rN with N generations.
For r = N = 3 these are the nine charged fermions.

*A1, a step q for each size.* Level i of the colour ladder has |Q| = i/r or 1 - i/r, so the level is the right ladder, as in Furey. Passed round the determinant line of W, level i gets q^(2i) (computed in
`2027-01-01-full-turn-and-furey-charge.md`, section 1). That is exactly the step wanted. But S1 makes this determinant trivial, and then the reading is gone. Only L is left, with a step in its own crossing u, which is not a function of q.
The levels 0, ..., r give r + 1 values. Leaving out 0 is done by hand.

*A2, a step q^(2r) for each generation: fails.* S2 takes three equal copies. That is a multiplicity: a factor N, not [N]. The words of the leptons do differ, by one full twist of two strands for each generation (named choice N5).
The two values of that twist have ratio q^4, for every r. The string needs q^(2r), which is q^6 for r = 3.
The step q^(2r) itself does exist, in two places. The full turn of W round its dual W* has two values, on the singlet and on the adjoint, with ratio q^(2r) up to direction, for every r (found by the independent checker; exact for r = 2, 3, 4).
The full turn of r colour strands takes values on r channels that differ by q^(2r) (`2027-01-02-nine-as-a-gear-with-carry.md`, added later). Both tell colour channels apart. No operation of the axioms gives this step to a generation.

*A3: fails.* A colour triplet is counted once, and the three neutrinos not at all. For the second factor 10 the neutral type comes back, once and not three times. Other consistent counts give 12 (a neutral type in each generation) or 21 (with colours).

*A4: fails.* The number three is axiom S2. The conditional theorem on the ladder T(2,2k), k = 1, 2, 3, needs a further premise.

*Sum of Q^2.* Each particle once gives N 2^(r-2)(r+1)/r, which is 8 for r = N = 3. This is rN - 1 only for (r, N) = (3, 3) and (2, 2) (exact search, r < 60, N < 200). So 8 = 9 - 1 is a coincidence here.

*Against N76.* N76 takes one number, the genus 4, and the product of two crossing numbers. Lead A takes r, N, the tower and the treatment of the neutral type. It needs more choices, not fewer.

## 4. Lead B: Furey, and what [3][3] counts

Furey's number operator and its ladder operators a_i give r^2 bilinears a_i^+ a_j. They form u(r) = su(r) + u(1), and the u(1) is the charge. For r = 3: nine, eight gluons and the photon.

With q the count becomes the dimension of W x W*: [r]^2 = [1] + [3] + ... + [2r-1]. For r = 3 the singlet is the 1, and the octet is [3] + [5] = [2][4]. This is never [r^2] (exact, r = 2 to 6).
In weights: [3][3] has -4, -2, 0, 2, 4 with multiplicities 1, 2, 3, 2, 1. [9] has nine different weights. To get [9] from 3 x 3, the second factor needs steps three times as long, which is A2 again.

So [3][3] counts colour, and it is a comparison, not a source. Nothing in B gives a 10.
A and B agree only because N = r = 3: in general rN against r^2. They must not be combined.

## 5. Lead C: coming in on the tetrahedra

*The pair.* On spin l the q-Casimir, normalised to vanish on the trivial object, is [l][l+1] (exact, l up to 10, every weight: [l-m][l+m+1] + [m][m+1] = [l][l+1]). So the pair is the cost of a function of degree l on the quantum sphere.
For l = 9 this is [9][10], and the object has 19 states. It is not V_8, which has 9. This holds for every l. As an inverse, 1/([l][l+1]) is the propagator restricted to degree l; a full propagator sums over all l.

*The figure and the sign (q = 1).* A function that changes sign under every mirror starts in the degree that equals the number of mirrors (classical; the cases below are exact):

| Figure | Mirrors | First degree, sign changes under every mirror | First degree, no sign change |
|---|---|---|---|
| one tetrahedron | 6 | 6 | 3 |
| two tetrahedra on a common face | 4 | 4 | 2 (by hand) |
| a tetrahedron with its mirror image on the same centre | 9 | **9** | 4 |

- *C1 fails.* The 9 needs the common centre. The book glues tetrahedra along faces; I found no place that puts two on one centre.
- *C2 fails.* The third figure has four kinds of sign behaviour, and their first degrees are 4, 3, 6 and 9. The 9 belongs to one of them.
  Nothing in the definition of the photon asks for an odd function. The bare photon is the identity, which the mirror of braids fixes. The photon with colour weights is not fixed by it. That the mirror of braids is the mirror of space would be a further reading.
- *C3 fails.* For q not 1 the finite group does not act on the quantum sphere. The selection is made at q = 1 and then carried over.

The nine mirrors correspond to the nine half-turns of the rotation group S_4, six and three. S_4 sits in the S_5 of Bring's surface, but S_5 has 25 elements of order two. So the surface does not select nine either.

*What would reopen it:* a premise of the book that puts a tetrahedron and its mirror image on one centre, a vertex that is odd under all its mirrors, and a version at generic q, for example by a coideal.

## 6. Lead D: generations as holonomies

- *D1 fails for colour.* A line sees W by a number l with l^3 = 1, and a state of level i by l^i. Leptons have i = 0 or 3, so they always see 1. This cannot separate electron, muon and tau. (Found by the swarm manager; it follows from the table of states.)
- *D1 fails for the twist.* At generic q the full twist has infinite order on V x V: its values are powers of q. So k = 1, 2, 3 are not the three characters of an operation of order 3.
- *The three copies.* On three equal copies one can write a shift and a clock of order 3. They are extra data: S2 gives the copies, not the operations, and every N allows the same.
- *D2 fails.* An operation of order 3 acts by cube roots of 1. It has no step in q, so it gives the number 3 and not [3]_(q^3).
- "Degree = order of the character" is an upper bound: l^d = 1 for a strand of degree d. It would give N = r as a new premise. V would give 2 in the same way.

## 7. Limits and literature

Script: `scripts/nine_from_types_check.py`, exact. By hand, not in Lean: the general statements, A1 to A4, C1, C2 and section 6. The factor q stays open in all leads.

- C. Furey, *Charge quantization from a number operator*, Phys. Lett. B 742 (2015) 195, arXiv:1603.04078: seen in a search summary only (Q = N/3, and nine generators of SU(3) and U(1)). The library holds the thesis, arXiv:1611.09182.
- Degrees and mirrors of finite reflection groups: standard (Shephard and Todd; Solomon), cited from memory.
- Corpus: `sm-og-states`, `lepton-ladder-details`, `three-generations-even-ladder`, axiom S2, `def:photon`, and the audit of 2027-01-01 on Furey's charge. Search by text patterns, not the full six-path check.
