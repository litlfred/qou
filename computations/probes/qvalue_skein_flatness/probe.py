#!/usr/bin/env python3
"""Does the skein beta- Q-value track the measured Q across the chart?

Preregistration: PREREGISTRATION.md beside this file (committed before this
script existed). Scope (a): measurement only, nothing fitted or wired.

Q_bare = |ln P(Z+1,N-1) - ln P(Z,N)| * (hbar_q/ln q) * m_e/3, convention D,
proton pin, second-row readout, protons first -- as in
computations/spectral_decomposition_qvalue_d.py. The T(1,d) commute, so M_i is
a product of powers; the probe checks it reproduces the producer's six
delta_ln_P_D values before reporting anything.

Run: PYTHONPATH=computations:tools/qou-substrate/python \
     python3 -u computations/probes/qvalue_skein_flatness/probe.py
"""
import json
import os
import sys
import time

import mpmath as mp

from qou_substrate.constants import q_at, _E_MEV
from qou_substrate.precision import COMPUTE_DPS, set_compute_dps
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)

set_compute_dps()   # shared working precision (70 dps by default)
HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.abspath(os.path.join(HERE, "..", "..", ".."))

Q0 = q_at(COMPUTE_DPS)
QI = 1 / Q0
H = Q0 - QI
Z_D = Q0 ** 3 / (Q0 ** 2 + 1)
HBAR_Q = 1 - QI
LN_Q = mp.log(Q0)
M_E = mp.mpf(_E_MEV.value_str)
SCALE = HBAR_Q / LN_Q * M_E / 3

I2 = mp.matrix([[1, 0], [0, 1]])
T_PP = mp.matrix([[H, 1], [1, 0]])            # c=1, d=0
T_NN = mp.matrix([[H - H, 1], [1, -H]])       # c=1, d=-h  -> [[h-h, 1],[1,-h]]
T_PN = mp.matrix([[H - H / 2, 1], [1, -H / 2]])


def readout(M):
    return Z_D * M[1, 0] + M[1, 1]


def ln_p(types):
    """sum_{i<A-1} ln|V_i| for a nucleon sequence; suffix counts make M_i a power product."""
    A = len(types)
    # suffix counts
    sp = [0] * (A + 1)
    sn = [0] * (A + 1)
    for i in range(A - 1, -1, -1):
        sp[i] = sp[i + 1] + (types[i] == "p")
        sn[i] = sn[i + 1] + (types[i] == "n")
    cache = {}

    def pw(T, key, k):
        if (key, k) not in cache:
            cache[(key, k)] = T ** k if k else I2
        return cache[(key, k)]

    acc = mp.mpf(0)
    for i in range(A - 1):
        a, b = sp[i + 1], sn[i + 1]
        if types[i] == "p":
            M = pw(T_PP, "pp", a) * pw(T_PN, "pn", b)
        else:
            M = pw(T_PN, "pn", a) * pw(T_NN, "nn", b)
        V = readout(M)
        if V == 0:
            raise ZeroDivisionError("V = 0")
        acc += mp.log(abs(V))
    return acc


def ln_p_order(Z, N, order):
    return ln_p(["p"] * Z + ["n"] * N if order == "pn" else ["n"] * N + ["p"] * Z)


def delta(Z, N, order="pn"):
    return ln_p_order(Z + 1, N - 1, order) - ln_p_order(Z, N, order)


def ranks(xs):
    idx = sorted(range(len(xs)), key=lambda i: xs[i])
    r = [mp.mpf(0)] * len(xs)
    i = 0
    while i < len(idx):
        j = i
        while j + 1 < len(idx) and xs[idx[j + 1]] == xs[idx[i]]:
            j += 1
        avg = mp.mpf(i + j) / 2 + 1
        for k in range(i, j + 1):
            r[idx[k]] = avg
        i = j + 1
    return r


def spearman(x, y):
    rx, ry = ranks(x), ranks(y)
    n = len(x)
    mx, my = mp.fsum(rx) / n, mp.fsum(ry) / n
    sxy = mp.fsum((a - mx) * (b - my) for a, b in zip(rx, ry))
    sxx = mp.fsum((a - mx) ** 2 for a in rx)
    syy = mp.fsum((b - my) ** 2 for b in ry)
    return sxy / mp.sqrt(sxx * syy)


