"""Collect fourth_order.py runs, extrapolate E4 in L, score F2 and Q1-Q5.

Input: runs/<val>_r<rates>_N<N>_L<L>.txt (stdout of fourth_order.py).
DeltaE4(nl) = E4(1s^2 nl) - E4(1s^2) in the same basis (same rates, N, L).
L tail: the last two increments fitted to A(L+1/2)^-4 + B(L+1/2)^-5 and summed
to infinity with Hurwitz zeta (the third-order scorer's rule). Scoring adds
-DeltaE4/Z^2 to the third-order ionisation energies of
../third_order_1overz/lithium-third-order.witness.json; the NIST values come
from that witness (library/nist-asd-2026-12). No measured value enters the model.
"""
import glob
import json
import os
import re
import sys
from qou_substrate.witness import q0_stamped  # q0Anchor stamp (qou-3f7a)

from mpmath import mp, mpf, zeta
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)

mp.dps = 40
HERE = os.path.dirname(os.path.abspath(__file__))
RUNS = os.path.join(HERE, "runs")
W3 = os.path.join(HERE, "..", "third_order_1overz", "lithium-third-order.witness.json")
BAKER_E4 = mpf("-0.00088870728423")  # Baker et al., PRA 41, 1247 (1990), via arXiv:1309.2707 Table I
NAME = re.compile(r"^(he|2s|2p)_r([0-9_d]+)_N(\d+)_L(\d+)\.txt$")


def load():
    e4 = {}
    for f in glob.glob(os.path.join(RUNS, "*.txt")):
        m = NAME.match(os.path.basename(f))
        if not m:
            continue
        for line in open(f):
            if line.startswith("E4"):
                x = re.search(r"\[([-0-9.e]+)", line)
                e4[(m.group(1), m.group(2), int(m.group(3)), int(m.group(4)))] = mpf(x.group(1))
    return e4


def consecutive(d):
    run = {}
    for L in sorted(d):
        if not run or L == max(run) + 1:
            run[L] = d[L]
    return run


def extrapolate(seq):
    Ls = sorted(seq)
    if len(Ls) < 3:
        return seq[Ls[-1]], mpf(0), seq[Ls[-1]]
    L1, L2 = Ls[-2], Ls[-1]
    d1, d2 = seq[L1] - seq[L1 - 1], seq[L2] - seq[L2 - 1]
    x1, x2 = mpf(L1) + mpf(1) / 2, mpf(L2) + mpf(1) / 2
    det = x1 ** -4 * x2 ** -5 - x2 ** -4 * x1 ** -5
    A = (d1 * x2 ** -5 - d2 * x1 ** -5) / det
    B = (x1 ** -4 * d2 - x2 ** -4 * d1) / det
    a = mpf(L2) + mpf(3) / 2
    tail = A * zeta(4, a) + B * zeta(5, a)
    return seq[L2], tail, seq[L2] + tail


def entry(seq):
    last, tail, tot = extrapolate(seq)
    return {"Lmax": max(seq), "truncated": mp.nstr(last, 12), "tail": mp.nstr(tail, 6),
            "extrapolated": mp.nstr(tot, 12)}


def best(byset):
    """byset: {setting: entry}. Final value from the largest Lmax, then largest N."""
    k, e = max(byset.items(), key=lambda kv: (kv[1]["Lmax"], int(kv[0].split("N")[1])))
    vals = [mpf(x["extrapolated"]) for x in byset.values() if x["Lmax"] >= e["Lmax"] - 1]
    spread = max(vals) - min(vals) if len(vals) > 1 else None
    return k, mpf(e["extrapolated"]), spread


def radial_he(e4):
    """He E4 (rates 1,2,4) extrapolated in N, then in L.

    At each L with N = 6, 8, 10 the radial steps are summed as a geometric
    series. Where N = 10 is missing (the top L), the N 6 -> 8 step is continued
    with the ratio measured one L below. The L tail is then taken two ways from
    the last two increments: the A(L+1/2)^-4 + B(L+1/2)^-5 fit used everywhere
    here, and a pure power with the exponent those two increments imply. The
    two bracket the answer; the spread is the stated uncertainty.
    """
    r = "1_2_4"
    Ls = sorted({k[3] for k in e4 if k[0] == "he" and k[1] == r and k[2] == 10})
    have = lambda N, L: ("he", r, N, L) in e4
    rad, ratio = {}, None
    for L in range(0, 20):
        if not (have(6, L) and have(8, L)):
            break
        a, b = e4[("he", r, 6, L)], e4[("he", r, 8, L)]
        if have(10, L):
            c = e4[("he", r, 10, L)]
            ratio = (c - b) / (b - a)
            rad[L] = c + (c - b) * ratio / (1 - ratio)
        elif ratio is not None:
            rad[L] = b + (b - a) * ratio / (1 - ratio)
        else:
            break
    if len(rad) < 3 or not Ls:
        return {"status": "needs N = 6, 8, 10 runs"}
    L2 = max(rad)
    d1, d2 = rad[L2 - 1] - rad[L2 - 2], rad[L2] - rad[L2 - 1]
    last, tail45, fit45 = extrapolate({L: rad[L] for L in rad})
    x2 = mpf(L2) + mpf(1) / 2
    k = mp.log(d1 / d2) / mp.log(x2 / (x2 - 1))
    powtot = rad[L2] + d2 * x2 ** k * zeta(k, x2 + 1)
    lo, hi = min(fit45, powtot), max(fit45, powtot)
    return {"radial_ratio_last": mp.nstr(ratio, 4),
            "N_extrapolated_by_L": {str(L): mp.nstr(v, 10) for L, v in rad.items()},
            "N10_up_to_L": max(Ls), "tail_fit_4_5": mp.nstr(fit45, 8),
            "tail_power": mp.nstr(powtot, 8), "power_exponent": mp.nstr(k, 4),
            "Baker1990": mp.nstr(BAKER_E4, 14),
            "Baker_inside_bracket": bool(lo <= BAKER_E4 <= hi),
            "midpoint": mp.nstr((lo + hi) / 2, 6), "half_width": mp.nstr((hi - lo) / 2, 2)}


