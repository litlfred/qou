#!/usr/bin/env python3
"""Boost-factor / tiering gap-use tests (PREREGISTRATION.md, committed first). mpmath only, 50 dps.
q0 = proton pin recorded in computations/probes/edge_share_final_attempt/final-attempt.witness.json.
Measured/literature numbers (F_req, errors, fractions) are comparison columns only."""
import json, itertools
from pathlib import Path
from qou_substrate.precision import set_compute_dps  # noqa: E402
from qou_substrate.witness import atomic_write_json as _awj, _mpf_strict_json_default as _mpfj, q0_stamped  # noqa: E402,F401
import mpmath as mp
set_compute_dps(50)
from qou_substrate.constants import Q_MP  # noqa: E402  (proton pin, full precision)
q = Q_MP
eta = mp.log(q); h = q - 1/q; o = mp.tanh(eta); zD = q**3/(q**2 + 1)
F_REQ = mp.mpf("0.824946708")
U = mp.mpf("0.00852")       # corpus ladder step u = b*hbar_q^2 (qbeta_ck_truncation_order_analysis)
out = {}

# ---- exact identities (U1) ----
out["identities"] = {
    "o_eq_h_over_[2]": mp.nstr(abs(o - h/(q + 1/q)), 5),
    "(1+o)/(1-o)-q^2": mp.nstr(abs((1+o)/(1-o) - q**2), 5),
    "zD-q(1+o)/2": mp.nstr(abs(zD - q*(1+o)/2), 5),
}
# ---- U1 ----
def forms(oc):
    r = {}
    for k in (1, 2):
        r[f"(1-o)^{k}"] = (1-oc)**k; r[f"(1+o)^-{k}"] = (1+oc)**-k
        r[f"(1+o)^{k}"] = (1+oc)**k; r[f"(1-o)^-{k}"] = (1-oc)**-k
    return r
def scan(cs):
    hits, best = 0, []
    for name, c in cs.items():
        for fn, m in forms(mp.tanh(c*eta)).items():
            d = abs(m/F_REQ - 1)*100
            best.append((d, name, fn))
            hits += d < 1
    best.sort()
    return hits, len(best), [(mp.nstr(d, 4), n, f) for d, n, f in best[:3]]
boost = {"1": mp.mpf(1), "sqrt2": mp.sqrt(2), "1/sqrt2": 1/mp.sqrt(2), "2": mp.mpf(2), "1/2": mp.mpf(1)/2}
decoy = {"sqrt3": mp.sqrt(3), "3/2": mp.mpf(3)/2, "5/4": mp.mpf(5)/4, "4/3": mp.mpf(4)/3, "1/sqrt3": 1/mp.sqrt(3)}
bo = {k: v for k, v in boost.items() if k != "1"}
hb, nb, bb = scan(bo); hd, nd, bd = scan(decoy); h1, n1, b1 = scan({"1": mp.mpf(1)})
out["U1"] = {"c=1": {"hits": h1, "of": n1, "best": b1}, "boost_set": {"hits": hb, "of": nb, "best": bb},
             "decoy_set": {"hits": hd, "of": nd, "best": bd}}
# ---- U2 ----
x0 = mp.log(2)/mp.log(1/zD)
rel = x0/mp.sqrt(2) - 1
def _gap(t): return mp.log(2)/mp.log(1/(t**3/(t**2+1))) - mp.sqrt(2)
lo, hi = q*(1-mp.mpf("1e-3")), q*(1+mp.mpf("1e-3"))   # bisection, bracket checked by sign
assert _gap(lo)*_gap(hi) < 0
for _ in range(170):
    mid = (lo+hi)/2
    if _gap(lo)*_gap(mid) <= 0: hi = mid
    else: lo = mid
qstar = (lo+hi)/2
def zD_of(t): return t**3/(t**2+1)
ra = {k: mp.nstr(abs(zD**c - mp.mpf(1)/2)/(mp.mpf(1)/2)*100, 4) for k, c in {**boost, **decoy}.items()}
rb = {k: mp.nstr(abs(zD_of(q**c) - mp.mpf(1)/2)/(mp.mpf(1)/2)*100, 4) for k, c in {**boost, **decoy}.items()}
out["U2"] = {"x(q0)": mp.nstr(x0, 12), "x/sqrt2-1": mp.nstr(rel, 5),
             "q*": mp.nstr(qstar, 15), "q*/q0-1": mp.nstr(qstar/q - 1, 5), "pin_sigma_rel": "1.2e-9 (ACCURACY.md pin note)",
             "q*_miss_in_pin_sigmas": mp.nstr(abs(qstar/q - 1)/mp.mpf("1.2e-9"), 4),
             "R-a_pct_miss_of_half(z_D^c)": ra, "R-b_pct_miss_of_half(z_D(q^c))": rb}
# ---- U3 ----
kap = q - 1
first = eta; second = eta**2/2
out["U3"] = {"kappa=q-1": mp.nstr(kap, 8), "premise=(q-1)/2": mp.nstr(kap/2, 8),
             "eta": mp.nstr(eta, 8), "eta^2/2 (2nd order of q-1)": mp.nstr(second, 8),
             "tanh(eta/2)*(q+1)/2": mp.nstr(mp.tanh(eta/2)*(q+1)/2, 8),
             "second_order/premise": mp.nstr(second/(kap/2), 5),
             "tanh_form/premise": mp.nstr(mp.tanh(eta/2)*(q+1)/2/(kap/2), 8),
             "PW_fractions": ["0.50", "0.38", "0.34", "1.06"]}
# ---- U4 ----
params = {"u": U, "h": h, "q-1": q - 1, "ln q": eta}
tgt = mp.mpf("0.0611")
fam = []
for n, x in params.items():
    k_real = mp.log(tgt)/mp.log(x)
    for k in (1, 2, 3):
        v = x**k
        fam.append((n, k, mp.nstr(v*100, 4), mp.nstr((v/tgt - 1)*100, 3)))
within = sum(1 for f in fam if abs(mp.mpf(f[3])) < 25)
need = {"2-16": mp.mpf("0.0026575"), "17-56": mp.mpf("0.00028898"), "57-150": mp.mpf("0.000056039")}  # req binding for 1% Q (median), beta-error-floor witness
rungs = {}
for band, e in need.items():
    rungs[band] = {n: mp.nstr(mp.log(tgt/e)/mp.log(1/x), 4) for n, x in params.items()}
out["U4"] = {"family_x^k_vs_6.11pct": fam, "within_25pct": within, "of": len(fam),
             "chance_level_expected_hits": "about 0.5 per parameter x 12 = see within/of",
             "rungs_needed_from_6.11pct_to_required_binding": rungs}
print(json.dumps(out, indent=1, default=_mpfj))
from qou_substrate.witness import WitnessBuilder as _WB
_payload = {"schema": "witness/v1", "scriptFile": "computations/probes/boost_tiering_gap_uses/probe.py", "audit_only": True,
            "free_parameters": 0, "q0Anchor": "proton", "reads_measured_values": "F_req, production binding error, required-binding column only",
            "result": out}
_WB.stamp_staleness_metadata(_payload, script_path=__file__, engine="mpmath", q0_anchor="proton")
_awj(Path(__file__).with_name("boost-tiering.witness.json"), _payload, indent=1)
