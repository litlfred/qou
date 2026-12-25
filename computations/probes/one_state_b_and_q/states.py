#!/usr/bin/env python3
"""Stage 1 of PREREGISTRATION.md: the strong part omega(S) per nuclide in states G, E and H on C* weights.

Reuses PR #12901's evaluator (strong_ground_state_placement/probe.py) with only the like-pair weight
replaced by C*'s (b * R_F12). Scope (a); nothing wired, nothing fitted."""
import importlib.util, json, sys
import multiprocessing as mpl
from pathlib import Path
HERE = Path(__file__).resolve().parent
PROBES = HERE.parent
sys.path.insert(0, str(PROBES / "strong_fixes_isoscalar"))
spec = importlib.util.spec_from_file_location("sgsp", PROBES / "strong_ground_state_placement" / "probe.py")
G = importlib.util.module_from_spec(spec); spec.loader.exec_module(G)
mp, OD = G.mp, G.OD
from qou_substrate.precision import set_compute_dps  # noqa: E402
from qou_substrate.exact import to_fraction  # noqa: E402
import slot1_variants as S1  # noqa: E402

RAW = json.loads((PROBES / "strong_fixes_isoscalar" / "raw-counts.json").read_text())
META = RAW.pop("_meta")
KEYS = sorted(tuple(map(int, k.split(","))) for k in RAW)


def setup():
    set_compute_dps(OD.WORK_DPS)
    q = mp.mpf(META["q"])
    r = S1.variants(to_fraction(q), 400)["R_F12_markov_appended"]
    R = mp.mpf(r.mid().str(40, radius=False))
    assert abs(G.B_PN - mp.mpf(META["b_pair"])) < mp.mpf(10) ** -25
    G.B_LIKE = G.B_PN * R          # the only change from PR #12901's evaluator: C*'s like weight
    G._arr.clear()
    return R


def job(A):
    setup()
    zs = sorted({z for a, z in KEYS if a == A} | {A // 2})
    out = {}
    for Z in zs:
        set_compute_dps(OD.WORK_DPS)
        pref = G.pref_placement(A, Z)
        sg, it = G.ground_state(A, Z, pref)
        s_g = G.strong_mp(A, sg); set_compute_dps(OD.WORK_DPS)
        s_p = G.strong_mp(A, pref); set_compute_dps(OD.WORK_DPS)
        s_e = G.strong_avg(Z, A - Z); set_compute_dps(OD.WORK_DPS)
        out[f"{A},{Z}"] = {"G": mp.nstr(s_g, 30), "E": mp.nstr(s_e, 30), "pref": mp.nstr(s_p, 30), "iters": it,
                           "gs_placement": "".join(str(int(x)) for x in sg)}
    return A, out


def main():
    R = setup()
    As = sorted({a for a, _z in KEYS}, reverse=True)
    res = {}
    with mpl.get_context("fork").Pool(4) as pool:
        for i, (A, o) in enumerate(pool.imap_unordered(job, As)):
            res.update(o)
            if i % 25 == 0: print("done A", A, i, len(As), flush=True)
    for A in {a for a, _z in KEYS}:   # hybrid
        z0 = A // 2
        g0, e0 = mp.mpf(res[f"{A},{z0}"]["G"]), mp.mpf(res[f"{A},{z0}"]["E"])
        for a, z in KEYS:
            if a == A:
                res[f"{a},{z}"]["H"] = mp.nstr(g0 + mp.mpf(res[f"{a},{z}"]["E"]) - e0, 30)
    res["_meta"] = {"R_F12": mp.nstr(R, 30), "b_pair": META["b_pair"], "b_like": mp.nstr(G.B_LIKE, 30)}
    (HERE / "strong-by-state.json").write_text(json.dumps(res, indent=0))
    print("wrote", len(res) - 1)


if __name__ == "__main__":
    main()
