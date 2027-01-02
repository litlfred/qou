# Does the order matter? Networks, folding, lightning, and coordinates in definitions

**Date:** 2026-12-28. **Scope:** analysis only. No page of the paper, no Lean file and no number changes here.
**Asked by the owner (2026-12-28):** should conductance and resistance be tied to Gröbner–Shirshov normal forms, so that the order in which a network is written or reduced does not matter; and should definitions and proofs be free of coordinates, with charts kept for computation after transcription?

## Answer

Yes for reducing a network, with one condition: the resistance must be *defined* without an order. Three other steps do depend on a choice, and the paper should say so.

| Step | Does the order or choice matter? | Why |
|---|---|---|
| Numbering the vertices | No | The network and its response do not mention the numbering. |
| Eliminating interior vertices | No, once the response is defined as a relation (below) | A fixed order can get stuck on a zero pivot, but the result it computes is the same. |
| Reducing a Hecke word to normal form | No, with the completed rules and one fixed monomial order | Another monomial order gives another normal form of the *same* element. |
| Several folds, one after another | No, for the conductances | Folding identifies vertices; only the final identification counts. |
| Folding terminals and eliminating interior vertices | No | The two steps act on different vertices. |
| Folding an *interior* vertex in place of eliminating it | **Yes** | They are different operations with different results. |
| Turning a braid word into a network | **Yes, with weights q and q⁻¹**; not with signs +1 and −1 | See "From word to network". |
| Choosing the arrangement of protons and neutrons | **Yes** | A different arrangement is a different braid, not another way to write the same one. |
| The path of lightning | **Yes** | It is a path: its steps do not commute, and ties are settled by a toss. |

## 1. Conductance without coordinates

Let a network have boundary vertices `B` and interior vertices `I`, over a commutative ring `R`. Its **response** is the set of pairs `(f, g)`, boundary potentials and boundary currents, for which some interior potentials lose no current at any interior vertex. It is a submodule of `R^B × R^B`. This definition has no order, no pivot, no ground vertex and no positivity.

- **It is already in Lean:** `Response` in `MathlibExt/Electrical/LocalMoves.lean`, and `Net.behaviour` in `ElectricalResponse.lean`. `response_congr` proves that a part of a network may be replaced by any part with the same response.
- **Resistance is read from it.** `R(a, b) = r` when, with boundary `{a, b}`, unit current in at `a` and out at `b` has potential difference `r`. It is unique whenever such potentials exist, over any commutative ring, because the Laplacian is symmetric: if `Δφ = Δψ = 1_a − 1_b`, then `ψ(a) − ψ(b) = Σ ψ Δφ = Σ φ Δψ = φ(a) − φ(b)`. If no such potentials exist, the resistance is not defined, and the response still is.
- **Order independence is then immediate.** The interior potentials are bound by "there exist". Removing them one at a time, in any order, or in blocks, gives the same statement because existential quantifiers commute.
- **Matrices are charts of it.** When the interior block of the Laplacian is invertible, the response is the graph of the Schur complement (`hasResponse_schur`).

**The Gröbner statement.** The Kirchhoff laws generate an ideal in the potentials and currents. The response is what remains after eliminating the interior potentials. The *ideal* and the *elimination ideal* do not depend on an order; the *Gröbner basis* does. So the exact statement is "the response is an elimination ideal, and a Gröbner basis is one way to compute it". (Over a field the linear part of the elimination ideal is exactly the set of equations of the response; over a ring this needs care, because a submodule need not be cut out by linear equations.)

**What the paper does now.** `def:electrical-network` defines effective resistance by grounding a vertex and inverting a reduced Laplacian. The value does not depend on the ground vertex, but that is a theorem about a chart, placed inside the definition.

**What Lean has and lacks.** Reducing in two stages equals reducing at once for connected networks with non-negative conductances over an ordered field (`kron_trans`). Two vertices commute over a non-commutative ring when the pivots are invertible (`elim_comm`). The statement for any number of vertices over a ring is not there; the file header says so.

### Exact checks

