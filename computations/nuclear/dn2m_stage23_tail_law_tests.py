# dn2m stage 23 tests T1/T2 (PREREGISTRATION_dn2m_stage23_ln_tail_law.md) on the stage-22/23 c1bP tables in /tmp/s22-mw*.
import json, numpy as np
inp=json.load(open('/tmp/s19/inputs.json')); M=np.array([p[0] for p in inp['pair_list']]); db=np.array(inp['pk_db']); sel=M>=48
dp={m:np.array([[float(x) for x in r] for r in json.load(open(f'/tmp/s22-mw{m}/set-thomas.json'))['dP']])[:,sel]/db[sel] for m in [40,48,56,64,80,98,128]}
pairs=[(40,48),(48,56),(56,64),(64,80),(80,98),(98,128)]
s={p:np.median(np.abs(dp[p[1]]-dp[p[0]]))/(1/p[0]-1/p[1]) for p in pairs}
med=np.median(list(s.values()))
for p,v in s.items(): print(f"s{p} = {v:.4f}  ({v/med-1:+.1%} of median; raw median step {np.median(np.abs(dp[p[1]]-dp[p[0]])):.4f})")
print("T1", "PASS" if all(abs(v/med-1)<=0.30 for v in s.values()) else "FAIL")
ext=lambda a,b: dp[b]+(dp[b]-dp[a])*a/(b-a)
d=np.abs(ext(64,98)-ext(98,128)); print(f"T2 median {np.median(d):.4f} p95 {np.percentile(d,95):.4f} max {d.max():.4f}", "PASS" if np.median(d)<=0.01 else "FAIL")
d2=np.abs(dp[128]-dp[98]); print(f"info: raw 98->128 median {np.median(d2):.4f}")
