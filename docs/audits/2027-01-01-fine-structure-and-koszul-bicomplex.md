# Does the Koszul bicomplex of V and W give the fine-structure coupling?

Date: 2027-01-01. Status: research note, draft. No page text, no measured value, no new definition.
Exact checks: `scripts/fsc_koszul_index_check.py` (integer Laurent polynomials; small cases are checks, not proofs).
V and W are strands of degrees 2 and 3; `[n]` is the quantum integer; g is the genus.

## Answer

**No.** The bicomplex contains an object of q-dimension `[9][10]`, but nothing in it selects that object.
The natural trace form of the charge gives a different number. `1/alpha_tree = q [9][10]` stays an assumption.

## 1. Is V x S^{2g}W singled out?

| Statement | Status |
|---|---|
| `[2] dim S^{2g}W = [2g+1][2g+2]` | true for all g: `dim S^n W = [n+1][n+2]/[2]` |
| The same number is `[2] dim Sym^2(V_{2g+1})`, and `dim V_{2g+1} x V_{2g+2}` | already in the corpus: `pairProduct_sym2`, `sum_qIntU_even_eq_pairProduct` in `ParabolicPairFamily.lean` |
| Among irreducibles of GL2 x GL3, up to determinants and duals, V x S^8 W is the only one of q-dimension `[9][10]` | by hand, below |
| S^n W is a cycle space of the Koszul complex of W | true for **every** n: it is the image of the last map |
| Something in the complex stops at n = 2g | not found |

*Uniqueness.* The irreducibles have q-dimension `[m][a][b][a+b]/[2]`. A product of quantum integers fixes its
factors larger than 1: the largest n is read from the cyclotomic factor of order 2n, then divide. So
`{m, a, b, a+b} = {2, 9, 10}` up to 1s, which forces m = 2, {a, b} = {1, 9}. At q = 1 this fails: eight
solutions have dimension 90. This identifies the object **after** `[9][10]` is given; it does not select `[9][10]`.

*The cut.* The strand of bidegree (1, 2g) is exact, as is every (1, n) with n > 0, and all have the same shape.
Cutting the W-complex gives the hook spaces, again for every n. The choice n = 2g comes from outside.

*H_1.* A homology of rank 2g gives objects built from a space of dimension 2g. Here 2g is an exponent, the degree
of a polynomial on W. I found no map between the two, so today this is only 8 = 8. A natural isomorphism from
`S^{2g}W` to something built from `H_1`, for every g, would overturn this.

## 2. Why should an inverse coupling be q times a q-dimension?

Definition one could use: the **index of the charge**, `I(M) = sum over the parts of M of (charge)^2 x (q-dimension)`.
It is the coefficient of the curvature square of L when the gauge action is the trace over M.

With `3x + 2y = 0`, charges x of W and y of V, and the smallest integers (x, y) = (-2, 3):

| M | I(M) | at q = 1 |
|---|---|---|
| V + W | `9[2] + 4[3]` | 30 |
| one generation, the even part of the exterior algebra of V + W | `q^3 + 20q^2 + 11q + 56 + 11q^-1 + 20q^-2 + q^-3` | 120 |

1. **It is not `[9][10]`.** The highest power of q is 2 or 3, against 17.
2. **No index can be `q[9][10]`.** An index with integer charges is unchanged by q -> 1/q. `q[9][10]` is not. So the
   factor q cannot come from a trace form; it has to come from a crossing. The page used to take
   it from the square of the singlet eigenvalue; since #22766 it states the factor as an assumption.
3. **The scale is free.** Charges (mx, my) multiply I by m^2. The trace form fixes ratios of couplings, not
   one coupling, unless the overall coefficient of the action is also given. The datum does not give it.

Warning: three generations of V + W give 3 x 30 = 90 at q = 1. As polynomials `3(9[2] + 4[3])` and `[9][10]` differ,
so this is a coincidence at q = 1, not support.

## 3. Inputs

| | Today | With facts (i) and (ii) |
|---|---|---|
| Integers | 9 and 10 | g = 4, and the rule that says which function of g to take |
| Product of the two, not a sum or one of them | assumed | assumed |
| Factor q | assumed as part of the definition | the same |
| Normalisation of charge | hidden | open, by 2.3 |
| q0 | input | input |

The step from two integers to one genus is not new: the audit of 2026-12-04, section 7a, has that the torus knots of
genus 4 are exactly T(2,9) and T(3,5) (`torusGenus_four_iff`). Fact (ii) replaces "torus knot" by "degree of the strand".
No input is removed beyond that.

## 4. Other degrees

(ii) A positive braid on k strands with n crossings that closes to a knot of genus g has `n = 2g - 1 + k`, since its
Seifert surface has Euler characteristic k - n and least genus (Stallings 1978). For degrees k, k' the product is
`[2g-1+k][2g-1+k']`. The n here counts crossings of the braid, not the crossing number of the knot in general.

(i) For degrees k, k' the product is `[k] dim S^{2g}(W)`, with k' - 1 factors over `[k'-1]!`.

