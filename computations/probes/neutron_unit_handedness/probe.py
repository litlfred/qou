#!/usr/bin/env python3
"""Handedness of the corpus energy-unit forms (preregistered in PREREGISTRATION.md). Scope (a).

Exact sympy for the bar ratios; mpmath (set_compute_dps) for T2. F_req is the comparison target only.
"""
import itertools, json, random, sys
from pathlib import Path
HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
for p in ("computations", "computations/qbeta", "tools/qou-substrate/python"):
    sys.path.insert(0, str(ROOT / p))
import mpmath as mp
import sympy as sp
from qou_substrate.precision import set_compute_dps
set_compute_dps()
import derived_masses as dm
import qou_substrate.constants as C

q = sp.symbols("q", positive=True)
ratio = lambda U: sp.factor(sp.simplify(U / U.subs(q, 1 / q)))
hb, dp, h = 1 - 1 / q, q - 1, q - 1 / q
f = q**2 * (q**2 - 1) / (q**4 + 1)
units = {
    "order_zero 1/(q(q-1))": 1 / (q * (q - 1)),
    "tower_summed order_zero/(1-hbar^2)": 1 / (q * (q - 1)) / (1 - hb**2),
    "class_unit 1/f": 1 / f,
    "canonical (1/f)/(1-hbar^2)": 1 / f / (1 - hb**2),
    "tower in Delta-: 1/(1-hbar^2)": 1 / (1 - hb**2),
    "tower in Delta+: 1/(1-(q-1)^2)": 1 / (1 - dp**2),
    "tower in h: 1/(1-h^2)": 1 / (1 - h**2),
    "tau_e": q**3 * (q**4 + 1) / (q**2 + 1)**2,
}
for w in range(-2, 3):
    units[f"framing q^(-2w), w={w}"] = q**(-2 * w)
rc = ratio(units["canonical (1/f)/(1-hbar^2)"])
target = sp.factor(rc * q**-4)
t1 = {}
for k, U in units.items():
    r = ratio(U)
    t1[k] = {"bar_ratio": str(r),
             "is_canonical_times_q^-4": bool(sp.simplify(r - target) == 0 or sp.simplify(r + target) == 0),
             "is_q^-4": bool(sp.simplify(r - q**-4) == 0 or sp.simplify(r + q**-4) == 0)}
out = {"T1": {"canonical_bar_ratio": str(rc), "needed_bar_ratio": str(target), "forms": t1,
              "supply_q^-4": [k for k, v in t1.items() if v["is_q^-4"]],
              "equal_needed": [k for k, v in t1.items() if v["is_canonical_times_q^-4"]]}}

# T2 ---------------------------------------------------------------
mpf = mp.mpf
q0 = dm._q_0(); me = mpf(C.M_E_MEV_STR); mn = mpf(C.M_N_MEV_STR); mpr = mpf(C.M_P_MEV_STR)
Fr = (mn - mpr - me) / dm.q_beta_scored_mev(q0, me)
R = Fr * q0**2
qn = lambda n: (q0**n - q0**-n) / (q0 - 1 / q0)
fam = {f"([2]/2)^{a}([3]/3)^{b}": (qn(2) / 2)**a * (qn(3) / 3)**b for a, b in itertools.product(range(4), repeat=2)}
dev = {k: v / R - 1 for k, v in fam.items()}
hits = {k: mp.nstr(d * 100, 6) + " %" for k, d in dev.items() if abs(d) < mpf("0.01")}
rnd = random.Random(12625); N = 2000; tot = 0
lo, hi = mp.log(R / mpf("1.05")), mp.log(R * mpf("1.05"))
for _ in range(N):
    t = mp.e**(lo + (hi - lo) * mpf(rnd.random()))
    tot += sum(1 for v in fam.values() if abs(v / t - 1) < mpf("0.01"))
out["T2"] = {"R = F_req q0^2": mp.nstr(R, 12), "N": len(fam), "hits_within_1pct": hits, "n_hits": len(hits),
             "decoy_hits_per_target": mp.nstr(mpf(tot) / N, 6),
             "nearest": sorted(((k, mp.nstr(d * 100, 6)) for k, d in dev.items()), key=lambda kv: abs(mpf(kv[1])))[:5]}
(HERE / "result.json").write_text(json.dumps(out, indent=1, default=str))
print(json.dumps(out, indent=1, default=str))
