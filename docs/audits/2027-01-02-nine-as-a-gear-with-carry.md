# Is 9 a gear of three teeth that carries into a second gear?

Date: 2027-01-02. Status: research note, draft. Work item `qou-vwl3`. No page text, no measured value.
It continues `2027-01-02-nine-from-generations-and-charge-types.md`.

Owner, 2027-01-02: "the count works; one generation must cost q³---> q^|\xhi| or so?", "to do one "reeb/wick rotaiton..", and "each wick step is a step through each state of the character ... the gears so to speak".

General form, for a strand of degree d: [d^2]_q = [d]_q [d]_(q^d). In weights, one tooth is q^2 and one full turn is q^(2d). The remainder is the charge type, the number of full turns is the generation.

## 1. Rules, fixed before the checks

The reading is **derived** only if all hold, for general d:

- **E1.** An operation of the axioms steps through the d states, or through d channels, as a gear.
- **E2.** Its full turn has step q^(2d), fixed by the braiding and not by a choice of normalisation.
- **E3.** The structure gives exactly d values for the full turn, no more.
- **E4.** These values are the generations, for leptons too.
- **E5.** The same structure gives the second factor [d^2 + 1].

If E1 to E3 hold and E4 or E5 fails, the q-number [d^2] has a source, but the reading as generations is a choice.

Not blind: the channel count in E3 was seen by hand while these rules were written, before this commit. The exact check came after it.

The rules were committed in dc98084b9d.

## 2. Answer

**Selected, not derived. But the two ladders of values exist.** E2 and E3 hold for every d. E1 holds only for the values, not as an operation that steps. E4 and E5 fail.
(The independent checker corrected E1; a first version said that it holds.)

The gear is the 1/d turn of d strands of degree d, and the second gear is the set of channels on which that turn has a nonzero trace. There are exactly d of them, and the values of the full turn on them differ by q^(2d) from one to the next.
Nothing moves a state from one channel to the next: the braid commutes with its full turn and keeps every channel. (Ticks of the clock do lead from one value to the next, for one object: `2027-01-02-nine-as-ticks-of-the-clock.md`.)
So [d] and [d]_(q^d) both come from the values of one braid, without a new number. For colour, d = 3, this gives [3][3]_(q^3) = [9], up to a power of q that depends on the normalisation.
What the axioms do not say is that the three channels are the three generations.

## 3. The gear (E2 and E3 hold, E1 only for the values)

Let c = s_1 s_2 ... s_(d-1) be the braid of d equal strands that moves each strand one place, so c^d is the full turn. Each crossing has the values q and -1/q. The channels of d strands are the partitions of d.

1. The trace of c is zero on every channel except the hooks (d-k, 1^k), k = 0, ..., d-1. There it is (-1)^k q^(d-1-2k).
   With the signs (-1)^k the d traces add up to [d].
2. The full turn is one number on each channel. On the hook k it is q^(d(d-1-2k)). Neighbouring hooks differ by q^(2d), and the d numbers add up to [d]_(q^d).
3. Hence (sum of 1) x (sum of 2) = [d]_q [d]_(q^d) = [d^2]_q.

Checked exactly for d = 2 to 6 on all channels, at q = 2 and q = 5/3. For all d: item 1 is the standard character of the Coxeter element. Item 2 is the content formula, since the contents of the hook k add up to d(d-1-2k)/2. Item 3 is an identity of polynomials.

*Independent of the normalisation.* Another scale of the crossing multiplies all d full turns by the same factor. The step q^(2d) stays. The product does not: if each crossing is multiplied by r, item 3 gets the factor r^((d-1)(d+1)). With the trivial determinant of S1 (section 6) this is a unit times [d^2], not [d^2] itself. So this is not the agreement q^(d(d-1)) = q^(2d), which holds for d = 3 only.

*For d = 2* the step is q^4. This is exactly the step of the lepton twist (the values q^2 and q^-2). So the lepton twist is the same gear, for the weak strand, with two channels and not three.

## 4. What fails

*E4, the channels are not the generations.*

- For d = 3 the three channels of three colour strands are the symmetric one, the mixed one and the determinant: 10, 8 and 1 colours. Generations have equal colour (S2 takes three equal copies).
- A state without colour keeps only the determinant channel, so it sees one of the three values.
- Leptons have colour level 0 or 3. They have no colour strands to turn, or a full set in the determinant. At level 0 there is no gear at all, at level 3 it gives one value. So electron, muon and tau are not told apart.

