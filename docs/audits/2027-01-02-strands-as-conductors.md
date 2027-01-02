# Does the electrical network pay for a nuclear bond? (2027-01-02)

Bean qou-6ldx. Owner, 2027-01-02 15:11:51Z, on "nothing in the paper pays for a bond yet": *"electriucal network"*.
Continues [what pays for a nuclear bond](2027-01-02-what-pays-for-a-bond.md). Section 2 is the page `prop:network-prefers-swaps`; the rest is research only: no measured
value is used, and no alternative is chosen by its number.

**Answer.** Partly for the shape of the bonds; not yet for their size, nor for two neutrons.

- **It is a gain.** Read each strand between two nucleons as a conductor. Before the cost of the crossings, joining nucleons
  then always gains.
- **It prefers swaps to one-way loops.** At the same number of crossings, some choice of swaps does at least as well as the
  loop, in every network and for every `q` with positive conductances (Lean for tree and forest sums). Swaps make neutral
  bonds. This needs a free strand in the nucleons between. When all strands are in use and the gain is large, bonds that
  are not neutral can win.
- **It does not fix the strength.** In this reading a unit of network energy has no price in crossings. So "more than half a
  crossing for each strand" becomes a condition on that unit.
- **Two neutrons bind exactly as strongly as a deuteron,** because every strand is given the same conductance.
- **The paper has one network that does separate them,** the Kirchhoff–Tellegen port matrices. It rests on a reading that is
  not yet defined (section 5).

## 1. What the paper has

| Result | What it gives |
|---|---|
| `prop:kron-reduction` item 6 | Rayleigh: more conductance, less resistance |
| `prop:vacuum-network-principles` | Tellegen, Thomson, Rayleigh's variation formula |
| `prop:electrical-collision-rewrite-bridge` item 3 | a contact of strength `y` lowers the resistance by `αy/(1 + βy)`; this times `−κ` is used as an inward energy, with `κ` free |
| `prop:tetrahedral-simplicial-network-saturation` item 4 | the sum of `αμ/(1 + βμ)` over the eigenvalues `μ` is less than `α/β` for each nucleon; the page reads it on nuclear contact graphs |
| `kirchhoff-tellegen-ckm-light-binding`, its signs and its port-reduction reading | port matrices `1 + L(δχ) + G` for two to four nucleons, binding from the logarithm of the determinant. The conductance differs for nn and np, and np has a gyrator `G` as well |
| `mtower-network-reading` | conductances on a nucleus graph do not supply the binding of helium-4 |
| Lean `MTower/ContactSpectralFunctionalReal`, `LogDetSubmodularReal` | the energy `log det(1 + zL)`, with `log(1 + 2z)` for a pair, and each further contact adding less |
| matrix-tree theorem, *Electrical Networks* chapter 9 | the Kirchhoff cofactor is the sum over spanning trees |
| Lean `FluidDynamics/AetherNetworkShunt` | a conductance to ground `[2] − 2`, derived for the fusion graph of the two-state strand, not for nucleons |

Only the port matrices come with an energy scale, under their reading. Earlier nuclear tests were negative:
`2026-07-18-deltalambda-saturation-det-ceiling.md` (log det on complete graphs), `2026-12-05-edge-share-from-network-impedance.md`
and `2026-12-05-repulsive-strength-network-conductance.md` (conductance one for every contact),
`2026-12-05-edge-share-weighted-face-response-networks.md` (weighted by bond strength) and `2026-12-06-contact-graph-determinant.md`
(spanning trees). They compared sizes with data. None asked what an exchange of strands costs. The earlier list of gains
did not contain the network.

Outside literature: Klein and Randić (1993) for resistance distance; the closed forms for paths and cycles in section 2
are standard. I did not search for the comparison of section 2, so no claim of novelty.

## 2. Swaps against a loop

An exchange puts conductance `c` on a pair of nucleons for each strand it carries between them, in either direction. Three
network energies are compared. Each is a gain `κ` times

- **T:** the logarithm of the sum over spanning trees;
- **G:** `log det(1 + L/m)`, every nucleon joined to ground by `m`;
- **C:** the sum of `βμ/(1 + βμ)`, the saturating one.

A loop through `ℓ ≥ 3` nucleons costs `ℓ − 1` crossings and puts one conductor on each of `ℓ` bonds. The `ℓ − 1` swaps along
all its bonds but one cost the same and put two conductors on each.

**Theorem** (Lean `QOU/Nuclear/NetworkPrefersSwaps.lean`, over any ordered commutative ring). Let the rest of the network
be any nonnegative conductances. Take a sum of products of conductances over edge sets without cycles. Averaged over the
bond left out, the swaps give at least as much as the loop (`swaps_ge_loop`), so some choice of it does at least as well
(`exists_swaps_ge_loop`, `tree_swaps_ge_loop`).

*Why.* A tree cannot use all `ℓ` bonds of the loop. If it uses `k < ℓ` of them, it survives for `ℓ − k` of the `ℓ` choices, and
each time counts `2^k`. And `(ℓ − k) 2^k ≥ ℓ`.

This covers **T** by the matrix-tree theorem, and **G** with the ground as one more vertex, by expansion over rooted
forests. The step from the determinant to the sum is quoted, not joined in this Lean file.

**The same for C, and for the logarithms** (by hand, with one step in Lean). Ground every nucleon, and let `i` be the currents
of the loop network for given sources. Leave out one bond and send its current back round the loop, through the other
bonds, which now have half the resistance. Averaged over the bond left out, the energy on the loop is
`Σ i² − (Σ i)²/ℓ`, which is at most `Σ i²` (Lean `average_rerouted`, `average_rerouted_le`). By Thomson's principle the true
currents have no more energy. So the average of the inverse of the grounded Laplacian is no larger for the swaps, and its
trace gives **C**. Integrating over the ground conductance gives **G** for the average of the logarithm, and **T** in the limit
of no ground. A search over random networks found no counterexample.

