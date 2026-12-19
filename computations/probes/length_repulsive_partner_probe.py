"""Preregistered in docs/audits/length-dimensional/2026-12-19-repulsive-partner-prereg.md (scope a)."""
import json, random
from mpmath import mpf, exp, log, sqrt, findroot
from qou_substrate.precision import set_compute_dps
set_compute_dps()
from qou_substrate.constants import q_at
q = q_at()
hc = mpf("197.3269804"); me = mpf("0.51099895")
eps = me / (q * (q - 1))
lpi = hc / mpf("139.57039"); lamC = hc / me
ms = {"mN": mpf("938.918"), "mpi": mpf("139.57039")}
Ls = {"lpi": lpi, "xi_pi": lpi / sqrt(2), "lamC_q(q-1)": lamC * q * (q - 1),
      "xi_eps": hc / (sqrt(2) * eps)}
Ks = {"1/2": mpf(1) / 2, "1": mpf(1), "3/2": mpf(3) / 2}
def dstar(m, K, L):
    A = 2 * K * hc**2 / m  # f(d)=eps/L*exp(-d/L) d^3 - A ; E'=eps/L e^{-d/L}-2K hc^2/(m d^3)
    g = lambda d: eps / L * exp(-d / L) * d**3 - A
    # stable minimum is the smaller root of g where g crosses zero upward
    out = []
    prev = None
    for i in range(1, 4000):
        d = mpf(i) / 100
        v = g(d)
        if prev is not None and prev < 0 <= v:
            out.append(findroot(g, d, tol=mpf("1e-20")))
        prev = v
    return out[0] if out else None
fam = {}
for mn, m in ms.items():
    for kn, K in Ks.items():
        for ln, L in Ls.items():
            fam[f"{mn},K={kn},L={ln}"] = dstar(m, K, L)
vals = {n: v for n, v in fam.items() if v is not None}
tgt = mpf(3) / 2 * lpi
hits = [n for n, v in vals.items() if abs(v / tgt - 1) < mpf("0.01")]
random.seed(0)
c = [sum(abs(v / (mpf(random.random()) * 0 + t) - 1) < mpf("0.01") for v in vals.values())
     for t in (exp(mpf(random.random()) * log(1000)) / 10 for _ in range(2000))]
res = {"n": len(fam), "n_with_minimum": len(vals), "target_fm": str(tgt)[:6], "hits_1pct": hits,
       "dstar_fm": {n: str(v)[:7] for n, v in vals.items()}, "null_mean_hits": sum(c) / len(c)}
print(res["n_with_minimum"], hits, res["null_mean_hits"])
json.dump(res, open("docs/audits/length-dimensional/2026-12-19-repulsive-partner-output.json", "w"), indent=1)