1. Six vertices, three of them interior, random rational conductances: all 6 elimination orders give one matrix. The same holds with random signs.
2. Interior vertices 2 and 3 with `c(0,2) = 1`, `c(2,3) = −1`, `c(3,1) = 3`, `c(0,1) = 1`. Eliminating 2 first is impossible, because its pivot is 0. Eliminating 3 first works and gives conductance 4. The interior determinant is −1, so the response is well defined. **With signed conductances an order can fail although the answer exists.** This is the reason to define the response first.

## 2. Folding is not elimination

Folding identifies vertices. Elimination removes a vertex at which no current is lost. On the tetrahedron with unit conductances:

| Operation on vertex 0 | Conductances of the remaining triangle |
|---|---|
| Eliminate it | 4/3, 4/3, 4/3 |
| Fold it onto vertex 3 | 1, 2, 2 |

Both values are already in `prop:high-energy-impact-folding-rebound`. What is missing is one sentence that they are different operations, and which one a particle interaction uses.

- Two folds commute, and a chain of folds depends only on which vertices end up identified (checked, and clear from the quotient).
- Folding two terminals commutes with eliminating an interior vertex (checked on six vertices).
- Folding one interior vertex onto another and then eliminating is not the same as eliminating both (checked).
- The **energy cost** of a fold uses holonomies, which do not commute. The conductance statements above say nothing about it. Order independence of the cost is open.

## 3. From word to network

This is the least precise step, and the one that particle interactions use. A braid word gives a network on the shaded regions of its diagram, with one edge for each crossing. The resistance belongs to the braid only if it does not change when the word is rewritten.

Insert a crossing and its inverse. Starting from a triangle with resistance 2/3 between two terminals:

| Weights of a crossing and its inverse | Inserted in parallel | Inserted in series |
|---|---|---|
| `+1, −1` | 2/3 | 2/3 |
| `q, −q` | 2/3 | 2/3 |
| `q, q⁻¹` | (q² + 2q + 1)/(2q² + 3q + 2) | q + 2/3 + q⁻¹ |

A crossing and its inverse cancel in parallel exactly when their conductances add to 0. So **with weights `q` and `q⁻¹` the resistance belongs to the written word, not to the particle.** With `+1` and `−1` it is unchanged by all the moves (Goldman–Kauffman 1993). The weights `q, −q` survive this move, but the braid relation is a further condition that was not checked.

`fig:collision-network-class` already reports this: values with signs were unchanged on every rewriting tested, values with `q` and `q⁻¹` changed. No page states which network a particle has, and the invariance with signs is reported there as tested, not proved or cited by key. The Lam–Pylyavskyy relation is a third situation: the braid move holds with a *change of parameters*.

**This does not contradict `FacetLidCone.lean`.** There the weights `q` and `q⁻¹` are the conductances of an upper and a lower lid over a facet, and `lidCone_swap` proves that exchanging the two lids keeps the resistance. That is a symmetry of one fixed network. The table above compares two *different* networks, written from two words of one braid, and those have different resistances. A network whose conductances come from the geometry needs no choice of word.

## 4. One sentence to correct

`prop:kron-groebner-elimination` says that node elimination "is therefore the degree-1 commutative shadow of noncommutative Gröbner–Shirshov reduction in the Hecke algebra". The four proved items concern the commutative side only. The table that follows is an analogy; no map from the Hecke rewriting system to the Kirchhoff ideal is given. The two sides share the general theorem (confluence gives a unique normal form), and the relation of Lam and Pylyavskyy is a proved link of another kind. The word "therefore" should go, or a map should be supplied.

## 5. Arrangement and lightning

- **Arrangement.** For three nucleons, the arrangement of protons and neutrons changes the trace by 36.0 % (pnn against npn) and by −20.9 % (ppn against pnp), as recorded in bean `qou-48is`. For a sum over the bonds of a chain, `ChainBondOrderDependence.orderIndependent_iff` says when it does not matter: exactly when the three kinds of bond are equal. No normal form can remove this choice.
- **Lightning.** The current rule (thread "Illustrate knot ribbons and edge lightning") flips one triangle after another towards a centre by least cost, and settles ties by a toss. Its cost is stated there to be a choice. Two paths with the same ends may be compared by their braid words: words equal in the braid group give the same element. Paths that pass on different sides of a hole need not. The rule is not in the paper yet, so it can be stated correctly from the start.

## 6. How much of the paper is affected

A first count over the statement pages, by the words basis, matrix, determinant, normal form, ordering, ground vertex, chart or coordinate:

