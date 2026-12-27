# float64_declared: binary64 LN tables (same declared deviation as stages 1'-24).
# dn2m stage 25 tests (PREREGISTRATION_dn2m_stage25_ln_far_reference.md): L1 (log drift removed, against the stage-24
# tables), T2 (limit), stage-24 T1 repeated for comparison. Tables: /tmp/s25-mw* (order-6 quantile reference) and
# /tmp/s24-mw* (order-0 quantile reference), both smooth cutoff, LN fixed point, c1bP Thomas set, M >= 48.
import json
import math
import sys
import numpy as np
inp = json.load(open('/tmp/s19/inputs.json'))
M = np.array([p[0] for p in inp['pair_list']]); db = np.array(inp['pk_db']); sel = M >= 48
load = lambda p: np.array([[float(x) for x in r] for r in json.load(open(p))['dP']])[:, sel] / db[sel]
mws = [m for m in [24, 32, 40, 48, 64, 80, 98, 128] if len(sys.argv) < 2 or str(m) in sys.argv[1].split(',')]
d25 = {m: load(f'/tmp/s25-mw{m}/set-thomas.json') for m in mws}
d24 = {m: load(f'/tmp/s24-mw{m}/set-thomas.json') for m in mws}
assert not any(np.isnan(v).any() for v in d25.values())
L = lambda d, a, b: np.median(np.abs(d[b] - d[a])) / math.log(b / a)
ok = True
n_l = 0
for a, b in ((64, 98), (98, 128)):
    if a in d25 and b in d25:
        l25, l24 = L(d25, a, b), L(d24, a, b)
        ok &= l25 <= l24 / 3
        n_l += 1
        print(f"L({a},{b}): stage 25 {l25:.4f}  stage 24 {l24:.4f}  ratio {l25 / l24:.3f}  (pass if <= 1/3)")
print("L1", ("PASS" if ok else "FAIL") if n_l == 2 else "not evaluated (needs mw 64, 98, 128)")
if all(m in d25 for m in (64, 98, 128)):
    ext = lambda d, a, b: d[b] + (d[b] - d[a]) * a / (b - a)
    for name, d in (("stage 25", d25), ("stage 24", d24)):
        x = np.abs(ext(d, 64, 98) - ext(d, 98, 128))
        print(f"T2 {name}: median {np.median(x):.4f} p95 {np.percentile(x, 95):.4f}",
              ("PASS" if np.median(x) <= 0.01 else "FAIL") if name == "stage 25" else "(reference)")
if len(mws) == 8:
    pairs = list(zip(mws[:-1], mws[1:]))
    s = {p: np.median(np.abs(d25[p[1]] - d25[p[0]])) / (1 / p[0] - 1 / p[1]) for p in pairs}
    med = np.median(list(s.values()))
    print("T1 (comparison only):", " ".join(f"{v:.3f}" for v in s.values()),
          "PASS" if all(abs(v / med - 1) <= 0.30 for v in s.values()) else "FAIL")
    for a, b in pairs:
        print(f"  step {a}->{b}: median |dP| stage 25 {np.median(np.abs(d25[b] - d25[a])):.4f}, stage 24 {np.median(np.abs(d24[b] - d24[a])):.4f}")
for m in mws:
    print(f"info: median |dP(order 6) - dP(order 0)| at mw {m}: {np.median(np.abs(d25[m] - d24[m])):.4f}")
