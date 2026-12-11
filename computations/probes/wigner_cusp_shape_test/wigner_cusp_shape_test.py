"""N = Z Wigner-cusp shape test on double binding differences (bean qou-8d6i).

Preregistered in PREREGISTRATION.md (committed before this file). Owner card 2026-12-11:
"Shape test on N=Z double differences (Recommended)".

Measured: dV(N, Z) = 1/4 [B(N,Z) - B(N-2,Z) - B(N,Z-2) + B(N-2,Z-2)] for even-even nuclei,
B from AME2020 mass excesses (non-estimated only). Cusp ratio r_k = dV(k,k) / dV(k+2,k).
Predicted: the same ratio for E_f = -f(T)/A, an exact rational, for four shapes fixed in advance.
No coefficient is fitted; the scale cancels in every ratio. selected = "none".

mpmath at 95 dps (85 out), JSON parsed with parse_float=str (no float64), exact Fractions for
the predictions.
"""
from __future__ import annotations

import json
import sys
from fractions import Fraction
from pathlib import Path

HERE = Path(__file__).resolve().parent
COMP = HERE.parents[1]
sys.path.insert(0, str(COMP))
import _path_bridge  # noqa: E402, F401
from mpmath import mp  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402

mp.dps = 95
OUT = 85

SHAPES = {
    "S1_su4": ("T(T+4)", lambda t: t * (t + 4)),
    "S2_kink": ("T(T+2) (proportional to D(D+4))", lambda t: t * (t + 2)),
    "S3_iso": ("T(T+1)", lambda t: t * (t + 1)),
    "S0_quad": ("T^2", lambda t: t * t),
}


def load_binding_kev() -> dict[tuple[int, int], mp.mpf]:
    data = json.loads((COMP / "data" / "ame2020.json").read_text(encoding="utf-8"), parse_float=str)
    ent = data["entries"]
    dex = {}
    for e in ent:
        if e.get("mass_excess_estimated"):
            continue
        me = e.get("mass_excess_keV")
        if me is None:
            continue
        dex[(int(e["N"]), int(e["Z"]))] = mp.mpf(str(me))
    d_n = dex[(1, 0)]
    d_h = dex[(0, 1)]
    return {(n, z): z * d_h + n * d_n - m for (n, z), m in dex.items()}


def dv(b: dict, n: int, z: int):
    keys = [(n, z), (n - 2, z), (n, z - 2), (n - 2, z - 2)]
    if not all(k in b for k in keys):
        return None
    return (b[keys[0]] - b[keys[1]] - b[keys[2]] + b[keys[3]]) / 4


def dv_shape(f, n: int, z: int) -> Fraction:
    def e(nn: int, zz: int) -> Fraction:
        t = Fraction(abs(nn - zz), 2)
        return -f(t) / (nn + zz)
    return (e(n, z) - e(n - 2, z) - e(n, z - 2) + e(n - 2, z - 2)) / 4


