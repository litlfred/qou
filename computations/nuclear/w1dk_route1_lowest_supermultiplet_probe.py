"""w1dk route 1 step 3. Exact Fractions. The step-2 case coefficients come from the result JSON (60-dps strings);
shape ratios are evaluated exactly in terms of c_T, c_G, so only the ratio c_T/c_G matters."""
import json, mpmath as mp
from fractions import Fraction as F
mp.mp.dps = 60
d = json.load(open("computations/nuclear/w1dk-route1-odd-L-weights.result.json"))
def C2(lam):
    n = sum(lam); cols = [sum(1 for l in lam if l > j) for j in range(max(lam))]
    return F(1, 2)*(n*(4 - F(n, 4)) + sum(l*l for l in lam) - sum(c*c for c in cols))
assert C2([1, 0, 0, 0]) == F(15, 8) and C2([1, 1, 1, 1]) == 0
def lam(k, T):
    P, P1, P2 = (0, T, 0) if T % 2 == 0 else (1, T-1, 1)
    # lam4=m, lam3=m+P2, lam2=lam3+P1, lam1=lam2+P ; sum=4k
    base = P2 + (P2+P1) + (P2+P1+P)
    m = F(4*k - base, 4); assert m.denominator == 1 and m >= 0, (k, T)
    m = int(m); return [m+P2+P1+P, m+P2+P1, m+P2, m]
out = {}
for name, v in d["cases"].items():
    cT = mp.mpf(v["cT"]); cG = mp.mpf(v["cG"])
    rows = {}
    for k in (10, 20):
        E0 = None; r = []
        for T in range(0, 7):
            L = lam(k, T); c2 = C2(L)
            T2 = 4*T*(T+1); G2 = 8*c2 - T2
            E = cT*T2 + cG*mp.mpf(G2.numerator)/G2.denominator if isinstance(G2, F) else cT*T2 + cG*G2
            if T == 0: E0 = E; continue
            dE = E - E0
            r.append(dict(T=T, lam=L, dE_over_T_T1=mp.nstr(dE/(T*(T+1)), 12), dE_over_T_T4=mp.nstr(dE/(T*(T+4)), 12), dE_over_4T_T2=mp.nstr(dE/(4*T*(T+2)), 12)))
        rows[f"k={k}"] = r
    out[name] = rows
    for kk, r in rows.items():
        print(name, kk)
        for x in r: print("  ", x)
json.dump(dict(cases=out, selected="none"), open("computations/nuclear/w1dk-route1-lowest-supermultiplet.result.json", "w"), indent=1)
