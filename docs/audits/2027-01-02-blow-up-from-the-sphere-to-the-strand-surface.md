# From the sphere of an observation to the surface of the strands: which blow-up, and what it does not give

Date: 2027-01-02. Status: research note, draft. Work item `qou-vwl3`. No page text, nothing adopted.

**Asked by** the owner, 2027-01-02, relayed by swarm manager #2, verbatim: *"cap cup observer on the exceoption divisor... so maybe we are missing the caegotical notion of blow up from the observable space sphere / P1 in the SM to the generalized brings surface for fundamental strands.... and wick time is happening inside of this blowup which is why we need the mkinimal torus knots to perform the computation w/ maxmial energey transfer followign least action princple for routing"*.

## 1. Rules, fixed before the script and the Lean

**Words.** *Proved* (Lean, or a complete argument here), *cited* (a known theorem), *page* (stated in the book), *chosen* (a premise nobody derives), *open*.

- **B1. General first.** The functor or map is stated for general strands `V_i` of degrees `d_i`, `N = ∑ d_i`. Three and two come last.
- **B2. Which surface.** "Generalized Bring" means what the page means: the curve `p_1 = … = p_{N−2} = 0` in `P^{N−1}`, with the permutations of `N` letters. Another surface of the same genus is called another surface. "Same" is said at one of three levels, always named: as a complex curve, as a cover, or up to stretching.
- **B3. Targets are known.** The manager wants 9 and 10 to appear. So a rule that picks the divisor with weights (3,2) counts as a *reason* only if it is on a page, or is the only one of its kind, and is tried on the rivals `T(2,9)`, `T(3,4)`, `T(4,5)`, `T(4,7)`, `T(5,8)` too. A rule found afterwards is reported as found afterwards.
- **B4. Wick time** means the page's thermal step, with the page's weights. A radius is not called Wick time unless the weights agree.
- **B5. Least action.** Only an action that is already on a page may be used.
- **B6. An order is not a count of states.** That a power has order `n` gives one weight, not the bracket `[n]`. A bracket needs `n` states, and these must be named.
- **B7. Choices are counted.** An honest "no" is a result. No measured value is used, and no comparison with one is made.

**Known to me before the script ran**, by hand, so not predictions:
the manager's table of orders; the two neighbours always differ by one; the Fibonacci answer to (b); that the plane of the two free coefficients of `x^N + ax + b` carries the closed braid `T(N−1, N)`, not `T(3,5)`; that Klein's theorem on the book's page carries `T(3,5)`; that Bring's two degree-3 maps are different, which the page says and which bears on whether Bring is a fibre of `T(3,5)`.

**What the script decides** (I do not know these for certain): (i) whether all covers of a disc with ten simple branch points, three sheets and a three-cycle at the edge are the same up to moves of the branch points; (ii) the full table of orders, self-intersections and neighbours for the rivals in B3; (iii) whether Klein's three forms satisfy the relation with the constant 1728 on the page's formulas.

The rules were committed in 0b82f1ddea before the script was run.

## 2. Answer in short

1. **One construction, for every `N`, gives both the sphere and the generalized Bring surface.** They are two members of a family. Nothing leads from one member to the next. Take the cone of `N` letters with all power sums but the last two equal to zero, and blow up its tip. The divisor is a sphere for `N = 3` and `N = 4`, and Bring's surface for `N = 5`. Dividing by the permutations gives a plane with a closed braid in it, `T(N−1, N)`, for every `N`.
2. **No map goes from the sphere to the surface.** Every such map is constant. The maps go the other way: Bring to the sphere, three sheets.
3. **`T(3,5)` belongs to the sphere `P(V)`**, by a theorem that is already a page: Klein's quotient of `P(V)` by the 60 icosahedral moves. That the sphere of an observation is this `P(V)` is not adopted on the pages. The 3 and 5 here are orders of points of the group, not the degrees 3 and 3 + 2. For general degrees there is no such group: the finite groups of `SU(2)` form a short known list, and `T(4,7)`, for example, has none. Bring's own cone gives `T(4,5)` instead.
4. **The orders 9 and 10 sit at the five-fold point of that sphere, over the twelve points where two of Bring's three sheets meet.** This is exact. It was found with the targets known, and no page asks for that divisor.
5. **Bring's surface is not a fibre of `T(3,5)` as a complex curve, not even after a deformation that respects the dilation.** It agrees with the fibre as a cover of a disc, up to stretching.
6. **The radius of the cone is not the book's Wick time.** The book's thermal step has other weights, and it does not pass to the plane where `T(3,5)` lies.
7. **Taking the letters of a strand as the sheets does not give `T(3,5)`.** The book's colour cubic does this for degrees 3 and 2. It has genus 1 and six branch points (section 10.1).
8. **No page action picks a divisor**, and nothing here gives the product `[9][10]` or light. The divisor does carry nine and ten layers, but not as two independent strands. Seven choices separate the construction from it.

