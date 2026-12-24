"""Discriminator for the 4/3 and 14/5 tower weights, and a third structural count.
Preregistration: PREREGISTRATION-discriminator-thirdcount.md (6be7965ec). mpmath at set_compute_dps(); proton pin.
AME / CODATA / F_need are comparison values only."""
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
NMAX = 80  # x^80 < 1e-160, below compute precision


def qn(n):
    return (q**n - q**-n) / (q - 1 / q)


def tower(w, x, N):
    return mp.fsum(w(n) * x**n for n in range(NMAX if N is None else N + 1))


# ---- two-row Bratteli path counts from (2,1)
def paths_from_21(nmax):
    cur, out = {(2, 1): 1}, [1]
    for _ in range(nmax):
        nxt = {}
        for (a, b), c in cur.items():
            for s in ((a + 1, b),) + (((a, b + 1),) if b + 1 <= a else ()):
                nxt[s] = nxt.get(s, 0) + c
        cur = nxt
        out.append(sum(cur.values()))
    return out


P21 = paths_from_21(NMAX)
W = {
    "A3 one-flip (n+3)/3": lambda n: mp.mpf(n + 3) / 3,
    "A2 TL C_{n+3}/C_3": lambda n: mp.binomial(2 * (n + 3), n + 3) / (n + 4) / 5,
    "C1 Bratteli paths from (2,1)": lambda n: mp.mpf(P21[n]),
    "C2 [2]^n": lambda n: qn(2) ** n,
}

# ---- A: discriminators (factor r = T_w / T_wired on every E0 consumer)
r = {k: tower(W[k], x0, None) / T_wired for k in ("A3 one-flip (n+3)/3", "A2 TL C_{n+3}/C_3")}
r["wired"] = mp.mpf(1)
lf = json.loads((COMP / "binding-log-free-energy.witness.json").read_text())["data"]["rows"]
cs = json.loads((COMP / "charge-symmetric-coulomb-binding.witness.json").read_text())["data"]["nuclei"]
me = json.loads((COMP / "meson-mass-from-hecke.witness.json").read_text())["pion_absolute_mass"]["strategy_A"]
M_PI = mp.mpf("139.57039")  # PDG, comparison only
disc = []
for name in ("wired", "A3 one-flip (n+3)/3", "A2 TL C_{n+3}/C_3"):
    rr = r[name]
    row = {"weight": name, "r": mp.nstr(rr, 10)}
    for x in lf:
        B = rr * mp.mpf(x["B_logfree_MeV"])
        row[f"D1 {x['atom']} %"] = mp.nstr((B / mp.mpf(x["B_AME_MeV"]) - 1) * 100, 5)
    for nuc, d in cs.items():
        ec = mp.mpf(d["ec"])
        B = rr * (mp.mpf(d["symm_c"]) + ec) - ec
        row[f"D2 {nuc} %"] = mp.nstr((B / mp.mpf(d["ame"]) - 1) * 100, 5)
    row["D3 m_pi %"] = mp.nstr((rr * mp.mpf(me["predicted_MeV"]) / M_PI - 1) * 100, 5)
    disc.append(row)
effect = abs(r["A2 TL C_{n+3}/C_3"] - r["A3 one-flip (n+3)/3"]) * 100
wired = disc[0]
informative = [k for k, v in wired.items() if k.startswith("D") and abs(mp.mpf(v)) < effect]

# ---- C: third count, scored like part 4
rows = []
for name in ("C1 Bratteli paths from (2,1)", "C2 [2]^n"):
    w = W[name]
    for N in (1, 2, 3, 5, None):
        T = tower(w, x0, N)
        rows.append({"reading": name, "N": "inf" if N is None else N, "w1": mp.nstr(w(1), 8),
                     "first_w": [mp.nstr(w(n), 6) for n in range(6)],
                     "cell_vs_target_pct": mp.nstr((T / T_need - 1) * 100, 6)})
hits = [f'{x["reading"]} N={x["N"]}' for x in rows if abs(mp.mpf(x["cell_vs_target_pct"])) < mp.mpf("0.1")]
dec, ntot = 0, 0
for c in ("0.5", "0.7", "1.3", "1.5", "2"):
    for name in ("C1 Bratteli paths from (2,1)", "C2 [2]^n"):
        for N in (1, 2, 3, 5, None):
            ntot += 1
            dec += abs((tower(W[name], x0 * mp.mpf(c), N) / T_need - 1) * 100) < mp.mpf("0.1")

out = {"x": mp.nstr(x0, 12), "effect_size_pct": mp.nstr(effect, 5), "discriminators": disc,
       "informative_discriminators": informative, "third_count_rows": rows, "hits": hits,
       "n_cells": len(rows), "decoy_hit_rate": mp.nstr(mp.mpf(dec) / ntot, 4)}
print(json.dumps(out, indent=1, default=_mpf_strict_json_default))
(HERE / "result_discriminator_thirdcount.json").write_text(json.dumps(out, indent=1, default=_mpf_strict_json_default) + "\n")