def main():
    e4 = load()
    out = {"preregistration": "computations/probes/fourth_order_1overz/PREREGISTRATION.md",
           "measured_inputs_in_model": "none", "raw_E4": {}, "he_E4": {}, "delta_E4": {}}
    for k, v in sorted(e4.items()):
        out["raw_E4"]["%s_r%s_N%d_L%d" % k] = mp.nstr(v, 20)
    settings = sorted({(k[1], k[2]) for k in e4})
    for r, N in settings:
        tag = "r%s_N%d" % (r, N)
        he = consecutive({L: e4[k] for k in e4 if k[0] == "he" and k[1:3] == (r, N) for L in [k[3]]})
        if he:
            out["he_E4"][tag] = entry(he)
        for val in ("2s", "2p"):
            d = consecutive({k[3]: e4[k] - e4[("he",) + k[1:]] for k in e4
                             if k[0] == val and k[1:3] == (r, N) and ("he",) + k[1:] in e4})
            if d:
                out["delta_E4"].setdefault(val, {})[tag] = entry(d)
    # gate F2 uses the core-tight rates 1,2,4 (the third-order He gate's choice) when run
    he_sets = {k: v for k, v in out["he_E4"].items() if k.startswith("r1_2_4_")} or out["he_E4"]
    he_k, he_v, he_sp = best(he_sets)
    out["F2"] = {"from": he_k, "value": mp.nstr(he_v, 10), "Baker1990": mp.nstr(BAKER_E4, 14),
                 "miss": mp.nstr(he_v - BAKER_E4, 3),
                 "spread": mp.nstr(he_sp, 3) if he_sp is not None else "single setting",
                 "pass_5e-6": bool(abs(he_v - BAKER_E4) <= mpf("5e-6"))}
    out["F2_radial"] = radial_he(e4)
    final = {}
    for val in ("2s", "2p"):
        if val not in out["delta_E4"]:
            continue
        k, v, sp = best(out["delta_E4"][val])
        final[val] = v
        out["delta_E4"][val]["value"] = mp.nstr(v, 8)
        out["delta_E4"][val]["from"] = k
        out["delta_E4"][val]["spread"] = mp.nstr(sp, 3) if sp is not None else "single setting"
    w3 = json.load(open(W3))
    rows = []
    for row in w3["comparison"]:
        if row["level"] not in final:
            continue
        Z = row["Z"]
        ip3 = mpf(row["IP_third_order"])
        obs = mpf(row["IP_obs"])
        ip4 = ip3 - final[row["level"]] / Z ** 2
        rows.append({"spectrum": row["spectrum"], "Z": Z, "level": row["level"], "IP_obs": row["IP_obs"],
                     "IP_fourth_order": mp.nstr(ip4, 10),
                     "rel_error_third_pct": row["rel_error_third_pct"],
                     "rel_error_fourth_pct": mp.nstr(100 * (ip4 - obs) / obs, 5),
                     "Z2_times_residual": mp.nstr(Z * Z * (obs - ip4), 5)})
    out["comparison"] = rows
    q = {}
    if "2s" in final:
        q["Q1"] = bool(mpf("-0.09") <= final["2s"] <= mpf("-0.03"))
    if "2p" in final:
        q["Q2"] = bool(mpf("-0.17") <= final["2p"] <= mpf("-0.07"))
    ok3 = True
    for r in rows:
        e3, e4_ = abs(mpf(r["rel_error_third_pct"])), abs(mpf(r["rel_error_fourth_pct"]))
        if 3 <= r["Z"] <= 8 and not e4_ < e3:
            ok3 = False
        if 4 <= r["Z"] <= 6 and not e4_ * 3 <= e3:
            ok3 = False
    q["Q3"] = ok3
    li = {r["level"]: abs(mpf(r["rel_error_fourth_pct"])) for r in rows if r["Z"] == 3}
    q["Q4"] = bool(li.get("2s", 99) <= mpf("1.5") and li.get("2p", 99) <= 5)
    s8 = [r for r in rows if r["level"] == "2s" and 8 <= r["Z"] <= 10]
    q["Q5"] = bool(s8 and all(abs(mpf(r["rel_error_fourth_pct"])) >= mpf("0.05") for r in s8)
                   and all(mpf(s8[i + 1]["Z2_times_residual"]) > mpf(s8[i]["Z2_times_residual"])
                           for i in range(len(s8) - 1)))
    out["predictions"] = q
    json.dump(q0_stamped(out, "independent",
        reason="reads no value of q0: pure 1/Z Coulomb perturbation coefficients scored against NIST ASD"), sys.stdout, indent=1, sort_keys=True, default=_mpf_strict_json_default)
    print()


if __name__ == "__main__":
    main()
