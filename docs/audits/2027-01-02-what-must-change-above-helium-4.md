# What must change to allow a nucleus above helium-4?

**Thread:** Find what pays for a nuclear bond. **Date:** 2027-01-02. **Before this:** `2027-01-02-premises-for-the-bond-pattern.md`, `2027-01-02-several-space-states.md`. Notes and Lean only: no page, number or named choice changes.

## 1. Plan (written before the run)

**Question.** The four premises A to D of the note before allow no nucleus of more than four nucleons. Which premise has to be weakened, and what is the least change? Does some part of 0 < v/u ≤ ⅓ then bind more than four nucleons while the energy for each nucleon stays bounded?

**The changes that are tried.** Units u for isospin and v for spin, ρ = v/u. Gains are for pieces in their lowest state.

- **K1. Several space states, one turn for the whole piece.** C is weakened: nucleons may use several space states, antisymmetric in space, isospin and spin together. A is kept, with a cost K ≥ 0 added for the use of space states beyond the first. K is not specified. This is the smallest change of C.
- **K2. Several places, and only touching nucleons meet.** C is weakened as in K1, with one nucleon on each place of the face-centred network (N47, N48). A is weakened too: the energy is the sum over touching pairs of 4u t·t + 4v s·s. In one space state every pair touches, and then this sum is the energy of A. *Correction after the run:* this recovers A and not C. Two touching nucleons can have T = S = 0, which C forbids.
- **K2 with motion.** The hop t of the note on several space states. One more number, G = u/t. Places are not shared.

**What is asked of each.** (1) Is the lowest proton–neutron state (T, S) = (0, 1)? (2) Is it bound? (3) Do neutrons alone bind? (4) Is tritium above the deuteron? (5) Is helium-4 above two deuterons? (6) Is a fifth nucleon bound to helium-4? (7) Are six bound against helium-4 and a deuteron? (8) Does growth stop, and is the energy for each nucleon bounded?

**What is computed for K2 with motion.** Two nucleons on the infinite network, in every channel. Three to six nucleons on periodic networks, always compared with the separate pieces in the same box, in more than one box where possible. Values fixed now: ρ = 0, 1/12, 1/6, 1/4, 1/3 and G = 3, 4, 6, 8, 12, 24. At ρ = 0 the program must give the numbers of the earlier note (G = g/2).

All outcomes are shown. No measured binding is used, and no ρ or G is chosen by its outcome.

## 2. Results in short

1. **Several space states alone are not enough.** If the whole nucleus still has one turn (K1), helium-4 is closed and gains nothing from a neighbour. Only pieces of 6, 10, 14, … nucleons could gain at all. They do not, if the deuteron is the lowest pair and the raised nucleons of such a piece cost at least as much as the one raised nucleon of a closed pair.
2. **Of the changes tried, the smallest that binds more than four is in two premises at once:** several places (C), and a turn between touching nucleons in place of one turn for the whole nucleus (A). To keep a deuteron with spin 1, motion is needed too, and that brings in one number, G = u/t.
3. **Then more than four nucleons bind at every ratio 0 < v/u ≤ ⅓,** for G > 17.7/(1 + v/u) at the latest. This uses the known energy of the square antiferromagnet. The energy for each nucleon stays bounded, by 7(u + v).
4. **Growth does not stop at four.** With nucleons held still it never stops: two pieces that are joined well always gain. With motion I have not shown whether it stops at some larger number.
5. **Without motion the deuteron comes out wrong:** the lowest pair is closed in both labels and has spin 0. With motion it has spin 1 for G below a limit that falls with the ratio, from 13.8 at v/u = 1/12 to 4.7 at ⅓.
6. **There is a window** in which the lowest pair has isospin 0 and spin 1, two neutrons do not bind, and some piece of more than four binds. It was found at each of the four positive ratios computed. This rests on numbers from small boxes, except at small v/u.

## 3. K1: one turn for the whole piece

Let e be the energy of a nucleon and d that of the deuteron labels. With u, v > 0, a piece of an odd number of nucleons has label energy at least e, and any piece has at least zero. K ≥ 0 is the cost of further space states.

Proton number is free here: for each number of nucleons the best pieces are taken. With a neutron excess the separate pieces still win for 3v ≤ u, because a piece of isospin T ≥ 1 costs at least 2T(T + 1)u, and 2T separate nucleons cost 3T(u + v) ≤ 4Tu.

