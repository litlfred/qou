# The vacuum strip: where the leak of the cable comes from, and what it fixes

Date: 2027-01-02. Status: research note. Work item `qou-vwl3`. No page text.

Swarm manager #2, after #23029: the open question is "why does the vacuum have this admittance". `prop:colour-ladder-massive-kenyon-chain` has two things that bear on it:
- item 5: the leak m² = [2] − 2 = 2t² is the conductance from the middle row of a strip to two grounded rows, "the transverse Dirichlet mass of a massless strip";
- the ladder is that of the unknot's colour values: the determinant on k sites is [k + 1].

Questions: (1) is the strip's transverse conductance the same object as Z₀/2 in the page's network of light, or only the same picture; which t does the network of light allow, and is 2t² = [2] − 2 then forced or chosen; (2) does a page say which colour the vacuum loop takes, or is nine put in by hand; (3) the length of the box and the meaning of its two ends. Count the choices.

## 1. Rules, fixed before the results are written

*Known to me beforehand:* the manager's message; the whole of `prop:colour-ladder-massive-kenyon-chain` (items 1–8) and `rem:colour-tower-ladder`, read just now; the notation register's entry "the unknot is called the vacuum loop"; my own notes #23029 (§§3, 11: Z₀ = 2√(a·a_s), the cable q·K) and `2027-01-02-cup-cap-and-the-number-eight.md` §7 (no rule fixes the colour 8). While reading item 5 I noted, without computing anything else, that Kenyon's two weights cot θ and tan θ have product 1.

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
- *No page says which colour the vacuum loop takes.* I read `rem:colour-tower-ladder`, `prop:colour-ladder-massive-kenyon-chain`, `vacuum-epsilon` (a reading about the loop's energy) and the notation register's entries. `2027-01-02-cup-cap-and-the-number-eight.md` §7 found that in the state sum every colour x is summed, with weight (−1)^x[x + 1], and that no rule fixes the colour 8. So **nine is put in by hand**. It comes from the chain of eight and nine curves (`2027-01-02-chain-response.md` §3, item 4, the genus-4 reading), not from the vacuum loop.
- One difference worth keeping: in the state sum the loops with 9 and 10 states carry the signs +[9] and −[10]. In the ladder both enter with the sign +.

## 5. Item 3: the box

- The box has N interior sites on the middle row, N + 1 row edges along it and 2 cross edges across it. With cells of sides ℓ_x (row) and ℓ_y (cross), the Hodge-star weights are a = ℓ_y/ℓ_x and b = ℓ_x/ℓ_y, so t = ℓ_x/ℓ_y. The box is (N + 1)·ℓ_x long and 2ℓ_y wide: (N + 1)·t/2 widths. The page gives no unit of length.
- The step from 8 to 9 sites, 1/([9][10]), lengthens the box from 9 to 10 cells along the row (script).
- *The ends.* The two outer rows and the two end columns are grounded. A ground is forced: every row sum of a Laplacian without ground is 0, while the rows of T sum to [2] − 1 at the ends and [2] − 2 inside (page item 6, script). So the mass always comes from a ground. Where the grounds are is the page's construction. That the end columns are the boundary of the surface, or a cap and a cup, is on no page I found (reading).

## 6. The choices, counted

1. The square strip as the network behind the leak: one point of the page's family of triangular strips (item 8).
2. The aspect t: fixed by q through 2t² = [2] − 2, which the page calls a hypothesis; it needs q^{1/2} and √2. The network of light's square cells would instead be a condition on q, not used.
3. The strip as the vacuum of light: a reading. Same picture, but the impedance, the part that carries α, is exactly what the strip leaves free.
4. The colour, 9 and 10 states: by hand (from the chain of curves).
5. The meaning of the ends: a reading. The ground itself is forced.
So there are five. Two of them (1 and 2) are choices on the page, two (3 and 5) are readings, and one (4) is put in by hand. None is made here, and nothing is compared with a measured value.

## 7. Verdicts

| step | verdict |
|---|---|
| strip Dirichlet Laplacian = T under 2b = ([2] − 2)a | cited (page item 5; Lean on the page) |
| the condition fixes the ratio b/a only; the product is free | proved (`mass_condition_scale`) |
| Kenyon weights: product 1 for every t; condition 2t² = m | proved (`kenyon_weights`) |
| impedance = product, speed = ratio; the strip fixes only the ratio | proved (`mean_and_ratio`) and by hand |
| strip = vacuum of light | same picture, not the same object |
| t = (q^{1/2} − q^{−1/2})/√2 | script; a hypothesis on the page |
| the network behind the leak is not unique | cited (page item 8), script |
| [k + 1] = vacuum-loop value; corner response a ratio of two | cited (`rem:colour-tower-ladder`), script |
| the colour 9 of the vacuum loop | by hand; no page |
| a ground is forced; its place and meaning | cited (page item 6); place by construction; meaning a reading |

## 8. Files

- `folio/quantum-observable-universe/lean/QOU/Electromagnetism/VacuumStrip.lean`: 3 theorems over a commutative ring. lean-direct (`-DautoImplicit=false -s 65536`) exits 0 with no warnings; axioms at most `propext`, `Quot.sound`; no `sorry`.
- `docs/audits/scripts/vacuum_strip_check.py`: exact (sympy), 24/24.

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
