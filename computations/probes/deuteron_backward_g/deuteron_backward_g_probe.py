#!/usr/bin/env python3
"""Deuteron as target: solve backwards for the pair scale g. Preregistration: PREREGISTRATION.md.

mpmath only. Data (AME, a_s, 14N) are targets, never corpus inputs. Scope (a), nothing wired.
"""
from qou_substrate.constants import M_E_MEV_STR  # noqa: E402
import sys as _sys, pathlib as _pl  # noqa: E402
_C = _pl.Path(__file__).resolve().parents[2]  # computations/
for _x in (_C, _C / "substrate"):
    _sys.path.insert(0, str(_x))
from codata_constants import AME_B_DEUTERON_MEV_VALIDATION  # noqa: E402
import json
from qou_substrate.precision import set_compute_dps  # noqa: E402
from pathlib import Path
import mpmath as mp

set_compute_dps(60)
HERE = Path(__file__).resolve().parent
COMP = HERE.parents[1]
R = json.load(open(COMP / "probes/n14_isospin_gap_size/n14-isospin-gap-size.result.json"))
W = json.load(open(COMP / "probes/edge_isospin_channels/edge-isospin-channels.witness.json"))
q0 = mp.mpf(R["q0"]); h0 = q0 - 1 / q0
w0 = mp.mpf(R["w0"]); w1 = mp.mpf(R["w1"]); dw = w1 - w0
E0r = mp.mpf(W["E0_MeV"]["ruled_2026_09_05"]); E00 = mp.mpf(W["E0_MeV"]["order_zero"])
# comparison data (targets)
Bd = AME_B_DEUTERON_MEV_VALIDATION; gap14 = mp.mpf("2.3127")
Bs_set = {"B_s=0": mp.mpf(0), "B_s=-0.074": mp.mpf("-0.074")}
hbarc = mp.mpf("197.3269804"); mpi = mp.mpf("139.57039"); me = mp.mpf(M_E_MEV_STR)
lam = hbarc / mpi; d = mp.mpf(3) / 2 * lam; a = lam / 2

out = {"label": "calibration-swap, not derivation; scope (a); nothing wired",
       "fitted": {"R1": ["g"], "R2": ["g", "K"], "R3": ["g"]}}  # matches the audit; K has no corpus object
checks = []
def chk(n, ok): checks.append((n, bool(ok))); print(("PASS " if ok else "FAIL ") + n)

print(f"w0={mp.nstr(w0,10)} w1={mp.nstr(w1,10)} w0/w1={mp.nstr(w0/w1,8)} E0 ruled={mp.nstr(E0r,8)} order0={mp.nstr(E00,8)}")
# R1
g1 = Bd / w1; Bs_R1 = g1 * w0; gap_R1 = g1 * dw
print(f"R1 g={mp.nstr(g1,8)} MeV = {mp.nstr(g1/E0r,6)} E0; predicted singlet B={mp.nstr(Bs_R1,6)}; N14 gap={mp.nstr(gap_R1,6)} ({mp.nstr(100*(gap_R1/gap14-1),4)} %)")
out["R1"] = dict(g=str(g1), g_over_E0=str(g1 / E0r), singlet_B=str(Bs_R1), n14_gap=str(gap_R1), n14_rel_err_pct=str(100 * (gap_R1 / gap14 - 1)))
chk("P1 R1 singlet predicted bound (>0.5 MeV) against unbound", Bs_R1 > mp.mpf("0.5"))
chk("P2 R1 N-14 gap about -46 %", abs(100 * (gap_R1 / gap14 - 1) + 46) < 2)
# R2
out["R2"] = {}
for k, Bs in Bs_set.items():
    g = (Bd - Bs) / dw; K = g * w0 - Bs; gp = g * dw
    print(f"R2 {k}: g={mp.nstr(g,8)} MeV = {mp.nstr(g/E0r,6)} E0; K={mp.nstr(K,6)}; N14 gap={mp.nstr(gp,6)} ({mp.nstr(100*(gp/gap14-1),3)} %)")
    out["R2"][k] = dict(g=str(g), g_over_E0=str(g / E0r), K=str(K), n14_gap=str(gp), n14_rel_err_pct=str(100 * (gp / gap14 - 1)),
                        g_times_h3_over_E0=str(g * h0**3 / E0r))
    chk(f"P4 R2 {k} gap within 4 % of 2.3127", abs(gp / gap14 - 1) < mp.mpf("0.04"))
