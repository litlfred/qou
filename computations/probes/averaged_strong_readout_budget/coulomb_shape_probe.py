"""Coulomb-shape probe (PREREGISTRATION.md Addendum 7).

Does the heavy-side missing energy dB = B_AME - B (A 151 to 300) track the model's Coulomb term
E_C = coulomb_energy_mev(Z, A) better than the controls A, A^(2/3) and the model's shell term?
Reads the Addendum-3 and Addendum-4 rescore witnesses; computes nothing new in the model.

    python3 -u coulomb_shape_probe.py
"""
from __future__ import annotations

import json
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import averaged_strong_readout_probe as base  # noqa: E402,F401  (sets paths and precision)
from averaged_strong_readout_probe import mp, fmt, coulomb_energy_mev  # noqa: E402
from qou_substrate.witness import atomic_write_json  # noqa: E402  (fills engine/scriptFile/commitSha, I14)


def pearson(xs, ys):
    mx, my = mp.fsum(xs) / len(xs), mp.fsum(ys) / len(ys)
    sxy = mp.fsum((x - mx) * (y - my) for x, y in zip(xs, ys))
    return sxy / mp.sqrt(mp.fsum((x - mx) ** 2 for x in xs) * mp.fsum((y - my) ** 2 for y in ys))


def slope(xs, ys):
    mx, my = mp.fsum(xs) / len(xs), mp.fsum(ys) / len(ys)
    return mp.fsum((x - mx) * (y - my) for x, y in zip(xs, ys)) / mp.fsum((x - mx) ** 2 for x in xs)


def main():
    gs = {(r["Z"], r["N"]): r for r in json.loads((HERE / "ground-state-readout.witness.json").read_text())["rows"]}
    rs = {(r["Z"], r["N"]): r for r in
          json.loads((HERE / "ground-state-exact-maximum-rescore.witness.json").read_text())["rows"]}
    keys = sorted(k for k in gs if 151 <= sum(k) <= 300)
    assert len(keys) == 14 and all(k in rs for k in keys)
    rows = []
    for z, n in keys:
        a = z + n
        # Pinned to the ball Coulomb in production when this probe was preregistered (2026-12-19:
        # shape="derived", cell="q0sq"); production moved to the FCC site sum afterwards.
        # Owner card 2026-12-26: keep the preregistered result exact.
        ec = mp.mpf(coulomb_energy_mev(z, a, shape="derived", cell="q0sq"))
        ame = mp.mpf(gs[(z, n)]["B_AME_MeV"])
        s_g = mp.mpf(gs[(z, n)]["S_gs_MeV"])
        s_ip = mp.mpf(rs[(z, n)]["S_best_MeV"])
        b_g, b_ip = mp.mpf(gs[(z, n)]["B_gs_MeV"]), mp.mpf(rs[(z, n)]["B_best_MeV"])
        rows.append({"Z": z, "N": n, "A": a, "E_C": ec,
                     "G": {"dB": ame - b_g, "shell": b_g - (s_g - ec)},
                     "IP": {"dB": ame - b_ip, "shell": b_ip - (s_ip - ec)}})
    results = {}
    for arm in ("G", "IP"):
        db = [r[arm]["dB"] for r in rows]
        r_c = pearson(db, [r["E_C"] for r in rows])
        ctl = {"A": pearson(db, [mp.mpf(r["A"]) for r in rows]),
               "A^(2/3)": pearson(db, [mp.mpf(r["A"]) ** (mp.mpf(2) / 3) for r in rows]),
               "shell": pearson(db, [r[arm]["shell"] for r in rows])}
        cond = {"r_C_le_-0.9": r_c <= mp.mpf("-0.9"),
                **{f"|r_C|_exceeds_|r_{k}|_by_0.02": abs(r_c) >= abs(v) + mp.mpf("0.02") for k, v in ctl.items()}}
        results[arm] = {"verdict": "SUPPORTED" if all(cond.values()) else "NOT SUPPORTED", "conditions": cond,
                        "r_C": fmt(r_c, 6), "r_controls": {k: fmt(v, 6) for k, v in ctl.items()},
                        "diagnostic_slope_dB_on_E_C": fmt(slope([r["E_C"] for r in rows], db), 6)}
        print(arm, json.dumps(results[arm]), flush=True)
    for r in rows:
        print(r["Z"], r["N"], mp.nstr(r["E_C"], 6), mp.nstr(r["G"]["dB"], 5), mp.nstr(r["IP"]["dB"], 5),
              mp.nstr(r["G"]["shell"], 5))
    out = {"schema": "coulomb-shape-probe/v1",
           "preregistration": "computations/probes/averaged_strong_readout_budget/PREREGISTRATION.md (Addendum 7)",
           "results": results,
           "rows": [{"Z": r["Z"], "N": r["N"], "E_C_MeV": fmt(r["E_C"], 12),
                     **{arm: {k: fmt(v, 12) for k, v in r[arm].items()} for arm in ("G", "IP")}} for r in rows]}
    from qou_substrate.witness import q0_stamped  # noqa: E402
    out = q0_stamped(out, "proton")
    out["q0AnchorReason"] = ("takes B and S values from ground-state-readout and ground-state-exact-maximum-rescore, "
                             "both computed at the proton pin, and evaluates coulomb_energy_mev at the proton q_0")
    atomic_write_json(HERE / "coulomb-shape.witness.json", out, indent=1, ensure_ascii=True)


if __name__ == "__main__":
    main()
