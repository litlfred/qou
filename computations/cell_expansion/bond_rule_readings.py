#!/usr/bin/env python3
# polynomial_q_not_applicable: evaluates production cell weights at the proton pin q_0.
"""Admissible bond rules for the port cap, on every AME2020 nuclide (STAR_CAP_PREREGISTRATION.md,
Amendment 1). Production (geometric mean of caps) vs R-prod (product) vs R-min (minimum).
Same placement, labels, cell weights and Coulomb as production; only the joint cap rule changes.
AME2020 is a comparison target only; nothing is chosen or wired."""
from __future__ import annotations

import json
import statistics as st
import sys
from fractions import Fraction
from pathlib import Path

_HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(_HERE))
import nuclear_cell_terms as N  # noqa: E402
import mpmath as mp  # noqa: E402
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)


def joint(rule, caps):
    if rule == "prod":
        r = Fraction(1)
        for c in caps:
            r *= c
        return r
    return min(caps)


def strong(ev, comp, is_p, rule):
    a = len(is_p)
    deg = [0] * a
    for u, v, _c in comp["edge_caps"]:
        deg[u] += 1; deg[v] += 1
    cap = [min(Fraction(1), Fraction(3, max(1, d))) for d in deg]
    bp = ev.b_pair_mev; bl = bp * ev.w_like_ratio
    e = sum(mp.mpf((bp if is_p[u] != is_p[v] else bl)) * mp.mpf(joint(rule, [cap[u], cap[v]]).numerator)
            / joint(rule, [cap[u], cap[v]]).denominator for u, v, _c in comp["edge_caps"])
    fsum = sum(joint(rule, [cap[i], cap[j], cap[k]]) for i, j, k, _c in comp["tri_caps"]
               if (is_p[i] + is_p[j] + is_p[k]) in (1, 2))
    tsum = sum(joint(rule, [cap[i], cap[j], cap[k], cap[m]]) for i, j, k, m, _c in comp["tet_caps"]
               if is_p[i] + is_p[j] + is_p[k] + is_p[m] == 2)
    hsum = sum(joint(rule, [cap[u], cap[v]]) for u, v, t1, t2, _c in comp["hinge_caps"]
               if sum(is_p[x] for x in t1) == 2 and sum(is_p[x] for x in t2) == 2)
    fr = lambda x: mp.mpf(Fraction(x).numerator) / Fraction(x).denominator  # noqa: E731
    return e + bp * ev.rho_q1 * fr(fsum) + bp * ev.rho_q1 ** 2 * fr(tsum) + ev.w_hinge * fr(hsum)



def measured_summary(rows, rules, est, bands):
    """Medians over measured AME2020 entries only (estimated and unbound excluded)."""
    keep = [r for r in rows if (r["Z"], r["N"]) not in est and r["ame"] > 0]
    out = {"n_measured": len(keep), "n_estimated_excluded": sum((r["Z"], r["N"]) in est for r in rows),
           "n_unbound_excluded": sum(r["ame"] <= 0 for r in rows)}
    for rule in rules:
        rel = [(r[rule] - r["ame"]) / r["ame"] for r in keep]
        d = {"median_abs_%": 100 * st.median(abs(x) for x in rel)}
        for lo, hi in bands:
            br = [(r[rule] - r["ame"]) / r["ame"] for r in keep if lo <= r["A"] <= hi]
            d[f"A{lo}-{hi}_median"] = 100 * st.median(br)
        out[rule] = d
    return out

def main() -> int:
    mp.mp.dps = 30
    q0 = +N.q_at(dps=30)
    ev = N.TetrahedralSimplicialEvaluator(q0, mp.mpf(str(N.M_E_MEV)), mp.mpf(str(N.M_P_MEV)), max_a=320)
    ame = N.ame_table()
    rows = []
    for (z, n), b in sorted(ame.items(), key=lambda t: (sum(t[0]), t[0])):
        a = z + n
        if a < 2 or z < 1 and n < 1:
            continue
        out = ev.evaluate(z, n)
        comp = ev.complex_for_a(a)
        pp, npf = comp["p_pref"], comp["n_pref"]
        is_p = [False] * a
        for idx in (pp[:z] if z <= len(pp) else pp + npf[: z - len(pp)]):
            is_p[idx] = True
        coul = out["coul_beta_MeV"]
        rec = {"Z": z, "N": n, "A": a, "ame": float(b), "geo": float(out["b_pred_beta_MeV"])}
        for rule in ("prod", "min"):
            rec[rule] = float(strong(ev, comp, is_p, rule) - coul)
        rows.append(rec)
    bands = [(2, 16), (17, 56), (57, 150), (151, 400)]
    lines = [f"{len(rows)} nuclides (AME2020, A ≥ 2). Relative error = (model − AME)/AME."]
    summ = {}
    for rule in ("geo", "prod", "min"):
        rel = [(r[rule] - r["ame"]) / r["ame"] for r in rows if r["ame"] > 0]
        s = {"mean_abs_%": 100 * st.mean(abs(x) for x in rel), "median_abs_%": 100 * st.median(abs(x) for x in rel)}
        for lo, hi in bands:
            br = [(r[rule] - r["ame"]) / r["ame"] for r in rows if lo <= r["A"] <= hi and r["ame"] > 0]
            s[f"signed_mean_%_A{lo}-{hi}"] = 100 * st.mean(br)
        summ[rule] = s
        lines.append(f"- {rule:4s}: mean |err| {s['mean_abs_%']:.2f} %, median {s['median_abs_%']:.2f} %; "
                     + "; ".join(f"A {lo}–{hi}: {s[f'signed_mean_%_A{lo}-{hi}']:+.2f} %" for lo, hi in bands))
    for nuc in [(1, 1), (1, 2), (2, 2), (6, 6), (8, 8), (20, 20), (82, 126)]:
        r = next((x for x in rows if (x["Z"], x["N"]) == nuc), None)
        if r:
            lines.append(f"  Z={nuc[0]} N={nuc[1]}: AME {r['ame']:.3f}, geo {r['geo']:.3f}, prod {r['prod']:.3f}, min {r['min']:.3f} MeV")
    meas = measured_summary(rows, ("geo", "prod", "min"), N.ame_estimated(), bands)
    summ["measured_only"] = meas
    lines.append(f"Measured entries only ({meas['n_measured']}; {meas['n_estimated_excluded']} estimated and "
                 f"{meas['n_unbound_excluded']} unbound excluded), median signed error by band:")
    for rule in ("geo", "prod", "min"):
        d = meas[rule]
        lines.append(f"- {rule:8s}: median |err| {d['median_abs_%']:.2f} %; "
                     + "; ".join(f"A {lo}–{hi}: {d[f'A{lo}-{hi}_median']:+.2f} %" for lo, hi in bands))
    (_HERE / "bond_rule_readings.out.md").write_text("\n".join(lines) + "\n")
    (_HERE / "bond_rule_readings.out.json").write_text(json.dumps({"summary": summ, "rows": rows}, indent=0, default=_mpf_strict_json_default))
    print("\n".join(lines))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
