from qou_substrate.constants import Q_MP  # noqa: E402
from qou_substrate.witness import _mpf_strict_json_default
import itertools, json, mpmath as mp
from qou_substrate.precision import set_compute_dps  # noqa: E402
from pathlib import Path
set_compute_dps(60)
Q0 = Q_MP
TOL = mp.mpf(10) ** -30
def setup(q):
    h = q - 1/q; delta = q + 1/q
    y3 = (q**4 + 1) / (q**2 + 1)**2; y21 = q**2 / (q**2 + 1)**2
    s1 = mp.matrix([[q, 0], [0, -1/q]])
    s2 = mp.matrix([[-1/(q*(q**2+1)), 1], [(q**2-q+1)*(q**2+q+1)/(q**2+1)**2, q**3/(q**2+1)]])
    return h, y3, y21, s1, s2
def gap(q):
    h, y3, y21, s1, s2 = setup(q)
    I2 = mp.eye(2)
    def letter(g, d): return (q + d*h, (s1 if g == 0 else s2) + d*h*I2)
    def rep(w):
        a = mp.mpf(1); M = mp.eye(2)
        for g, d in w: l = letter(g, d); a *= l[0]; M = M * l[1]
        return a, M[0, 0] + M[1, 1]
    def trm(w): a, m = rep(w); return y3*a + y21*m
    def feas(w): a, m = rep(w); return a >= -TOL and m >= -TOL
    def E(w):
        L = len(w); return mp.fsum(trm([w[i], w[j]]) / mp.mpf(min(j-i, L-(j-i)))**2 for i in range(L) for j in range(i+1, L))
    res = {}
    for L in (2, 3, 4):
        best = {}
        for tag, ds in (("+", [0]), ("-", [-1])):
            alpha = [(g, mp.mpf(d)) for g in (0, 1) for d in ds]
            fe = [w for w in itertools.product(alpha, repeat=L) if feas(w)]
            best[tag] = (min(E(w) for w in fe), len(fe)) if fe else (None, 0)
        res[L] = best
    return h, res
out = {}
pts = [("q0", Q0)] + [(f"t={t}", 1 + mp.mpf(t) * (Q0 - 1)) for t in ("0.5", "0.25", "0.1", "0.05", "0.01")] + [("1/q0", 1/Q0)]
for name, q in pts:
    h, r = gap(q); row = {"q": mp.nstr(q, 12), "h": mp.nstr(h, 8)}
    for L in (2, 3, 4):
        ep, em = r[L]["+"], r[L]["-"]
        if ep[0] is None or em[0] is None: row[f"L{L}"] = {"feasible_plus": ep[1], "feasible_minus": em[1]}; continue
        G = ep[0] - em[0]
        row[f"L{L}"] = {"minE+": mp.nstr(ep[0], 10), "minE-": mp.nstr(em[0], 10), "G": mp.nstr(G, 10), "G_over_h": mp.nstr(G / h, 8)}
    out[name] = row; print(name, json.dumps(row, default=_mpf_strict_json_default))
json.dump(out, open(Path(__file__).parent / "q-scan.witness.json", "w"), indent=1, default=_mpf_strict_json_default)