| nucleons | best separate pieces | energy of these | can the joined piece be lower? |
|---|---|---|---|
| 4k | k helium-4 | 0 | no |
| 4k + 1 | and a nucleon | e | no |
| 4k + 2 | and a deuteron | d | only if it is closed and K < d |
| 4k + 3 | and tritium | e | no |

So only 4k + 2 is left. The cases are by hand, and the single inequalities are in Lean (`no_gain`, and `six_iff` for six). The pair closed in both labels also needs a second space state. Let it cost P. The deuteron is the lowest pair only if d ≤ P. A closed piece of six has at least two nucleons outside the first space state, where the pair has one. If its cost is at least P, then K ≥ d and nothing is gained (`no_six`). *Premise:* this last inequality. It holds when costs add and a raised nucleon costs no less in the larger piece than in the pair. Closing six with two raised nucleons needs two different further space states. With only one, three must be raised. Both keep K ≥ P. For 10, 14, … the same argument holds, because more nucleons are raised.

**The reason** is premise A. A closed piece has no turn, so two closed pieces cannot gain from meeting. Exclusion is not what stops growth here. So the weakening of C has to come with a weakening of A.

## 4. K2 with nucleons held still

Each touching pair has the energy 4u t·t + 4v s·s. For a pair with (T, S) this is v − 3u for (0, 1), u − 3v for (1, 0), −3u − 3v for (0, 0) and u + v for (1, 1).

- **Neutrons alone never bind,** for any number and also with motion, when 3v ≤ u. Two touching neutrons have isospin one, which costs u, and spin gives back at most 3v (`neutron_contact`).
- **The energy for each nucleon is bounded.** A nucleon with its twelve neighbours has isospin energy at least −14u and spin energy at least −14v (`star` bounds twice this number, −2(12 + 2)). Each touching pair is counted twice, so a nucleon has at least −7(u + v). Motion only adds.
- **Joining always gains,** for pieces held still, when it is done well. Take a direction in which no two places tie. Put the extreme place of one piece next to the opposite extreme place of the other, along the neighbour step that is longest in this direction. Then exactly one pair touches across the join. Take both pieces in their lowest states. The mean energy of the touching pair is a product of two mean vectors, and turning the labels of one piece makes it at most zero. If it is below zero, this is a gain. If it is zero, the product is still not a state of fixed energy: the pair energy gives zero on it only if it is a spin singlet across the join, which a product is not. So the lowest energy is strictly lower. Hence growth never stops here.
- **Large pieces win.** Two nucleons have at least −1.5(u + v) each, three −1.33(u + v), four −2(u + v), for a square. On a large square layer the isospins and the spins can each take their lowest state, and each nucleon has −2.678(u + v). This uses the known energy −0.6694 of the square antiferromagnet.
- **The lowest pair is wrong.** Two touching nucleons can have T = S = 0, with a gain of 3u + 3v. The deuteron labels gain 3u − v.

## 5. K2 with motion

Now G = u/t is a free number. A state with S = 1 and T = 0 is even in space, and one with S = T = 0 is odd. An odd state costs more motion. So motion can put the deuteron labels lowest.

**Two nucleons on the infinite network.**

| v/u | (0, 1) bound for G above | (0, 1) is the lowest pair for G below |
|---|---|---|
| 1/12 | 2.67 | 13.8 |
| 1/6 | 2.75 | 7.8 |
| 1/4 | 2.84 | 5.7 |
| 1/3 | 2.93 | 4.7 |
| 0 | 2.60 | no limit found up to G = 24 |

Here v/u = 0 is outside the range asked about, and is kept as a check.

The first column is 7.802/(3 − v/u), from the exact threshold of the earlier note. The second is numerical.

**Up to four nucleons, and the large layer.** Energies in units of u. Pairs: infinite network. Three and four: periodic box L = 5. Layer: an upper bound for each nucleon, −2.678(1 + v/u) + 12/G.