**An isolated loop ties in plain resistance.** Add the effective resistances over all pairs of nucleons. The loop with one
conductor and the path with two give the same sum, `(ℓ³ − ℓ)/12` (by hand).

**The price of a swap is a strand.** A nucleon inside the path uses two strands, and in the loop one. With three strands each
this matters when all strands are used (section 3).

**The direction is not seen.** Two equal one-way loops on three nucleons and three swaps give the same network. The loops
cost four crossings and the swaps three. In general, if all conductances of a network
are even, swaps can give it. Among the exchanges that give it and leave no strand moving inside a nucleon, they cost least, by the earlier theorem, because they move equally many strands.

## 3. How large must the gain be?

Take `c = 1`; only `c/m` enters **G**.

- **One bond.** A swap between two lone nucleons gains `κ log(1 + 4/m)` in **G** and costs 1. So it pays when
  `κ log(1 + 4/m) > 1`. In **T** the gain is unlimited, since separate nucleons have no spanning tree at all.
- **More strands.** A second swap on the same bond gains `κ log((m + 8)/(m + 4))`, which is less than `κ log 2`. So the gain grows
  with the number of strands, but each pair adds less.
- **Consequence.** If `κ log 2 ≤ 1`, a second swap on the same bond does not pay, in any network in **T** or **G**. (Adding
  conductance 2 beside an existing 2 multiplies the sum by at most 2.) So among exchanges by swaps, one strand pair for
  each bond is enough. By hand. For all exchanges this was checked only up to five nucleons (numeric).

All exchanges of two, three and four nucleons with three strands each, for **G** with `m = 1` (the cases
from a floating-point scan that is not kept in the repository, then exact thresholds):

| Nucleons | Cheapest exchange as `κ` grows |
|---|---|
| 2 | none; one pair from 0.62; two pairs from 1.70; three from 2.72 |
| 3 | none; one bond from 0.62; two from 0.70; triangle of neutral bonds from 1.18; a second pair on one bond from 2.21; **bonds that are not neutral from 3.83** |
| 4 | none; two separate pairs from 0.62; three bonds from 0.82; four from 1.03; the full tetrahedron, six neutral bonds, from 1.70 |

- **C** gives the same order with other thresholds. **T** does so from the first connected exchange on. In all of them the cheapest exchange is neutral until `κ` is large,
  and for four nucleons it is neutral in the whole range tried.
- The last step for three nucleons is the limit on strands. Nine strands are odd in number, so swaps leave one unused, and
  loops use it.
- **Seven nucleons, T.** One conductor on each of the 21 pairs has `7⁵ = 16807` trees. Seven triangles give this network for 14
  crossings; the circle of the earlier note, with its own directions, needs 15. The best ten swaps found have 7488 trees and
  cost 10 (random search). Against these the triangles win for `κ` above about 4.9 and the circle above about 6.2.
- **The tetrahedron and the deuteron fill up together.** In **G**, going from four bonds to six in the tetrahedron, and from one
  pair to two in the deuteron, pays from the same `κ = 1/log((m + 8)/(m + 4))` (by hand). So, except at that one value, the network
  does not give one pair in the deuteron and six bonds in helium-4 at once.

## 4. Which `q`

Only the sign of the conductances is used, so the preference for swaps holds for every `q` for which they are positive. No
threshold like 1.4656 appears. `q` enters only if `m` or `κ` depends on it. With the ground `[2] − 2` of the fusion graph, which is
a different network, `m` tends to zero at `q = 1` and one bond is then almost free. That transfer is not derived.

If crossings are read as signed conductances, as in the collision network of the paper, a positive and a negative crossing
on the same pair cancel. Then the theorem does not apply.

## 5. What this changes

| Question | Bond operator `e` (earlier note) | Electrical network |
|---|---|---|
| Neutral bonds | by pairing strands | preferred over loops at equal crossings, if strands are free |
| One pair for each bond | not given | given among swaps if `κ log 2 ≤ 1` |
| Tetrahedron with six bonds | yes | only when the deuteron also has two pairs |
| Two neutrons | bound, 2 against 3 | bound as strongly as the deuteron |
| Unit of energy | `g`, open | `κ`, open |

**Smallest missing premises:** the unit `κ` in crossings; the conductance to ground `m`, or the choice of **T**; and something that
tells a proton from a neutron.

**The lead for the last one.** In the port matrices of the paper, np carries a skew gyrator and nn a negative conductance. For
two nucleons the gyrator multiplies the determinant by more than one and the negative conductance by less than one. So
np gains and nn loses, which is the difference that counting strands cannot give. This is conditional: the operator on the
strands that should reduce to these matrices is not defined, and it cannot be symmetric
(`rem:kirchhoff-tellegen-port-reduction-reading`). The theorem of section 2 is for positive symmetric conductances and does not
cover it. The next question is whether an exchange of strands gives such a gyrator, for a proton and a neutron only.

**With the positivity rows of the q-ILP.** The proposal for the q-ILP with
exchanges (branch `claude/q-ilp-exchange-proposal-2027-01-02`) shows that at `q = 1` at least one strand must stay where it is. That holds for loops and swaps alike as long as
one strand is free, so it does not change section 2. It does exclude an exchange that moves every strand, and for two
nucleons it allows exactly two swaps or none. The tables of section 4 do not use these rows.
