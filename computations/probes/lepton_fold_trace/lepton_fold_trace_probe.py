"""Lepton folding: what it buys for traces (preregistered, exact rational q, no measured value).

Convention D Markov trace = normalised Temperley-Lieb trace: sigma^{+-1} = q^{+-1} - e, e^2 = d e,
d = q + 1/q (z_D = q^3/(q^2+1) gives q - z_D = 1/d).  State sum: each crossing is identity-smoothing
(coef q^{+-1}) or e-smoothing (coef -1); weight d^(closed loops); trace = sum / d^n.
Preregistered:
 T1 support split: unused generator between runs => trace factors over the runs.
 T2 tr(V0^3 V3^2 V4) = tr(V0^3) * tr(V0^2 V1)   (core x lepton, V_i = s_i s_{i+1}^-1).
 T3 tr(V0^m) not geometric in m (fold product (wp wm)^k is a skeleton, not a trace shortcut).
 (T4, Hankel rank of the power sequence, needs 22 crossings per run: not run here.)
Run: python3 -I lepton_fold_trace_probe.py [q as a/b]   (default 11/10; also run 3/2)
"""
import sys
from fractions import Fraction
from itertools import product

q = Fraction(sys.argv[1] if len(sys.argv) > 1 else "11/10")
d = q + 1 / q
checks = []
def check(name, ok):
    checks.append(bool(ok)); print(("PASS " if ok else "FAIL ") + name)

def trace(word, n):
    L = len(word); tot = Fraction(0)
    for pick in product((0, 1), repeat=L):
        par = list(range((L + 1) * n))
        def find(x):
            while par[x] != x: par[x] = par[par[x]]; x = par[x]
            return x
        def uni(a, b): par[find(a)] = find(b)
        coef = Fraction(1)
        for k, ((g, s), p) in enumerate(zip(word, pick)):
            coef *= -1 if p else (q if s > 0 else 1 / q)
            for i in range(n):
                if p and i in (g, g + 1): continue
                uni(k * n + i, (k + 1) * n + i)
            if p:
                uni(k * n + g, k * n + g + 1); uni((k + 1) * n + g, (k + 1) * n + g + 1)
        for i in range(n): uni(i, L * n + i)
        tot += coef * d ** len({find(x) for x in range(len(par))})
    return tot / d ** n

V = lambda g, k=1: [(g, 1), (g + 1, -1)] * k
check("tr(1)=1, tr(s0)=z_D", trace([], 3) == 1 and trace([(0, 1)], 3) == q**3 / (q**2 + 1))
sp_split = trace([(0, 1), (1, -1), (3, 1), (4, -1)], 6)
check("T1 support split", sp_split == trace(V(0), 3) ** 2)
core = trace(V(0, 3), 3); lep = trace(V(0, 2) + V(1), 4)
check("T2 tr(V0^3 V3^2 V4) = tr(V0^3) tr(V0^2 V1)", trace(V(0, 3) + V(3, 2) + V(4), 7) == core * lep)
ts = [trace(V(0, m), 3) for m in range(1, 6)]
check("T3 ratios of tr(V0^m) not constant", ts[1] / ts[0] != ts[2] / ts[1])
print("tr(V0^3)=%s  tr(V0^2V1)=%s" % (float(core), float(lep)))
print("%d/%d checks" % (sum(checks), len(checks))); raise SystemExit(0 if all(checks) else 1)
