#!/usr/bin/env python3
"""Addendum T of PREREGISTRATION.md: the single-frequency Dirac tensor reading C_T = -2 (q0 - 1) scored by the sign test.
AME2020 comparison only; nothing wired."""
from __future__ import annotations

import sys
from collections import defaultdict
from pathlib import Path

sys.argv.append("--extended")
sys.path.insert(0, str(Path(__file__).resolve().parent))
import shell_sign_test_probe as T  # noqa: E402
from mpmath import mp  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402


def main():
    rows = T.load()
    acc = defaultdict(list)
    for r in rows:
        acc[r["A"]].append(float(r["Bp"]) / r["A"])
    T.K.SBAR.update({A: sum(v) / len(v) for A, v in acc.items()})
    C = float(-(T.P.Q0 - 1))
    rng = T.F.LAM / 2
    res = {"ZERO": T.score(rows, [mp.mpf(0)] * len(rows)),
           "KR(C)": T.score(rows, T.H.shell_dB_C(rows, 1.2, rng, C)),
           "KR(C_T)": T.score(rows, T.H.shell_dB_C(rows, 1.2, rng, 2 * C))}
    preds = {"T1": res["KR(C_T)"]["rms_M"] > res["KR(C)"]["rms_M"],
             "T2": res["KR(C_T)"]["rms_M"] < res["ZERO"]["rms_M"] * mp.mpf("0.98")}
    fmt = {k: {kk: (mp.nstr(vv, 6) if not isinstance(vv, int) else vv) for kk, vv in v.items()} for k, v in res.items()}
    for k, v in fmt.items():
        print(k, v)
    print("predictions:", preds)
    w = WitnessBuilder("shell-sign-test-tensor", engine="mpmath")
    w.set_description("Addendum T: single-frequency Dirac tensor reading C_T = -2 (q0 - 1) against the corpus C and zero, "
                      "extended detrend basis; AME2020 comparison only; nothing wired.")
    w.add_data("scores", fmt)
    sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
    from preregistered_outcome import record_predictions  # noqa: E402
    record_predictions(w, preds, Path(__file__).resolve().parent / "PREREGISTRATION.md", source="PREREGISTRATION.md addendum T")
    w.save()


if __name__ == "__main__":
    main()
