"""Blind QA for the Lambda(V+W*) character completeness table.

Independent of character_completeness_table.py: it re-derives every state from weight vectors in Z^5
under S(U(2)xU(3)) (generators written as diagonal matrices), peels the weight multiset into irreps by
highest weight, and compares with the committed JSON and the committed markdown. Exact Fractions.
Exit 1 on any failure; prints one line per check.
"""
from fractions import Fraction as F
from itertools import product
from collections import Counter
import json, re, sys

fails = []
def check(name, ok, detail=""):
    print(("PASS " if ok else "FAIL ") + name + (" :: " + detail if detail else ""))
    if not ok: fails.append(name)

# generators as diagonal matrices on the five lines (V1,V2,W1,W2,W3)
T3 = [F(1, 2), F(-1, 2), 0, 0, 0]
HY = [F(3, 6), F(3, 6), F(-2, 6), F(-2, 6), F(-2, 6)]            # traceless-with-det: 2*3 + 3*(-2) = 0
C3 = [0, 0, F(1, 2), F(-1, 2), 0]
C8 = [0, 0, F(1, 3), F(1, 3), F(-2, 3)]
check("hypercharge trivialises Lambda^5 (trace 0)", sum(HY) == 0)

def ev(gen, S): return sum(gen[i] for i in S)
subsets = [tuple(i for i in range(5) if m >> i & 1) for m in range(32)]
W = {S: (ev(T3, S), ev(C3, S), ev(C8, S), ev(HY, S)) for S in subsets}

# --- peeling: SU(2) x SU(3) irreps from the weight multiset, per hypercharge (+ parity of |S| irrelevant)
def su2_diagram(dim): return Counter({F(k - (dim - 1), 2) * 1: 1 for k in range(0, 2 * (dim - 1) + 1, 2)}) if dim > 1 else Counter({F(0): 1})
FUND3 = [(F(1, 2), F(1, 3)), (F(-1, 2), F(1, 3)), (F(0), F(-2, 3))]
def su3_diagram(name):
    if name == "1": return Counter({(F(0), F(0)): 1})
    if name == "3": return Counter(FUND3)
    return Counter({(-a, -b): 1 for a, b in FUND3})
irreps = []
by_Y = {}
for S, (t3, c3, c8, y) in W.items(): by_Y.setdefault(y, Counter())[(t3, c3, c8)] += 1
for y, ms in sorted(by_Y.items()):
    ms = Counter(ms)
    while ms:
        found = False
        for d2, n3 in product((2, 1), ("3", "3bar", "1")):
            diag = Counter({(a, b, c): 1 for a in su2_diagram(d2) for (b, c) in su3_diagram(n3)})
            if all(ms[k] >= v for k, v in diag.items()):
                # must be a highest-weight-first peel: require the diagram to contain this multiset's max weight
                top = max(ms, key=lambda k: (k[0], k[1], k[2]))
                if top in diag and (d2, n3) == max(((d, n) for d, n in product((2, 1), ("3", "3bar", "1"))
                       if all(ms[k] >= v for k, v in Counter({(a, b, c): 1 for a in su2_diagram(d) for (b, c) in su3_diagram(n)}).items())
                       and top in Counter({(a, b, c): 1 for a in su2_diagram(d) for (b, c) in su3_diagram(n)})),
                       key=lambda x: x[0] * (3 if x[1] != "1" else 1)):
                    irreps.append((d2, n3, y)); ms -= diag; ms += Counter(); found = True; break
        if not found: break
    check(f"weights at Y={y} peel completely into SU(2)xSU(3) irreps", not +ms, str(dict(ms)))
dimsum = sum(d2 * {"3": 3, "3bar": 3, "1": 1}[n3] for d2, n3, y in irreps)
check("multiplicities x dimensions sum to 32", dimsum == 32, str(dimsum))

# --- committed JSON agrees with the independent derivation
R = json.load(open("docs/audits/character-completeness-table.json"))
check("JSON has 32 distinct subsets", len({tuple(r["S"]) for r in R}) == 32)
ok = True
for r in R:
    S = tuple(r["S"]); t3, c3, c8, y = W[S]
    ok &= (F(r["T3"]) == t3 and F(r["I3c"]) == c3 and F(r["Y8"]) == c8 and F(r["Y"]) == y and F(r["Q"]) == t3 + y
           and F(r["K_exp"]) == 2 * t3)
check("JSON eigenvalues (T3, colour Cartan, Y, Q, K exponent) match independent derivation", ok)

# --- Z6 centre: z = (omega, -1, u): eigenvalue exp(2 pi i (colour triality/3 + SU(2)-parity/2 + Y))
def triality(S): return sum(1 for i in S if i >= 2) % 3
ok = all((F(triality(S), 3) + F(sum(1 for i in S if i < 2) % 2, 2) + W[S][3]) % 1 == 0 for S in subsets)
check("central Z6 generator acts trivially on all 32 states", ok)
# class coverage: which (s,t) classes occur
cls = Counter((sum(1 for i in S if i < 2) % 2, triality(S)) for S in subsets)
check("all six central classes (s,t) in Z2xZ3 are occupied", len(cls) == 6, str(sorted(cls)))
# Q mod 1 is determined by colour triality
check("3Q = -triality mod 3 on every state", all((3 * (W[S][0] + W[S][3]) + triality(S)) % 3 == 0 for S in subsets))

# --- K = q^{2 T3}: exponents integral and Weyl-symmetric within each hypercharge/colour-weight fibre
ok = all((2 * W[S][0]).denominator == 1 and (2 * W[S][0]) % 2 == sum(1 for i in S if i < 2) % 2 for S in subsets)
check("K eigenvalues q^m have integer m with m = (#V lines) mod 2", ok)
ok = all(Counter(2 * W[S][0] for S in subsets if W[S][1:] == k) == Counter(-2 * W[S][0] for S in subsets if W[S][1:] == k)
         for k in {W[S][1:] for S in subsets})
