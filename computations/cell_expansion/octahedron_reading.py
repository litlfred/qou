#!/usr/bin/env python3
# polynomial_q_not_applicable: evaluates production cell weights at the proton pin q_0.
"""Octahedra by Stokes average over their diagonals, on top of the R-min bond rule
(STAR_CAP_PREREGISTRATION.md, Amendment 2). AME2020 is a comparison target only."""
from __future__ import annotations

import json
import sys
from fractions import Fraction
from pathlib import Path

_HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(_HERE))
import nuclear_cell_terms as N  # noqa: E402
import bond_rule_readings as R  # noqa: E402
import mpmath as mp  # noqa: E402
from qou_substrate.witness import _mpf_strict_json_default, atomic_write_json  # noqa: E402  (mpf JSON encoder ratchet)


def _mean(xs):
    vals = list(xs)
    return mp.fsum(vals) / len(vals)


def _median(xs):
    s = sorted(xs)
    n = len(s)
    mid = n // 2
    return s[mid] if n % 2 else (s[mid - 1] + s[mid]) / 2

E = [(1, 0, 0), (0, 1, 0), (0, 0, 1)]


def add(a, b, s=1):
    return tuple(x + s * y for x, y in zip(a, b))


def octa_sum(pts, is_p, cap):
    """Σ over octahedra of (1/3) Σ_diagonals Σ_4 sub-tets [2 protons] · min(caps)."""
    index = {p: i for i, p in enumerate(pts)}
    centres = set()
    for p in pts:
        for e in E:
            for s in (1, -1):
                centres.add(add(p, e, s))
    total = Fraction(0)
    count = 0
    for c in centres:
        if sum(c) % 2 == 0:
            continue
        verts = {(i, s): index.get(add(c, E[i], s)) for i in range(3) for s in (1, -1)}
        if any(v is None for v in verts.values()):
            continue
        count += 1
        acc = Fraction(0)
        for i in range(3):
            j, k = [x for x in range(3) if x != i]
            ring = [verts[(j, 1)], verts[(k, 1)], verts[(j, -1)], verts[(k, -1)]]
            for t in range(4):
                tet = [verts[(i, 1)], verts[(i, -1)], ring[t], ring[(t + 1) % 4]]
                if sum(is_p[x] for x in tet) == 2:
                    acc += min(cap[x] for x in tet)
        total += acc / 3
    return total, count



def measured_summary(rows, rules, est, bands):
    """Medians over measured AME2020 entries only (estimated and unbound excluded)."""
    keep = [r for r in rows if (r["Z"], r["N"]) not in est and r["ame"] > 0]
    out = {"n_measured": len(keep), "n_estimated_excluded": sum((r["Z"], r["N"]) in est for r in rows),
           "n_unbound_excluded": sum(r["ame"] <= 0 for r in rows)}
    for rule in rules:
        rel = [(r[rule] - r["ame"]) / r["ame"] for r in keep]
        d = {"median_abs_%": 100 * _median(abs(x) for x in rel)}
        for lo, hi in bands:
            br = [(r[rule] - r["ame"]) / r["ame"] for r in keep if lo <= r["A"] <= hi]
            d[f"A{lo}-{hi}_median"] = 100 * _median(br)
        out[rule] = d
    return out