**They agree only for (k, k') = (2, 3)**, for every g >= 1 and k, k' >= 2. Proof at q = 1, which is enough. Write
`C = binom(2g+k'-1, 2g)`.
- k' = 2: `k(2g+1) = (2g-1+k)(2g+1)` gives 2g = 1, impossible.
- k' = 3: `k(g+1)(2g+1) = (2g-1+k)(2g+2)` gives `(k-2)(2g-1) = 0`, so k = 2.
- k' > 3: from k' to k'+1, C grows by `(2g+k')/k'` and `2g-1+k'` by `(2g+k')/(2g+k'-1)`, which is smaller. At k' = 3 the
  left side is already at least the right side, so beyond it is strictly larger.

So the two facts are not two views of one general statement. Their agreement is special to degrees 2 and 3.
This counts against a common origin, but does not exclude a reason that exists only at (2, 3).

## What would change the answer

1. A reason inside the complex to stop at 2g.
2. A fixed overall coefficient for the curvature square of L, from the datum alone.
3. A crossing that supplies exactly one factor q together with that trace.

## Literature

- J. Stallings, *Constructions of fibred knots and links*, Proc. Symp. Pure Math. 32 (1978): cited from the corpus, not
  reread here. Whether it is formalised was not checked.
- The q-dimension formula and exactness of the Koszul complex at generic q are standard; not reproved here.
- Corpus: `prop:em-coupling-projection`; audits 2026-12-04 (alpha-em chain), 2026-12-30 (generic genus),
  2026-07-18 (count-carrying object, which already found no natural object forcing the number 8).
  This was a search of main by text patterns, not the full six-path check.

Lean (`MathlibExt/ChargeIndex.lean`, no sorry, standard axioms): the agreement theorem for every exponent n >= 2 (`agree_iff`), and
an index is never q times a nonzero symmetric quantity if q - 1/q is not a zero divisor (`index_ne_mul`). Not in Lean: (i), (ii).

# Part 2. Would coherent strands fix it?

Question of the owner, 2027-01-01: "maybe need to use coherent strnads". By hand; exponents checked exactly in `scripts/one_scale_check.py`.
Notation: V has crossing factors `r_V q`, `-r_V/q` with `r_V^2 q = 1`; W the same with `r_W^3 q = 1`; L crosses itself by `l`;
V, W and L pass one another by the identity, as in the Lean datum. Write `V_y = V L^y`, `W_x = W L^x`.

## 2.1 One Hecke strand of degree 5 is impossible

**In a braided category, a sum A + B is a Hecke strand only if `(q - 1/q)` kills A x B.** Proof: the crossing is natural, so it sends
A x B to B x A and its square sends A x B to itself. The Hecke relation is `b^2 = r(q - 1/q) b + r^2`. Its part from A x B to B x A
reads `0 = r(q - 1/q) b_{A,B}`, and `b_{A,B}` is invertible. So restriction from degree 5 is never braided, unless q^2 = 1 on A x B.

## 2.2 What survives: one scale

Ask only that the three blocks carry the same scale r: `r_V l^(y^2) = r_W l^(x^2) = l^(xy) = r`. Drop the term `q - 1/q` between V and W.

- With (x, y) = (-2, 3): `r_V = l^-15`, `r_W = l^-10`, `r = l^-6`, so **`q = l^30`** from V and from W, and `r^5 q = 1`.
- General degrees k, k' with charges `k'/d`, `-k/d`, d = gcd(k, k'): `q = l^I` with `I = k k'(k + k')/d^2`, the index of Part 1.
- Coherence of V and W then **follows** from one scale and `3x + 2y = 0`.
- Conversely, one scale and coherence give `l^((y-x)(2y+3x)) = 1`. If l is no root of unity and q is not 1, then `3x + 2y = 0` follows.
  So of coherence and the charge relation, one can be dropped.
- Charges m(-2, 3) give `q = l^(30 m^2)`: the charge unit m stays free.

**One scale is a new assumption. It is not proposed for the book.** S0 to S2 do not imply it: in the Lean datum (`UniverseDatum`) the crossing of lines is arbitrary.
It contradicts nothing found there: `chi(a, b) = l^(ab)` and time `l^(n^2)` satisfy its line laws. Not built in Lean.

*Ring.* q needs a 30th root. S0 already needs `r_V` and `r_W`, a square and a cube root, so new is only a fifth root. Given the three
scales, l is determined: `l = r_W^2 / (r_V r)`. Given q alone, it is determined up to a 30th root of unity.

*Carriers.* V_y and W_x stay different strands with no morphism between them, so no carriers X, Y and no proton decay from this.

## 2.3 The electric charge

Candidate: the exponent of q in the crossing along one direction H, per squared charge. In the trace form on V_y + W_x it is `1/trace(H^2)`.

| Direction | Exponent of q per squared charge |
|---|---|
| hypercharge Y (W: -1/3, V: 1/2) | 6/5 |
| weak T3 | 2 |
| electric Q = T3 + Y | 3/4 |

The ratio of Q to T3 is 3/8, the known SU(5) value (Georgi and Glashow 1974; Georgi, Quinn and Weinberg 1974; cited from memory, not
reread). It is not a new prediction, and a comparison with the measured value needs running, which the book does not derive.

**What is left is one number**: the factor between ln q and a measured alpha. Nothing here fixes it, and no conversion
factor was computed. Identifying the exponent with a coupling is itself an assumption.

## 2.4 [9][10]

**Nothing changes.** Coherence and one scale produce powers of q and rational exponents, not a product of quantum integers. The argument
of Part 1 still excludes an index. The electric crossing gives q^(3/4) per squared charge, not the single factor q.

**To check on the page.** `prop:em-coupling-projection` takes the eigenvalues s and -1/s with s^2 = q, and a singlet that is a copy of the
unit object through the volume pairing. If that pairing is natural for the crossing, a strand with eigenvalues `rho p`, `-rho/p` needs
`rho^2 p = 1`. Here `rho^2 = 1` and p = s, up to a common sign, so this would force q = 1. With the natural scale the square on the singlet is
`p^-3 = q^(-3/2)`, not `q^-1`. So the factor q in 1/alpha may depend on a normalisation that the volume form does not allow. I have
not checked whether the page's A is meant to satisfy this; it needs an independent reading before any change.
