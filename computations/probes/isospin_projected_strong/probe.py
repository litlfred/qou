"""Isospin projection of the strong ground-state placement (PREREGISTRATION.md). Scope (a); nothing wired.

Uses PR #12901's probe (strong_ground_state_placement/probe.py) for the complex, weights, placement search
and the binding base. Lifted kernels are exact rationals (lift.py); weights are the base's mp values.
"""
import importlib.util, json, sys, statistics as st
from fractions import Fraction
from pathlib import Path
HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
spec = importlib.util.spec_from_file_location("gsp", HERE.parent / "strong_ground_state_placement" / "probe.py")
G = importlib.util.module_from_spec(spec); spec.loader.exec_module(G)
from lift import projected_factor, cell_op, hinge_row, project_T, lincomb  # noqa: E402
mp, P, OD, O = G.mp, G.P, G.OD, G.O
from qou_substrate.precision import set_compute_dps  # noqa: E402


def cells(a):
    """(kind, ordered sites, weight); weight None = rational 1 for the exact check."""
    comp = P.prep(a)
    out = []
    for c_, (u, v, _c) in zip(comp["cls"], comp["edge_caps"]):
        out.append(("edge", (u, v), (G.B_PN - G.B_LIKE) * P.share(G.VAR, *c_)))
    for i, j, k, c in comp["tri_caps"]:
        out.append(("face", (i, j, k), G.W_F * c))
    for i, j, k, m, c in comp["tet_caps"]:
        out.append(("tet", (i, j, k, m), G.W_T * c))
    for u, v, t1, t2, c in comp["hinge_caps"]:
        a1 = [x for x in t1 if x not in (u, v)]
        a2 = [x for x in t2 if x not in (u, v)]
        out.append(("hinge", (u, v, *a1, *a2), G.W_H * c))
    return out


def const_part(a):
    comp = P.prep(a)
    return mp.fsum(G.B_LIKE * P.share(G.VAR, *c_) for c_ in comp["cls"])


def local(s, sites):
    return sum(int(s[x]) << n for n, x in enumerate(sites))


def strong_projected(a, s):
    z = int(sum(s))
    t2 = abs(a - 2 * z)
    tot = const_part(a)
    for kind, sites, w in cells(a):
        f = projected_factor(kind, local(s, sites), a, t2)
        tot += w * mp.mpf(f.numerator) / f.denominator
    return tot


def strong_classical(a, s):
    return G.strong_mp(a, s)


# ---- E1: exact check against explicit projection, A <= 8, unit weights
def apply_cells(vec, a):
    out = {}
    for kind, sites, _w in cells(a):
        for x, amp in vec.items():
            loc = local([(x >> i) & 1 for i in range(a)], sites)
            row = hinge_row(loc) if kind == "hinge" else cell_op(kind)[1][loc]
            rest = x & ~sum(1 << t for t in sites)
            for y, b in row.items():
                zz = rest | sum(((y >> n) & 1) << t for n, t in enumerate(sites))
                out[zz] = out.get(zz, 0) + amp * b
    return out


def e1_check(amax=8):
    worst = Fraction(0)
    for a in range(2, amax + 1):
        for z in range(a + 1):
            s = G.pref_placement(a, z)
            x = sum(int(s[i]) << i for i in range(a))
            t2 = abs(a - 2 * z)
            v = {x: Fraction(1)}
            pv = project_T(v, a, t2)
            num = sum(Fraction(amp) * pv.get(y, 0) for y, amp in apply_cells(v, a).items())
            den = pv.get(x, 0)
            exact = num / den
            formula = sum(projected_factor(kind, local(s, sites), a, t2) for kind, sites, _w in cells(a))
            worst = max(worst, abs(exact - formula))
    return worst


def main():
    set_compute_dps(OD.WORK_DPS)
    worst = e1_check()
    print("E1 worst |exact - formula| =", worst, flush=True)
    mt = json.loads(OD.MASS_TABLE.read_text())["data"]
    m_p = mp.mpf(mt["summary"]["m_p_pred_MeV"])
    shell = OD.ShellAtCell(m_p, OD.Q0, OD.C_FCC)
    rows = {}
    for r in mt["rows"]:
        if r.get("B_pred_MeV") is None or int(r["A"]) < 2:
            continue
        rows[(int(r["A"]), int(r["Z"]))] = (mp.mpf(r["B_pred_MeV"]), mp.mpf(r["E_C_corpus_MeV"] or 0), mp.mpf(r["B_shell_MeV"] or 0))
    b_ame = {}
    for e in json.loads(OD.AME.read_text(), parse_float=str)["entries"]:
        z, a = int(e["Z"]), int(e["A"])
        if a >= 2 and not e.get("binding_energy_per_A_estimated") and e.get("binding_energy_per_A_keV") is not None and (a, z) in rows:
            b_ame[(a, z)] = mp.mpf(str(e["binding_energy_total_keV"])) / 1000
    keys = sorted(b_ame)
    S, Bt = {}, {}
    for i, (A, Z) in enumerate(sorted(keys, key=lambda k: -k[0])):
        bp, ec, bs = rows[(A, Z)]
        b_strong = bp - bs + ec
        ecv = OD.coulomb_site_sum(Z, A); set_compute_dps(OD.WORK_DPS)
        oct_ = O.oct_term(Z, A - Z, "OV-any"); set_compute_dps(OD.WORK_DPS)
        s0 = P.strong(Z, A - Z, "S0"); set_compute_dps(OD.WORK_DPS)
        sg, _it = G.ground_state(A, Z, G.pref_placement(A, Z))
        sc = strong_classical(A, sg)
        sp = strong_projected(A, sg)
        S[(A, Z)] = {"ground_state": sc, "projected": sp}
        pre = b_strong - s0 + sp + oct_ - ecv
        Bt[(A, Z)] = pre + shell.delta_b(Z, A - Z, pre)
        if i % 250 == 0:
            print("progress", i, len(keys), A, Z, mp.nstr(sc, 8), mp.nstr(sp, 8), flush=True)
    errs = [abs(Bt[k] - b_ame[k]) / b_ame[k] for k in keys]
    bands = {n: mp.nstr(st.mean([float((Bt[k] - b_ame[k]) / b_ame[k]) for k in keys if lo <= k[0] <= hi]) * 100, 5) for n, lo, hi in OD.BANDS}
    res = {"E1_worst_abs_diff": str(worst), "E1_pass": worst == 0,
           "binding": {"n": len(keys), "mean_abs_pct": mp.nstr(st.mean([float(e) for e in errs]) * 100, 6),
                       "median_abs_pct": mp.nstr(st.median([float(e) for e in errs]) * 100, 6), "signed_mean_pct_by_band": bands}}
    json.dump({f"{a},{z}": {k: mp.nstr(v, 12) for k, v in S[(a, z)].items()} | {"B_projected": mp.nstr(Bt[(a, z)], 12)} for a, z in keys},
              open(HERE / "strong-projected.json", "w"), indent=0)
    (HERE / "result-binding.json").write_text(json.dumps(res, indent=1) + "\n")
    print(json.dumps(res, indent=1))


if __name__ == "__main__":
    main()
