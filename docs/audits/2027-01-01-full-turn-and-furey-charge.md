# Does Furey's charge pick the full turn of the muon round the proton?

1 January 2027. No measured value is used in the results. Expectations were written first in `computations/probes/furey_full_turn/preregistration.md`; all of them held. **Lean** = `QOU/Observations/FullTurnReadsCharge.lean`, commutative rings and plain categories, no `sorry`. **Computed** = exact arithmetic modulo one prime at q = 2 and 7, `computations/probes/furey_full_turn/check_probe.py`. **By hand** is marked.

## Answer

Partly. Round a line, one full turn reads a number operator, exactly as in Furey. In the paper's axiom S1 that operator is hypercharge, not electric charge. What picks the full turn, and picks it once, is a different requirement: the connector must act strand by strand.

## 1. What the full turn reads

- **Round the charge line L: one number, and it adds.** A state at levels (i, j) has charge ix + jy. One turn round a line of charge n multiplies it by λ^(2n(ix+jy)), with λ² the turn of two unit charges. For a body the exponents add (**Lean** `line_turn_adds`). This is the exponential of a number operator.
- **Round its own determinant line:** level k of V, or of W, gets q^(2k) (**computed**, every level). This is Furey's N itself. Where the determinant is trivial, this reading is gone, and only L is left.
- **A level turned in itself** gets q^(−k(k−1)) (**computed**). That is quadratic in k, so it is not the number operator.
- **A strand round another strand of its kind** is not one number (**computed**). Here the binding sits.

## 2. Hypercharge, not electric charge

In units of a third, the electric charges on the even levels (i, j) of S1 are:

| (i, j) | charge times 3 |
|---|---|
| (0, 0) | 0 |
| (2, 0) | −2 |
| (2, 2) | 1 |
| (0, 2) | 3 |
| (1, 1) | −1 and 2 |
| (3, 1) | −3 and 0 |

On the last two levels one doublet carries two charges. V has only scalars as endomorphisms, so a turn round a line gives both members the same value (**Lean** `doublet_one_value`). Hence the turn can't tell the left-handed muon from its neutrino. It reads electric charge only on the levels that are not doublets.

Furey's Q is N/3 for three ladder operators. In S1 it is −i/3 plus the number of upper members of V. The second part needs a chosen direction in V, which S1 does not give. In physics the Higgs field gives it.

## 3. What singles out the full turn

- **"Commutes with everything inside each particle" is not enough.** A single crossing fails it, since it does not even return the strands to their places. But any choice of one number for each joint channel J passes, so the full turn is not singled out (by hand).
- **"Acts strand by strand" is enough to fix the power.** The turn round two strands is the turn round the first, then round the second. For the g-th power this law fails for every whole g except 0 and 1, because the two single turns do not commute (**computed** for g from −6 to 6; **Lean** `power_two_iff` and `power_defect`; for all g by hand, from the map of the free group on the two turns to the Heisenberg group). With the opposite order, −1 takes the place of 1. For L alone every power passes.
- **It is no axiom for connectors.** It holds for the crossing in every braided category. Still, the full turn was not my free choice: the paper already defines the force of a strand by one full turn (`def:strand-force`).

## 4. Muon and electron

The turn commutes with every map of the moving particle (**Lean** `turn_natural_left`). S2 takes three equal copies of one generation. So the turn treats muon, electron and tau alike. Only the words inside them, and the mass, separate them.

## 5. The proton

It is a state in a product of three copies of the matter object, and the turn multiplies over the three quarks. Colour levels 0 and 3 do not feel W, so the muon meets the proton by V and L only. Six times the hypercharges: left-handed quarks 1 + 1 + 1 = 3, left-handed muon −3, product −9. Right-handed: 4 + 4 − 2 = 6, muon −6, product −36. Electric charge gives −36 for both. So the hypercharge part alone depends on handedness, and only together with the V part can it give one Coulomb force.

## 6. Does this tie λ to α?

**Identification, fixed before comparing.** The premise "one channel for all five strands" gives λ¹⁵ = q, so two charged doublets turn by q^(4(T·T' + (3/5)YY')). A Coulomb force of strength a collects the phase 2πa/(v/c) in one turn at speed v.

**First result (by hand).** A turn alone fixes no strength: a speed is missing. In the lowest Bohr orbit v = ac, so the phase is 2π for every a.

