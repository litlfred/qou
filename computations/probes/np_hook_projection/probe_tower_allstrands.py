"""All-strand tower level weights at finite orders. Preregistration: PREREGISTRATION-tower-allstrands.md (cb3ad4d62).
mpmath at set_compute_dps(); proton pin. F_need: comparison only (audit 2026-12-08)."""
import json
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)
import pathlib
import sys

import mpmath as mp

HERE = pathlib.Path(__file__).resolve().parent
COMP = next(p for p in HERE.parents if p.name == "computations")
sys.path.insert(0, str(COMP))
import derived_masses as dm  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402

set_compute_dps()
q = dm._q_0()
x0 = (1 - 1 / q) ** 2
F_need = mp.mpf("1.013512316360028480706182511051948797779")
T_wired = 1 / (1 - x0)
T_need = T_wired * F_need


def qn(n):
    return (q**n - q**-n) / (q - 1 / q)


def qfac(n):
    r = mp.mpf(1)
    for k in range(1, n + 1):
        r *= qn(k)
    return r


def qcat(m):
    return qfac(2 * m) / (qfac(m + 1) * qfac(m))


W = {
    "A0 Markov expectation": (lambda n: mp.mpf(1), True),
    "A1 (n+3)!/3!": (lambda n: mp.factorial(n + 3) / 6, False),
    "A1q [n+3]!/[3]!": (lambda n: qfac(n + 3) / qfac(3), False),
    "A2 C_{n+3}/C_3": (lambda n: mp.binomial(2 * (n + 3), n + 3) / (n + 4) / 5, True),
    "A2q qCat(n+3)/qCat(3)": (lambda n: qcat(n + 3) / qcat(3), False),
    "A3 (n+3)/3": (lambda n: mp.mpf(n + 3) / 3, True),
    "A3q [n+3]/[3]": (lambda n: qn(n + 3) / qn(3), True),
}
Ns = [1, 2, 3, 5, None]


def tower(w, x, N):
    if N is None:
        return mp.fsum(w(n) * x**n for n in range(80))  # x^80 < 1e-160: below compute precision
    return mp.fsum(w(n) * x**n for n in range(N + 1))


rows = []
for name, (w, conv) in W.items():
    for N in Ns:
        if N is None and not conv:
            continue
        T = tower(w, x0, N)
        rows.append({"reading": name, "N": "inf" if N is None else N, "w1": mp.nstr(w(1), 8),
                     "T_over_wired": mp.nstr(T / T_wired, 10),
                     "cell_vs_target_pct": mp.nstr((T / T_need - 1) * 100, 6)})
hits = [f'{r["reading"]} N={r["N"]}' for r in rows if abs(mp.mpf(r["cell_vs_target_pct"])) < mp.mpf("0.1")]
decoy, ntot = 0, 0
for c in ("0.5", "0.7", "1.3", "1.5", "2"):
    for name, (w, conv) in W.items():
        for N in Ns:
            if N is None and not conv:
                continue
            ntot += 1
            T = tower(w, x0 * mp.mpf(c), N)
            decoy += abs((T / T_need - 1) * 100) < mp.mpf("0.1")
out = {"x": mp.nstr(x0, 12), "T_need_over_wired": mp.nstr(F_need, 10), "w1_needed_approx": mp.nstr((T_need - 1) / x0 / 1, 6),
       "rows": rows, "hits": hits, "n_cells": len(rows), "decoy_hit_rate": mp.nstr(mp.mpf(decoy) / ntot, 4)}
for r in rows:
    print(r["reading"].ljust(24), str(r["N"]).ljust(4), r["w1"].ljust(10), r["T_over_wired"].ljust(13), r["cell_vs_target_pct"])
print("hits", hits, "decoy", out["decoy_hit_rate"], "n", len(rows))
(HERE / "result_tower_allstrands.json").write_text(json.dumps(out, indent=1, default=_mpf_strict_json_default) + "\n")
