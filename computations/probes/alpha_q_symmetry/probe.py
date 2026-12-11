#!/usr/bin/env python3
"""Symmetry-orbit average of the production placement (see PREREGISTRATION.md, committed first).

24 tie-break orderings (T_d of the tetrahedral hole acting on the tie-break key) x 6 sublattice
orientations; strong part averaged, Coulomb and shell term as production (shell from the row).
Usage: probe.py --chunk i/n   then   probe.py --merge n
"""
from __future__ import annotations

import itertools
import json
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
sys.path.insert(0, str(ROOT / "computations/probes/alpha_q_structure"))
import importlib.util  # noqa: E402
_spec = importlib.util.spec_from_file_location("alpha_q_labelling_probe", ROOT / "computations/probes/alpha_q_labelling/probe.py")
L = importlib.util.module_from_spec(_spec)
_spec.loader.exec_module(L)  # labelling probe: evaluator, weights, strong_of, binding, labels
import diagnose as D  # noqa: E402

mp, mpf, T, EV = L.mp, L.mpf, L.T, L.EV
PAIRS = list(itertools.combinations(L.CLASSES, 2))


def td_group():
    out = []
    for perm in itertools.permutations(range(3)):
        for signs in itertools.product((1, -1), repeat=3):
            if signs[0] * signs[1] * signs[2] == 1:  # even number of sign changes
                out.append((perm, signs))
    return out


G = td_group()
assert len(G) == 24


