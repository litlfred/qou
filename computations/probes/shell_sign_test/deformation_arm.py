#!/usr/bin/env python3
"""Addendum D of PREREGISTRATION.md: zero-stiffness deformed shell energy (D18 well) scored by the sign test.
AME2020 comparison only; nothing wired. Level positions float64 as D18 (diagnostic); statistics mpmath."""
from __future__ import annotations

import sys
from collections import defaultdict
from pathlib import Path

sys.argv.append("--extended")
HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import shell_sign_test_probe as T  # noqa: E402
sys.path.insert(0, str(T.SCA))
import deformed_well_probe as DW  # noqa: E402
from mpmath import mp  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402


_ROWS = None


def _per_A(job):
    """Zero-stiffness deformed shell energy for every (Z, N) at one A (worker)."""
    A, pairs, sbar = job
    T.K.SBAR.update(sbar)
    C, rng = float(-(T.P.Q0 - 1)), T.F.LAM / 2
    W = DW.Well(A, C, rng)
    lv = {b: W.levels(b) for b in DW.BETAS}
    return A, {(Z, N): repr(-min(T.K.kruppa_dE(lv[b], W.free, Z, W.gamma)[0] + T.K.kruppa_dE(lv[b], W.free, N, W.gamma)[0]
                                for b in DW.BETAS)) for Z, N in pairs}


def main():
    rows = T.load()
    acc = defaultdict(list)
    for r in rows:
        acc[r["A"]].append(float(r["Bp"]) / r["A"])
    T.K.SBAR.update({A: sum(v) / len(v) for A, v in acc.items()})
    C, rng = float(-(T.P.Q0 - 1)), T.F.LAM / 2
    dB_sph = T.H.shell_dB_C(rows, 1.2, rng, C)
    byA = defaultdict(list)
    for i, r in enumerate(rows):
        byA[r["A"]].append(i)
    import multiprocessing as mpc
    sbar = dict(T.K.SBAR)
    jobs = [(A, [(rows[i]["Z"], rows[i]["N"]) for i in byA[A]], sbar) for A in sorted(byA, reverse=True)]
    got = {}
    with mpc.Pool(int(sys.argv[1]) if len(sys.argv) > 2 and sys.argv[1].isdigit() else 3) as pool:
        for k, (A, d) in enumerate(pool.imap_unordered(_per_A, jobs)):
            got.update(d)
            if k % 20 == 0:
                print("done", k, "/", len(jobs), "A", A, flush=True)
    dB_def = [mp.mpf(got[(r["Z"], r["N"])]) for r in rows]
    res = {"ZERO": T.score(rows, [mp.mpf(0)] * len(rows)), "KR(C)": T.score(rows, dB_sph), "DEF": T.score(rows, dB_def)}
    preds = {"D1": res["DEF"]["rms_O"] < res["KR(C)"]["rms_O"] * mp.mpf("0.98"),
             "D2": res["DEF"]["rms_M"] <= res["KR(C)"]["rms_M"] * mp.mpf("1.02"),
             "D3": abs(res["DEF"]["s_star_DIAGNOSTIC"] - 1) < abs(res["KR(C)"]["s_star_DIAGNOSTIC"] - 1)}
    fmt = {k: {kk: (mp.nstr(vv, 6) if not isinstance(vv, int) else vv) for kk, vv in v.items()} for k, v in res.items()}
    for k, v in fmt.items():
        print(k, v)
    print("predictions:", preds)
    w = WitnessBuilder("shell-sign-test-deformation", engine="mpmath")
    w.set_description("Addendum D: zero-stiffness deformed shell energy (D18 well) against the spherical KR(C) and zero, "
                      "extended detrend basis; AME2020 comparison only; nothing wired.")
    w.add_data("scores", fmt)
    for k, v in preds.items():
        w.add_assertion(f"prediction_{k}", 1 if v else 0, 1, tolerance=0, source="PREREGISTRATION.md addendum D")
    w.save()


if __name__ == "__main__":
    main()
