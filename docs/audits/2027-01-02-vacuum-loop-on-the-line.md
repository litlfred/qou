# The vacuum loop round the charge line

Date: 2027-01-02. Status: research note, draft. Work item `qou-vwl3`. No page text.
Owner, 2027-01-02, relayed by the swarm manager: *"why not for L do non-abelian stokes calucation wtih vacuum loop / cup-mirrior? what gets pushed to the vacuum is the empty loop that is the complmenet in tetraehdeal of light/charge"*.
Follows `2027-01-02-where-a-length-enters.md` and `2027-01-02-surface-of-the-strands.md`.

## 1. Rules, fixed before the pages are read for this

**The claim to test** (swarm manager, by hand, not independently read). Let `U` be the twist of the unit charge. A loop of charge `m` with framing −1 round a line of charge `n` has the weight `U^(−m² + 2mn)`. The sum over `m` is `U^(n²)` times a constant. One such loop on each face would give light a cost quadratic in the charge, and form A: `α = c ln q / 2π`.

- **V1. Identity.** It is stated for a finite group of charges over every commutative ring, and for whole-number charges with `q > 1`. It is proved in Lean, or called unproved.
- **V2. Sign.** A cost has weight < 1 for charge ≠ 0. The sign of the framing must come from a page (mirror, dual body, complement). If it is picked because the sum converges, or because a cost is wanted, it is *chosen*.
- **V3. Sign, general test.** I ask for *all* non-negative weights of the loop, not only the Gaussian one, whether a sum with real linking can give a cost at all.
- **V4. Framing.** The framing that the complement gives is computed from the cells, not assumed. The cases 0, +1 and −1 are all worked out.
- **V5. Number of loops.** The loops of the complement of the edges are counted for a general triangulation of the three-sphere, and compared with the numbers of faces, edges and tetrahedra, also under the move from 2 to 3 tetrahedra.
- **V6. Electric or magnetic.** Form A or B is decided by what `n` is on the pages. If both readings fit, both are written down and none is picked.
- **V7. Length.** If no page gives the length to which the value belongs, that is said.
- **V8. Value.** Forms A and B were evaluated in the earlier note. No new number is computed here. Nothing is varied to come near a measured value. Because both values are known to me, no choice may be supported by them.
- **V9. Verdict.** Each step gets one word: *proved*, *chosen*, *open* or *refuted*.

**Known to me beforehand:** the chain of loops of Roberts for state sums, in which every loop has framing 0 and is coloured by the sum over all charges; and the Villain form of lattice light.

## 2. Result in short

1. **The identity is right** (Lean). A loop of framing −1, summed over all its charges, gives a line of charge `n` the factor `U^(n²)`.
2. **The idea as stated is refuted as a cost of light.** The factor is larger than 1 for `n ≠ 0`. This is not a matter of the framing: *no* vacuum loop with non-negative weights, equal for `m` and `−m`, and with a positive linking factor can ever cost a charge anything (Lean).
3. **The complement gives framing 0, not −1.** The framing −1 is chosen. With another framing the coefficient is another one.
4. **The complement does not give one loop per face.** A three-sphere of `N` tetrahedra has `2N` faces, but the complement of its edges has `N + 1` independent loops.
5. **One nearby form does give a cost:** the loop runs round the face and *measures the field through it*, as in the Stokes theorem. On a hypercubic lattice it is form A. It needs five choices that no page makes (section 6).
6. So form A is not derived. It is now joined to a known lattice model, with its choices named.

| step | verdict |
|---|---|
| completing the square | proved |
| the factor is a cost | **refuted** for non-negative weights, equal for `m` and `−m`, and positive linking |
| framing −1 from mirror, dual body or complement | chosen; the cells give 0 |
| one loop per face from the complement | **refuted** |
| form A rather than B | A if the loop is electric and the lattice is hypercubic; the strength itself is open |
| length of the value | open, no page |

## 3. The identity

Let `Q(m)` be the twist of the charge `m`, and `B(m, n)` the full turn of `m` round `n`, with `Q(m − n) B(m, n) = Q(m) Q(n)`. For whole charges `Q(m) = U^(m²)` and `B(m, n) = U^(2mn)`.

- **Finitely many charges, every commutative ring:** `∑_m Q(m)⁻¹ B(m, n) = Q(n) · ∑_m Q(m)⁻¹` (Lean `sum_framing_neg_one`).
- **Infinitely many:** each term is `Q(n)` times the term of `m − n` without a line (Lean `term_framing_neg_one`). So the sums agree by a shift, whenever the sum without a charge converges (this step by hand). With real `U > 1` it does.
- **A subgroup of charges** is the same statement for that subgroup. Then `n` must lie in it. If the loop runs only over multiples of `d` and `n` is not one, the factor is not `U^(n²)`.

