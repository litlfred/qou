"""qou-l4t2 amendment A2: the naive row of the lattice zero-mode check at s up to 256.

Preregistered in docs/audits/2026-12-19-qou-l4t2-lattice-zero-mode-preregistration.md,
amendment A2, committed before this script first ran. Reuses the A1 probe's
quadrature, tail and sums unchanged. mpmath only; no measured value is used.
"""
import json
import sys
import time
from multiprocessing import Pool
from pathlib import Path

import mpmath as mp
import sympy as sp

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import lattice_zero_mode_probe as P  # noqa: E402
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)

S_ALL = [2, 4, 8, 16, 32, 64, 128, 256]


def jn(args):
    t = args
    return t, str(P.J_sub(t, 0))


def main():
    t0 = time.time()
    mp.mp.dps = P.PDPS
    x0 = 2 * mp.log(P.q_at(P.PDPS))
    xg = [mp.mpf(1), mp.mpf(1) / 4, mp.mpf(1) / 16, mp.mpf(1) / 64, x0]
    nz, B = P.jet("naive")
    Bm = mp.mpf(sp.Rational(B).p) / sp.Rational(B).q
    ts = sorted({n * s for s in S_ALL for n in range(1, -(-P.T_STAR // s))}, reverse=True)
    with Pool(4) as pool:
        J = {t: mp.mpf(v) for t, v in pool.map(jn, ts)}
    mp.mp.dps = P.PDPS
    rows, ratios = {}, {}
    for x in xg:
        lab = "x0" if x == x0 else mp.nstr(x, 6)
        ratios[lab] = []
        for s in S_ALL:
            nstar = -(-P.T_STAR // s)
            Sv = P.S_lat({n: J[n * s] for n in range(1, nstar)}, nz, Bm, mp.mpf(0), s, x)
            r = Sv / P.S_c(x)
            ratios[lab].append(r)
            rows[f"naive s={s} x={lab}"] = {"S": mp.nstr(Sv, 30), "ratio_to_continuum": mp.nstr(r, 20)}
    verdict = {}
    for lab, rs in ratios.items():
        dev = [abs(r - 4) for r in rs]
        mono = all(dev[i + 1] < dev[i] for i in range(len(dev) - 1))
        # local rate p from successive doublings: dev(s)/dev(2s) = 2^p
        rate = [mp.nstr(mp.log(dev[i] / dev[i + 1], 2), 6) for i in range(4, len(dev) - 1)]
        verdict[lab] = {"dev_at_256": mp.nstr(dev[-1], 6), "within_1e-3": bool(dev[-1] < mp.mpf("1e-3")),
                        "monotone": mono, "local_rate_32_to_256": rate}
    L1 = all(v["within_1e-3"] and v["monotone"] for v in verdict.values())
    out = {
        "computation": "qou-l4t2 lattice zero-mode check, amendment A2: naive row at s <= 256",
        "scriptFile": "computations/probes/formc_lattice_zero_mode/a2_naive_extension.py",
        "recipe": "docs/audits/2026-12-19-qou-l4t2-lattice-zero-mode-preregistration.md (amendment A2)",
        "beans": ["qou-l4t2"],
        "q0Anchor": "proton",
        "q0Value": P.Q_50_DIGIT_STR,
        "s_grid": S_ALL,
        "grid": rows,
        "L1_per_x": verdict,
        "L1_holds": L1,
        "wall_seconds": int(time.time() - t0),
    }
    (HERE / "lattice-zero-mode-a2.witness.json").write_text(json.dumps(out, indent=1, default=_mpf_strict_json_default) + "\n")
    print(json.dumps({"L1_per_x": verdict, "L1_holds": L1}, indent=1, default=_mpf_strict_json_default))


if __name__ == "__main__":
    main()