## 3. Literature

- The blow-up of a cone as the projective spectrum of its graded ring, and quotients by a finite group that keeps the degrees: Grothendieck, EGA II §8; Pinkham 1977, *Normal surface singularities with C\* action*; Dolgachev 1982, *Weighted projective varieties*. From general knowledge, not read here.
- The count of fixed points of the turn from the divisors: A'Campo 1975, *La fonction zêta d'une monodromie*, [10.1007/BF02565748](https://doi.org/10.1007/BF02565748). Statement checked through [arXiv:1106.4917](https://arxiv.org/abs/1106.4917); the paper itself not read.
- Divisors with Euler number 0 dropped from the diagram: Eisenbud and Neumann 1985, *Three-dimensional link theory*. Not read.
- Curves with a point of given semigroup as fibres of a deformation with a dilation: Pinkham 1974; used in [arXiv:2111.07721](https://arxiv.org/abs/2111.07721). Seen in a search, not read. The one case needed is proved below.
- All ways to write a permutation as a product of exchanges that generate all permutations are equivalent: Kluitmann 1988, quoted in [arXiv:2105.08104](https://arxiv.org/abs/2105.08104). Not read; the two cases needed were enumerated.
- Klein 1884, the icosahedral forms. The relation is proved here in Lean.
- **In the book and the audits:** `bring-and-exceptional-divisor` (Bring as the divisor of its own cone, the degree-3 cover), `klein-icosahedral-quotient`, `klein-bring-icosahedral-bridge`, `2026-12-05-non-hyperbolic-knots-su2-bring.md` (the double cover of `S³` along `T(3,5)` is `S³/2I`; left open there as a bridge), `2027-01-02-genus-from-the-braid-clock.md` (the quotient of the generalized Bring curve is the line with weights `N−1` and `N`). I found no page that names the closed braid in these planes, or the chain of divisors.

## 4. The categorical form

**The functor.** Input: a graded ring `A`, that is, a ring on which the units act by dilation. Output: its projective spectrum `Proj A`, which is the divisor of the blow-up of the tip, with its line bundle of degree one. A finite group `G` that keeps the degrees passes through: `Proj A → Proj A^G`, where points with a stabiliser are remembered as cone points. This is standard. `def:exceptional-divisor` is the case `A = Sym(V*)`.

**Applied to letters.** For a datum with `N = ∑ d_i` put, over a ring `R`,

> `A_N = R[x_1, …, x_N] / (e_1, …, e_{N−2})`,

the letters with all elementary symmetric sums but the last two set to zero. Where `(N−2)!` is a unit this is the cone of the page's generalized Bring curve. Then:

- `A_N` is free of rank `N!` over `R[e_{N−1}, e_N]`, because the polynomial ring is free of that rank over the symmetric ones (standard).
- So the cone is a cover with `N!` sheets of a plane with two coordinates, of weights `N−1` and `N`. On divisors: `B_N → P(N−1, N)`, a sphere with two cone points.
- The sheets meet where `x^N + ax + b` has a double root. There `N^N b^{N−1} = (−1)^N (N−1)^{N−1} a^N` (Lean, `double_root_curve`). In the plane this is the closed braid `T(N−1, N)`, and on the sphere it is a third cone point, of order 2.

| `N` | degrees | divisor `B_N` | quotient, cone points | closed braid |
|---|---|---|---|---|
| 3 | 2, 1 | sphere | 2, 2, 3 | `T(2,3)` |
| 4 | 2, 2 or 3, 1 | sphere | 2, 3, 4 | `T(3,4)` |
| 5 | 3, 2 | Bring, genus 4 | 2, 4, 5 | `T(4,5)` |
| `N` | sum `N` | genus from the page | 2, `N−1`, `N` | `T(N−1, N)` |

So "from the sphere to the generalized Bring surface" is a family over `N`, not a map between two surfaces. The functor is `A ↦ Proj A` on graded rings, and `A_N` is functorial only for renaming the `N` letters. There is no arrow from `N` to `N+1`: setting `x_{N+1} = 0` in `A_{N+1}` gives `A_N/(e_{N−1})` and not `A_N`. The construction sees only `N`, not the separate strands.

Only `N = 3` is the ordinary blow-up of a plane, the page's exceptional divisor. The divisor has self-intersection `−(N−2)!`, so `−1, −2, −6` for `N = 3, 4, 5`. At `N = 4` the divisor is a sphere, but the cone is the cone over a conic. Reading the letters as coordinates, and letting letters of different strands change places, stay chosen, as in the earlier audit.

**At other `q`.** On the page `hecke-action-bring-cone` the Hecke algebra `H_N(Q)` acts on this cone, and it commutes with every `e_k`. So the cover over the plane keeps a Hecke action for every `Q`. The plane and the curve in it do not depend on `Q`. A blow-up inside the braided category, with the tip replaced by an ideal object, is on no page: open.

**No map from the sphere.** A map from a sphere to a closed surface of genus at least one is constant (Riemann–Hurwitz, or Lüroth). So for `N ≥ 5` the arrow must be a cover of the sphere by the surface.

**What is new for the book:** the table, and the sentence that the knots are the places where sheets meet, seen in the quotient plane. The parts are standard.

## 5. Where `T(3,5)` comes from

Let `V` have rank 2, and let `f`, `H` be the page's forms of degree 12 and 20. Klein's third form `T` has degree 30, and

> `T² + H³ = 1728 f⁵` (Lean, `klein_relation`, over every commutative ring).

Over ℂ the functions on `V` that the double icosahedral group leaves alone are generated by `f`, `H`, `T` (Klein). So `V/2I` is a double cover of the plane `(H, f)`, and the two sheets meet along `H³ = 1728 f⁵`. That is the closed braid `T(3,5)`. The page's quotient map `[H³ : 1728 f⁵]` is the ratio of the two powers. Now blow up the tip of `V`:

> `P(V) → P(V)/A_5` = the last divisor of `x³ = y⁵`, with `x = H`, `y = f`.

Its points of order 3 and 5 are `H = 0` and `f = 0`, and the closed braid passes through the point of order 2.

**Bring over it.** The page's degree-3 map `π_3 : Bring → P(V)` respects `A_5`. It is given by a form with degree 3 in each of two variables. Where two sheets meet, a polynomial of degree 12 on `V` vanishes, and it is invariant. Up to a factor `f` is the only one. So **two of Bring's three sheets meet exactly over the twelve zeros of `f`**, and nowhere else. The chain is

> Bring → `P(V)` → last divisor of `x³ = y⁵`.

Every arrow is on a page or standard. This is the join of sphere and surface. One identification stays chosen, and the page says so: that the sphere of an observation is this `P(V)`.

**Two rival curves.** Bring's own cone, divided by all 120 permutations, gives `T(4,5)`. The sphere, divided by the 60 moves, gives `T(3,5)`. Three sheets and ten crossings belong to the second.

## 6. The six traps

**(a) Is there a page reason for the divisor (3,2)?** No page gives one. For coprime `p < m`, with the last divisor `(m, p)` and its two neighbours, `pa − mb` is `+1` on one and `−1` on the other. Proved (`neighbour_orders`). The neighbours, from the script:

| curve | newer neighbour: orders | older neighbour: orders |
|---|---|---|
| `T(3,5)` | (3,2): 9, 10 | (2,1): 6, 5 |
| `T(2,9)` | (5,1): 10, 9 | (4,1): 8, 9 |
| `T(3,4)` | (3,2): 9, 8 | (1,1): 3, 4 |
| `T(4,5)` | (4,3): 16, 15 | (1,1): 4, 5 |
| `T(4,7)` | (5,3): 20, 21 | (2,1): 8, 7 |
| `T(5,8)` | (5,3): 25, 24 | (3,2): 15, 16 |

- "The step just before the last" picks one divisor in every case. It gives 9 and 10 for both `T(3,5)` and `T(2,9)`. It is a clean rule, but no page has it.
- The two neighbours differ in place. (2,1) lies at the three-fold point `H = 0`. (3,2) lies at the five-fold point `f = 0`. On Bring the three-fold moves fix no point and the five-fold moves do (branch orders 2, 5, 5 against 2, 3, 5). So of these two points only the five-fold one is a cone point for both. **This is a reason that the pages support, but I found it with the target known**, and it does not carry over to general degrees.
- Seen from `V` itself, (3,2) is a blow-up with weights 3 for the radius and 4 for the angle at each of the twelve zeros of `f` (`vertex_weights`). There `H³` and `f⁵` have orders 180 and 200. The orders 9 and 10 live on the quotient plane. Nothing on Bring itself carries them: over each zero of `f` Bring has two points, and `f` vanishes there to order 2 and 1.

**(b) When are the weights the degrees?** For `x^d = y^{d+e}` the vector `(d, e)` has orders `d²` and `e(d+e)`. Their difference is `d² − de − e²`. It is `±1` exactly when `(d, e)` are consecutive Fibonacci numbers: (1,0), (1,1), (2,1), (3,2), (5,3), (8,5), … Proved in Lean (`strand_gap_iff_fib`), by the step `(d, e) ↦ (e, d − e)`. The other neighbour is then `(e, d−e)`, since `(d+e, d) = (d, e) + (e, d−e)`.
Two warnings. The curve `x^d = y^{d+e}` is itself a choice: the functor of section 4 gives `T(N−1, N)`, which is this curve only when `e = 1`. And (3,2) is a neighbour for an infinite list of curves, among them `T(3,4)` with 9, 8 and `T(5,8)` with 15, 16. So the degrees alone do not give 9 and 10.

**(c) Is the fibre Bring's surface?** Three levels:

- *As a complex curve: no.* The cyclic fibre has a symmetry of order 15 and Bring has none. More is true. **Claim:** no smooth curve `F = x³ + y⁵ + (terms of lower weight) = 0`, with `x` of weight 5 and `y` of weight 3, is Bring minus a point. *Proof.* One point `P` is added at infinity. The form `dy/F_x` has no zero or pole at finite points, and the genus is 4, so its divisor is `6P`, which is the canonical class. The function `y` has the single pole `3P`, so `L = 3P` is a degree-3 map to the sphere with `2L = K`. A curve of genus 4 that is not hyperelliptic has at most two such maps, `L` and `K − L`. Here they coincide. On Bring they are different, as the page says. The fibre is not hyperelliptic, because such a curve of genus at least 3 has no degree-3 map without base points. ∎ Every term of the full deformation of `x³ + y⁵` has lower weight (at most 14), so the claim covers that whole family. It speaks of Bring minus a *point*. For Bring minus a disc it says nothing.
- *As a cover of a disc: yes, up to moves of the branch points.* The manager's second idea is right. Bring has 12 simple branch points over `P(V)`. Take a disc around ten of them such that the sheets make a three-cycle along its edge. The script found one orbit among all 19,683 such covers for each three-cycle. The edge is then one loop and the genus 4. The fibre of `T(3,5)`, slightly deformed, is also such a cover. So the two agree as covers. If the sheets return to themselves along the edge, there are three loops and the genus is 3, so the disc has to be chosen. Bring has discs of the first kind: start with the two points left out, which must have different exchanges.
- *Up to stretching: yes*, and this says no more than equal genus and one edge.

So the fibre of `T(3,5)` and Bring share the cover, but not the complex structure or the symmetry. Which "generalized Bring" do the pages mean? The power-sum curve. Its cone has one divisor, with all letters of weight one. On the cone `p_2` and `p_3` are zero. The functions left are `e_4` and `e_5`, with orders 4 and 5, and there is no chain. In its quotient plane the neighbours have orders 16, 15 and 4, 5.

**(d) What would make (3,2) visible?** The powers that count in the turn are 3, 5 and 15, for the reason the manager gave. Checked on all six curves. The neighbour (3,2) has Euler number 0, so it is a tube and not a piece. Something must end on it. The smallest such thing is a second curve through a general point of it, `x = c s³, y = s²`, which is itself a closed braid `T(2,3)`. Its linking number with the closed braid `T(3,5)` is the order of `x³ − y⁵` along it, **9**. The 10 is the order of `y⁵` alone: five times its linking number 2 with the axis `y = 0`. A cap and a cup on this divisor would be such a second closed braid. No page puts one there. And the 10 is hidden behind the 9 unless `x³` is taken away.

**(e) Product and light: no reason. States: yes, but not a pair of them.** An order is a single weight, not a bracket (rule B6). Section 10.2 finds the states: across a divisor of order `n` there are `n` layers. Along the divisor I tried another count. The `k`-th power of its conormal line has degree `2k`, since its self-intersection is `−2`, so it has `2k + 1` states. That gives 9 states at `k = 4`, and never 10. Needed for `[9][10]`, besides the layers: a chosen point on the divisor, where each layer has one state (section 10.2); the step `q²` between layers; the centring; two *independent* sets of layers; and a reason why light counts them. None of the five is here.

**(f) Least action: none on the cone.** The book's action is for braid words, where least action means fewest crossings (`prop:least-action-principle`). Applied to the closed braids that are general fibres of each divisor, it does not choose between (1,1) and (2,1), which both have no crossing. The first is the ordinary blow-up of the page. It does not pick (3,2), which has three crossings. The standard quantity that is least on one divisor, `(a + b)` over the order, picks the last one: 8/15, against 5/9 at (3,2). It is not an action on a page.

## 7. Wick time

The book has two commuting circles and says that they are different (`def:reeb-thermal-circle`, `def:reeb-time-loop`). On the two coordinates `α, γ` of one column of `SU_q(2)`, which are the coordinates of `V`:

| step | weight of `α` | weight of `γ` | on the divisor `P(V)` |
|---|---|---|---|
| loop, along the Hopf fibre | 1 | 1 | fixes every point |
| thermal, Wick time | 1 | 0 | moves it, with two fixed points |

- The dilation of the cone is the **loop** with a unit of any size. Its radius is not the thermal step. To call it Wick time is a premise against the page.
- Weights `(a, b)` on `V` are `b` loops and `a − b` thermal steps. So a divisor with unequal weights uses both circles. With `α, γ` as the coordinates, (3,2) is two loops and one thermal step. This holds on `V` itself, not on the plane of `T(3,5)`.
- **On that plane there is no thermal step.** Here the step is taken as a linear map of the commutative plane, since Klein's forms and the group exist only at `q = 1`. As a linear map it scales one coordinate only. Such a map, for a unit of infinite order, does not carry the orbits of the icosahedral group to orbits, because the maps that do are this group times the dilations. Only the dilation passes to the quotient. The same holds for Bring's cone, whose symmetry is finite.

- **The two are never both there.** For `q ≠ ±1` the coordinates of the quantum plane do not commute, and its only linear symmetries are the two scalings, so the icosahedral group does not act. At `q = 1` the group acts, and the thermal step is the identity. (Pointed out by the independent reader.)
- **What is true in the idea:** the radius is an imaginary time in the usual sense, but of the *loop*: the same weights, with a unit of size other than 1 in place of a phase. The pages use the name Wick time for the thermal step only.

So "Wick time happens inside the blow-up" holds on `V`: the thermal step acts on the blown-up plane and moves the sphere between two fixed points. It does not hold at `T(3,5)`. The sentence in the work item that the radius gives true orders is right for orders of the *loop*.

## 8. Choices between the construction and `[9][10]`

1. The sphere of an observation is the `P(V)` of Klein's theorem, with the icosahedral group acting on it. The page says "not adopted here".
2. The sphere divided by the 60 moves, not Bring's cone divided by the 120: `T(3,5)` and not `T(4,5)`.
3. The chain of ordinary blow-ups. The functor itself makes only the last divisor.
4. The neighbour at the five-fold point.
5. A dilation step read as a tick of Wick time, against the page.
6. A point on the divisor, the step `q²` between layers, and the centring, which turn nine layers into `[9]` (section 10.2).
7. The product of the two.

Steps 2 and 4 have some support in the pages. The others have none.

## 9. What is left

- A blow-up inside the braided category, on `A_N` with its Hecke action. That is the real gap behind the owner's question.
- Whether any observation in the book puts a second closed braid on a divisor at the twelve points.
- The adoption question that the page leaves open: is the sphere of an observation this `P(V)`?

**Checks.** Lean: `QOU/BringsSurface/BlowUpOrders.lean`, compiled on its own with Lean 4.35, no `sorry`, only the axioms `propext`, `Classical.choice`, `Quot.sound`. Script: `computations/probes/blow_up_sphere_to_strands/orders.py`, exact integers, with the outcomes used above. By hand: sections 4, 5 and 7, and the claim in (c).

## 10. Added after the first version: questions from the other threads

These were answered after the script had run, with all targets known. So nothing here is a test.

### 10.1 The strand `W` as the sheets over the sphere, for general degrees

The manager proposes: the sphere is `P(V)`, the sheets are the letters of `W`. Two curves are in question.

**The page's curve with letters as sheets.** Take `N = d + 2` letters with all symmetric sums but the last two zero. Use the ratio of two letters as the point of the sphere. Each of the other `d` letters solves `h_d(X, x_0, x_1) = 0`, a plane curve of degree `d`. It is a cover with `d` sheets, the sheets are letters, and it has `d(d−1)` simple branch points, so its genus is `(d−1)(d−2)/2`. For `d = 3` it is the colour cubic of `prop:color-elliptic`: genus 1 and six branch points. Around all of them the sheets make one full turn, `T(d, d)`. **So with letters as sheets one gets `T(3,3)` with six crossings, not `T(3,5)` with ten.** With `e > 2` letters in the base, the base is no longer a sphere.

**The curve of the three-sheet kind.** `d` sheets and `(d−1)(N+1)` simple branch points give genus `(d−1)(N−1)/2`, the closed form of the fibre of `x^d = y^N`. For Bring this is the cover `π_3`. The page says of it: *"These three points are not the three colours"*. They are turned by the icosahedral group through the second spinor, not by the permutations of `W`.

| | letters as sheets | cover `π_3` |
|---|---|---|
| sheets | letters of the strand, on a page | points of a second sphere, on a page |
| branch points, `d = 3` | 6 | 12 |
| general degrees | `d(d−1)`, for `e = 2` only | `(d−1)(N+1)` is put in by hand |
| contains `T(3,5)` | no | yes, up to the limits below |

So no page reason makes the sheets of the second cover the strand `W`, and none gives `N + 1` swaps per pair of sheets. Counted by choices, the power-sum curve wins. It needs the letters and the vanishing sums. The other needs `d`, `N`, simple branching, and a disc to close it, and then an identification of its sheets with `W` that the page denies.

**Limits of the disc.** (a) *Permutation or braid?* In `P(V) × P(V')` the sheets lie in a sphere. To read a braid in a plane one must take away a point of each fibre that no sheet meets. Such a section exists up to stretching: on the quadric cone the tip is missed by the curve, and Bring deforms to a curve there. On the cone the twelve points give `(σ_1σ_2)^6`, the full turn twice, and ten of them give `T(3,5)`. So for the braid, the second of the manager's two ways holds. For Bring itself only the permutations are given. (b) *Which disc?* None is canonical. The icosahedral group takes any of the twelve points to any other. An opposite pair is the best choice, and there are six such pairs. The cut that joins the two points then breaks the five-fold turn as well.

The manager's chart `x² + y + x³y² − xy³` has the discriminant `−4x(x^{10} + 11x⁵ − 1)` (recomputed). This agrees with section 5. The argument there needs no chart, and `f` has twelve simple zeros, so the branching is simple.

### 10.2 Nine sheets, nine states

Near a general point of the divisor of order `n` let `u` be the coordinate across it, so `u^n = e` is the function (times a unit).

- For `e ≠ 0` there are `n` sheets in a circle. The turn permutes them, and no sheet is the first. This is the checker's remark.
- For `e = 0`, on the divisor thickened to order `n` and in a slice across it, the functions are `R[u]/(u^n)`. They have the basis `1, u, …, u^{n−1}`, and the dilation gives these the weights `0, 1, …, n−1`. **So the circle does open into a line, exactly at the divisor.** The line has a first state and stops by itself after `n`, because `u^n = 0`.

These are the `n` layers of the multiplicity-`n` divisor. This is standard, and it holds for every `n`. So the order 9 of `x³` gives nine layers, and the order 10 of `y⁵` ten, with **one state each at a chosen point** of the divisor. No page chooses a point. On the whole divisor layer `k` is the `k`-th power of the conormal line, with `2k + 1` states (section 6(e)). Together these are `1 + 3 + … + (2n − 1) = n²` states: 81 for `n = 9` and 100 for `n = 10`. With a factor `t` per layer their weights add to `1 + t + … + t^{n−1}`, which is `t^{(n−1)/2}[n]` at `t = q²`. What stays open:

1. **The step.** `t = q²` up to direction would be the page's thermal step, `q^{−2}` per unit of weight. But the weight here belongs to the dilation, which is the page's loop, and the loop carries no power of `q`. If one uses the thermal step itself, with `x = α`, `y = γ`, it also moves the points of the divisor. Then the weight of a layer depends on the coordinate: `x/y` and `y⁵/x³` both have order 1 across (3,2), and their thermal weights are 1 and −3. So no page gives `q²` per layer.
2. **The centring** by `t^{−(n−1)/2}` is a choice.
3. **The product.** `x³` and `y⁵` are two functions of the same `u`. The nine layers are a quotient of the ten. They are not two independent strands, and a product needs two.

The spiral law "distance times `q` per full turn" is not needed for the count. It is a reading in the book, not a theorem.

### 10.3 The last divisor and the sphere with three points removed

For all coprime `p, m` the function `u = x^p/y^m` is a coordinate on the last divisor. Its marked points are 0 and ∞, where the neighbours cross, and 1, where the strand passes. So it is the kind of curve of `thrice-punctured-exceptional-divisor`. It is not the same sphere: with Klein's forms it is `P(V)/A_5`, and the page speaks of `P(V)` itself. The page's exchanges of the three points do not respect the orders. For `T(3,5)` the three cone points have orders 3, 5 and 2.

One choice does go away. Because `pa − mb = ±1`, the same `u`, or its inverse, vanishes to order exactly one on each neighbour. So it is a coordinate across the neighbour, fixed by the condition that the strand sits at 1. No starting ray has to be chosen. This says nothing about the step, the centring or the side.

### 10.4 For the thread on loops

- The two orders belong to `x^p` and `y^m`, along the divisor with weights `(a, b)`: `pa` and `mb`. The braid's own polynomial `x^p − y^m` has the smaller of the two. They are weights of the one-parameter dilation `(r^a x, r^b y)` that belongs to the divisor.
- Each divisor is a sphere. The curve `x = 0` meets only the end divisor (2,1), and `y = 0` only the end (1,1). They do not meet (3,2). Its two marked points are its crossings with the last divisor and with (1,1).
- I attach nothing at those points. So the picture gives no pair of loops with `n` and `n + 1` states there.
