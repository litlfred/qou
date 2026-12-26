#!/usr/bin/env python3
"""Edge and corner energy of the Wulff shape of arm_4's cell count (PREREGISTRATION.md). mpmath; no AME, no fit to data.

Reuses bulk_coefficients_derived/wulff.py (and through it derive.py's producer prelude and cells()).
Clusters: FCC sites (x+y+z even, unit u = d/sqrt2) inside the Wulff polyhedron scaled by lam, about two centres.
R(N) = E(N) - a_vol_inf N + a_surf_W N^(2/3); F1: R = a_c N^(1/3) + c0; F2: E - a_vol_inf N = -a_s N^(2/3) + a_c N^(1/3) + c0.
Usage: edge_energy.py [lam_min lam_max steps]
"""
import json
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
BCD = HERE.parent / "bulk_coefficients_derived"
_src = (BCD / "wulff.py").read_text(encoding="utf-8")
_cut = "\nout = {}\nfor label, w_oct in"
assert _src.count(_cut) == 1
ns = {"__file__": str(BCD / "wulff.py"), "__name__": "wulff_prelude"}
exec(compile(_src.split(_cut)[0], str(BCD / "wulff.py"), "exec"), ns)
mp, cells, W = ns["mp"], ns["cells"], ns["W"]
WJ = json.loads((BCD / "wulff.json").read_text())["production"]
DJ = json.loads((BCD / "derive.json").read_text())["production"]
SIG = {k: mp.mpf(v) for k, v in WJ["sigma_MeV_per_u2"].items()}
A_INF = mp.mpf(DJ["a_vol_inf"])
A_SW = mp.mpf(WJ["a_surf_W"])
S2, S3 = mp.sqrt(2), mp.sqrt(3)


def cluster(lam, centre):
    cx, cy, cz = centre
    R = int(lam * max(SIG.values()) * 2) + 3
    pts = []
    for x in range(-R, R + 1):
        for y in range(-R, R + 1):
            for z in range(-R, R + 1):
                if (x + y + z) % 2:
                    continue
                X, Y, Z = x - cx, y - cy, z - cz
                if max(abs(X), abs(Y), abs(Z)) > lam * SIG["100"]:
                    continue
                if (abs(X) + abs(Y) + abs(Z)) / S3 > lam * SIG["111"]:
                    continue
                if max(abs(X) + abs(Y), abs(Y) + abs(Z), abs(X) + abs(Z)) / S2 > lam * SIG["110"]:
                    continue
                pts.append((x, y, z))
    pts.sort(key=lambda p: ((p[0] - cx) ** 2 + (p[1] - cy) ** 2 + (p[2] - cz) ** 2, p))
    return pts


def lsq(cols, y):
    M = mp.matrix([list(r) for r in zip(*cols)])
    yv = mp.matrix(y)
    c = mp.lu_solve(M.T * M, M.T * yv)
    r = yv - M * c
    dof = len(y) - len(cols)
    s2 = sum(v ** 2 for v in r) / dof
    cov = s2 * (M.T * M) ** -1
    return [c[i] for i in range(len(cols))], [mp.sqrt(cov[i, i]) for i in range(len(cols))], mp.sqrt(s2)


lo, hi = (mp.mpf(sys.argv[1]), mp.mpf(sys.argv[2])) if len(sys.argv) > 2 else (mp.mpf("1.2"), mp.mpf("3.0"))
steps = int(sys.argv[3]) if len(sys.argv) > 3 else 10
rows, seen = [], set()
for centre in ((0, 0, 0), (1, 0, 0)):
    for i in range(steps):
        lam = lo + (hi - lo) * i / (steps - 1)
        pts = cluster(lam, centre)
        key = (centre, len(pts))
        if key in seen or len(pts) < 100:
            continue
        seen.add(key)
        comp, rho = cells(len(pts), pts, W["w_oct"])
        E = mp.fsum(rho)
        N = mp.mpf(len(pts))
        R = E - A_INF * N + A_SW * N ** (mp.mpf(2) / 3)
        rows.append({"centre": centre, "lam": lam, "N": len(pts), "E": E, "R": R})
        print(centre, mp.nstr(lam, 4), len(pts), mp.nstr(E, 10), "R", mp.nstr(R, 8), "R/N^(1/3)", mp.nstr(R / N ** (mp.mpf(1) / 3), 6), flush=True)

N13 = [mp.mpf(r["N"]) ** (mp.mpf(1) / 3) for r in rows]
N23 = [mp.mpf(r["N"]) ** (mp.mpf(2) / 3) for r in rows]
ones = [mp.mpf(1)] * len(rows)
(f1, f1se, f1rms) = lsq([N13, ones], [r["R"] for r in rows])
(f2, f2se, f2rms) = lsq([[-x for x in N23], N13, ones], [r["E"] - A_INF * r["N"] for r in rows])
out = {"a_vol_inf": A_INF, "a_surf_W": A_SW, "sigma": SIG, "rows": rows,
       "F1": {"a_c": f1[0], "c0": f1[1], "se": f1se, "rms_MeV": f1rms},
       "F2": {"a_s": f2[0], "a_c": f2[1], "c0": f2[2], "se": f2se, "rms_MeV": f2rms},
       "a_c_times_208_13": f1[0] * mp.mpf(208) ** (mp.mpf(1) / 3)}
print("F1 a_c", mp.nstr(f1[0], 8), "+-", mp.nstr(f1se[0], 3), "c0", mp.nstr(f1[1], 6), "rms", mp.nstr(f1rms, 4))
print("F2 a_s", mp.nstr(f2[0], 8), "+-", mp.nstr(f2se[0], 3), "a_c", mp.nstr(f2[1], 6), "+-", mp.nstr(f2se[1], 3), "rms", mp.nstr(f2rms, 4))
print("a_c*208^(1/3)", mp.nstr(out["a_c_times_208_13"], 6))
(HERE / "edge-energy.json").write_text(json.dumps(out, indent=1, default=lambda x: mp.nstr(x, 12) if not isinstance(x, (dict, list, tuple)) else x) + "\n")