| v/u | G | pair (0, 1) | pair (0, 0) | three | four | four, for each nucleon | layer, for each nucleon | layer lower? |
|---|---|---|---|---|---|---|---|---|
| 0 | 3 | **−0.051** | 0 | −0.422 | −0.825 | −0.206 | 1.322 | not shown |
| 0 | 4 | **−0.358** | 0 | −0.669 | −1.272 | −0.318 | 0.322 | not shown |
| 0 | 6 | **−0.945** | −0.191 | −1.154 | −2.140 | −0.535 | −0.678 | yes |
| 0 | 8 | **−1.347** | −0.769 | −1.548 | −2.894 | −0.723 | −1.178 | yes |
| 0 | 12 | **−1.823** | −1.446 | −2.095 | −4.268 | −1.067 | −1.678 | yes |
| 0 | 24 | **−2.376** | −2.194 | −2.905 | −6.056 | −1.514 | −2.178 | yes |
| 1/12 | 3 | **−0.033** | 0 | −0.409 | −0.802 | −0.201 | 1.099 | not shown |
| 1/12 | 4 | **−0.312** | 0 | −0.643 | −1.230 | −0.307 | 0.099 | not shown |
| 1/12 | 6 | **−0.879** | −0.385 | −1.114 | −2.082 | −0.520 | −0.901 | yes |
| 1/12 | 8 | **−1.273** | −0.994 | −1.511 | −3.041 | −0.760 | −1.401 | yes |
| 1/12 | 12 | **−1.744** | −1.686 | −2.103 | −4.821 | −1.205 | −1.901 | yes |
| 1/12 | 24 | −2.292 | **−2.444** | −3.142 | −6.703 | −1.676 | −2.401 | yes |
| 1/6 | 3 | **−0.018** | 0 | −0.399 | −0.785 | −0.196 | 0.876 | not shown |
| 1/6 | 4 | **−0.268** | 0 | −0.621 | −1.194 | −0.299 | −0.124 | not shown |
| 1/6 | 6 | **−0.813** | −0.591 | −1.079 | −2.052 | −0.513 | −1.124 | yes |
| 1/6 | 8 | −1.200 | **−1.224** | −1.507 | −3.670 | −0.917 | −1.624 | yes |
| 1/6 | 12 | −1.665 | **−1.928** | −2.401 | −5.474 | −1.369 | −2.124 | yes |
| 1/6 | 24 | −2.209 | **−2.693** | −3.468 | −7.367 | −1.842 | −2.624 | yes |
| 1/4 | 3 | **−0.008** | 0 | −0.392 | −0.775 | −0.194 | 0.653 | not shown |
| 1/4 | 4 | **−0.226** | 0 | −0.602 | −1.168 | −0.292 | −0.347 | yes |
| 1/4 | 6 | −0.749 | **−0.805** | −1.051 | −2.586 | −0.646 | −1.347 | yes |
| 1/4 | 8 | −1.128 | **−1.456** | −1.780 | −4.308 | −1.077 | −1.847 | yes |
| 1/4 | 12 | −1.587 | **−2.171** | −2.709 | −6.130 | −1.532 | −2.347 | yes |
| 1/4 | 24 | −2.129 | **−2.939** | −3.796 | −8.031 | −2.008 | −2.847 | yes |
| 1/3 | 3 | 0 | 0 | −0.389 | −0.770 | −0.193 | 0.430 | not shown |
| 1/3 | 4 | **−0.187** | 0 | −0.588 | −1.152 | −0.288 | −0.570 | yes |
| 1/3 | 6 | −0.686 | **−1.025** | −1.257 | −3.203 | −0.801 | −1.570 | yes |
| 1/3 | 8 | −1.056 | **−1.692** | −2.063 | −4.952 | −1.238 | −2.070 | yes |
| 1/3 | 12 | −1.509 | **−2.416** | −3.022 | −6.788 | −1.697 | −2.570 | yes |
| 1/3 | 24 | −2.047 | **−3.191** | −4.126 | −8.696 | −2.174 | −3.070 | yes |

Bold: the lowest pair. A zero means not bound, or bound by less than about 0.02/G. The pair (0, 1) at v/u = ⅓ and G = 3 is just bound by the threshold.

*What the last column shows.* Where the layer is lower than every piece of up to four, a large enough piece cannot be split into such pieces without loss. So some piece of more than four is bound. It does not show that the large piece is the best one, nor that growth goes on for ever. Where the column says "not shown", nothing follows.

*Errors.* For four nucleons the box makes the energy too low, in all the data. For three it has both signs, up to 0.05 for the larger G, which is far less than the distance to the layer. The total momentum is zero in all runs. A reader tried other momenta at a few points, and the largest gain was 0.004.

**Outcomes,** for the four positive ratios.

