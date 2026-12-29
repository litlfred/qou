"""Collect li_third_order.py --core ne runs, extrapolate DeltaE3(nl) in L, score N1-N5.

Input: runs/<val>_<N>_<L>.txt (stdout of li_third_order.py).
DeltaE3(nl) = E3(1s^2 2s^2 2p^6 nl) - E3(1s^2 2s^2 2p^6) in the same basis (as for
lithium: val=he runs the same code with the valence electron removed).
L tail: the last two increments fitted to A(L+1/2)^-4 + B(L+1/2)^-5, summed to
infinity. Scoring adds -DeltaE3/Z to the second-order ionisation energies of
../sodium_like_second_order/sodium-like-second-order.witness.json; the NIST
values come from that witness (library/nist-asd-2026-12). No measured value
enters the model.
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
W2 = os.path.join(HERE, "..", "sodium_like_second_order", "sodium-like-second-order.witness.json")


def load():
    e3 = {}
    for f in glob.glob(os.path.join(RUNS, "*.txt")):
        v, N, L = os.path.basename(f)[:-4].split("_")
        for line in open(f):
            if line.startswith("E3"):
                m = re.search(r"\[([-0-9.e]+)", line)
                e3[(v, int(N), int(L))] = mpf(m.group(1))
    return e3


def extrapolate(seq):
    """seq: {L: value}, consecutive L. Returns (last, tail, total)."""
    Ls = sorted(seq)
    if len(Ls) < 3:
        return seq[Ls[-1]], mpf(0), seq[Ls[-1]]
    L1, L2 = Ls[-2], Ls[-1]
    d1, d2 = seq[L1] - seq[L1 - 1], seq[L2] - seq[L2 - 1]
    x1, x2 = mpf(L1) + mpf(1) / 2, mpf(L2) + mpf(1) / 2
    # d = A x^-4 + B x^-5
    det = x1 ** -4 * x2 ** -5 - x2 ** -4 * x1 ** -5
    A = (d1 * x2 ** -5 - d2 * x1 ** -5) / det
    B = (x1 ** -4 * d2 - x2 ** -4 * d1) / det
    # sum_{L > L2} of the fit, in closed form: Hurwitz zeta at a = L2 + 3/2
    a = mpf(L2) + mpf(3) / 2
    tail = A * zeta(4, a) + B * zeta(5, a)
    return seq[L2], tail, seq[L2] + tail


def main():
    e3 = load()
    out = {"preregistration": "computations/probes/sodium_like_third_order/PREREGISTRATION.md",
           "measured_inputs_in_model": "none", "raw_E3": {}, "delta_E3": {}, "core_E3": {}}
    for k, v in sorted(e3.items()):
        out["raw_E3"]["%s_N%d_L%d" % k] = mp.nstr(v, 20)
    Ns = sorted({k[1] for k in e3})
    for N in Ns:
        he = {L: e3[("he", N, L)] for (v, n, L) in e3 if v == "he" and n == N}
        if he:
            last, tail, tot = extrapolate(he)
            out["core_E3"]["N%d" % N] = {"Lmax": max(he), "truncated": mp.nstr(last, 12),
                                       "tail": mp.nstr(tail, 6), "extrapolated": mp.nstr(tot, 12)}
        for val in ("3s", "3p", "3d"):
            d = {L: e3[(val, N, L)] - e3[("he", N, L)] for (v, n, L) in e3
                 if v == val and n == N and ("he", N, L) in e3}
            # keep only a consecutive run from the smallest L
            Ls = sorted(d)
            run = {}
            for L in Ls:
                if not run or L == max(run) + 1:
                    run[L] = d[L]
            if not run:
                continue
            last, tail, tot = extrapolate(run)
            out["delta_E3"].setdefault(val, {})["N%d" % N] = {
                "Lmax": max(run), "truncated": mp.nstr(last, 12),
                "tail": mp.nstr(tail, 6), "extrapolated": mp.nstr(tot, 12)}
    # final value: largest N with the largest Lmax
    final = {}
    for val, byN in out["delta_E3"].items():
        best = max(byN.items(), key=lambda kv: (kv[1]["Lmax"], int(kv[0][1:])))
        final[val] = mpf(best[1]["extrapolated"])
        vals = [mpf(x["extrapolated"]) for x in byN.values() if x["Lmax"] >= best[1]["Lmax"] - 1]
        out["delta_E3"][val]["value"] = mp.nstr(final[val], 8)
        out["delta_E3"][val]["from"] = best[0]
        out["delta_E3"][val]["spread"] = mp.nstr(max(vals) - min(vals), 3) if len(vals) > 1 else "single setting"
    w2 = json.load(open(W2))
    rows = []
    for ion in w2["comparison"]:
        Z = ion["Z"]
        for lv in ion["levels"]:
            if lv["level"] not in final:
                continue
            ip2 = mpf(lv["IP_second_order"])
            ip3 = ip2 - final[lv["level"]] / Z
            obs = mpf(lv["IP_obs"])
            rows.append({"spectrum": ion["spectrum"], "Z": Z, "level": lv["level"],
                         "IP_obs": lv["IP_obs"], "IP_third_order": mp.nstr(ip3, 10),
                         "rel_error_second_pct": lv["rel_error_second_pct"],
                         "rel_error_third_pct": mp.nstr(100 * (ip3 - obs) / obs, 5),
                         "Z2_times_residual": mp.nstr(Z * Z * (obs - ip3), 5)})
    out["comparison"] = rows
    json.dump(q0_stamped(out, "independent",
        reason="reads no value of q0: third-order 1/Z sodium-like Coulomb perturbation coefficients scored against NIST ASD"), sys.stdout, indent=1, sort_keys=True, default=_mpf_strict_json_default)
    print()


if __name__ == "__main__":
    main()
