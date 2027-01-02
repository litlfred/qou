# Jones-coincident knot pairs up to 10 crossings, and their volumes

Date: 2026-12-31. Owner card (relayed by swarm manager #2): "A All colours (Recommended)". Session
https://claude.ai/code/session_01EucfRpmx5vQ5s5BZrP4uTV.

## Claim corrected

`rem:transcendental-accounting` Fact 2 said: for Bring-embeddable knots (genus at most 4),
`J_K = J_K'` implies `Vol(K) = Vol(K')`, and that whether this is vacuous was open. It is false, and the
question is settled: 5_1 and 10_132 share a Jones polynomial and have volumes 0 and 4.0568602242...
The corrected statement (owner wording) is: equal coloured Jones polynomials in every colour give equal
volume, conditional on the volume conjecture.

Volume convention: `Vol(K) = v_3 ||S^3 \ K||` (simplicial volume times the regular ideal tetrahedron
volume), as in Murakami–Murakami 2001; it is 0 for torus knots.

## Literature first

- KnotInfo (`livingston-moore-knotinfo`) lists the Jones polynomials, volumes and genera used here.
- Volume conjecture: `kashaev1997`, `murakami-murakami2001`; torus knots proved, `kashaev-tirkkonen2014`.
- Mutation invariance of coloured Jones polynomials: `dimofte-gaiotto-gukov2013` §4.7 (citing Morton–Traczyk).
- Genus bound `g <= (c-1)/2` from Seifert's algorithm: `seifert1935`. A diagram with `c >= 1` crossings
  has at least two Seifert circles (one circle with half-twisted bands would give a non-orientable
  surface), so the Seifert surface has genus `(c - s + 1)/2 <= (c-1)/2`.

## Measurement

Jones polynomials by a Kauffman-bracket state sum over SnapPy 3.3.2 PD codes (exact integer Laurent
polynomials; checked on 3_1 and 4_1 against the standard values). Keys are taken up to mirror image
(`t -> 1/t`). Volumes from SnapPy `high_precision()`; they are reported as data and enter no proof.
SnapPy's table has 250 entries up to 10 crossings; 10_161 and 10_162 are isometric (the Perko pair,
one knot), so that collision is excluded.

Result: prime knots with at most 9 crossings have pairwise distinct Jones polynomials up to mirror
image; at 10 crossings there are 13 Jones-coincident pairs, and in each the two volumes differ.

| pair | Vol | Vol |
|---|---|---|
| 5_1, 10_132 | 0 (torus knot) | 4.056860224236820 |
| 8_8, 10_129 | 7.801341224440063 | 8.901516637278769 |
| 8_16, 10_156 | 10.579022 | 11.163391 |
| 10_22, 10_35 | 9.981867 | 10.394497 |
| 10_25, 10_56 | 11.875780 | 12.398802 |
| 10_40, 10_103 | 12.888740 | 13.874790 |
| 10_41, 10_94 | 12.376615 | 13.311567 |
| 10_43, 10_91 | 12.602596 | 13.487022 |
| 10_59, 10_106 | 13.389944 | 13.933019 |
| 10_60, 10_83 | 13.980042 | 14.341256 |
| 10_71, 10_104 | 13.385229 | 14.107127 |
| 10_73, 10_86 | 13.706881 | 14.258052 |
| 10_81, 10_109 | 14.492667 | 14.900209 |
| 10_137, 10_155 | 9.250556262699874 | 9.250541613012099 (not isometric) |

Common Jones polynomial of 5_1 and 10_132 (SnapPy chirality): `t^-2 + t^-4 - t^-5 + t^-6 - t^-7`.

Not established here: the exact genus of 10_132 (Alexander span gives genus >= 2; the SnapPy diagrams
give only <= 6; the bound <= 4 above is what the text uses). Whether 5_1 and 10_132 differ in the
3-coloured Jones polynomial was not computed.

## Pages changed

`rem:transcendental-accounting` (Fact 2), `rem:conway-kt-vol-injectivity-test`, `rem:knot-exhaustiveness`,
`tbl:transcendental-accounting-table-data`, `tbl:b1-current-status-table1-data`. Not changed:
`rem:jones-faithfulness-crossing-8`, which PR #22265 rewrites; it still says the Kinoshita–Terasaka
knot has genus 3 (it is 2) and that a test needs a non-mutant pair to be found (13 exist).
Checked and left alone (no reliance on the claim): intro-mutant-jones-bloch-group,
mass-complements-vassiliev-intro, k-theory-period-rosetta, cl3-zeta5-geometric-realization,
qou-infra-discharges-goncharov-zeta5.

## Script

```python
import itertools, snappy, collections, sys
from fractions import Fraction
# Laurent polys in A as dict exp->coeff
def mul(p,q):
    r=collections.defaultdict(int)
    for a,x in p.items():
        for b,y in q.items(): r[a+b]+=x*y
    return {k:v for k,v in r.items() if v}
D={2:-1,-2:-1}
def bracket(pd):
    n=len(pd); edges=sorted(set(x for c in pd for x in c)); tot=collections.defaultdict(int)
    powD=[{0:1}]
    for s in range(n):
        par={}
        def f(x):
            while par.get(x,x)!=x: x=par[x]
            return x
    for s in itertools.product((0,1),repeat=n):
        par={}
        def f(x):
            while x in par: x=par[x]
            return x
        def u(a,b):
            a,b=f(a),f(b)
            if a!=b: par[a]=b
        for (a,b,c,d),si in zip(pd,s):
            if si==0: u(a,b);u(c,d)
            else: u(a,d);u(b,c)
        loops=len({f(x) for x in edges})
        while len(powD)<loops: powD.append(mul(powD[-1],D))
        na=n-sum(s); e=na-(n-na)
        for k,v in powD[loops-1].items(): tot[k+e]+=v
    return {k:v for k,v in tot.items() if v}
def jones(name):
    K=snappy.Link(name); w=K.writhe()
    b=bracket(K.PD_code())
    sgn=-1 if w%2 else 1
    f={k-3*w:v*sgn for k,v in b.items()}   # (-A^3)^{-w}
    # A = t^{-1/4}: exponent k of A -> t^{-k/4}
    return tuple(sorted((Fraction(-k,4),v) for k,v in f.items()))
def mirror(J): return tuple(sorted((-e,v) for e,v in J))
names=[]
for c in range(3,11):
    i=1
    while True:
        n=f"{c}_{i}"
        try: snappy.Link(n)
        except Exception: break
        names.append(n); i+=1
print(len(names),'knots',file=sys.stderr)
seen=collections.defaultdict(list); vol={}
for n in names:
    J=jones(n); key=min(J,mirror(J)); seen[key].append(n)
    v=snappy.Manifold(n).volume(); vol[n]=v
for k,l in seen.items():
    if len(l)>1: print(l,[f"{float(vol[x]):.6f}" for x in l])
```