| question | layer does not win: G = 3, and G = 4 for v/u ≤ 1/6 | window: (0, 1) lowest and the layer wins | G above the window |
|---|---|---|---|
| lowest pair is (0, 1) | yes | yes | no |
| two neutrons bound | no | no | no |
| three nucleons above the pair (0, 1) | not decided | yes at v/u = 1/12 and G = 12, else not decided | yes |
| four above two deuterons | not decided | yes at v/u = 1/12 and G = 12, else not decided | yes |
| fifth nucleon bound to helium-4 | not in the box L = 3 | not decided | not decided |
| six below helium-4 and a deuteron | not in the box L = 3 | in the box L = 3: yes at 1/12 for G = 8 and 12 and at 1/6 for G = 6, no at the other points | yes, in the box L = 3 |
| more than four bound | not shown | yes (this is how the column is defined) | yes |
| growth stops | not decided | not at four, later not decided | not at four, later not decided |
| energy for each nucleon bounded | yes | yes | yes |

*The window with both.* From the table: v/u = 1/12 at G = 6, 8, 12; 1/6 at G = 6; 1/4 and ⅓ at G = 4. At v/u = 1/12 and G = 12 outcomes 1 to 3 of the earlier pattern hold, and helium-4 is above tritium and above two deuterons. Only the stop is lost. Here the lowest states were checked: three nucleons have T = S = ½, and four have T = S = 0. The energies are pair (0, 1) −1.744 against −1.686 for (0, 0), three −2.103, four −4.821, layer −1.901 for each nucleon.

FIVESIX
**Without numbers from boxes.** Pieces of up to four have at least −2(u + v) for each nucleon, whatever the motion. So the layer wins for G > 17.7/(1 + v/u) (`layer_iff`). For v/u = 1/24 this is G > 17.0, and the (0, 1) pair is lowest up to G = 25.9. So the window does not depend on the boxes there.

## 6. The changes compared

| change | new numbers | more than four | the stop |
|---|---|---|---|
| K1: C only | the cost K | no, under the premise of section 3 | at four |
| K2, held still: C and A | none | yes | never, and the lowest pair has spin 0 |
| K2 with motion | G | yes, at the latest from G between 4 and 6 on | not at four, later not decided |

So the exact range for v/u survives the change in one respect: for 3v ≤ u neutrons alone do not bind. It no longer says alone which pair is lowest: that now depends on v/u and G together.

**What is missing is a stop, or a proof that there is none.** In the paper the electric charge acts against growth and is left out here. It acts on protons only, so it can limit heavy nuclei. It is not computed in this note.

## 7. Choices and limits

- K2 takes the face-centred network and its nearest neighbours (N47, N48), and one nucleon on each place. That the turn between two nucleons acts only when they touch is a premise. Near q = 1, leading order.
- Spin enters with its own unit v > 0, as in the exact range. It is not derived.
- Total momentum zero only. Boxes up to L = 5 for four nucleons, 4 for five, 3 for six.
- The isospin and spin of the lowest states of three to six nucleons were read off only at v/u = 1/12 and G = 12, for three and four. All runs take the smallest |T_z| and |S_z|, which contain every T and S.

**Literature.** The model is a t–J model with two labels, like a spin-orbital model. The energy of the square antiferromagnet: A. Sandvik, Phys. Rev. B 56 (1997) 11678, from general knowledge. G. N. Watson, Quart. J. Math. 10 (1939) 266, for the threshold. No new search was made.

**Lean and scripts.** `QOU/Nuclear/AboveHelium.lean`. By hand: the table of section 3, the join argument, the lowest states of four held nucleons, and the step from a layer to a bound piece. Scripts `two_all.py`, `cross.py`, `fewls.c`, `run.sh`, `tab.py` in the project folder `nuclear-bond-gain/above-helium`, floating point. At v/u = 0 they give the numbers of the earlier note, for two to four nucleons and for five at L = 3. A first run for five nucleons gave wrong, too low values from rounding; the symmetry is now restored at every second step. The first stopping rule could stop too early, so the runs were repeated with at least 70 steps, and one energy in the tables' data changed by 0.04 (three nucleons, L = 4).

Reviewed once by an independent reader, who found no error in the pair energies, the bounds, the held states, the layer state and the limits for the lowest pair. Twenty points were corrected. The main one: an earlier version said that growth never stops with motion, which does not follow. The corrected text was not read again.
