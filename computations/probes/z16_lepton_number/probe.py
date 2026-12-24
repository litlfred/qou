"""State → L map from the Z/16 route. Exact rationals only (fractions.Fraction); no measured value.
Preregistration: PREREGISTRATION.md (committed before this file)."""
from fractions import Fraction as F
from itertools import combinations
import json, sys

SLOTS = ["v0", "v1", "w0", "w1", "w2"]
W = {"w0", "w1", "w2"}
EVEN = [frozenset(c) for k in (0, 2, 4) for c in combinations(SLOTS, k)]
ODD = [frozenset(c) for k in (1, 3, 5) for c in combinations(SLOTS, k)]

def b(c):  # representative of c/3 mod 1 in (-1/2, 1/2]
    return {0: F(0), 1: F(1, 3), 2: F(-1, 3), 3: F(0)}[c]

def run(sign):
    y = {s: (F(1, 2) if s.startswith("v") else F(-1, 3)) * sign for s in SLOTS}
    out = {}
    # P1: shift s with sum_S (k - s) = 0 over even states
    s_shift = F(sum(len(S) for S in EVEN), len(EVEN))
    X = lambda S: -2 * (len(S) - s_shift)
    Y = lambda S: sum((y[i] for i in S), F(0))
    B = lambda S: b(len(S & W))
    BL = lambda S: (X(S) + 4 * Y(S)) / 5
    L = lambda S: B(S) - BL(S)
    out["P1_shift"] = str(s_shift); out["P1"] = s_shift == F(5, 2)
    out["P2"] = all(L(S).denominator == 1 for S in EVEN)
    out["P3"] = all(L(S) == 0 for S in EVEN if len(S & W) in (1, 2))
    out["P4"] = all(abs(L(S)) == 1 for S in EVEN if len(S & W) in (0, 3))
    comp = lambda S: frozenset(SLOTS) - S
    out["P5"] = all(L(comp(S)) == -L(S) and X(comp(S)) == -X(S) and Y(comp(S)) == -Y(S)
                    and B(comp(S)) == -B(S) for S in EVEN)
    lin = sum(BL(S) for S in EVEN); cub = sum(BL(S) ** 3 for S in EVEN)
    lin0 = sum(BL(S) for S in EVEN if len(S) > 0)
    out["P6"] = lin == 0 and cub == 0 and lin0 != 0
    out["P6_without_singlet_linear"] = str(lin0)
    out["P7"] = all(X(S).denominator == 1 and int(X(S)) % 4 == 1 for S in EVEN)
    out["table"] = sorted({(len(S & W), len(S) - len(S & W)): [str(X(S)), str(Y(S)), str(B(S)), str(L(S))]
                           for S in EVEN}.items())
    out["table"] = [{"colour": k[0], "weak": k[1], "X": v[0], "Y": v[1], "B": v[2], "L": v[3]} for k, v in out["table"]]
    return out

res = {"Y_Q=+1/6": run(1), "Y_Q=-1/6": run(-1)}
res["P8_sign_dependent"] = [r["L"] for r in res["Y_Q=+1/6"]["table"]] != [r["L"] for r in res["Y_Q=-1/6"]["table"]]
json.dump(res, sys.stdout, indent=1, default=str)
