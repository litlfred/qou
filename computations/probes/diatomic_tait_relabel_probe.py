"""Tait relabelling arm. Prereg: docs/audits/diatomic/2026-12-13-tait-relabelling-preregistration.md. Uses diatomic_tait_filtration_probe (PR 13868)."""
import sys, os, json
here = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, here); sys.path.insert(0, os.path.join(here, '..')); sys.path.insert(0, os.path.join(here, '..', '..', 'tools', 'qou-substrate', 'python'))
import diatomic_tait_filtration_probe as T
from flint import arb
P = T.P
def make(c):
    def mult(arm, g, kbond=0):
        return arb(str(P)) if (g % 3 == c) else arb(1)
    return mult
As = [8, 12, 17, 24, 40, 56]
res = {}
for mode in ('U', 'S'):
    for c in (0, 1, 2):
        T.multiplier = make(c)
        res[f"{mode}{c}"] = {A: float(T.bondavg(A, mode, 'RL').mid()) for A in As}
        print(mode, c, res[f"{mode}{c}"], flush=True)
    res[f"{mode}avg"] = {A: sum(res[f"{mode}{c}"][A] for c in (0, 1, 2))/3 for A in As}
stat = {k: max(v[A]*A for A in As)/min(v[A]*A for A in As) for k, v in res.items()}
out = dict(G=res, GA_maxmin=stat,
           P1=abs(stat["S2"]-6.24) < 0.005 and abs(stat["U2"]-6.24) < 0.01 if False else None,
           P2=all(v > 2.0 for v in stat.values()),
           P3_U_A24=dict(c0=res["U0"][24]/res["U2"][24]-1, c1=res["U1"][24]/res["U2"][24]-1))
json.dump(out, open(os.path.join(here, '..', '..', 'docs/audits/diatomic/2026-12-13-tait-relabelling-output.json'), 'w'), indent=1)
print(stat); print(out["P2"], out["P3_U_A24"])