def main() -> int:
    mp.mp.dps = 30
    q0 = +N.q_at(dps=30)
    ev = N.TetrahedralSimplicialEvaluator(q0, mp.mpf(str(N.M_E_MEV)), mp.mpf(str(N.M_P_MEV)), max_a=320)
    ame = N.ame_table()
    w_tet = ev.b_pair_mev * ev.rho_q1 ** 2
    rows = []
    for (z, n), b in sorted(ame.items(), key=lambda t: (sum(t[0]), t[0])):
        a = z + n
        if a < 2:
            continue
        out = ev.evaluate(z, n)
        comp = ev.complex_for_a(a)
        pts = ev._fcc_pts[:a]
        pp, npf = comp["p_pref"], comp["n_pref"]
        is_p = [False] * a
        for idx in (pp[:z] if z <= len(pp) else pp + npf[: z - len(pp)]):
            is_p[idx] = True
        deg = [0] * a
        for u, v, _c in comp["edge_caps"]:
            deg[u] += 1; deg[v] += 1
        cap = [min(Fraction(1), Fraction(3, max(1, d))) for d in deg]
        rmin = R.strong(ev, comp, is_p, "min") - out["coul_beta_MeV"]
        osum, ocount = octa_sum(pts, is_p, cap)
        octa = w_tet * mp.mpf(osum.numerator) / osum.denominator
        rows.append({"Z": z, "N": n, "A": a, "ame": mp.mpf(b), "geo": mp.mpf(out["b_pred_beta_MeV"]),
                     "min": rmin, "min_octa": rmin + octa, "octahedra": ocount,
                     "octa_MeV": octa})
    bands = [(2, 16), (17, 56), (57, 150), (151, 400)]
    lines = [f"{len(rows)} AME2020 entries, A ≥ 2. Relative error = (model − AME)/AME."]
    summ = {}
    for rule in ("geo", "min", "min_octa"):
        rel = [(r[rule] - r["ame"]) / r["ame"] for r in rows if r["ame"] > 0]
        s = {"mean_abs_%": 100 * _mean(abs(x) for x in rel), "median_abs_%": 100 * _median(abs(x) for x in rel)}
        for lo, hi in bands:
            br = [(r[rule] - r["ame"]) / r["ame"] for r in rows if lo <= r["A"] <= hi and r["ame"] > 0]
            s[f"A{lo}-{hi}"] = 100 * _mean(br)
            s[f"A{lo}-{hi}_median"] = 100 * _median(br)
        summ[rule] = s
        lines.append(f"- {rule:8s}: mean |err| {mp.nstr(s['mean_abs_%'], 4)} %, median {mp.nstr(s['median_abs_%'], 4)} %; band mean/median "
                     + "; ".join(f"A {lo}–{hi}: {mp.nstr(s[f'A{lo}-{hi}'], 4)}/{mp.nstr(s[f'A{lo}-{hi}_median'], 4)} %" for lo, hi in bands))
    for nuc in [(2, 2), (6, 6), (8, 8), (20, 20), (50, 70), (82, 126)]:
        r = next((x for x in rows if (x["Z"], x["N"]) == nuc), None)
        if r:
            lines.append(f"  Z={nuc[0]} N={nuc[1]}: AME {mp.nstr(r['ame'], 6)}, geo {mp.nstr(r['geo'], 6)}, min {mp.nstr(r['min'], 6)}, "
                         f"min+octa {mp.nstr(r['min_octa'], 6)} MeV ({r['octahedra']} octahedra, {mp.nstr(r['octa_MeV'], 6)} MeV)")
    lines.append("O-wig arm: 0 by the Dec 5 derivation (every diagonal tetrahedron has a same-coset pair), "
                 "so R-min + O-wig = R-min.")
    meas = measured_summary(rows, ("geo", "min", "min_octa"), N.ame_estimated(), bands)
    summ["measured_only"] = meas
    lines.append(f"Measured entries only ({meas['n_measured']}; {meas['n_estimated_excluded']} estimated and "
                 f"{meas['n_unbound_excluded']} unbound excluded), median signed error by band:")
    for rule in ("geo", "min", "min_octa"):
        d = meas[rule]
        lines.append(f"- {rule:8s}: median |err| {mp.nstr(d['median_abs_%'], 4)} %; "
                     + "; ".join(f"A {lo}–{hi}: {mp.nstr(d[f'A{lo}-{hi}_median'], 4)} %" for lo, hi in bands))
    (_HERE / "octahedron_reading.out.md").write_text("\n".join(lines) + "\n")
    atomic_write_json(_HERE / "octahedron_reading.out.json", {"summary": summ, "rows": rows}, indent=0, ensure_ascii=True, default=_mpf_strict_json_default)
    print("\n".join(lines))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
