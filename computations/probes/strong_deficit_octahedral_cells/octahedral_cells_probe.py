"""Octahedral 3-cells missing from the FCC binding complex (bean qou-h1e0).

Diagnostic only; nothing is wired. Readings O-a, O-a', O-b, O-c are preregistered in
PREREGISTRATION.md. AME2020 is the comparison target only; no measured value enters the model.

1. Exact: chi(K_A) = A - E + F - T equals 1 + O_A (O_A = octahedra in the cluster) for every A.
2. Each reading adds Delta S to the production strong part; B = B_pred(production) + Delta S.
"""
from __future__ import annotations

import json
import os
import statistics as st
import sys
from qou_substrate.precision import f64_repr_strings  # noqa: E402
from qou_substrate.witness import q0_stamped  # noqa: E402

HERE = os.path.dirname(os.path.abspath(__file__))
COMP = os.path.normpath(os.path.join(HERE, "..", ".."))
sys.path[:0] = [COMP, os.path.join(COMP, "substrate"),
                os.path.join(COMP, "..", "tools", "qou-substrate", "python")]
import mpmath as mp  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402

set_compute_dps(50)
import tetrahedral_3d_simplicial_binding as TB  # noqa: E402
from q_parameter import q_at  # noqa: E402
from codata_constants import M_E_MEV  # noqa: E402

E6 = [(1, 0, 0), (-1, 0, 0), (0, 1, 0), (0, -1, 0), (0, 0, 1), (0, 0, -1)]
AXES = [((1, 0, 0), (-1, 0, 0)), ((0, 1, 0), (0, -1, 0)), ((0, 0, 1), (0, 0, -1))]


def add(c, d):
    return (c[0] + d[0], c[1] + d[1], c[2] + d[2])


def octahedra(pts_a):
    X = {p: i for i, p in enumerate(pts_a)}
    cents = {add(p, d) for p in pts_a for d in E6}
    out = []
    for c in sorted(cents):
        if all(add(c, d) in X for d in E6):
            out.append({ax: (X[add(c, ax[0])], X[add(c, ax[1])]) for ax in AXES})
    return out


def main():
    mt = json.load(open(os.path.join(COMP, "mass-table-comprehensive.witness.json")))
    s = mt["data"]["summary"]
    rows = {(int(r["Z"]), int(r["N"])): r for r in mt["data"]["rows"]}
    ame = json.load(open(os.path.join(COMP, "data", "ame2020.json")))["entries"]
    ev = TB.TetrahedralSimplicialEvaluator(q_at(50), mp.mpf(str(M_E_MEV)),
                                           mp.mpf(s["m_p_pred_MeV"]), max_a=300)
    w3 = ev.b_pair_mev * ev.rho_q1 ** 2
    chi_rows, cache, recs = [], {}, []
    for e in ame:
        Z, N, A = int(e["Z"]), int(e["N"]), int(e["A"])
        if A < 2 or e.get("binding_energy_per_A_estimated") or e.get("binding_energy_per_A_keV") is None:
            continue
        r = rows.get((Z, N))
        if not r or r.get("B_pred_MeV") is None:
            continue
        if A not in cache:
            comp = ev.complex_for_a(A)
            pts = ev._fcc_pts[:A]
            deg = [0] * A
            for u, v, _ in comp["edge_caps"]:
                deg[u] += 1; deg[v] += 1
            cap = [min(mp.mpf(1), mp.mpf(3) / max(1, d)) for d in deg]
            octs = octahedra(pts)
            chi = A - comp["E"] + comp["F"] - comp["T"]
            chi_rows.append((A, comp["E"], comp["F"], comp["T"], len(octs), chi))
            assert chi == 1 + len(octs), (A, chi, len(octs))
            cache[A] = (comp, octs, cap)
        comp, octs, cap = cache[A]
        pp, npf = comp["p_pref"], comp["n_pref"]
        isp = [False] * A
        for idx in (pp[:Z] if Z <= len(pp) else pp + npf[: Z - len(pp)]):
            isp[idx] = True
        dA = dAp = dB = dC = mp.mpf(0)
        for o in octs:
            verts = [i for pair in o.values() for i in pair]
            co = mp.fprod(cap[i] for i in verts) ** (mp.mpf(1) / 6)
            npro = sum(isp[i] for i in verts)
            if 0 < npro < 6:
                dA += co
            if npro == 3:
                dAp += co
            # O-b: triangulate around each diagonal; new tet = diagonal pair + one vertex of each
            # of the other two pairs (4 tets); count those with exactly 2 protons, average axes.
            tot = 0
            for ax, (i, j) in o.items():
                others = [p for a2, p in o.items() if a2 != ax]
                for x in others[0]:
                    for y in others[1]:
                        if isp[i] + isp[j] + isp[x] + isp[y] == 2:
                            tot += 1
            dB += co * mp.mpf(tot) / 3
            dC += 4 * co
        P = float(r["B_pred_MeV"])
        recs.append(dict(Z=Z, N=N, A=A, name=r.get("atom"),
                         B=float(e["binding_energy_total_keV"]) / 1000, P=P,
                         Oa=P + float(w3 * dA), Oap=P + float(w3 * dAp),
                         Ob=P + float(w3 * dB), Oc=P + float(w3 * dC), nO=len(octs)))
    return ev, chi_rows, recs


