#!/usr/bin/env python3
"""Exact certificate that the Watson FCC probe's Thomson proton placements are global minima.

The probe `computations/probes/watson_cserti_fcc_greens_coulomb_probe.py` places Z protons on
the first A sites of an FCC cluster so as to minimise the pairwise Coulomb energy
E(T) = sum_{i<j in T} w_ij over all Z-subsets T. Up to 16 sites it enumerates every subset, so
its answer is exact. Above 16 sites it runs a multi-start local search, which by itself proves
nothing. This script proves the search's answer is the global minimum, for every case it can
finish (all mirror pairs, 40Ca; not 208Pb, see below).

Method: depth-first branch and bound over include/exclude decisions on the sites, in integer
arithmetic only. Each pair energy w (all > 0) is bracketed as
    wf = floor(w * S) <= w * S <= ceil(w * S) = wc,   S = 10^14,
computed from the probe's own mpf values at its working precision (no float64). With U the sum
of wc over the claimed minimiser T* and P = Z(Z-1)/2, the search proves that EVERY Z-subset has
sum wf >= U - P, hence E(T) >= E(T*) - 2P/S for all T. The node bound is the Gilmore-Lawler
style bound for quadratic 0-1 problems (Gilmore 1962, Lawler 1963): with chosen set C and
remaining need r from candidate set R, each candidate k costs at least
a_k + (1/2) * (sum of the r-1 smallest w_kl, l in R\\{k}), a_k = sum_{j in C} w_jk, and the r
cheapest candidates bound the completion from below. It is valid for any branching order.

A sanity check runs the same search with a deliberately bad claimed configuration (the first Z
sites) and requires it to find a counterexample.

208Pb (208 sites, Z = 82) is not attempted: C(208, 82) is about 10^60 and this bound does not
prune enough. Its probe value is a local-search result, unscored (heavy benchmark only).
"""

from __future__ import annotations

import importlib.util
import sys
import time
from pathlib import Path

import mpmath as mp
import numpy as np

ROOT = Path(__file__).resolve().parents[2]
PROBE = ROOT / "computations/probes/watson_cserti_fcc_greens_coulomb_probe.py"
sys.path[:0] = [str(ROOT / "computations"), str(ROOT / "tools/qou-substrate/python")]

from qou_substrate.witness import atomic_write_json  # noqa: E402

SCALE_EXP = 14
MAX_SITES = 64


class _NoWitness:
    """Stand-in for the probe's WitnessBuilder so running the probe here writes nothing.
    It keeps the q0 stamp the probe passes to save(), so this witness carries the same anchor."""

    saved_extra: dict = {}

    def __init__(self, *a, **k) -> None:
        pass

    def save(self, extra=None, *a, **k) -> None:
        _NoWitness.saved_extra = dict(extra or {})

    def __getattr__(self, name):
        return lambda *a, **k: None


def _load_probe():
    spec = importlib.util.spec_from_file_location("watson_probe", PROBE)
    mod = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(mod)
    return mod


def certify(wf: np.ndarray, wc: np.ndarray, z: int, claimed: list[int]) -> dict:
    n = wf.shape[0]
    p = z * (z - 1) // 2
    u = sum(int(wc[a, b]) for k, a in enumerate(claimed) for b in claimed[k + 1:])
    target2 = 2 * (u - p)
    order = list(claimed) + [i for i in range(n) if i not in claimed]
    w = wf[np.ix_(order, order)]
    big = np.int64(1) << 61
    nodes = 0
    found = None
    stack = [(0, 0, 0, np.zeros(n, dtype=np.int64))]  # (next index, |C|, sum wf over C, a)
    while stack:
        i, c, e, a = stack.pop()
        nodes += 1
        r = z - c
        if r == 0:
            if 2 * e < target2:
                found = e
                break
            continue
        if n - i < r:
            continue
        if r == 1:
            lb2 = 2 * e + 2 * int(a[i:].min())
        else:
            sub = w[i:, i:].copy()
            np.fill_diagonal(sub, big)
            h = np.sort(sub, axis=1)[:, : r - 1].sum(axis=1)
            lb2 = 2 * e + int(np.sort(2 * a[i:] + h)[:r].sum())
        if lb2 >= target2:
            continue
        stack.append((i + 1, c, e, a))
        stack.append((i + 1, c + 1, e + int(a[i]), a + w[i]))
    return {"proved": found is None, "nodes": nodes, "U": u, "P": p}