*The product needs one more premise.* Item 3 multiplies two separate sums. To be one object, every charge type has to occur once in every channel. In the braid the teeth and the turns are tied to the same channel. The signs in item 1 also need a reason.

*E5, nothing gives the 10.* The identity gives [d^2] for a strand of degree d. For the number [d^2 + 1] there is no second turn. The pair and the division still come from the cup and cap, for every n.

*No selection of 9 by itself.* The gear of n strands gives [n] for every n. The 9 enters as d^2 with d = 3, so the choice is "twice, and for colour". The same construction for the weak strand gives [4].

## 5. The other readings of the step

- **A cyclic shift S of the d states, G = qS.** G^d = q^d, and the trace of G^n vanishes unless d divides n (found by the swarm manager; correct). But S is not an operation of the axioms: a simple strand has only numbers as endomorphisms. The shift is possible for strands, as in section 3, not for the states of one strand.
- **The Reeb and Wick steps of the book.** The loop step multiplies weight n by a root of 1 to the power n (right weight). The thermal step multiplies it by q^(-2n) (half the sum of left and right weight). They commute. On elements where both weights agree, with a root of order d, d combined steps give q^(-2dn): the phase is back and the weight stays. On weight 1 this is the wanted step, up to direction.
  Three things are missing. The book says that the length of the loop is not derived. Both steps act on the algebra of the weak strand, not of colour. And nothing stops after d turns. Here section 3 is better, because it has exactly d values.
- **Steinberg and Lusztig.** At a root of 1 with [d] = 0, the simple object with d^2 states is the product of the one with d states and a twisted copy of it. There [9] = 0 for d = 3. So it cannot be used as a factor in a denominator, and the book's q is not a root of 1. Only the identity of characters carries over.
- **T(2,9) on main.** `thm:bring-genus-adams-cabling-three-generations`, item 4, already has the same factorisation, as the Alexander polynomial of T(2,9): that of T(2,3) times that of T(2,3) at the third power. It gives no generations: the page itself calls that reading superseded.

## 6. Several strands: what the size of the step is

Owner, the same day: "so if have multiple characters in gernal modell (multiple charge lines, fundamental strands) wick step size would be like at \Prod_i |\xhi_i|". Take fundamental strands of degrees d_1, ..., d_m.

- **Turned together**, all gears are back after lcm(d_i) steps. This is the product only for coprime degrees, such as 2 and 3. All positions together number the product.
- **With a carry**, the product is right for all degrees: [d_1 ... d_m] = [d_1]_q [d_2]_(q^(d_1)) [d_3]_(q^(d_1 d_2)) ... (**Lean** `MathlibExt.GearWithCarry.chain_eq`, over every commutative semiring, in the form 1 + x + ... + x^(n-1) with x = q^2).
- **A charge line has infinite order.** It has no teeth and adds no factor, only its power.
- **The size of one step.** To make the determinant of a strand of degree d trivial, each crossing is rescaled by r with r^d = q^-1, up to a root of 1 (by hand: a strand passes its own determinant by r^(2d) q^2). The number of crossings d(d-1)/2 inside the determinant does not enter.
  So q needs a root of order d_i for each strand. All are powers of one s with s^lcm = q.
  For V and W: s^6 = q, r_V = s^-3, r_W = s^-2. This agrees with `2027-01-02-all-strands-one-photon-loop.md` (#22811). So the common step is q^(1/6), from axiom S0.

**This does not support 9.** With V and W the product is 2 x 3 = 6, which gives [6][7] and not [9][10]. For 9 the colour gear has to be used twice and the weak gear left out. No axiom says so.

## 7. What would close it

One statement: *the three copies in S2 are the three channels of the colour gear*. It would have to explain equal colour of the generations and act on leptons. As the axioms stand it conflicts with both. A weaker form would be a gear on the whole generation object. Its determinant condition would have to give order 3 for leptons too.
With that, the factor [d^2 + 1] and the factor q remain open.

## 8. Limits and literature

Script: `scripts/gear_check.py`, exact. In Lean only the count with a carry. No search beyond text patterns in the corpus: I found no earlier use of the hooks for the step of a generation.

- Hook characters of the Coxeter element and the full turn on each channel: standard (Jones 1987; Ram 1991; Rosso and Jones 1993, for torus knots), cited from memory.
- Tensor product at a root of 1: Steinberg; Lusztig. From memory.
- Corpus: `def:reeb-time-loop`, `def:reeb-thermal-circle`, `def:categorical-reeb-derivation`, `prop:generation-twist-trace`, `thm:bring-genus-adams-cabling-three-generations`, `sm-og-states`.