def table(recs):
    keys = [("P", "production"), ("Oa", "O-a"), ("Oap", "O-a'"), ("Ob", "O-b"), ("Oc", "O-c")]
    bands = [("all", 2, 999), ("A 2-16", 2, 16), ("A 17-56", 17, 56), ("A 57-150", 57, 150), ("A 151+", 151, 999)]
    out = ["| reading | " + " | ".join(f"{b} mean abs / signed" for b, _, _ in bands) + " | median abs (all) |",
           "|---|" + "---:|" * (len(bands) + 1)]
    summ = {}
    for k, lbl in keys:
        cells = []
        for b, lo, hi in bands:
            rs = [r for r in recs if lo <= r["A"] <= hi]
            e = [(r[k] - r["B"]) / r["B"] for r in rs]
            cells.append(f"{st.mean(map(abs, e))*100:.2f} % / {st.mean(e)*100:+.2f} %")
            summ[(k, b)] = (st.mean(map(abs, e)), st.mean(e))
        med = st.median([abs(r[k] - r["B"]) / r["B"] for r in recs])
        out.append(f"| {lbl} | " + " | ".join(cells) + f" | {med*100:.2f} % |")
    return "\n".join(out), summ


if __name__ == "__main__":
    ev, chi_rows, recs = main()
    tab, summ = table(recs)
    print("chi check: A E F T O chi (chi == 1 + O asserted for every A)")
    for row in chi_rows:
        if row[0] in (4, 12, 13, 16, 40, 56, 120, 208, 238, 270):
            print(row)
    print(tab)
    lm = []
    for nm in ["12C", "16O", "40Ca", "56Fe", "120Sn", "208Pb", "238U"]:
        for r in recs:
            if r["name"] == nm:
                lm.append({k: (round(r[k], 3) if isinstance(r[k], float) else r[k]) for k in r})
    for x in lm:
        print(x)
    from qou_substrate.witness import atomic_write_json
    atomic_write_json(os.path.join(HERE, "octahedral-cells.witness.json"), q0_stamped(f64_repr_strings({
        "bean": "qou-h1e0", "diagnostic_only": True,
        "chi_equals_1_plus_octahedra_all_A": True,
        "chi_rows_A_E_F_T_O_chi": chi_rows,
        "w3_MeV": mp.nstr(ev.b_pair_mev * ev.rho_q1 ** 2, 20),
        "summary": {f"{k}|{b}": {"mean_abs": v[0], "mean_signed": v[1]} for (k, b), v in summ.items()},
        "landmarks": lm, "n": len(recs),
    }), "proton"))
