# float64_declared: binary64 LN tables (same declared deviation as stages 1'-23).
# dn2m stage 24 tests T1/T2 (PREREGISTRATION_dn2m_stage24_ln_smooth_cutoff.md) on the c1bP smooth-cutoff tables
# in /tmp/s24-mw*, plus the information-only comparison with the sharp stage-22 tables in /tmp/s22-mw*.
import json
import numpy as np
inp = json.load(open('/tmp/s19/inputs.json'))
M = np.array([p[0] for p in inp['pair_list']]); db = np.array(inp['pk_db']); sel = M >= 48
load = lambda p: np.array([[float(x) for x in r] for r in json.load(open(p))['dP']])[:, sel] / db[sel]
mws = [24, 32, 40, 48, 64, 80, 98, 128]
dp = {m: load(f'/tmp/s24-mw{m}/set-thomas.json') for m in mws}
assert not any(np.isnan(v).any() for v in dp.values())
pairs = list(zip(mws[:-1], mws[1:]))
s = {p: np.median(np.abs(dp[p[1]] - dp[p[0]])) / (1 / p[0] - 1 / p[1]) for p in pairs}
med = np.median(list(s.values()))
for p, v in s.items():
    print(f"s{p} = {v:.4f}  ({v / med - 1:+.1%} of median; raw median step {np.median(np.abs(dp[p[1]] - dp[p[0]])):.4f})")
print("T1", "PASS" if all(abs(v / med - 1) <= 0.30 for v in s.values()) else "FAIL")
ext = lambda a, b: dp[b] + (dp[b] - dp[a]) * a / (b - a)
d = np.abs(ext(64, 98) - ext(98, 128))
print(f"T2 median {np.median(d):.4f} p95 {np.percentile(d, 95):.4f} max {d.max():.4f}", "PASS" if np.median(d) <= 0.01 else "FAIL")
for m in (40, 98):
    print(f"info: median |smooth - sharp| at mw {m}: {np.median(np.abs(dp[m] - load(f'/tmp/s22-mw{m}/set-thomas.json'))):.4f}")
print(f"info: raw 98->128 median {np.median(np.abs(dp[128] - dp[98])):.4f}")