**Second result.** With v = c, the only choice without a new number, the electric strength is (3/(4π)) log q. It is zero at q = 1. Main's α = 1/(q [9][10]) is 1/90 there. So the two are different functions of q, whatever constant factor is put in front (**Lean** `no_log_strength` for the value at q = 1).

## 7. Which premise fails

The size of α is not used. **Lean** in this section = `QOU/Observations/TurnIsNotStrength.lean`.

### Should the two be equal at all?

Hypercharge and electric strength should not be equal. They are related through the mixing angle: 1/e² = 1/g² + 1/g'² (textbook relation; main proves that the massless photon is the mix g·a₀ = g'·b and that M_W²(g² + g'²) = M_Z² g², `prop:weak-mixing-bidoublet`). Section 6 has already converted to the electric strength, with sin² = 3/8. So it compared like with like.

The angle can't repair the mismatch. If g² and g'² are both fixed multiples of log q, so is e², for every angle.

### The three premises

**1. L's turn read as the Coulomb strength: this one is wrong.**

- Going round the other way is the inverse turn. Any reading that adds when turns are composed, such as any multiple of the logarithm, then changes sign (**Lean** `reverse_reading`). Attraction would become repulsion when the muon circles the other way.
- The Coulomb potential does not know the direction. On main the potential of a charge at rest is 1/(4πr) to leading order, which depends on distance alone (`StaticStarGreen.static_star_coulomb`, given its assumptions).
- If both directions give the same strength, such a reading is zero (**Lean** `strength_zero`, when doubling loses nothing). No factor in front matters.
- A second conflict needs no logarithm. At q = 1 the turn is trivial, while main's relation reads 90·α = 1. So no strength that depends only on the turn, and is zero for a trivial turn, can be main's α (**Lean** `trivial_turn_no_strength`). This also excludes even readings such as (log q)². It assumes main's formula.

What L's turn does give is a phase with a sign, like the phase of a charge carried round a magnetic flux. It carries the sign of the charges and their sum. It carries no strength.

**2. Speed c: wrong for a bound pair.** Force balance on a circular orbit with one quantum of angular momentum gives v = αc (**Lean** `orbit_speed`). So v = c forces α = 1 (**Lean** `speed_c_forces_one`). It also contradicts the levels −α²μc²/(2n²), which assume slow motion. For exchange at the speed of light it is not contradicted, but there it is only a convention.

**3. One channel for all five strands: no contradiction found.** Main shows that the rescaled crossing is still a braiding for every scale (`LineCrossing.rescaled`), so λ¹⁵ = q is allowed. It is not derived, and it needs V and W to share q. Nothing in the conflict with α bears on it, because the other two premises fail without it.

### What this leaves

- The mixing angle 3/8 uses a ratio of two turns. A ratio of two readings keeps its sign when both flip, so the argument above does not touch it.
- α stays what main says: κ = αħc has no derivation from the turn. A derivation needs something that is not zero when the turn is trivial, such as the normaliser [9][10].
- Main's own factor 1/q also changes when q is replaced by 1/q. Main records this: a charge paired with its mirror image can't give it (`pair_bar_vacuum`), and why the pairing is one-sided is open. That is a different operation from reversing the orbit at fixed q, so it is not a contradiction.

## Literature

- `furey2015`: C. Furey, *Charge quantization from a number operator*, arXiv 1603.04078 (read): N has eigenvalues 0, 1, 1, 1, 2, 2, 2, 3 and Q = N/3. One ladder system, colour and electromagnetism only; the paper says that nothing in it makes the W candidates act on left-handed particles alone.
- `gresnigt2018`: N. Gresnigt, *Braids, normed division algebras, and Standard Model symmetries*, arXiv 1803.02202 (relevant parts read): a twist of ±2π of a ribbon stands for charge ±e/3, and braids are matched with Furey's ideals.
- `gresnigt2019`: N. Gresnigt, *Braided fermions from Hurwitz algebras*, arXiv 1901.01312 (relevant parts read): a helon is the word σ², a full turn of the two edges of one ribbon. The complex numbers represent it with order 4, so only charges 0 and ±e/3 per ribbon stay distinct.

In Gresnigt's papers the full turn is inside one particle and is the charge. Here it is one particle round another and reads the charge. The parts I read treat no bound pair such as hydrogen. The paper cites the first two. The third is in its reference list files, but no page cites it.
