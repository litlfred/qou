"""N = Z Wigner-cusp shape test on double binding differences (bean qou-8d6i).

Preregistered in PREREGISTRATION.md (committed before this file). Owner card 2026-12-11:
"Shape test on N=Z double differences (Recommended)".

Measured: dV(N, Z) = 1/4 [B(N,Z) - B(N-2,Z) - B(N,Z-2) + B(N-2,Z-2)] for even-even nuclei,
B from AME2020 mass excesses (non-estimated only). Cusp ratio r_k = dV(k,k) / dV(k+2,k).
Predicted: the same ratio for E_f = -f(T)/A, an exact rational, for four shapes fixed in advance.
No coefficient is fitted; the scale cancels in every ratio. selected = "none".

Exact arithmetic throughout: JSON parsed with parse_float=str (no float64), AME decimals read as
Fractions, the predictions exact rationals. The preregistered statistic L_f = median |ln(r/r_f)| is
monotone in the exact rational D = max(r/r_f, r_f/r) >= 1, so the ranking uses G_f = D_lo * D_hi
(the two middle deviations; D_mid^2 for an odd count), L_f = (1/2) ln G_f, and the 0.01 tie rule is
G_2/G_1 < e^(0.02), decided by rational bounds on e^(0.02). No floating precision setting.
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
from witness_base import WitnessBuilder  # noqa: E402

OUT = 85
# e^(0.02) = 1.02020134002675...; the tie rule needs only these rational bounds.
EXP_002_LO = Fraction("1.0202013")
EXP_002_HI = Fraction("1.0202014")

SHAPES = {
    "S1_su4": ("T(T+4)", lambda t: t * (t + 4)),
    "S2_kink": ("T(T+2) (proportional to D(D+4))", lambda t: t * (t + 2)),
    "S3_iso": ("T(T+1)", lambda t: t * (t + 1)),
    "S0_quad": ("T^2", lambda t: t * t),
}


def load_binding_kev() -> dict[tuple[int, int], Fraction]:
    data = json.loads((COMP / "data" / "ame2020.json").read_text(encoding="utf-8"), parse_float=str)
    ent = data["entries"]
    dex = {}
    for e in ent:
        if e.get("mass_excess_estimated"):
            continue
        me = e.get("mass_excess_keV")
        if me is None:
            continue
        dex[(int(e["N"]), int(e["Z"]))] = Fraction(str(me))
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


def dec(x: Fraction, digits: int) -> str:
    """Exact rational to a decimal string with `digits` significant digits (round half even)."""
    if x == 0:
        return "0"
    sign = "-" if x < 0 else ""
    x = abs(x)
    e = 0
    while x >= 10:
        x /= 10
        e += 1
    while x < 1:
        x *= 10
        e -= 1
    m = round(x * 10 ** (digits - 1))
    if m >= 10 ** digits:
        m //= 10
        e += 1
    ds = str(m).rstrip("0") or "0"
    if 0 <= e < 21:
        ip = ds[: e + 1].ljust(e + 1, "0")
        fp = ds[e + 1:]
        return sign + ip + ("." + fp if fp else ".0")
    if -6 <= e < 0:
        return sign + "0." + "0" * (-e - 1) + ds
    return sign + ds[0] + ("." + ds[1:] if len(ds) > 1 else ".0") + f"e{e:+d}"


def dev(r: Fraction, p: Fraction) -> Fraction:
    q = r / p
    return q if q >= 1 else 1 / q


def median_product(ds: list[Fraction]) -> Fraction:
    """G with median ln D = (1/2) ln G."""
    s = sorted(ds)
    m = len(s)
    return s[m // 2] ** 2 if m % 2 else s[m // 2 - 1] * s[m // 2]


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
            excluded.append({"k": k, "x_keV": dec(x, 12), "y_keV": dec(y, 12)})
            continue
        r = x / y
        pred = {}
        for sid, (_, f) in SHAPES.items():
            q = dv_shape(f, k, k) / dv_shape(f, k + 2, k)
            pred[sid] = q
        rows.append({"k": k, "A": 2 * k, "x": x, "y": y, "y2": y2, "r": r, "pred": pred})

    G = {}
    nearest = {sid: 0 for sid in SHAPES}
    for sid in SHAPES:
        G[sid] = median_product([dev(row["r"], row["pred"][sid]) for row in rows])
    for row in rows:
        best = min(SHAPES, key=lambda s: dev(row["r"], row["pred"][s]))
        nearest[best] += 1
    order = sorted(SHAPES, key=lambda s: G[s])
    best, second = order[0], order[1]
    ratio = G[second] / G[best]  # L_2 - L_1 = (1/2) ln ratio; tie iff ratio < e^(0.02)
    if ratio < EXP_002_LO:
        tie = True
    elif ratio > EXP_002_HI:
        tie = False
    else:
        raise SystemExit("tie rule undecided by the rational bounds on e^(0.02); tighten them")
    yy = [row["y"] / row["y2"] for row in rows if row["y2"] is not None and row["y2"] != 0]
    med_r = median([row["r"] for row in rows])

    print(f"pairs used: {len(rows)}; excluded (non-positive): {[e['k'] for e in excluded]}")
    print(f"median measured r = {dec(med_r, 6)}")
    for sid in order:
        print(f"  {sid:8s} {SHAPES[sid][0]:34s} G = {dec(G[sid], 6)}  (L = ln G / 2)  nearest-count = {nearest[sid]}")
    print(f"best: {best}{' (tie with ' + second + ')' if tie else ''}; median y/y' = {dec(median(yy), 6)} over {len(yy)}")
    for row in rows:
        print(f"  k={row['k']:3d} A={row['A']:3d} x={dec(row['x'], 7):>10s} y={dec(row['y'], 7):>10s} "
              f"r={dec(row['r'], 5):>7s} " + " ".join(f"{s}={dec(row['pred'][s], 4)}" for s in SHAPES))

    wb = WitnessBuilder("wigner-cusp-shape-test", engine="python fractions", output_dir=HERE)
    wb.set_description(
        "Preregistered zero-fit shape test (bean qou-8d6i, owner card 2026-12-11): the N = Z cusp ratio "
        "r_k = dV(k,k)/dV(k+2,k) of AME2020 double binding differences against the scale-free predictions "
        "of four shapes fixed in advance: T(T+4) (SU(4) Casimir), T(T+2) (production D(D+4)), T(T+1), T^2. "
        "selected = none; no coefficient fitted.")
    wb.add_data("shapes", {s: SHAPES[s][0] for s in SHAPES})
    wb.add_data("pairs_used", len(rows))
    wb.add_data("excluded_nonpositive", excluded)
    wb.add_data("median_measured_r", dec(med_r, OUT))
    wb.add_data("G_median_deviation_product", {s: f"{G[s].numerator}/{G[s].denominator}" for s in SHAPES})
    wb.add_data("G_median_deviation_product_decimal", {s: dec(G[s], OUT) for s in SHAPES})
    wb.add_data("L_median_abs_log_reading", "L_f = (1/2) ln G_f (the preregistered statistic, a label only)")
    wb.add_data("tie_ratio_G2_over_G1", dec(ratio, OUT))
    wb.add_data("nearest_counts", nearest)
    wb.add_data("best_shape", best)
    wb.add_data("tie_with_second", bool(tie))
    wb.add_data("diagnostic_median_y_over_y2", dec(median(yy), OUT))
    wb.add_data("diagnostic_y_over_y2_count", len(yy))
    wb.add_data("per_k", [{
        "k": row["k"], "A": row["A"], "x_keV": dec(row["x"], OUT), "y_keV": dec(row["y"], OUT),
        "y2_keV": (dec(row["y2"], OUT) if row["y2"] is not None else None),
        "r": f"{row['r'].numerator}/{row['r'].denominator}",
        "pred": {s: f"{row['pred'][s].numerator}/{row['pred'][s].denominator}" for s in SHAPES},
    } for row in rows])
    wb.add_assertion("pairs_available", computed=("1" if rows else "0"), expected="1", tolerance="0",
                     source="at least one N = Z / N = Z+2 pair with all eight nuclei measured")
    wb.add_parameter("selected", "none")
    wb.add_parameter("arithmetic", "exact Fraction")
    wb.save({"q0Anchor": "independent", "q0AnchorReason": "AME-only shape test; no q0 enters"})
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