# R3
g3 = Bd / w0; Bt3 = g3 * w1
print(f"R3 flavour: g={mp.nstr(g3,8)}; T=1 pair would bind {mp.nstr(Bt3,6)} MeV > deuteron: wrong sign")
out["R3"] = dict(g=str(g3), T1_pair_binding=str(Bt3))
chk("P3 R3 T=1 binds more than the deuteron (wrong sign)", Bt3 > Bd)

# matching, 54 trials
trials = []
for bn, b in (("m_e", me), ("m_pi", mpi)):
    for k in range(5):
        for f in (mp.mpf(1) / 2, 1, 2, 3, 4):
            trials.append((f"{mp.nstr(f,2)}*{bn}*h0^-{k}", b * f / h0**k))
for n, v in (("m_pi", mpi), ("hbar c/d", hbarc / d), ("hbar c/a", hbarc / a), ("E0_order_zero", E00)):
    trials.append((n, v))
N = len(trials); print("trial count", N)
tg = {"R1 g": g1, "R2 g (B_s=0)": (Bd) / dw, "R2 g (B_s=-0.074)": (Bd + mp.mpf("0.074")) / dw}
out["matching"] = {"trials": N}
for tol in (mp.mpf("0.01"), mp.mpf("0.002")):
    # exact look-elsewhere probability: fraction of log-range [50,2000] within tol of some trial
    lo, hi = mp.log(50), mp.log(2000)
    ivs = sorted((max(lo, mp.log(v * (1 - tol))), min(hi, mp.log(v * (1 + tol)))) for _, v in trials if 50 < v * (1 + tol) and v * (1 - tol) < 2000)
    tot = mp.mpf(0); cur = None
    for s, e in ivs:
        if cur is None: cur = [s, e]
        elif s <= cur[1]: cur[1] = max(cur[1], e)
        else: tot += cur[1] - cur[0]; cur = [s, e]
    if cur: tot += cur[1] - cur[0]
    p = tot / (hi - lo)
    print(f"tol {mp.nstr(tol,3)}: random-target hit probability {mp.nstr(p,4)}")
    out["matching"][f"p_random_hit_tol_{mp.nstr(tol,3)}"] = str(p)
    for tn, tv in tg.items():
        hits = [(n, mp.nstr(v, 8), mp.nstr(100 * (v / tv - 1), 3)) for n, v in trials if abs(v / tv - 1) < tol]
        print(f"  {tn}={mp.nstr(tv,8)}: hits {hits}")
        out["matching"][f"{tn} tol {mp.nstr(tol,3)}"] = hits

# radius, comparison only
mN = mp.mpf("938.918"); kappa = mp.sqrt(mN * Bd) / hbarc
r_np = 1 / (mp.sqrt(2) * kappa)
print(f"zero-range: kappa={mp.nstr(kappa,6)} fm^-1, r_np_rms={mp.nstr(r_np,5)} fm vs corpus d={mp.nstr(d,5)} fm ({mp.nstr(r_np/d,4)}x); data r_np ~ 3.9 fm")
out["radius"] = dict(kappa_fm_inv=str(kappa), r_np_zero_range_fm=str(r_np), corpus_d_fm=str(d), ratio=str(r_np / d))
out["checks"] = checks
print(sum(c for _, c in checks), "/", len(checks), "checks")
json.dump(out, open(HERE / "deuteron-backward-g.result.json", "w"), indent=1, default=str)