| Kind | Pages | Mention at least one |
|---|---|---|
| Definitions | 375 | 95 |
| Theorems | 211 | 94 |
| Propositions | 1,408 | 502 |
| Lemmas | 79 | 14 |
| Corollaries | 23 | 4 |
| Conjectures | 254 | 72 |

This counts words, not faults. Many hits are legitimate: the object *is* a chart (`def:contact-affine-chart`), or the coordinates belong to its name. Three sorts were seen on a first look at excerpts of the 95 definitions:

- **The answer can depend on the basis or path.** `def:stable-atom`, `def:unstable-atom`, `def:lp-stable` (bean `qou-kvok`), `def:demand-profile` (signs of normal-form coefficients), and `def:lepton-number-categorical` (counts the steps of a sequence, which can be lengthened by changing a crossing and changing it back).
- **The answer does not depend on it, but the definition goes through it.** `def:electrical-network` (resistance) and `def:atomic-mass-gb-nf` (the trace of a normal form is the trace of the element).
- **A choice, declared as one.** `def:observation` (its probe space is part of the data).

**No check covers this.** `matrix-use-ratchet.py` and `pre-transcription-audit.py` read Lean only. `vacuum-aether-axiom-audit.py` reads the pages too, but sorts them by which axioms and ring they need; it has no class for a definition that depends on a basis, and it is not registered in `lean-qa.py`.

## 7. The rule proposed

1. **Define** by a universal property, a relation, or a natural operation.
2. **Prove** without coordinates where possible.
3. **State the chart as a theorem:** "in this basis the object is computed by this matrix".
4. **Compute** in charts, after transcription.
5. **Name every remaining choice** (arrangement, tie rule, weights) as a choice.

Pull request #21378 does this for the photon and is the pattern to copy. A definition of a chart is allowed when it is labelled as one.

## 8. Stability depends on the word, not only on the closed braid

[Stability](../../folio/meqou-standard-model/particles-defined/stable-atom.md)
asks that every coordinate of `G x` be non-negative. No basis is needed to say this. The
coordinate at `v` is the trace `tr(T_v x)`, and the elements `T_v` are the images of the
permutation braids, which the positive half-twist singles out in the braid group
[elrifai-morton1994]. So the condition reads: `x` followed by any permutation braid has
non-negative trace. The truth values are the same.

What does not go away is the dependence on the word. The trace of `x` alone does not
change when `x` is conjugated; the other pairings do. For the proton's word
`B = (s0 s1^-1)^3`, at `z = q^3/(q^2+1)`, in exact rational arithmetic:

| `q` | smallest pairing of `B` | smallest pairing of a conjugate with the same closure |
|---|---|---|
| 13/10 | positive | `s0^3 B s0^-3`: -27080041797655474633444661/99755783286854890000000000 |
| 111/100 | positive | `s0^15 B s0^-15`: negative, about -0.094 |

So stability, as defined, is a property of the chosen word at `q`. Two words with the
same closed braid can disagree. This does not contradict
[the proton result](../../folio/meqou-standard-model/particles-defined/categorical-proton-exists.md),
which is about `B` itself; the check reproduces its threshold between 31/20 and 311/200.

A test that depends only on the closed braid is the sign of each block character of positive
weight. For `B` the only one that can be negative is `t^3 - 3t` with `t = -1 - h^2`,
`h = q - 1/q`. It is non-negative exactly when `h^2 <= sqrt(3) - 1`, that is, for `q > 1`,
up to about 1.516. The table does not say whether every conjugate of `B` fails somewhere for
each `q > 1`; that was not examined.

**Decided 2026-12-28 22:26:50Z: stable by the word, same test.** The three definitions now state
the trace condition without a basis. The matrix form is
[a proposition](../../folio/meqou-standard-model/particles-defined/stability-matrix-form.md),
and the row `q = 13/10` of the table is
[another](../../folio/meqou-standard-model/particles-defined/stability-depends-on-word.md).
Both are proved in Lean, in
[`WordStability.lean`](../../folio/quantum-observable-universe/lean/QOU/Confinement/WordStability.lean).
The three verdicts in the audit of section 6 change from "depends" to "sound".

## 9. Demand: coefficients or traces

