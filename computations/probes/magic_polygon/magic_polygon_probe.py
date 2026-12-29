#!/usr/bin/env python3
"""The exact (C, D) region in which oscillator level filling gives 2, 8, 20, 28, 50, 82, 126.

Preregistered in PREREGISTRATION.md (same folder) before the first run.

Levels (N, l, j) with N <= NMAX, energy in units of hbar*omega, linear in (C, D):

    plain:    e = N + D l(l+1) + C ls
    centroid: e = N + D (l(l+1) - N(N+3)/2) + C ls

with ls = l/2 for j = l + 1/2 and -(l+1)/2 for j = l - 1/2. The ladder holds when the
Mayer-Jensen groups G1..G7 are strictly ordered and G7 lies below every other level. Every
condition is a strict linear inequality, so the region is an open convex polygon. It is
computed exactly over Q by clipping a large box with each closed half-plane; the strict
region is the interior of that polygon (non-empty iff the polygon has positive area).

All arithmetic is fractions.Fraction. No measured value is used; the MHO point is a
literature comparison only.
"""
from __future__ import annotations
import sys as _sys_pb  # noqa: E402
from pathlib import Path as _Path_pb  # noqa: E402
# Put computations/ on sys.path, then let _path_bridge add its cluster
# directories (computations/substrate holds _precision).
_sys_pb.path.insert(0, str(next(_p for _p in _Path_pb(__file__).resolve().parents
                                if (_p / "_path_bridge.py").is_file())))
import _path_bridge  # noqa: E402,F401

import sys
from fractions import Fraction as F
from pathlib import Path

HERE = Path(__file__).resolve().parent
_root = next(p for p in HERE.parents if (p / "computations").is_dir())
sys.path.insert(0, str(_root / "tools/qou-substrate/python"))
from qou_substrate.witness import WitnessBuilder  # noqa: E402

NMAX = 8
BOX = F(10)
HALF = F(1, 2)


def levels():
    out = []
    for N in range(NMAX + 1):
        for l in range(N, -1, -2):
            for twoj in ((2 * l + 1, 2 * l - 1) if l > 0 else (1,)):
                ls = F(l, 2) if twoj == 2 * l + 1 else F(-(l + 1), 2)
                out.append((N, l, twoj, ls))
    return out


def name(lv):
    N, l, twoj, _ = lv
    return f"N{N}{'spdfghijkl'[l]}{twoj}/2"


def group_of(lv):
    """Mayer-Jensen group 1..7 (closures 2, 8, 20, 28, 50, 82, 126), or 8 for the rest."""
    N, l, twoj, _ = lv
    top = (l == N and twoj == 2 * N + 1)
    if N <= 2:
        return N + 1
    if N == 3:
        return 4 if top else 5
    if N in (4, 5, 6):
        return N + 1 if top else N + 2
    return 8


def coeffs(lv, conv):
    """e = c0 + cC*C + cD*D."""
    N, l, _, ls = lv
    d = F(l * (l + 1))
    if conv == "centroid":
        d -= F(N * (N + 3), 2)
    return F(N), ls, d


def constraints(conv):
    """Half-planes a*C + b*D + c > 0 (strict), one per ordered pair across consecutive groups."""
    lv = levels()
    groups = {}
    for x in lv:
        groups.setdefault(group_of(x), []).append(x)
    cons = []
    for g in range(1, 8):
        for lo in groups[g]:
            for hi in groups[g + 1]:
                c0h, cCh, cDh = coeffs(hi, conv)
                c0l, cCl, cDl = coeffs(lo, conv)
                a, b, c = cCh - cCl, cDh - cDl, c0h - c0l
                if a == 0 and b == 0:
                    if c <= 0:
                        cons.append((a, b, c, name(lo), name(hi)))
                    continue
                cons.append((a, b, c, name(lo), name(hi)))
    return groups, cons


def clip(poly, a, b, c):
    """Keep the part of poly with a*x + b*y + c >= 0 (Sutherland-Hodgman, exact)."""
    out = []
    n = len(poly)
    for i in range(n):
        P, Q = poly[i], poly[(i + 1) % n]
        fP = a * P[0] + b * P[1] + c
        fQ = a * Q[0] + b * Q[1] + c
        if fP >= 0:
            out.append(P)
        if (fP > 0 > fQ) or (fP < 0 < fQ):
            t = fP / (fP - fQ)
            out.append((P[0] + t * (Q[0] - P[0]), P[1] + t * (Q[1] - P[1])))
    dedup = []
    for p in out:
        if not dedup or dedup[-1] != p:
            dedup.append(p)
    if len(dedup) > 1 and dedup[0] == dedup[-1]:
        dedup.pop()
    return dedup