def ordering(g, max_a=300):
    """Production greedy ordering with the tie-break key read on g(u), u = 2p - 1."""
    perm, signs = g

    def gu(pt):
        u = (2 * pt[0] - 1, 2 * pt[1] - 1, 2 * pt[2] - 1)
        return tuple(signs[i] * u[perm[i]] for i in range(3))

    def gp(pt):  # g(u) back in lattice coordinates (taxicab is read here, as production reads it on p)
        v = gu(pt)
        return ((v[0] + 1) // 2, (v[1] + 1) // 2, (v[2] + 1) // 2)

    rad = 9
    shells = {}
    for x in range(-rad, rad + 2):
        for y in range(-rad, rad + 2):
            for z in range(-rad, rad + 2):
                if (x + y + z) % 2 == 0:
                    shells.setdefault((2 * x - 1) ** 2 + (2 * y - 1) ** 2 + (2 * z - 1) ** 2, []).append((x, y, z))
    ordered, placed = [], set()

    def nn(pt):
        return sum(1 for q in placed if (pt[0] - q[0]) ** 2 + (pt[1] - q[1]) ** 2 + (pt[2] - q[2]) ** 2 == 2)
    for key in sorted(shells):
        rem = shells[key][:]
        while rem and len(ordered) < max_a:
            rem.sort(key=lambda pt: (-nn(pt), abs(gp(pt)[0]) + abs(gp(pt)[1]) + abs(gp(pt)[2]), gp(pt)))
            best = rem.pop(0)
            ordered.append(best)
            placed.add(best)
        if len(ordered) >= max_a:
            break
    return ordered


def label(pts, A, z, pair):
    pref = [i for i in range(A) if L.cls(pts[i]) in pair]
    rest = [i for i in range(A) if L.cls(pts[i]) not in pair]
    chosen = pref[:z] if z <= len(pref) else pref + rest[: z - len(pref)]
    is_p = [False] * A
    for i in chosen:
        is_p[i] = True
    return is_p


def compute_chunk(i, n):
    BA, est, rows, _qn = D.load()
    keys = sorted(k for k in rows if k in BA and not est[k])[i::n]
    orders = [ordering(g) for g in G]
    ident = G.index(((0, 1, 2), (1, 1, 1)))
    assert orders[ident] == EV._fcc_pts[:300], "identity ordering must equal production"
    cache = [dict() for _ in G]
    inv = {}
    out = {}
    for c, (Z, N) in enumerate(keys):
        A, z = Z + N, min(Z, N)
        vals = []
        b2 = []
        for gi in range(len(G)):
            comp = cache[gi].get(A)
            if comp is None:
                comp = cache[gi][A] = T.precompute_complex_for_a(A, orders[gi], inv)
            for pair in PAIRS:
                s = L.strong_of(comp, label(orders[gi][:A], A, z, pair))
                vals.append(s)
                if gi == ident:
                    b2.append(s)
        comp0 = cache[ident][A]
        out[f"{Z},{N}"] = {"P": mp.nstr(L.binding(Z, N, L.strong_of(comp0, label(orders[ident][:A], A, z, PAIRS[0]))), 20),
                           "B2": mp.nstr(L.binding(Z, N, mp.fsum(b2) / 6), 20),
                           "S": mp.nstr(L.binding(Z, N, mp.fsum(vals) / len(vals)), 20)}
        if c % 100 == 0:
            print("chunk", i, "progress", c, len(keys), flush=True)
        if len(cache[0]) > 12:
            for cc in cache:
                cc.clear()
    (HERE / f"part-{i}-of-{n}.json").write_text(json.dumps(out) + "\n")


def merge(n):
    BA, est, rows, qn = D.load()
    keys = sorted(k for k in rows if k in BA and not est[k])
    parts = {}
    for i in range(n):
        parts.update(json.loads((HERE / f"part-{i}-of-{n}.json").read_text()))
    lab = {}
    for i in range(4):
        lab.update(json.loads((ROOT / f"computations/probes/alpha_q_labelling/part-{i}-of-4.json").read_text()))
    arms = {a: {k: mpf(parts[f"{k[0]},{k[1]}"][a]) for k in keys} for a in ("P", "B2", "S")}
    gateP = max(abs(arms["P"][k] - mpf(rows[k]["B_pred_MeV"])) for k in keys)
    gateB2 = max(abs(arms["B2"][k] - mpf(lab[f"{k[0]},{k[1]}"]["B2"])) for k in keys)

    def beta_med(B):
        v = []
        for (Z, N) in B:
            d = (Z + 1, N - 1)
            if d in B:
                Qb = BA[d] - BA[(Z, N)] + qn
                if Qb > mpf("0.01"):
                    v.append(100 * abs((B[d] - BA[d]) - (B[(Z, N)] - BA[(Z, N)])) / Qb)
        return D.median(v)
    res = {}
    for a, B in arms.items():
        rel = [abs(B[k] - BA[k]) / BA[k] * 100 for k in B]
        res[a] = {"alpha": D.summary(D.alpha_rows(B, BA, est)[0]), "beta_median_abs_rel_pct": beta_med(B),
                  "binding_mean_abs_rel_pct": mp.fsum(rel) / len(rel), "binding_median_abs_rel_pct": D.median(rel)}
    P, S = res["P"], res["S"]
    res["gates"] = {"P_vs_B_pred_max_MeV": gateP, "B2_vs_labelling_probe_max_MeV": gateB2}
    res["bar"] = {"alpha_median_le_90": S["alpha"]["median_abs_rel_pct"] <= 90,
                  "alpha_rough_le_2p5": S["alpha"]["median_abs_rough_MeV"] <= mpf("2.5"),
                  "binding_mean_le_P_plus_0p5": S["binding_mean_abs_rel_pct"] <= P["binding_mean_abs_rel_pct"] + mpf("0.5"),
                  "beta_median_le_P_plus_5": S["beta_median_abs_rel_pct"] <= P["beta_median_abs_rel_pct"] + 5}
    res["predictions"] = {"P-S1": 85 <= S["alpha"]["median_abs_rel_pct"] <= 100,
                          "P-S2": 2 <= S["alpha"]["median_abs_rough_MeV"] <= mpf("2.7"),
                          "P-S3": abs(S["binding_mean_abs_rel_pct"] - P["binding_mean_abs_rel_pct"]) <= mpf("0.3")}

    def ser(x):
        if isinstance(x, dict):
            return {k: ser(v) for k, v in x.items()}
        return x if isinstance(x, (bool, int, str)) else mp.nstr(x, 8)
    out = ser(res)
    (HERE / "result.json").write_text(json.dumps(out, indent=1, ensure_ascii=False) + "\n")
    print(json.dumps(out, indent=1, ensure_ascii=False))


if __name__ == "__main__":
    if sys.argv[1] == "--chunk":
        compute_chunk(*map(int, sys.argv[2].split("/")))
    else:
        merge(int(sys.argv[2]))