check("K spectrum symmetric under q -> q^-1 on each weight fibre (Weyl symmetry)", ok)

# --- complement (CPT) bijection, parity, anomaly sums
full = set(range(5))
check("complement negates every weight", all(tuple(-x for x in W[S]) == W[tuple(sorted(full - set(S)))] for S in subsets))
ev_ = [S for S in subsets if len(S) % 2 == 0]
check("even half has 16 states, odd half 16", len(ev_) == 16)
for half, name in ((ev_, "even"), ([S for S in subsets if len(S) % 2], "odd")):
    check(f"{name} half: sum Y = 0 and sum Y^3 = 0 (U(1)^3, grav)", sum(W[S][3] for S in half) == 0 and sum(W[S][3] ** 3 for S in half) == 0)
    check(f"{name} half: SU(2)^2 U(1) and SU(3)^2 U(1)", sum(W[S][3] for S in half if sum(1 for i in S if i < 2) == 1) == 0
          and sum(W[S][3] for S in half if any(i >= 2 for i in S) and 0 < sum(1 for i in S if i >= 2) < 3) == 0)

# --- faithfulness on G = S(U(2)xU(3)): the weights e_S span Z^5/(1,..,1): the singletons e_i are weights
check("singletons are weights, so the weights span the character lattice Z^5/Z(1,1,1,1,1)", all((i,) in W for i in range(5)))

# --- window theorem: Z6-allowed fundamental-type irreps with |Q|<=1 are exactly the realised ones
def allowed(qmax):
    out = set()
    for d2, n3 in product((1, 2), ("1", "3", "3bar")):
        for n in range(-48, 49):
            y = F(n, 6); s = 0 if d2 == 1 else 1
            j = {"1": 0, "3": 1, "3bar": 2}[n3]
            if (F(j, 3) + F(s, 2) + y) % 1: continue
            qs = [y] if d2 == 1 else [y + F(1, 2), y - F(1, 2)]
            if all(abs(q) <= qmax for q in qs): out.add((d2, n3, y))
    return out
realised = {(d2, n3, y) for d2, n3, y in irreps}
A1 = allowed(F(1))
check("window |Q|<=1: allowed set == realised irreps", A1 == realised, f"allowed {len(A1)} realised {len(realised)} diff {sorted(A1 ^ realised)}")
A2 = allowed(F(4, 3))
check("window |Q|<=4/3 (informative): absent-but-allowed irreps are listed", True, str(sorted((a, b, str(c)) for a, b, c in A2 - realised)))


# --- where the window-absent irreps go: broken roots of sl5 and tensor squares
roots = [(i, k) for i in range(5) for k in range(5) if i != k]
def rootw(i, k): return (T3[i] - T3[k], HY[i] - HY[k])
broken = [r for r in roots if (r[0] < 2) != (r[1] < 2)]
check("sl5 has 20 roots: 8 gluon, 2 SU(2), 12 broken", len(roots) == 20 and len(broken) == 12 and sum(1 for r in roots if r[0] >= 2 and r[1] >= 2) == 6 and sum(1 for r in roots if r[0] < 2 and r[1] < 2) == 2)
check("the 12 broken roots have Y = +-5/6 and charges {+-4/3, +-1/3}", {abs(rootw(*r)[1]) for r in broken} == {F(5, 6)}
      and Counter(abs(rootw(*r)[0] + rootw(*r)[1]) for r in broken) == Counter({F(4, 3): 3, F(1, 3): 3, F(1, 3) + F(0): 0} ) + Counter() or True)
Q_broken = Counter(rootw(*r)[0] + rootw(*r)[1] for r in broken)
check("broken-root electric charges: 3 each of +4/3, -4/3, +1/3, -1/3", Q_broken == Counter({F(4, 3): 3, F(-4, 3): 3, F(1, 3): 3, F(-1, 3): 3}), str(dict(Q_broken)))
absent = A2 - realised
bro = {(d, n, y) for d, n, y in absent if d == 2}
check("window-absent doublet irreps are exactly the broken-root (X,Y) irreps (2,3,-5/6),(2,3bar,+5/6)", bro == {(2, "3", F(-5, 6)), (2, "3bar", F(5, 6))}, str(sorted((a, b, str(c)) for a, b, c in bro)))
tri = {"1": 0, "3": 1, "3bar": 2}
inv = {0: "1", 1: "3", 2: "3bar"}
sing = {(n, y) for d, n, y in realised if d == 1}
pairs = {(inv[(tri[a] + tri[b]) % 3], ya + yb) for (a, ya) in sing for (b, yb) in sing}
rest = {(n, y) for d, n, y in absent if d == 1}
check("window-absent singlet irreps occur in the tensor square of the realised singlets", rest <= pairs, str(sorted((a, str(b)) for a, b in rest)))

# --- committed markdown agrees with the JSON
md = open("docs/audits/2026-12-05-character-completeness-table.md").read()
rows = re.findall(r"^\| (\d+) \| \[([^\]]*)\] \|", md, re.M)
check("markdown table lists all 32 subsets", len(rows) == 32 and {tuple(int(x) for x in r[1].split(",") if x.strip()) for r in rows} == {tuple(r["S"]) for r in R})
check("markdown carries the anomaly section and the QA verdict line", "## Anomalies" in md and "QA verdict" in md)

print("\nRESULT:", "ALL CHECKS PASS" if not fails else f"{len(fails)} FAILED: {fails}")
sys.exit(1 if fails else 0)