**What it means.** The loop changes the framing of the line by one full turn. That is the blow-down of an unknot of framing −1, as on the page `kirby-moves-chain-surgery`. So `U^(n²)` is the twist of the line itself, and not a new energy.

## 4. The sign

**With `q > 1`.** The sum converges only for a negative framing. Then the factor is `U^(n²) > 1`. With a positive framing the factor would be below 1, but the sum has no value. So convergence and cost exclude each other.

**With `|U| = 1`.** For finitely many charges the factor is a phase. It has size 1 and costs nothing. (The constant sum can be zero; then the factor says nothing.)

**General test (V3).** Let the loop have any weights `w(m) = w(−m) ≥ 0`, and let `x > 0` be the full turn of the unit charge round the line. Then

`∑ w(m) (x^m + x^(−m)) ≥ ∑ 2 w(m)`,

because a positive number and its inverse add up to at least 2 (Lean `charge_not_suppressed`, for finite sums; limits keep the inequality). So the sum is smallest for the line that is *not* charged. The vacuum loop favours charge. If `m` and `−m` have different weights, one sign of the charge can be suppressed, but then `n` and `−n` together still do not fall below twice the value at `n = 0` (by hand). No choice of weights, framing or unit repairs this while the linking factor is a positive number.

**Does a page fix the sign?**
- *Mirror.* The mirror image on the pages is the exchange of `q` and `q⁻¹`. It turns framing and linking round together. Applied to the loop and the line, it gives the divergent case. Applied to the self-crossing of the loop alone, it is a choice. A body and its mirror together give `U^(n²) · U^(−n²) = 1`, no effect. For `q > 1` this is formal, because the sum of the mirror has no value.
- *Cup and cap.* The page `facet-lids` gives them the conductances `q⁻¹` and `q`. It says that this "defines an electrical network and nothing more".
- *Complement.* See section 5: the framing is 0.

None fixes it. I searched the five volumes for a vacuum or empty loop, the Kirby colour, the state sums of Turaev–Viro and Crane–Yetter, the dual body and the mirror with cup or cap. Only the Kirby page has the sum.

## 5. The complement in the tetrahedra

**Framing.** The loop that goes once round an edge bounds a small disc, and the disc meets the edge once. A loop round a face bounds that face. Pushed along the disc, along the face, or along the surface round the edges, each of these loops has linking number 0 with itself. So the cells give framing **0**. The mirror of 0 is 0.

**What framing 0 does.** `(B(a, n) − 1) · ∑_m B(m, n) = 0` (Lean `sum_framing_zero`). So for finitely many charges over a ring without zero divisors the sum is zero for every line that some charge sees. The Kirby page calls this the killing property. With real `q > 1` the sum has no value. In the chain of loops of Roberts every loop has framing 0, and the result knows no size and no strength. That is the theory without light.

**Other framings.** With framing `−f` and `n` a multiple of `f` the factor is `U^(n²/f)`. So the coefficient depends on the framing. Choosing −1 also chooses the strength.

**Number of loops.** In a triangulated three-sphere with `V` corners, `E` edges, `F` faces and `N` tetrahedra, `V − E + F − N = 0` and `F = 2N`. The complement of the edges is a thick network, and it has `E − V + 1 = N + 1` independent loops.

| | `N` | faces | edges | independent loops |
|---|---|---|---|---|
| boundary of the 4-simplex | 5 | 10 | 10 | 6 |
| after a move 1 → 4 | 8 | 16 | 14 | 9 |
| after a move 2 → 3 | 9 | 18 | 15 | 10 |

- The statement "the complement is a solid torus with one core" holds for *one* unknotted loop, for example the edge of one face. It does not hold for all faces at once.
- So there are about half as many independent loops as faces. A factor for each face counts the loops almost twice.
- A move from 2 to 3 adds one tetrahedron, two faces and one loop. A cost on each face is therefore not kept by the move. This agrees with the re-gluing result of the note on lengths.

## 6. The nearby form that does give a cost

Keep the loop and its weight, and change what it meets. Let a loop of charge `m` run round a face. By the Stokes theorem it measures the field through the face. If `θ` is that field and the loop answers with the phase `e^(imθ)`, the sum is

`∑_m U^(−m²) e^(imθ)`.