def area2(poly):
    s = F(0)
    for i in range(len(poly)):
        x1, y1 = poly[i]
        x2, y2 = poly[(i + 1) % len(poly)]
        s += x1 * y2 - x2 * y1
    return abs(s)


def region(conv):
    groups, cons = constraints(conv)
    poly = [(-BOX, -BOX), (BOX, -BOX), (BOX, BOX), (-BOX, BOX)]
    infeasible_const = [c for c in cons if c[0] == 0 and c[1] == 0]
    for a, b, c, _, _ in cons:
        if a == 0 and b == 0:
            continue
        poly = clip(poly, a, b, c)
        if not poly:
            break
    # Which constraints are active (bound an edge)?
    active = []
    for a, b, c, lo, hi in cons:
        if a == 0 and b == 0:
            continue
        on = [p for p in poly if a * p[0] + b * p[1] + c == 0]
        if len(on) >= 2:
            active.append((lo, hi, str(a), str(b), str(c)))
    return groups, cons, poly, infeasible_const, active


def strictly_inside(cons, C, D):
    return all(a * C + b * D + c > 0 for a, b, c, _, _ in cons)


def line_meets_interior(cons, r):
    """Does the line C = r*D meet the open region? Reduce to 1D in D: (a r + b) D + c > 0."""
    lo, hi = None, None
    for a, b, c, _, _ in cons:
        k = a * r + b
        if k == 0:
            if c <= 0:
                return False, None
            continue
        bound = -c / k
        if k > 0:
            lo = bound if lo is None else max(lo, bound)
        else:
            hi = bound if hi is None else min(hi, bound)
    ok = (lo is None or hi is None or lo < hi)
    return ok, (None if lo is None else str(lo), None if hi is None else str(hi))


LADDER = [2, 8, 20, 28, 50, 82, 126]
CUM_MAX = 184


def gap_test(t, conv="plain", ratio=F(2)):
    """Gap criterion at C = -ratio*t, D = -t: the 7 largest gaps sit at the ladder (no ties)."""
    C, D = -ratio * t, -t
    es = {}
    for lv in levels():
        c0, cC, cD = coeffs(lv, conv)
        e = c0 + cC * C + cD * D
        es[e] = es.get(e, 0) + lv[2] + 1
    order = sorted(es)
    cum, gaps = 0, []
    for i in range(len(order) - 1):
        cum += es[order[i]]
        if cum > CUM_MAX:
            break
        gaps.append((order[i + 1] - order[i], cum))
    gaps.sort(key=lambda g: -g[0])
    if len(gaps) < 8:
        return False, gaps
    top = sorted(c for _, c in gaps[:7])
    return (top == LADDER and gaps[6][0] > gaps[7][0]), sorted(c for _, c in gaps[:7])


def ribbon_gap_scan(conv="plain", ratio=F(2)):
    """Exact scan over t > 0: rational breakpoints from level crossings and gap equalities."""
    lv = levels()
    lin = []
    for x in lv:
        c0, cC, cD = coeffs(x, conv)
        lin.append((c0, -ratio * cC - cD))  # e(t) = c0 + slope*t
    bps = set()
    for i in range(len(lin)):
        for j in range(i + 1, len(lin)):
            (a0, a1), (b0, b1) = lin[i], lin[j]
            if a1 != b1:
                t = (b0 - a0) / (a1 - b1)
                if t > 0:
                    bps.add(t)
    # gap-equality breakpoints: differences of level pairs are linear; equal gaps between
    # any two pairs (i,j),(k,l) give candidates. Restrict to pairs adjacent somewhere is
    # costly to track, so use all pairs among levels with N <= 8 but bounded t range.
    diffs = {}
    for i in range(len(lin)):
        for j in range(len(lin)):
            if i != j:
                d = (lin[j][0] - lin[i][0], lin[j][1] - lin[i][1])
                diffs[d] = True
    dl = list(diffs)
    TMAX = F(1, 2)
    for u in range(len(dl)):
        for v in range(u + 1, len(dl)):
            (p0, p1), (q0, q1) = dl[u], dl[v]
            if p1 != q1:
                t = (q0 - p0) / (p1 - q1)
                if 0 < t <= TMAX:
                    bps.add(t)
    pts = sorted(b for b in bps if b <= TMAX)
    tests = []
    prev = F(0)
    for b in pts + [TMAX + 1]:
        tests.append((prev + b) / 2)
        if b <= TMAX:
            tests.append(b)
        prev = b
    good = [t for t in tests if gap_test(t, conv, ratio)[0]]
    # Contiguous runs of passing tests -> intervals [first, last] between failing neighbours.
    intervals, run = [], None
    for t in tests:
        if gap_test(t, conv, ratio)[0]:
            run = [t, t] if run is None else [run[0], t]
        elif run is not None:
            intervals.append(run)
            run = None
    if run is not None:
        intervals.append(run)
    best = {}
    for t in tests:
        ok, top = gap_test(t, conv, ratio)
        hits = len(set(top) & set(LADDER))
        if hits > best.get("hits", -1):
            best = {"hits": hits, "t": str(t), "top7": top}
    return {"n_breakpoints": len(pts), "n_tests": len(tests), "satisfying_t": [str(t) for t in good],
            "satisfying_runs": [[str(a), str(b)] for a, b in intervals],
            "best": best, "t_max": str(TMAX)}


