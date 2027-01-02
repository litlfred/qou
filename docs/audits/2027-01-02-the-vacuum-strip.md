# The vacuum strip: where the leak of the cable comes from, and what it fixes

Date: 2027-01-02. Status: research note. Work item `qou-vwl3`. No page text.

Swarm manager #2, after #23029: the open question is "why does the vacuum have this admittance". `prop:colour-ladder-massive-kenyon-chain` has two things that bear on it:
- item 5: the leak m² = [2] − 2 = 2t² is the conductance from the middle row of a strip to two grounded rows, "the transverse Dirichlet mass of a massless strip";
- the ladder is that of the unknot's colour values: the determinant on k sites is [k + 1].

Questions: (1) is the strip's transverse conductance the same object as Z₀/2 in the page's network of light, or only the same picture; which t does the network of light allow, and is 2t² = [2] − 2 then forced or chosen; (2) does a page say which colour the vacuum loop takes, or is nine put in by hand; (3) the length of the box and the meaning of its two ends. Count the choices.

## 1. Rules, fixed before the results are written

*Known to me beforehand:* the manager's message; the whole of `prop:colour-ladder-massive-kenyon-chain` (items 1–8) and `rem:colour-tower-ladder`, read just now; the notation register's entry "the unknot is called the vacuum loop"; my own notes #23029 (§§3, 11: Z₀ = 2√(a·a_s), the cable q·K) and `2027-01-02-cup-cap-and-the-number-eight.md` §8 and `2027-01-02-fold-stokes-count.md` §7 (no rule fixes the colour 8). While reading item 5 I noted, without computing anything else, that Kenyon's two weights cot θ and tan θ have product 1.

- **V1.** The strip and its weights are taken from item 5 of the page, the network of light from `2027-01-02-light-as-a-network-of-the-line.md` and #23029. "Same object" means: the same edges, the same two weights, the same constant. Agreement in picture only is stated as such.
- **V2.** Any condition on q that a comparison would impose is stated as a condition and not solved (owner ruling 2026-08-02: nothing derives q).
- **V3.** Lean over a commutative ring where it is short; the rest by hand or script, marked.
- **V4.** Which colour and which box are on a page, and which are put in by hand, is said for each. The choices are counted at the end; none is made because of a number.

## 2. Results in short

1. **Same picture, not the same object.** The strip fixes only the *ratio* of its two weights, b/a = t². Kenyon's weights cot θ and tan θ have product 1 for every θ. In the network of light the same two numbers are the speed √(a_t/a_s) (a ratio) and half the impedance Z₀/2 = √(a_t·a_s) (a product). So the leak m² = 2t² is a statement about the speed or the aspect of the cells. It says nothing about the impedance, and the impedance is the part that carries α. The strip gives no admittance of the vacuum.
2. **t is fixed by q, and the page calls it a hypothesis.** 2t² = [2] − 2 gives t = (q^{1/2} − q^{−1/2})/√2, a half power of q and √2. The network of light's choice "the same weight in space and in time" (square cells, t = 1) would instead be a condition on q. It is not used and not solved.
3. **The network behind the leak is not unique.** The page's own triangular strips (item 8) give the same ladder along a whole curve. The square strip is one point of it.
4. **Nine is put in by hand.** The ladder is that of the vacuum loop's colour values: the determinant on k sites is [k + 1], and the corner response [n]/[n+1] is a ratio of two loop values. No page says which colour the vacuum loop takes.
5. **The box.** N interior sites, N + 1 row edges and 2 cross edges. The step from 8 to 9 sites lengthens the box by one cell. The page gives no unit of length. The grounds are forced: without a ground the ladder cannot be realised at all (page item 6). Where they sit is the page's construction. That the ends are the boundary of the surface, or a cap and a cup, is on no page.

## 3. Item 1: the strip and the impedance of the vacuum

**What the page proves.** Item 5, Lean `KenyonChainKron.strip_dirichlet_eq_ladder`: on the box {0, …, N+1} × {0, 1, 2} with conductance t⁻¹ on the row edges and t on the cross edges, the Dirichlet Laplacian on the middle row, times t, is the colour ladder T when 2t² = [2] − 2. More generally, with row conductance a and cross conductance b, `TriangularStrip.tri_dirichlet_eq_ladder` at d = 0 gives a⁻¹·L = T under 2b = ([2] − 2)·a.

