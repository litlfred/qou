#!/usr/bin/env python3
"""Per-closure gap ratio (PREREGISTRATION.md beside this file). Uses the sign-test machinery; mpmath, no float64 in scoring."""
from __future__ import annotations
import json, sys
from collections import defaultdict
from pathlib import Path
HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent / "shell_sign_test"))
import shell_sign_test_probe as T  # noqa: E402
from mpmath import mp  # noqa: E402
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)

rows = T.load()
acc = defaultdict(list)
for r in rows: acc[r["A"]].append(mp.mpf(str(r["Bp"])) / r["A"])
# the shell-model library (shell_sign_test, numpy eigvalsh) is float64 internally; mpf is kept for all averaging here and cast only at that boundary
T.K.SBAR.update({A: float(mp.fsum(v) / len(v)) for A, v in acc.items()})
dB = T.H.shell_dB_C(rows, 1.2, T.F.LAM / 2, float(-(T.P.Q0 - 1)))
O = [i for i, r in enumerate(rows) if T.d(r["Z"]) >= 3 and T.d(r["N"]) >= 3]
X = [T.basis(rows[i]) for i in O]
def _normal_solve(X, y):
    k = len(X[0])
    G = mp.matrix(k, k)
    b = mp.matrix(k, 1)
    for row, yi in zip(X, y):
        for i in range(k):
            b[i] += row[i] * yi
            for j in range(k):
                G[i, j] += row[i] * row[j]
    sol = mp.lu_solve(G, b)
    return [sol[i] for i in range(k)]


c = _normal_solve(X, [rows[i]["Ba"] - rows[i]["B0"] for i in O])
t = [rows[i]["Ba"] - rows[i]["B0"] - mp.fsum(ci * x for ci, x in zip(c, T.basis(rows[i]))) for i in range(len(rows))]
out = {}
for sp in ("N", "Z"):
    other = "Z" if sp == "N" else "N"
    for m in (28, 50, 82, 126):
        S = [i for i, r in enumerate(rows) if r[sp] == m and T.d(r[other]) >= 3]
        if not S: out[f"{sp}={m}"] = {"n": 0}; continue
        ts, ms = mp.fsum(t[i] for i in S), mp.fsum(dB[i] for i in S)
        out[f"{sp}={m}"] = {"n": len(S), "mean_target_MeV": mp.nstr(ts / len(S), 5), "mean_model_MeV": mp.nstr(ms / len(S), 5),
                            "rho": mp.nstr(ts / ms, 5) if ms != 0 else None, "scored": len(S) >= 8}
print(json.dumps(out, indent=1, default=_mpf_strict_json_default))
rho = lambda k: mp.mpf(out[k]["rho"]) if out[k].get("scored") and out[k]["rho"] else None
Nr = [rho(f"N={m}") for m in (28, 50, 82, 126)]
pred = {"G1": all(x is not None and mp.mpf("0.6") <= x <= mp.mpf("0.9") for x in (rho("N=50"), rho("N=82"))),
        "G2": None not in (rho("N=126"), rho("N=82")) and rho("N=126") < rho("N=82"),
        "G3": None not in Nr and max(Nr) / min(Nr) > mp.mpf("1.3"),
        "G4": all(rho(f"Z={m}") is not None and rho(f"N={m}") is not None and abs(rho(f"Z={m}") / rho(f"N={m}") - 1) <= mp.mpf("0.3") for m in (28, 50, 82, 126))}
print("predictions", pred)
(HERE / "closure-gap-ratio.result.json").write_text(json.dumps({"label": "comparison only; scope (a); nothing wired", "closures": out, "predictions": pred}, indent=1, default=_mpf_strict_json_default))