def main():
    wb = WitnessBuilder("magic-polygon", engine="python", output_dir=HERE)
    wb.set_description(
        "Exact (C, D) region in which oscillator level filling with orbit-orbit D l(l+1) and "
        "spin-orbit C l.s gives the ladder 2, 8, 20, 28, 50, 82, 126 (Mayer-Jensen groups "
        "strictly ordered, N <= 8). Exact Fractions; half-plane clipping. Preregistered. "
        "auditOnly; nothing wired; no measured value used.")
    wb.set_content_block("conj:magic-numbers-from-q")
    wb.add_parameter("NMAX", NMAX)

    results = {}
    for conv in ("plain", "centroid"):
        groups, cons, poly, bad, active = region(conv)
        a2 = area2(poly) if len(poly) >= 3 else F(0)
        nonempty = a2 > 0
        mus = []
        cs = []
        for (C, D) in poly:
            cs.append(C)
            if C != 0:
                mus.append(2 * D / C)
        rec = {
            "n_constraints": len(cons),
            "vertices": [[str(C), str(D)] for C, D in poly],
            "twice_area": str(a2),
            "nonempty_interior": nonempty,
            "active_constraints": [list(x) for x in active],
            "max_C_over_closure": str(max(cs)) if cs else None,
            "mu_2D_over_C_range_over_vertices": [str(min(mus)), str(max(mus))] if mus else None,
            "closures_check": [sum((x[2] + 1) for x in groups[g]) for g in range(1, 8)],
        }
        # ribbon line C = 2D (R-J) and the MHO line mu=1 is the same line.
        meets, interval = line_meets_interior(cons, F(2))
        rec["ribbon_line_C_eq_2D_meets_region"] = meets
        rec["ribbon_line_D_interval"] = interval
        mho = (F(-14, 100), F(-24, 1000))
        rec["MHO_208Pb_point_inside"] = strictly_inside(cons, *mho)
        results[conv] = rec
        print(f"== {conv}: {len(cons)} constraints, polygon {len(poly)} vertices, "
              f"2*area = {a2} ({float(a2):.6g}), nonempty = {nonempty}")
        for C, D in poly:
            print(f"   vertex C = {C} ({float(C):.6f}), D = {D} ({float(D):.6f})")
        print(f"   ribbon line C = 2D meets region: {meets}  D-interval {interval}")
        print(f"   MHO 208Pb point inside: {rec['MHO_208Pb_point_inside']}")
        print(f"   mu = 2D/C over vertices: {rec['mu_2D_over_C_range_over_vertices']}")
        print(f"   closures per group: {rec['closures_check']}")
        for x in active:
            print("   active:", x)

    cum = []
    s = 0
    for n in results["plain"]["closures_check"]:
        s += n
        cum.append(s)
    wb.add_data("cumulative_closures", cum)
    scan = ribbon_gap_scan()
    print("ribbon gap scan:", scan["n_breakpoints"], "breakpoints;", "satisfying:",
          scan["satisfying_t"][:10], "best:", scan["best"])
    wb.add_data("ribbon_line_gap_scan", scan)
    sys.path.insert(0, str(_root / "computations" / "substrate"))
    from q_parameter import Q_50_DIGIT_STR  # noqa: E402
    q0 = F(Q_50_DIGIT_STR)
    rays = {}
    for label, r, tcmp in (("centroid_C_eq_4D_mu_half", F(4), (q0 - 1) / 4),
                           ("centroid_C_eq_2D", F(2), None),
                           ("centroid_MHO_ray_35_over_6", F(35, 6), F(24, 1000))):
        sc = ribbon_gap_scan("centroid", r)
        rec = {"ratio_C_over_D": str(r), "runs": sc["satisfying_runs"], "best": sc["best"],
               "n_breakpoints": sc["n_breakpoints"]}
        if tcmp is not None:
            ok, top = gap_test(tcmp, "centroid", r)
            rec["comparison_t"] = str(tcmp)
            rec["comparison_t_decimal"] = f"{float(tcmp):.12f}"
            rec["comparison_passes"] = ok
            rec["comparison_top7"] = top
        rays[label] = rec
        print("ray", label, "runs:", [[f"{float(a):.6f}", f"{float(b):.6f}"] for a, b in
              [(F(x), F(y)) for x, y in sc["satisfying_runs"]]], "best:", sc["best"],
              "cmp:", rec.get("comparison_passes"), rec.get("comparison_top7"))
    wb.add_data("ray_gap_scans", rays)
    # EXPLORATORY, NOT PREREGISTERED: chosen after seeing the mu = 1/2 window, so subject to
    # look-elsewhere. Spin-orbit strength s with C = -s, D = -s/4 (centroid), s from q0.
    import mpmath as _mp
    from _precision import set_compute_dps  # noqa: E402
    set_compute_dps()
    qm = _mp.mpf(Q_50_DIGIT_STR)
    post = {}
    for label, v in (("q0-1", qm - 1), ("1-1/q0", 1 - 1 / qm), ("ln q0", _mp.log(qm)),
                     ("(q0-1/q0)/2", (qm - 1 / qm) / 2), ("q0^(1/2)-q0^(-1/2)", _mp.sqrt(qm) - 1 / _mp.sqrt(qm))):
        t = F(_mp.nstr(v / 4, 55))
        ok, top = gap_test(t, "centroid", F(4))
        post[label] = {"s": _mp.nstr(v, 20), "passes": ok, "top7": top}
        print("post-hoc", label, _mp.nstr(v, 12), ok, top)
    # Cut-off sensitivity (added after reconciling with framing_spin_orbit_dirac_scale_probe.py,
    # which counts closures up to 140, not 184).
    global CUM_MAX
    sens = {}
    saved = CUM_MAX
    for cap in (140, 168, 184):
        CUM_MAX = cap
        row = {}
        for label, conv, r in (("plain_C_eq_2D", "plain", F(2)), ("centroid_C_eq_2D", "centroid", F(2)),
                               ("centroid_C_eq_4D", "centroid", F(4))):
            sc = ribbon_gap_scan(conv, r)
            row[label] = {"runs": sc["satisfying_runs"], "best_hits": sc["best"]["hits"]}
        row["corpus_point_q0_minus_1_mu_half_passes"] = gap_test((q0 - 1) / 4, "centroid", F(4))[0]
        sens[str(cap)] = row
        print("cap", cap, {k: (v if not isinstance(v, dict) else (len(v["runs"]), v["best_hits"])) for k, v in row.items()})
    CUM_MAX = saved
    wb.add_data("cumulative_cutoff_sensitivity", sens)
    wb.add_data("exploratory_post_hoc_mu_half_candidates", {
        "note": "not preregistered; chosen after the window was seen; look-elsewhere applies",
        "results": post})
    wb.add_data("regions", results)

    wb.add_assertion("group_closures_are_the_ladder",
                     computed=str(cum), expected=str([2, 8, 20, 28, 50, 82, 126]),
                     tolerance=0, source="sum of 2j+1 over each Mayer-Jensen group")
    p = results
    wb.add_data("preregistered_predictions", {
        "P1_nonempty_both": p["plain"]["nonempty_interior"] and p["centroid"]["nonempty_interior"],
        "P2_MHO_inside_centroid": p["centroid"]["MHO_208Pb_point_inside"],
        "P6_no_t_on_ribbon_line_meets_gap_criterion": not scan["satisfying_t"],
        "P3_ribbon_line_misses_plain": not p["plain"]["ribbon_line_C_eq_2D_meets_region"],
        "P4_mu_range_centroid": p["centroid"]["mu_2D_over_C_range_over_vertices"],
        "P5_C_negative_everywhere": {k: (p[k]["max_C_over_closure"] is not None
                                         and F(p[k]["max_C_over_closure"]) <= 0)
                                     for k in p},
    })
    print("predictions:", wb_data := {
        "P1": p["plain"]["nonempty_interior"] and p["centroid"]["nonempty_interior"],
        "P2": p["centroid"]["MHO_208Pb_point_inside"],
        "P3": not p["plain"]["ribbon_line_C_eq_2D_meets_region"],
        "P4": p["centroid"]["mu_2D_over_C_range_over_vertices"],
        "P5": {k: p[k]["max_C_over_closure"] for k in p}})
    wb.save(extra={"q0Anchor": "proton", "q0Value": Q_50_DIGIT_STR})  # q0 stamp (qou-3f7a)


if __name__ == "__main__":
    main()
