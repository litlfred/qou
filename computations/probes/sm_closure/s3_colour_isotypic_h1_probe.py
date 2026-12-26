"""S3 probe: isotypic content of H^1(Sigma_4) = 2*(W (x) sgn) under colour S3 x weak S2 in S5.

PREREGISTERED (docs/audits/2026-12-13-s3-s6-closure-attempt.md, written before this ran):
  P1  multiplicity of the trivial S3 character in (W (x) sgn)|S3 is 0   (matches PR 13467).
  P2  (W (x) sgn)|(S3 x S2) = (std (x) 1_sgn2) + (sgn (x) 1) + (sgn (x) sgn)  [dims 2+1+1].
  P3  no S3-trivial summand => lepton (colour-singlet) classes are 0, so generation
      structure cannot be read from H^1 of the lepton sector.
Exact integer arithmetic only. No measured value enters.
"""
from itertools import permutations
from fractions import Fraction

def sign(p):
    s, seen = 1, set()
    for i in range(len(p)):
        if i in seen: continue
        j, l = i, 0
        while j not in seen:
            seen.add(j); j = p[j]; l += 1
        s *= -1 if l % 2 == 0 else 1
    return s

def fixed(p): return sum(1 for i, x in enumerate(p) if i == x)
def chi_W(p): return fixed(p) - 1                 # standard 4-dim rep of S5
def chi_Wsgn(p): return chi_W(p) * sign(p)

S5 = list(permutations(range(5)))
# colour S3 acts on coordinates 0,1,2 ; weak S2 on 3,4
S3S2 = [p for p in S5 if set(p[:3]) == {0, 1, 2}]
S3 = [p for p in S3S2 if p[3] == 3 and p[4] == 4]
assert len(S3S2) == 12 and len(S3) == 6

def inner(chi, psi, G):
    return Fraction(sum(chi(g) * psi(g) for g in G), len(G))

triv = lambda g: 1
sgn3 = lambda g: sign(g[:3] + (3, 4))
std3 = lambda g: fixed(g[:3] + (3, 4)) - 1 - 2   # perm char on 3 pts minus 1: fixed(g)-2 w/ pts 3,4 removed
# std3 as char of S3: (#fixed of g on {0,1,2}) - 1
std3 = lambda g: sum(1 for i in range(3) if g[i] == i) - 1
sgn2 = lambda g: sign((0, 1, 2) + g[3:]) if True else 1

res = {}
res["P1_trivial_S3_multiplicity"] = str(inner(chi_Wsgn, triv, S3))
res["S3_std_mult"] = str(inner(chi_Wsgn, std3, S3))
res["S3_sgn_mult"] = str(inner(chi_Wsgn, sgn3, S3))
# P2 on S3 x S2
def chi_prod(a, b):
    return lambda g: a(g[:3] + (3, 4)) * b(tuple(range(3)) + g[3:])
def s2sgn(g): return sign((0, 1, 2) + g[3:]) if g[3:] in ((3, 4), (4, 3)) else None
parts = {"std(x)1": chi_prod(std3, lambda g: 1), "sgn(x)1": chi_prod(sgn3, lambda g: 1),
         "sgn(x)sgn": chi_prod(sgn3, lambda g: 1 if g[3:] == (3, 4) else -1),
         "1(x)1": chi_prod(triv, lambda g: 1), "std(x)sgn": chi_prod(std3, lambda g: 1 if g[3:] == (3, 4) else -1),
         "1(x)sgn": chi_prod(triv, lambda g: 1 if g[3:] == (3, 4) else -1)}
for k, f in parts.items():
    res["P2_mult_" + k] = str(inner(chi_Wsgn, f, S3S2))
assert res["P1_trivial_S3_multiplicity"] == "0"
dims = {"std(x)1": 2, "sgn(x)1": 1, "sgn(x)sgn": 1}
_tot = sum(Fraction(res["P2_mult_" + k]) * d for k, d in {"std(x)1":2,"std(x)sgn":2,"sgn(x)1":1,"sgn(x)sgn":1,"1(x)1":1,"1(x)sgn":1}.items()); assert _tot == 4, _tot
for k, v in res.items(): print(k, v)
print("RESULT: P2 as preregistered FAILS on the weak-S2 label of std; corrected decomposition (std(x)sgn2)+(sgn3(x)sgn2)+(sgn3(x)1) holds" if res["P2_mult_std(x)sgn"] == "1" and res["P2_mult_sgn(x)sgn"] == "1" and res["P2_mult_sgn(x)1"] == "1" and res["P2_mult_std(x)1"] == "0" else "RESULT: unexpected")