def main() -> int:
    mod = _load_probe()
    mp.mp.dps = mod.WORK_DPS
    cases: list[dict] = []
    orig = mod.thomson_ground_state

    def recording(sites, z, fn):
        e, chosen = orig(sites, z, fn)
        if len(sites) > 16:
            cases.append({"sites": list(sites), "z": z, "fn": fn.__name__, "e": e, "chosen": chosen, "fnobj": fn})
        return e, chosen

    mod.thomson_ground_state = recording
    mod.WitnessBuilder = _NoWitness
    mod.main()

    scale = mp.mpf(10) ** SCALE_EXP
    rows = []
    sanity_done = False
    t_all = time.perf_counter_ns()
    for case in cases:
        sites, z = case["sites"], case["z"]
        n = len(sites)
        row = {"A_sites": n, "Z": z, "pair_energy": case["fn"], "E_star_MeV": mp.nstr(case["e"], 30),
               "claimed_sites": case["chosen"]}
        if n > MAX_SITES:
            row["status"] = "not attempted (search space too large for this bound)"
            rows.append(row)
            continue
        wf = np.zeros((n, n), dtype=np.int64)
        wc = np.zeros((n, n), dtype=np.int64)
        for i in range(n):
            for j in range(i + 1, n):
                (xi, yi, zi), (xj, yj, zj) = sites[i], sites[j]
                v = case["fnobj"](xi - xj, yi - yj, zi - zj)
                assert v > 0, "bound assumes positive pair energies"
                vs = v * scale
                wf[i, j] = wf[j, i] = int(mp.floor(vs))
                wc[i, j] = wc[j, i] = int(mp.ceil(vs))
        assert int(wc.sum()) < (1 << 60), "int64 headroom"
        if not sanity_done:
            bad = certify(wf, wc, z, list(range(z)))
            sanity_done = True
            sanity_ok = not bad["proved"]
        t0 = time.perf_counter_ns()
        res = certify(wf, wc, z, case["chosen"])
        row.update({
            "status": "proved global minimum" if res["proved"] else "COUNTEREXAMPLE FOUND",
            "bnb_nodes": res["nodes"],
            "energy_tolerance_MeV": mp.nstr(mp.mpf(2 * res["P"]) / scale, 3),
            "wall_ms": (time.perf_counter_ns() - t0) // 1_000_000,
        })
        rows.append(row)
        print(f"A={n} Z={z} {case['fn']}: {row['status']} ({res['nodes']} nodes)", flush=True)

    attempted = [r for r in rows if r["status"] != "not attempted (search space too large for this bound)"]
    all_proved = all(r["status"] == "proved global minimum" for r in attempted)
    anchor = _NoWitness.saved_extra
    assert anchor.get("q0Anchor") == "proton" and anchor.get("q0Value"), anchor
    out = {
        "q0Anchor": anchor["q0Anchor"],
        "q0Value": anchor["q0Value"],
        "schema": "thomson-minimum-bnb-certificate/v1",
        "description": __doc__.strip().splitlines()[0],
        "scriptFile": "computations/audits/thomson_minimum_bnb_certificate.py",
        "subject": "computations/probes/watson_cserti_fcc_greens_coulomb_probe.py",
        "method": "integer branch and bound, Gilmore-Lawler bound, pair energies bracketed floor/ceil at scale 10^14",
        "assertions": {
            "sanity_bad_configuration_is_refuted": sanity_ok,
            "every_attempted_case_proved_global_minimum": all_proved,
        },
        "cases_attempted": len(attempted),
        "cases_proved": sum(r["status"] == "proved global minimum" for r in attempted),
        "cases_not_attempted": len(rows) - len(attempted),
        "rows": rows,
        "wall_ms_total": (time.perf_counter_ns() - t_all) // 1_000_000,
    }
    atomic_write_json(Path(__file__).with_name("thomson-minimum-bnb-certificate.witness.json"), out)
    print(f"proved {out['cases_proved']}/{out['cases_attempted']}, sanity {sanity_ok}")
    return 0 if (all_proved and sanity_ok) else 1


if __name__ == "__main__":
    raise SystemExit(main())