def median(xs):
    s = sorted(xs)
    m = len(s)
    return s[m // 2] if m % 2 else (s[m // 2 - 1] + s[m // 2]) / 2


def main() -> int:
    b = load_binding_kev()
    rows = []
    excluded = []
    for k in range(4, 200, 2):
        x = dv(b, k, k)
        y = dv(b, k + 2, k)
        if x is None or y is None:
            continue
        y2 = dv(b, k + 4, k)
        if x <= 0 or y <= 0:
            excluded.append({"k": k, "x_keV": mp.nstr(x, 12), "y_keV": mp.nstr(y, 12)})
            continue
        r = x / y
        pred = {}
        for sid, (_, f) in SHAPES.items():
            q = dv_shape(f, k, k) / dv_shape(f, k + 2, k)
            pred[sid] = q
        rows.append({"k": k, "A": 2 * k, "x": x, "y": y, "y2": y2, "r": r, "pred": pred})

    L = {}
    nearest = {sid: 0 for sid in SHAPES}
    for sid in SHAPES:
        devs = [abs(mp.log(row["r"] / mp.mpf(row["pred"][sid].numerator) * row["pred"][sid].denominator))
                for row in rows]
        L[sid] = median(devs)
    for row in rows:
        best = min(SHAPES, key=lambda s: abs(mp.log(row["r"] * row["pred"][s].denominator
                                                       / row["pred"][s].numerator)))
        nearest[best] += 1
    order = sorted(SHAPES, key=lambda s: L[s])
    best, second = order[0], order[1]
    tie = (L[second] - L[best]) < mp.mpf("0.01")
    yy = [row["y"] / row["y2"] for row in rows if row["y2"] is not None and row["y2"] != 0]
    med_r = median([row["r"] for row in rows])

    print(f"pairs used: {len(rows)}; excluded (non-positive): {[e['k'] for e in excluded]}")
    print(f"median measured r = {mp.nstr(med_r, 6)}")
    for sid in order:
        print(f"  {sid:8s} {SHAPES[sid][0]:34s} L = {mp.nstr(L[sid], 6)}  nearest-count = {nearest[sid]}")
    print(f"best: {best}{' (tie with ' + second + ')' if tie else ''}; median y/y' = {mp.nstr(median(yy), 6)} over {len(yy)}")
    for row in rows:
        print(f"  k={row['k']:3d} A={row['A']:3d} x={mp.nstr(row['x'], 7):>10s} y={mp.nstr(row['y'], 7):>10s} "
              f"r={mp.nstr(row['r'], 5):>7s} " + " ".join(f"{s}={float(row['pred'][s]):.3f}" for s in SHAPES))

    wb = WitnessBuilder("wigner-cusp-shape-test", engine="python mpmath", output_dir=HERE)
    wb.set_description(
        "Preregistered zero-fit shape test (bean qou-8d6i, owner card 2026-12-11): the N = Z cusp ratio "
        "r_k = dV(k,k)/dV(k+2,k) of AME2020 double binding differences against the scale-free predictions "
        "of four shapes fixed in advance: T(T+4) (SU(4) Casimir), T(T+2) (production D(D+4)), T(T+1), T^2. "
        "selected = none; no coefficient fitted.")
    wb.add_data("shapes", {s: SHAPES[s][0] for s in SHAPES})
    wb.add_data("pairs_used", len(rows))
    wb.add_data("excluded_nonpositive", excluded)
    wb.add_data("median_measured_r", mp.nstr(med_r, OUT))
    wb.add_data("L_median_abs_log", {s: mp.nstr(L[s], OUT) for s in SHAPES})
    wb.add_data("nearest_counts", nearest)
    wb.add_data("best_shape", best)
    wb.add_data("tie_with_second", bool(tie))
    wb.add_data("diagnostic_median_y_over_y2", mp.nstr(median(yy), OUT))
    wb.add_data("diagnostic_y_over_y2_count", len(yy))
    wb.add_data("per_k", [{
        "k": row["k"], "A": row["A"], "x_keV": mp.nstr(row["x"], OUT), "y_keV": mp.nstr(row["y"], OUT),
        "y2_keV": (mp.nstr(row["y2"], OUT) if row["y2"] is not None else None),
        "r": mp.nstr(row["r"], OUT),
        "pred": {s: f"{row['pred'][s].numerator}/{row['pred'][s].denominator}" for s in SHAPES},
    } for row in rows])
    wb.add_assertion("pairs_available", computed=("1" if rows else "0"), expected="1", tolerance="0",
                     source="at least one N = Z / N = Z+2 pair with all eight nuclei measured")
    wb.add_parameter("selected", "none")
    wb.add_parameter("work_dps", mp.dps)
    wb.save({"q0Anchor": "independent", "q0AnchorReason": "AME-only shape test; no q0 enters"})
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
