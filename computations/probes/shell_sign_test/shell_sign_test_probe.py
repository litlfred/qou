#!/usr/bin/env python3
"""Shell sign test (preregistered, PREREGISTRATION.md): does any frozen shell rule beat zero on magic +-2 nuclides?
AME2020 comparison only; nothing wired."""
from __future__ import annotations

import json
import sys
from collections import defaultdict
from pathlib import Path

HERE = Path(__file__).resolve().parent
SCA = HERE.parent / "shell_coulomb_attribution"
sys.path.insert(0, str(SCA))
import shell_coulomb_attribution_probe as P  # noqa: E402
import folded_yukawa_probe as F  # noqa: E402
import kruppa_radius_probe as K  # noqa: E402
import half_c_gap_probe as H  # noqa: E402
from mpmath import mp  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

set_compute_dps()  # canonical (was 30); shell solver ported to mpmath, owner ruling 2026-12-27
MAGIC = (8, 20, 28, 50, 82, 126)


def d(x):
    return min(abs(x - m) for m in MAGIC)


def load():
    raw = json.loads((HERE.parent / "binding_error_budget" / "rows_cache.json").read_text())["rows"]
    rows = []
    for r in raw:
        A = r["Z"] + r["N"]
        if A < 16:
            continue
        sh = mp.mpf(r["shell"])
        rows.append(dict(Z=r["Z"], N=r["N"], A=A, B0=mp.mpf(r["Bwit"]) - sh, shell=sh, Ba=mp.mpf(r["Bame"]),
                         Bp=mp.mpf(r["Bwit"])))
    return rows


EXTENDED = "--extended" in sys.argv


def basis(r):
    """D1 smooth basis; with --extended (addendum R) also curvature, Wigner and pairing sign (comparison side only)."""
    b = list(P.smooth_basis(r))
    if EXTENDED:
        A, Z, N = r["A"], r["Z"], r["N"]
        dlt = 1 if Z % 2 == 0 and N % 2 == 0 else (-1 if Z % 2 and N % 2 else 0)
        b += [mp.cbrt(A), mp.mpf(abs(N - Z)) / A, mp.mpf(dlt) / mp.sqrt(A)]
    return b


def detrend(rows, vals):
    X = [basis(r) for r in rows]
    c = P.lstsq(X, vals)
    return [v - mp.fsum(ci * x for ci, x in zip(c, xr)) for v, xr in zip(vals, X)]


def score(rows, dB):
    e = detrend(rows, [r["B0"] + b - r["Ba"] for r, b in zip(rows, dB)])
    M = [e[i] for i, r in enumerate(rows) if min(d(r["Z"]), d(r["N"])) <= 2]
    O = [e[i] for i, r in enumerate(rows) if d(r["Z"]) >= 3 and d(r["N"]) >= 3]
    X = [basis(r) + [b] for r, b in zip(rows, dB)]
    s = P.lstsq(X, [r["Ba"] - r["B0"] for r in rows])[-1] if any(dB) else mp.mpf(0)
    return dict(rms_M=P.rms(M), rms_O=P.rms(O), rms_all=P.rms(e), n_M=len(M), n_O=len(O), s_star_DIAGNOSTIC=s)



def _arm(rows, rng, c):
    set_compute_dps()
    return H.shell_dB_C_mp(rows, mp.mpf("1.2"), rng, c)

def main():
    rows = load()
    acc = defaultdict(list)
    for r in rows:
        acc[r["A"]].append(r["Bp"] / r["A"])
    K.SBAR.update({A: mp.fsum(v) / len(v) for A, v in acc.items()})
    C = -(P.Q0 - 1)
    rng = mp.mpf(P.ce.LAMBDA_BAR_PI_FM) / 2
    arms = {"ZERO": [mp.mpf(0)] * len(rows), "PROD": [r["shell"] for r in rows]}
    kr = (("KR(C)", C), ("KR(C/2)", C / 2), ("KR(0)", mp.mpf(0)))
    # The three C arms are independent mpf solves; run them in parallel.
    import multiprocessing as _mpc
    with _mpc.get_context("fork").Pool(len(kr)) as pool:
        done = pool.starmap(_arm, [(rows, rng, c) for _, c in kr])
    for (name, _), dB in zip(kr, done):
        arms[name] = dB
        print(name, "done", flush=True)
    res = {k: score(rows, v) for k, v in arms.items()}
    z = res["ZERO"]["rms_M"]
    beats = {k: bool(v["rms_M"] < z * mp.mpf("0.98")) for k, v in res.items() if k != "ZERO"}
    if EXTENDED:
        preds = {"R1": mp.mpf("1.1") <= res["KR(C)"]["s_star_DIAGNOSTIC"] <= mp.mpf("1.5"), "R2": beats["KR(C)"],
                 "R3": not beats["KR(C/2)"] and not beats["KR(0)"]}
    else:
      preds = {"S1": not beats["PROD"], "S2": beats["KR(C)"], "S3": not beats["KR(0)"],
               "S4": beats["KR(C/2)"] and res["KR(C/2)"]["rms_M"] > res["KR(C)"]["rms_M"],
               "S5": mp.mpf("0.5") <= res["KR(C)"]["s_star_DIAGNOSTIC"] <= mp.mpf("0.9")}
    fmt = {k: {kk: (mp.nstr(vv, 6) if not isinstance(vv, int) else vv) for kk, vv in v.items()} for k, v in res.items()}
    for k, v in fmt.items():
        print(k, v)
    print("beats zero on M:", beats)
    print("predictions:", preds)
    w = WitnessBuilder("shell-sign-test-extended" if EXTENDED else "shell-sign-test", engine="mpmath")
    w.set_description("Shell sign test: detrended RMS on magic +-2 (M) and off-magic (O) nuclides, A >= 16, for frozen "
                      "shell rules against dB = 0. AME2020 comparison only; nothing wired.")
    w.add_data("scores", fmt)
    w.add_data("beats_zero_on_M", beats)
    w.add_data("predictions", preds)
    for k, v in preds.items():
        w.add_assertion(f"prediction_{k}", 1 if v else 0, 1, tolerance=0, source="PREREGISTRATION.md" + (" addendum R" if EXTENDED else ""))
    w.save()


if __name__ == "__main__":
    main()