This is the Villain form of lattice light. It is positive, largest at `θ = 0`, and a cost of the field. Here the cost sits on the charge `m` of the loop, `U^(−m²) < 1`, with the right sign. In the lattice form the weight is `exp(−g² m²/2)`. So `g² = 2 ln U = 2c ln q`, and `α = g²/4π = c ln q / 2π`: **form A**.

It answers two of the objections. There is one variable for each face by construction, and the sign is right. It needs five choices:

1. **The phase.** The line `L` turns by a phase in an outer field. In the book a full turn with `L` is a power of `q`, a positive number. By section 4 a positive number cannot do this. I found no page that gives `L` such a field.
2. **The number of turns.** The weight of a loop round a face is exactly one inverse self-crossing. The cells give framing 0, so weight 1. With `f` turns `g²` is `f` times as large.
3. **The charge.** The loop carries the electric charge, with `c = 3/4` from the premise of one scale. A loop of `L` alone has the twist `q^(1/30)`.
4. **The shape of the lattice.** The formula `g²/4π` is that of a hypercubic lattice. The lattice of the book (N64) is the star lattice. There the coefficient at long distance has another factor, `√5` by `2027-01-02-two-draft-texts-on-alpha.md`. So on the star lattice form A is another number.
5. **Space and time.** The faces in space and in time have the same weight.

**The book's clock explains the square, and no more.** By `def:categorical-time` and `thm:curl-is-twist` one turn of the charge `m` has the value `U^(m²)`, if `L` and its dual have the same twist and the loop value of `L` is 1. What does not follow:
- the number of turns: the clock allows every whole number `n`, which gives `U^(n m²)`, and no page says that a loop round a face makes one turn;
- the sign: the cost needs the inverse turn, and the page says that nothing in the balanced structure prefers a direction of time;
- the faces in space: they have no duration.

Choices 2 to 4 set the strength. Choice 2 is the same premise as in the note on lengths: the braiding of `L` is taken as the strength of the vacuum.

## 7. Form A or form B

The sum has a dual form, by exchanging the sum over `m` with one over the field: `∑_m exp(−a m² + imθ)` is, up to a constant, `∑_k exp(−(θ − 2πk)²/4a)`. Form B is the strength that belongs to `k`, the magnetic charge.

- On the pages `L` carries the electric charge. So if the loop is made of `L`, then `m` is electric, and the form is A.
- The linking of two electric charges is not a phase in ordinary light. Only an electric and a magnetic charge have one. In section 3 both `m` and `n` belong to `L`, which is the flat theory and not light.

So A goes with section 6, if its choices are made. I do not pick A for any other reason, and not for its value.

## 8. Length, and the other strands

**Length.** No page gives the size of the face. In four dimensions the classical cost does not depend on it, but the strength runs. So the value would belong to an unknown length. Open.

**Before the vacuum chooses a direction.** `c = 3/4` belongs to the electric charge, and rests on the premise of one scale. Before the choice there is no such charge.

- The loop of the line alone has the twist `q^(1/30)` under the same premise (the note on two charged bodies), and it sees only the hypercharge.
- A loop of `V` is a sum over its spins, with the quantum dimension as weight. Its full turn with another spin is again a sum of positive numbers and their inverses. Here the uncharged line has spin 0 and its argument is `q` and not 1. But `x^m + x^(−m)` grows with `x` for `x ≥ 1`. So the conclusion of section 4 holds for it as well, by hand: no cost.
- In the form of section 6 the inverse strengths add: `1/c = 4/3 = 1/2 + 5/6`, one part from `V` and one from the line. This is the ratio 3/8 of the one-scale premise and nothing new.

## 9. Value

Form A was evaluated in the earlier note (`1/α ≈ 80.3`). It was known to me before this work, and no step here rests on it. No new number is computed.

## 10. What was checked

- Lean: `QOU/Electromagnetism/VacuumLoop.lean`, no `sorry`. All over every commutative ring; the last one over every ordered commutative ring.
- By hand: the shift for infinite sums, the framings, the count `N + 1`, the framing `−f`, the dual form. The table of counts was also computed from the cells.
- Not shown: that no vacuum loop can ever give light its strength. Shown is that a loop that *links* the charge with a positive number cannot, if its weights are non-negative and equal for `m` and `−m`.

## Literature

- J. Roberts, *Skein theory and Turaev–Viro invariants*, Topology 34 (1995) 771–787. Cited for the chain of loops of framing 0, from memory. I could not open the text.
- J. Villain, *Theory of one- and two-dimensional magnets with an easy magnetization plane II*, J. Phys. France 36 (1975) 581–590. The form for light on a lattice is standard.
- R. Kirby (1978), R. Fenn and C. Rourke (1979), as cited on the page `kirby-moves-chain-surgery`.