def median(xs):
    s = sorted(xs)
    n = len(s)
    return s[n // 2] if n % 2 else (s[n // 2 - 1] + s[n // 2]) / 2


def main():
    t0 = time.time()
    # 1. reproduce the producer
    wit = json.load(open(os.path.join(ROOT, "computations/spectral-decomposition-qvalue-d.witness.json")))
    repro = []
    for r in wit["data"]["qvalues"]:
        d = abs(delta(int(r["Z"]), int(r["N"])))
        diff = d - mp.mpf(r["delta_ln_P_D"])
        repro.append({"nucleus": r["nucleus"], "diff": mp.nstr(diff, 5)})
        if abs(diff) > mp.mpf("1e-40"):
            print("REPRODUCTION FAILED", r["nucleus"], diff)
            sys.exit(2)
    print("reproduced producer delta_ln_P_D for 6 decays", flush=True)

    # 2. population
    vals = json.load(open(os.path.join(ROOT, "library/ame-2020/values.json")))
    pop = []
    for k, v in vals.items():
        if v.get("estimated") or v.get("beta_decay_energy_keV") in (None, "", "*"):
            continue
        try:
            qk = mp.mpf(v["beta_decay_energy_keV"])
        except (ValueError, TypeError):
            continue
        Z, N = int(v["Z"]), int(v["N"])
        if qk > 0 and Z >= 1 and N >= 2:
            pop.append((Z, N, qk / 1000, v["nuclide"]))
    pop.sort(key=lambda t: (t[0] + t[1], t[0]))
    print(f"population {len(pop)} decays", flush=True)

    rows = []
    for n_done, (Z, N, qexp, name) in enumerate(pop):
        d_pn = delta(Z, N, "pn")
        d_np = delta(Z, N, "np")
        A = Z + N
        rows.append(dict(name=name, Z=Z, N=N, A=A, q_exp=qexp, d=d_pn, d_np=d_np,
                         qb=abs(d_pn) * SCALE, qb_np=abs(d_np) * SCALE,
                         xa=mp.mpf(N - Z - 1) / A, xc=mp.mpf(Z) / mp.cbrt(A)))
        if n_done % 100 == 0:
            el = time.time() - t0
            print(f"  {n_done}/{len(pop)} A={A} elapsed {el:.0f}s", flush=True)

    qe = [r["q_exp"] for r in rows]
    res = {
        "prereg": "PREREGISTRATION.md",
        "convention": "D", "q0_anchor": "proton", "readout": "second_row", "dps": COMPUTE_DPS,
        "n": len(rows),
        "reproduction": repro,
        "H1_rho_Qbare_Qexp": spearman([r["qb"] for r in rows], qe),
        "H2_rho_delta_xa": spearman([r["d"] for r in rows], [r["xa"] for r in rows]),
        "H2_rho_delta_xc": spearman([r["d"] for r in rows], [r["xc"] for r in rows]),
        "reference_rho_Qexp_xa": spearman(qe, [r["xa"] for r in rows]),
        "reference_rho_Qexp_xc": spearman(qe, [r["xc"] for r in rows]),
        "side_np_rho_Qbare_Qexp": spearman([r["qb_np"] for r in rows], qe),
        "side_np_rho_delta_xa": spearman([r["d_np"] for r in rows], [r["xa"] for r in rows]),
        "side_rho_Qbare_xa": spearman([r["qb"] for r in rows], [r["xa"] for r in rows]),
        "side_rho_Qbare_A": spearman([r["qb"] for r in rows], [mp.mpf(r["A"]) for r in rows]),
        "side_rho_Qexp_A": spearman(qe, [mp.mpf(r["A"]) for r in rows]),
    }
    bins = {}
    for lo, hi, lab in [(0, 20, "A<20"), (20, 60, "20-59"), (60, 150, "60-149"), (150, 999, ">=150")]:
        sel = [r for r in rows if lo <= r["A"] < hi]
        if sel:
            bins[lab] = {"n": len(sel),
                         "median_Qbare_over_Qexp": median([r["qb"] / r["q_exp"] for r in sel]),
                         "median_Qbare_MeV": median([r["qb"] for r in sel]),
                         "median_Qexp_MeV": median([r["q_exp"] for r in sel])}
    res["bins"] = bins

    def verdict(r1, r2a, r2c):
        h1 = "tracks" if r1 >= mp.mpf("0.5") else ("flat" if r1 < mp.mpf("0.2") else "weak")
        h2 = abs(r2a) >= mp.mpf("0.5") or abs(r2c) >= mp.mpf("0.5")
        return h1, h2
    h1, h2 = verdict(res["H1_rho_Qbare_Qexp"], res["H2_rho_delta_xa"], res["H2_rho_delta_xc"])
    res["H1_verdict"] = h1
    res["H2_passes"] = h2

    def ser(o):
        if isinstance(o, mp.mpf):
            return mp.nstr(o, 8)
        if isinstance(o, dict):
            return {k: ser(v) for k, v in o.items()}
        if isinstance(o, list):
            return [ser(v) for v in o]
        return o
    out = ser(res)
    out["sample_rows"] = [ser({k: r[k] for k in ("name", "A", "q_exp", "qb", "d", "xa")})
                          for r in rows[:: max(1, len(rows) // 25)]]
    json.dump(out, open(os.path.join(HERE, "result.json"), "w"), indent=1, default=_mpf_strict_json_default)
    print(json.dumps({k: out[k] for k in out if k not in ("sample_rows", "reproduction")}, indent=1, default=_mpf_strict_json_default))
    print(f"wall {time.time() - t0:.0f}s")


if __name__ == "__main__":
    main()