[The demand profile](../../folio/meqou-standard-model/nuclear-interactions/demand-profile.md) of an
element `x` collects its negative coefficients in the basis `T_w`. Two elements with the same trace
pairings can have different coefficients, because the trace form on `H_3(q)` has a radical. And a
stable word can have negative coefficients. For the proton's word `(s0 s1^-1)^3`, with
`z = q^3/(q^2+1)`, computed in exact rational arithmetic and rounded here:

| `q` | negative coefficients of `T_w` | smallest pairing `tr(T_v x)` |
|---|---|---|
| 111/100 | -0.0095 and -0.0437 | 0.3425 |
| 13/10 | -0.1917 and -0.2817 | 0.4511 |

If demand is read from the pairings, `dem(x) = {(v, tr(T_v x)) : tr(T_v x) < 0}`, then no demand is
the same as stable, by definition. A vector of pairings is always orthogonal to the radical, so the
solvability condition of item 3 of
[knot-operator selection](../../folio/meqou-standard-model/knots-particles-confinement/knot-operator-selection.md)
always holds. Not decided; the computed demand tables use the coefficients and would change.

## Status on 2027-01-02

The counts in section 6 are of 2026-12-28. Since then the paper was split into five volumes and
other work on main restated many of these pages. Lepton number is now a sum over the particles
present (#22720), the crossing formulas are corrected (#22713), and the audit covers statements and
proofs as well as definitions (#22226). Pull request #21410 adds the network response and stability
by the word. Still to settle: `def:demand-profile`, whose demand is read off coefficients in the
standard basis, and `def:q-energy`, which writes the function of a braid word as a function of the
closed braid.

## Work items

Epic `qou-x2v3`, under the milestone `qou-5vkl` (Stability, platform & swarm):

| Bean | Task |
|---|---|
| `qou-9hrk` | Define the response without coordinates; resistance and conductance as its readings |
| `qou-xcpn` | Lean: eliminating any set of interior vertices is independent of the order |
| `qou-fetz` | Define the network of a particle word; when its resistance belongs to the braid |
| `qou-fyrl` | What folding and lightning choose, and what they do not |
| `qou-lvlf` | Sort the definitions counted in section 6 and restate the faulty ones |
| `qou-znr8` | Correct the "commutative shadow" sentence |
| `qou-jv66` | The paper audit and its drain-only ratchet |
| `qou-kvok` | Basis-free stable and unstable atoms (existing bean, now under this epic) |

## Literature

Searched: `folio/references/`, `library/INDEX.md`, the beans, the audits, and the web.

- **Response as a relation.** Baez and Fong, *A compositional framework for passive linear networks* (`baez-fong2018`, arXiv:1504.05625): Theorem 1.1 sends a circuit to a Lagrangian relation between boundary potentials and currents. Their setting has positive conductances over a field; the ring version with signs is the corpus's own `Response`. Read online in part.
- **Response matrices.** Curtis, Ingerman and Morrow 1998 (`curtis-ingerman-morrow1998`); Dörfler and Bullo 2013 (`dorfler-bullo2013`, arXiv:1102.2950) for Kron reduction as a Schur complement. Not re-read here.
- **Star–triangle as a braid relation with a change of parameters.** Lam and Pylyavskyy 2015 (`lam-pylyavskyy2015`).
- **Signs and knots.** Goldman and Kauffman, *Knots, tangles, and electrical networks*, Adv. Appl. Math. 14 (1993) 267–306. **Not in the bibliography**, although the collision figure names the authors. Checked through Kauffman's *Knot Logic* (arXiv:1508.06028, section IV), which says that with signs ±1 the moves preserve the conductance; the 1993 paper itself was not read.
- **Confluence.** Buchberger 1965 (`buchberger2006`), Bergman 1978 (`bergman1978`), Shirshov 1962 (`shirshov1962`), Bokut and Shiao 2001 (`bokut2001`).
- No source found that treats Kron reduction as Gröbner elimination; one web search only.

## Appendix: the check

Exact rational arithmetic with sympy; runs in two seconds.

```python
import sympy as sp, itertools
R = sp.Rational; q = sp.symbols('q', positive=True)
def lap(n, ed):
    L = sp.zeros(n, n)
    for i, j, c in ed:
        L[i,i] += c; L[j,j] += c; L[i,j] -= c; L[j,i] -= c
    return L
def elim(L, lab, v):                       # remove an interior vertex
    k = lab.index(v); p = L[k,k]; ix = [i for i in range(len(lab)) if i != k]
    if p == 0: raise ZeroDivisionError
    return sp.Matrix(len(ix), len(ix), lambda a, b: L[ix[a],ix[b]] - L[ix[a],k]*L[k,ix[b]]/p), [lab[i] for i in ix]
def fold(L, lab, a, b):                    # identify a with b
    new = [x for x in lab if x != a]; P = sp.zeros(len(lab), len(new))
    for i, x in enumerate(lab): P[i, new.index(b if x == a else x)] = 1
    return P.T*L*P, new
def res(n, ed, a, b):                      # effective resistance
    k = [x for x in range(n) if x != b]; e = sp.zeros(n-1, 1); e[k.index(a)] = 1
    return sp.simplify(lap(n, ed).extract(k, k).LUsolve(e)[k.index(a)])
ed = [(i, j, R(i+2*j+1)) for i in range(6) for j in range(i)]; L = lap(6, ed); l = list(range(6))
def chain(p):
    M, n = L, l
    for v in p: M, n = elim(M, n, v)
    return sp.ImmutableMatrix(M)
assert len({chain(p) for p in itertools.permutations([3, 4, 5])}) == 1
S = lap(4, [(0,2,R(1)), (2,3,R(-1)), (3,1,R(3)), (0,1,R(1))])
assert S[2,2] == 0 and S[2:4,2:4].det() == -1
assert elim(*elim(S, [0,1,2,3], 3), 2)[0] == sp.Matrix([[4,-4],[-4,4]])
K = lap(4, [(i, j, R(1)) for i in range(4) for j in range(i)])
assert elim(K, [0,1,2,3], 0)[0][0,1] == R(-4,3)
assert fold(K, [0,1,2,3], 0, 3)[0] == sp.Matrix([[3,-1,-2],[-1,3,-2],[-2,-2,4]])
assert fold(*fold(L,l,0,1),2,3) == fold(*fold(L,l,2,3),0,1)
assert elim(*fold(L,l,0,1),5) == fold(*elim(L,l,5),0,1)
assert elim(*fold(L,l,4,5),5) != elim(*elim(L,l,4),5)
base = [(0,1,R(1)), (1,2,R(1)), (0,2,R(1))]
for p, m in ((R(1), R(-1)), (q, 1/q), (q, -q)):
    print(p, m, res(3, base + [(0,1,p), (0,1,m)], 0, 2),
          res(5, [(0,3,p), (3,4,m)] + [(4 if i == 0 else i, j, c) for i, j, c in base], 0, 2))
```

The check for section 8:

```python
from fractions import Fraction as F
from itertools import permutations
S = sorted(permutations(range(3)))
inv = lambda w: sum(w[i] > w[j] for i in range(3) for j in range(i+1, 3))
def swap(w, i): w = list(w); w[i], w[i+1] = w[i+1], w[i]; return tuple(w)
def pairings(q, word):                     # tr(T_v x) for the six permutation braids v
    h, z = q - 1/q, q**3/(q*q + 1)
    t = {w: [F(1), z, z*z, z*(h*z + 1)][inv(w)] for w in S}
    def act(x, a):                         # x * sigma_|a|^sign(a)
        out = {}
        for w, c in x.items():
            u = swap(w, abs(a)-1); out[u] = out.get(u, 0) + c
            k = h*((inv(u) < inv(w)) - (a < 0))
            out[w] = out.get(w, 0) + k*c
        return out
    vals = []
    for v in S:
        x = {v: F(1)}
        for a in word: x = act(x, a)
        vals.append(sum(c*t[w] for w, c in x.items()))
    return vals
B = [1, -2]*3                              # the proton's word
conj = lambda k: [1]*k + B + [-1]*k        # the same closed braid
assert min(pairings(F(31, 20), B)) >= 0 > min(pairings(F(311, 200), B))   # the proved q*
assert min(pairings(F(13, 10), B)) > 0
assert min(pairings(F(13, 10), conj(3))) == F(-27080041797655474633444661, 99755783286854890000000000)
assert min(pairings(F(111, 100), B)) > 0 > min(pairings(F(111, 100), conj(15)))
```
