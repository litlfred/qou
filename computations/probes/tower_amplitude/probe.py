"""Tower amplitude readings (preregistered in PREREGISTRATION.md). Exact-ish mpmath at 50 dps."""
import json, sys
from mpmath import mp, mpf, factorial, binomial, nstr, log
mp.dps = 50
sys.path.insert(0, "computations"); sys.path.insert(0, "tools/qou-substrate/python")
from qou_substrate.constants import q_at
q = q_at(50)
x = (1 - 1/q) ** 2
F_need = mpf("1.013512316360028480706182511051948797779")  # audit 2026-12-08; comparison only
T_w = 1 / (1 - x)
T_need = T_w * F_need
def qn(n): return (q**n - q**-n) / (q - 1/q)
def fac(n):
    r = mpf(1)
    for k in range(1, n+1): r *= qn(k)
    return r
W = {
 "1 (wired)": lambda n: mpf(1), "n+1": lambda n: n+1, "[n+1]": lambda n: qn(n+1),
 "[n+1]^2": lambda n: qn(n+1)**2, "q^n": lambda n: q**n, "q^-n": lambda n: q**-n,
 "q^2n": lambda n: q**(2*n), "2^n": lambda n: mpf(2)**n, "1/[n]!": lambda n: 1/fac(n),
 "1/n!": lambda n: 1/factorial(n), "[n]": lambda n: qn(n) if n else mpf(1),
 "n (n>=1, 1 at 0)": lambda n: mpf(max(n,1)), "Catalan": lambda n: binomial(2*n,n)/(n+1),
}
def tower(w, xx, odd=False, N=200):
    return sum(w(n) * xx**n for n in range(N) if (not odd or n % 2 == 1 or n == 0))
def row(name, w, xx, odd):
    T = tower(w, xx, odd)
    return dict(name=name + (" odd-only" if odd else ""), T=nstr(T, 12), F=nstr(T / T_w, 10),
                off_Tneed_pct=nstr((T / T_need - 1) * 100, 6))
rows = []
for name, w in W.items():
    for odd in (False, True):
        rows.append(row(name, w, x, odd))
hits = [r for r in rows if abs(float(r["off_Tneed_pct"])) < 0.1]
decoy = []
for c in ("0.5", "0.7", "1.3", "1.5", "2"):
    for name, w in W.items():
        for odd in (False, True):
            decoy.append(abs(float(row(name, w, x*mpf(c), odd)["off_Tneed_pct"])) < 0.1)
out = dict(q0=nstr(q, 20), x=nstr(x, 12), T_wired=nstr(T_w, 12), T_need=nstr(T_need, 12), N=len(rows),
           hits=[r["name"] for r in hits], decoy_hit_rate=nstr(mpf(sum(decoy))/len(decoy), 4), rows=rows)
json.dump(out, open("computations/probes/tower_amplitude/result.json", "w"), indent=1)
for r in rows: print(r["name"].ljust(28), r["F"].ljust(14), r["off_Tneed_pct"])
print("hits:", out["hits"], "decoy rate", out["decoy_hit_rate"], "N", len(rows))