**What that fixes** (Lean `VacuumStrip`, over a commutative ring; script N = 2..10):
- `mass_condition_scale`: the condition 2b = m·a is unchanged when a and b are multiplied by a common unit s. So only the ratio b/a is fixed. The product a·b is not.
- `kenyon_weights`: Kenyon's critical weights a = t⁻¹, b = t (cot θ and tan θ, the discrete Hodge star of a rectangle with sides in the ratio t) have a·b = 1 for every t. For them the condition is 2t² = m.
- `mean_and_ratio`: a pair of costs is fixed, up to sign, by its product and its ratio together.

**The comparison with the network of light** (#23029 §3). There the two costs are a_t (an edge in time) and a_s (a face in space), and:
- Z₀/2 = √(a_t·a_s), the product, carries α = √(a_t·a_s)/2π;
- √(a_t/a_s) is the speed in edges per tick, the ratio.

So the strip's condition is a condition on the ratio. The strip leaves the product free, and Kenyon's weights set it to 1 as a normalisation of the Hodge star. The product is the part that carries α. This holds whichever direction of the strip is read as time: the product a·b is symmetric in the two directions.
- *Same picture:* the middle row sees two grounded rows in parallel, as a sheet sees the vacuum on both sides, 2/Z₀.
- *Not the same object:* the strip is a static network with one constant (the normalisation of the Hodge star). Z₀ combines the electric and magnetic costs. The mass 2t² is a ratio, Z₀/2 a geometric mean.
- *So:* the strip explains the leak (a massless field in a strip with two grounded sides needs no charged pair), but it does not explain an admittance of the vacuum.

**Which t the network of light allows.**
- The network note takes "the same weight in space and in time" as a choice (one edge per tick, its §3 and §9 item 5). It does not restrict the angle θ otherwise.
- For the strip, t is fixed by q through 2t² = [2] − 2, t = (q^{1/2} − q^{−1/2})/√2 (script). The page itself says "such a t is a hypothesis". It needs a square root of ([2] − 2)/2, which brings in q^{1/2} and √2.
- Square cells, t = 1, would be the network of light's "same weight" on the strip. With the mass condition this would be a condition on q. It is not used and not solved (V2).

**The network behind the leak is not unique.** Item 8 of the page: the triangular strips with b = x, d = y and a = (1 − xy)/(x + y) give T on the whole curve 2(x + y)² = m(1 − xy). The square strip is its point y = 0. The script checks a point with y = 1/5. So "the strip" is one choice among a one-parameter family, even before t.

## 4. Item 2: the colour of the vacuum loop

- `rem:colour-tower-ladder`: the quantum dimensions Δ_k = [k + 1] (the Jones–Wenzl traces) satisfy [k + 2] = [2][k + 1] − [k]. Their ladder has shunt [2] − 2 and series 1. The notation register calls the unknot the vacuum loop. So [k + 1] is the value of a vacuum loop in the colour with k + 1 states.
- On k sites the determinant of T is [k + 1], and the corner response [n]/[n + 1] is the ratio of the vacuum-loop values with n and n + 1 states (script, k ≤ 10).
- So 9 and 10 are values of vacuum loops with 9 and 10 states, and 1/([9][10]) is the change of that ratio from 8 to 9 sites.
- *No page says which colour the vacuum loop takes.* I read `rem:colour-tower-ladder`, `prop:colour-ladder-massive-kenyon-chain`, `vacuum-epsilon` (a reading about the loop's energy) and the notation register's entries. In the state sum of `prop:quantum-six-j-identities` every colour x is summed, with weight (−1)^x[x + 1] (`2027-01-02-fold-stokes-count.md` §7, `2027-01-02-ten-edges-of-two-joined-tetrahedra.md`), and no rule fixes the colour 8 (`2027-01-02-cup-cap-and-the-number-eight.md` §8; `fold-stokes-count` §7). So **nine is put in by hand**. It comes from the chain of eight and nine curves (`2027-01-02-chain-response.md` §3, item 4, the genus-4 reading), not from the vacuum loop.
- One difference worth keeping: in the state sum the loops with 9 and 10 states carry the signs +[9] and −[10]. In the ladder both enter with the sign +.

## 5. Item 3: the box

- The box has N interior sites on the middle row, N + 1 row edges along it and 2 cross edges across it. With cells of sides ℓ_x (row) and ℓ_y (cross), the Hodge-star weights are a = ℓ_y/ℓ_x and b = ℓ_x/ℓ_y, so t = ℓ_x/ℓ_y. The box is (N + 1)·ℓ_x long and 2ℓ_y wide: (N + 1)·t/2 widths. The page gives no unit of length.
- The step from 8 to 9 sites, 1/([9][10]), lengthens the box from 9 to 10 cells along the row (script).
- *Two further points (the checker's).* The strip's step is 1/([9][10]), without the factor 1/q of the chain: like the two-way cable, a strip with ordinary conductances has no direction, and the 1/q is the direction (#23029 §11 (2)). And the strip gives T only after division by the row conductance: L = a·T. So the true corner response is [n]/(a[n+1]), and the step is 1/(a·[9][10]). The number 1/([9][10]) is a resistance in units of one row edge, and that unit is exactly what `mass_condition_scale` leaves free. With Kenyon's weights, a = 1/t and the step is t/([9][10]). This is the same gap as in #23029: why one row edge should be one quantum of resistance, and half of Z₀ the response.
- *The ends.* The two outer rows and the two end columns are grounded. A ground is forced: every row sum of a Laplacian without ground is 0, while the rows of T sum to [2] − 1 at the ends and [2] − 2 inside (page item 6, script). So the mass always comes from a ground. Where the grounds are is the page's construction. That the end columns are the boundary of the surface, or a cap and a cup, is on no page I found (reading).

## 6. The choices, counted

1. The square strip as the network behind the leak: one point of the page's family of triangular strips (item 8).
2. The aspect t: fixed by q through 2t² = [2] − 2, which the page calls a hypothesis; it needs q^{1/2} and √2. The network of light's square cells would instead be a condition on q, not used.
3. The strip as the vacuum of light: a reading. Same picture, but the impedance, the part that carries α, is exactly what the strip leaves free.
4. The colour, 9 and 10 states: by hand (from the chain of curves).
5. The meaning of the ends: a reading. The ground itself is forced.
6. The factor 1/q of the chain: absent from the strip, which has no direction; it is the direction choice of #23029 §11 (2).
7. The unit of resistance: the strip's step is 1/(a·[9][10]), so 1/([9][10]) is measured in units of one row edge, the scale that `mass_condition_scale` leaves free; with Kenyon's weights it is t/([9][10]). Why that unit is one quantum of resistance is the gap of #23029.
So there are seven. Two of them (1 and 2) are choices on the page, two (3 and 5) are readings, one (4) is put in by hand, and two (6 and 7) are the open choices of #23029 seen again. None is made here, and nothing is compared with a measured value.

## 7. Verdicts

| step | verdict |
|---|---|
| strip Dirichlet Laplacian = T under 2b = ([2] − 2)a | cited (page item 5; Lean on the page) |
| the condition fixes the ratio b/a only; the product is free | proved (`mass_condition_scale`) |
| Kenyon weights: product 1 for every t; condition 2t² = m | proved (`kenyon_weights`) |
| impedance = product, speed = ratio; the strip fixes only the ratio | proved (`mean_and_ratio`: the squares, times other factors; with units the pair is fixed up to sign, and for positive costs it is unique) and by hand |
| strip = vacuum of light | same picture, not the same object |
| t = (q^{1/2} − q^{−1/2})/√2 | script; a hypothesis on the page |
| the network behind the leak is not unique | cited (page item 8), script |
| [k + 1] = vacuum-loop value; corner response a ratio of two | cited (`rem:colour-tower-ladder`), script |
| the colour 9 of the vacuum loop | by hand; no page |
| a ground is forced; its place and meaning | cited (page item 6); place by construction; meaning a reading |

## 8. Files

- `folio/quantum-observable-universe/lean/QOU/Electromagnetism/VacuumStrip.lean`: 10 theorems (3 in part one) over a commutative ring. lean-direct (`-DautoImplicit=false -s 65536`) exits 0 with no warnings; standard axioms only; no `sorry`.
- `docs/audits/scripts/vacuum_strip_check.py`: exact (sympy), 54/54 (24 in part one).

## 9. Part two: the sum of Hopf links, rules fixed before its results

Owner, verbatim, relayed by swarm manager #2: *"90 matter states that carry a charge.... needs to deform w/ colored jones poly?"* and *"and we have [ ] on non-abel stokes already"*. The manager's claims (exact, not read, target known):
1. the charged matter states as unknots in their colours give 6·[3][5] at half steps, not [9][10];
2. the Hopf link of colours 2 and k has value [2k], and Σ_{k=1}^{n} [2k] = [n][n+1], with weight 1 for each k (not [k] as in the Kirby colour);
3. [2k] = [k][k+1] − [k−1][k], so the sum telescopes, and h[2k] = s^{2k} − s^{−2k} (`FoldStokesCount.telescope_stokes`).
Tests: (a) who is the loop of colour 2; (b) does a page give all colours 1..n with weight 1 and a last colour; (c) is the sum the same object as the cable's det₈·det₉ by a page, or only the same number; (d) the factor q. Is nine by hand again?

*Known to me beforehand:* the manager's message; `kirby-moves-chain-surgery` (the Kirby colour, at a root of unity); `products-of-two-quantum-symmetric-powers` (the splitting of S^{μ₁} ⊗ S^{μ₂}, one part for each i); `FoldStokesCount.telescope_stokes`; `2027-01-02-fold-stokes-count.md`; `2027-01-02-vacuum-loop-on-the-line.md`. I noticed while reading the splitting page, before writing these rules, that for N = 2 the parts of S⁸ ⊗ S⁹ have 18, 16, …, 2 states. Nothing was computed.

- **V5.** "Colour k" means the irreducible with k states, value [k] on the unknot. The Hopf value [ab] for colours a and b is cited (Reshetikhin–Turaev; Kirby–Melvin), unless a page has it.
- **V6.** A sum, a weight or a last colour counts as given only if a page gives it. Otherwise it is marked *by hand*.
- **V7.** "Same object" means a map on a page (a splitting, an isotopy, a functor) that carries one to the other. Equal values alone are "the same number".
- **V8.** Lean over a commutative ring with q·q′ = 1, for every n. Rules V1–V4 still hold.

## 10. Part two: results

Lean (`VacuumStrip.lean`, over a commutative ring, q·q′ = 1 where needed, every n):
- `qnum_double`: [2m] = [m](q^m + q′^m);
- `qnum_gap`: [n+2] − [n] = q^{n+1} + q′^{n+1};
- `hopf_step`: [2(n+1)] = [n+1][n+2] − [n][n+1], the telescoping step;
- `hopf_sum`: [2] + [4] + … + [2n] = [n][n+1].

Script (n ≤ 12):
- the Hopf sum;
- the splitting;
- the other outer colours;
- the Kirby weights;
- 6[3][5];
- h[2k] = q^{2k} − q^{−2k}.

The last one is also `FoldStokesCount.telescope_stokes` with 2k crossings.

**In short.**
1. **The sum is on a page, as a splitting and not as Hopf links.** `products-of-two-quantum-symmetric-powers` at N = 2 splits a row of n states times a row of n + 1 states into one part for each i = 0, …, n − 1, with 2n − 2i states. So [n][n+1] = [2] + [4] + … + [2n] is the value of two unlinked vacuum loops with n and n + 1 states, read part by part. Each part comes once, so the weight is 1, and the last colour, 2n states, is fixed by the two rows.
2. **The Hopf reading gives the same number, not the same object.** The Hopf link of colours 2 and k has value [2k] (cited), which equals the value of the part with 2k states. But a Hopf link is not an unknot, and no page carries one to the other. Only the outer colour 2 gives [n][n+1], for every colour a: the highest power of q in Σ_{k=1}^{n}[ak] is an − 1, and in [n][n+1] it is 2n − 1 (the checker's argument; script for a = 1..4).
3. **The sum is the product of two loops; that product is the same number as the cable's det₈·det₉.** The splitting page is a map: two separate vacuum loops with 9 and 10 states (disjoint loops are the tensor product) go to the sum of the parts. So the sum *is* the product of the two loops. The step from the cable's determinant to a loop is not a map: `rem:colour-tower-ladder` says the loop values satisfy [k + 2] = [2][k + 1] − [k], and the determinants satisfy the same recurrence with the same start, so the values agree. By V7 that is the same number. The signs differ too: with the state-sum weights the two loops give +[9]·(−[10]) = −[9][10], while both determinants are positive. Missing: a page that makes the determinant of a network a loop.
4. **Nine is put in by hand again.** The rows with 9 and 10 states (or the last colour n = 9 in the Hopf reading) come from no page.
5. **The factor q is not in the sum.** It stays the direction of #23029 §11: the share measured in the forward weight.

**(a) Who is the loop of colour 2.**
- Among the book's strands, the one with two states carrying the quantum group of 𝔰𝔩₂ is V: `suq2-kirchhoff-gyrator-right-hand-rule` has V_f of fibre rank 2 with Jimbo's braiding. The line L has one state, colour 1, and its Hopf sum Σ[k] is another number (script).
- "The two values of a charge" and "light's two directions" are not 𝔰𝔩₂ doublets on any page I found (reading).
- In the splitting reading no loop of colour 2 is needed at all.

**(b) All colours 1..n with weight 1 and a last colour.**
- *Splitting reading:* given by the page, once the two rows are given. The colours are then 2, 4, …, 2n states: one parity only.
- *Hopf reading:* no page gives it.
  - The Kirby colour of `kirby-moves-chain-surgery` has weights [k] and lives at a root of unity. Its sum Σ[k][2k] is another number, 570 at q = 1 (script).
  - In the state sum every colour x carries the weight (−1)^x[x + 1] (`prop:quantum-six-j-identities`, reported in `2027-01-02-fold-stokes-count.md` §7).
  - The colours k = 1..n of the Hopf reading have both parities. Bound like strands give colours of one parity only: m strands of V carry m + 1, m − 1, … states. So the Hopf reading cannot come from a number of bound like strands, as the manager suspected.
  - The strip's ends (§5) give no sum over colours either.

**(c) Same object as det₈·det₉.** No, only the same number, in both readings. The splitting is a page map from the product of two loops to the sum; but no page maps the determinant of the cable to a loop, and the signs differ (item 3 of "In short"). The splitting page needs every [m] to be a unit; the equality of values (`hopf_sum`) does not.

**(d) The factor q.** Σ[2k] = [n][n+1] carries no q. The q of 1/(q[9][10]) is not explained by the sum. It remains the choice of which directed weight the share is measured in (#23029 §11 (2)).

**The manager's matter count.** 6·[3][5] equals [9][10] only at q = 1, where both are 90; as functions of q they differ (script). The half-step form is in Lean on #22783 (`generation_line_one`: one generation is [3][5] at half steps); six of them are not [9][10] either, since the first coefficient of [9][10] is 1.

**The choices, part two.**
1. The two rows with 9 and 10 states: by hand.
2. The splitting reading against the Hopf reading: the first is on a page; the second is the same number only.
3. The factor q: not in the sum; still the direction choice of #23029.
No choice is made here, and nothing is compared with a measured value.

| step | verdict |
|---|---|
| [2] + [4] + … + [2n] = [n][n+1], every n; telescoping step | proved |
| the sum is the splitting of n × (n + 1) states, weight 1, last colour 2n | cited (`products-of-two-quantum-symmetric-powers`), script |
| the sum is the product of two loops with 9 and 10 states | cited (splitting page; needs the [m] to be units) |
| that product is det₈·det₉ of the cable | same number only (same recurrence); no page maps a determinant to a loop; signs differ in the state sum |
| Hopf links of colour 2 give the same number | cited value [ab], script; not the same object |
| colour 2 is V | cited (rank-2 fibre with Jimbo braiding); other candidates a reading |
| a page gives weight 1 and a last colour for the Hopf reading | no: the Kirby colour has weights [k]; the state sum (−1)^x[x+1] |
| nine | by hand again |
| the factor q | not in the sum |

Files now: `VacuumStrip.lean` has 10 theorems (lean-direct exit 0, standard axioms, no `sorry`); the script is 54/54.
