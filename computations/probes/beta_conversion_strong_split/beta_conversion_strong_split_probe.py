"""Model's own strong-part change per beta-minus conversion, split by piece (bean qou-ymc9).

Diagnostic only. Preregistration: PREREGISTRATION.md beside this file (tests T1, T2).
For each measured transition (A,Z)->(A,Z+1): change in the edge, face, tetra and hinge sums of the
production strong part (TetrahedralSimplicialEvaluator) and in corpus Coulomb. AME values are the
comparison side only; fitted coefficients are comparison only and are wired nowhere.
mpmath throughout; float() never used.
"""
import json, os, sys
HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.abspath(os.path.join(HERE, "..", "..", ".."))
sys.path.insert(0, os.path.join(ROOT, "computations"))
import _path_bridge  # noqa: F401,E402
import mpmath as mp  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402
from mpmath import mpf, sqrt, cbrt, matrix, lu_solve, nstr  # noqa: E402
from qou_substrate.witness import atomic_write_json  # noqa: E402
import mass_table_comprehensive as mtc  # noqa: E402
from tetrahedral_3d_simplicial_binding import TetrahedralSimplicialEvaluator  # noqa: E402
from coulomb_energy import coulomb_energy_mev  # noqa: E402

PIECES = ("E", "F", "T", "H")


def pieces(ev, Z, N):
    """Same arithmetic as TetrahedralSimplicialEvaluator.evaluate, kept per piece."""
    A = Z + N
    comp = ev.complex_for_a(A)
    is_p = [False] * A
    p_pref, n_pref = comp["p_pref"], comp["n_pref"]
    if Z <= len(p_pref):
        for i in p_pref[:Z]:
            is_p[i] = True
    else:
        for i in p_pref:
            is_p[i] = True
        for i in n_pref[: Z - len(p_pref)]:
            is_p[i] = True
    b_like = ev.b_pair_mev * ev.w_like_ratio
    pn = mp.fsum(c for u, v, c in comp["edge_caps"] if is_p[u] != is_p[v])
    e = b_like * comp["sum_all_ce"] + (ev.b_pair_mev - b_like) * pn
    f = ev.b_pair_mev * ev.rho_q1 * mp.fsum(c for i, j, k, c in comp["tri_caps"] if (is_p[i] + is_p[j] + is_p[k]) in (1, 2))
    t = ev.b_pair_mev * ev.rho_q1 ** 2 * mp.fsum(c for i, j, k, m, c in comp["tet_caps"] if (is_p[i] + is_p[j] + is_p[k] + is_p[m]) == 2)
    h = ev.w_hinge * mp.fsum(c for _u, _v, t1, t2, c in comp["hinge_caps"]
                             if sum(is_p[x] for x in t1) == 2 and sum(is_p[x] for x in t2) == 2)
    return dict(E=e, F=f, T=t, H=h, C=mpf(coulomb_energy_mev(Z, A)))


def median(xs):
    s = sorted(xs); n = len(s)
    return s[n // 2] if n % 2 else (s[n // 2 - 1] + s[n // 2]) / 2


def ols(X, y):
    k = len(X[0]); XtX = matrix(k, k); Xty = matrix(k, 1)
    for row, yy in zip(X, y):
        for i in range(k):
            Xty[i] += row[i] * yy
            for j in range(k):
                XtX[i, j] += row[i] * row[j]
    c = lu_solve(XtX, Xty)
    res = [yy - sum(c[i] * row[i] for i in range(k)) for row, yy in zip(X, y)]
    return c, sqrt(sum(r ** 2 for r in res) / len(y))


def main():
    set_compute_dps(50)
    q = mtc.q_at(mtc.COMPUTE_DPS)
    m_p = mtc.borromean_mass_prediction(q, 1, 0)["m_p_pred_MeV"]
    set_compute_dps(max(mp.mp.dps, mtc.COMPUTE_DPS))
    ev = TetrahedralSimplicialEvaluator(q, mpf(str(mtc.M_E_MEV)), m_p, max_a=430)
    w = json.load(open(os.path.join(ROOT, "computations/mass-table-comprehensive.witness.json")))
    bpred = {(r["A"], r["Z"]): mpf(r["B_pred_MeV"]) for r in w["data"]["rows"] if r.get("B_pred_MeV")}
    ame = json.load(open(os.path.join(ROOT, "computations/data/ame2020.json")), parse_float=str)
    bame, meas = {}, {}
    for e in ame["entries"]:
        Z, A = int(e["Z"]), int(e["A"])
        if e.get("binding_energy_total_keV") is not None:
            bame[(A, Z)] = mpf(str(e["binding_energy_total_keV"])) / 1000
        if A >= 2 and not e.get("beta_decay_energy_estimated") and e.get("beta_decay_energy_keV") is not None:
            qv = mpf(str(e["beta_decay_energy_keV"])) / 1000
            if qv > mpf("0.01"):
                meas[(A, Z)] = qv
    rows, cache, idmax = [], {}, mpf(0)
    keys = sorted(k for k in meas if k in bpred and (k[0], k[1] + 1) in bpred and k in bame and (k[0], k[1] + 1) in bame)
    for A, Z in keys:
        for z in (Z, Z + 1):
            if (A, z) not in cache:
                cache[(A, z)] = pieces(ev, z, A - z)
        a, b = cache[(A, Z)], cache[(A, Z + 1)]
        d = {p: b[p] - a[p] for p in PIECES + ("C",)}
        dS = sum(d[p] for p in PIECES)
        ddb_model = bpred[(A, Z + 1)] - bpred[(A, Z)]
        idmax = max(idmax, abs((dS - d["C"]) - ddb_model))
        resid = ddb_model - (bame[(A, Z + 1)] - bame[(A, Z)])
        rows.append(dict(A=A, Z=Z, N=A - Z, d=d, dS=dS, resid=resid))
    n = len(rows)
    bands = [(1, 20), (20, 60), (60, 150), (150, 400)]
    band_means = {}
    for lo, hi in bands:
        S = [r for r in rows if lo <= r["A"] < hi]
        band_means[f"{lo}-{hi - 1}"] = dict(n=len(S), **{p: mp.fsum(r["d"][p] for r in S) / len(S) for p in PIECES + ("C",)},
                                            S=mp.fsum(r["dS"] for r in S) / len(S),
                                            resid=mp.fsum(r["resid"] for r in S) / len(S))
    t1 = {}
    for p in PIECES + ("S",):
        vals = [bm[p] for bm in band_means.values()]
        spread = max(vals) - min(vals); common = mp.fsum(vals) / len(vals)
        t1[p] = dict(spread=spread, common=common,
                     passes=bool(spread <= 1 and mpf("1.5") <= abs(common) <= 6))

    def shapes(A, Z):
        N = A - Z
        pr = mpf(1) if (Z % 2 == 0 and N % 2 == 0) else (mpf(-1) if (Z % 2 and N % 2) else mpf(0))
        return [mpf((N - Z) ** 2) / A, pr / sqrt(A), mpf(Z * (Z - 1)) / cbrt(A)]
    base = []
    for r in rows:
        a, b = shapes(r["A"], r["Z"]), shapes(r["A"], r["Z"] + 1)
        base.append([bb - aa for aa, bb in zip(a, b)] + [mpf(1)])
    y = [r["resid"] for r in rows]
    c0, rms0 = ols(base, y)
    t2 = {}
    for p in PIECES + ("S",):
        X = [row + [r["dS"] if p == "S" else r["d"][p]] for row, r in zip(base, rows)]
        c, rms = ols(X, y)
        t2[p] = dict(const=c[3], coeff=c[4], rms=rms, asym=c[0], pairing=c[1], coulomb=c[2],
                     passes=bool(abs(c[3]) <= 1 and mpf("0.5") <= c[4] <= 2))
    traced = [p for p in PIECES if t1[p]["passes"] and t2[p]["passes"]]
    s = lambda x: nstr(x, 6)
    out = dict(n_transitions=n, identity_max_abs_MeV=nstr(idmax, 4),
               baseline_M6=dict(asym=s(c0[0]), pairing=s(c0[1]), coulomb=s(c0[2]), const=s(c0[3]), rms=s(rms0)),
               band_means={k: {kk: (vv if isinstance(vv, int) else s(vv)) for kk, vv in v.items()} for k, v in band_means.items()},
               T1={p: dict(spread=s(v["spread"]), common=s(v["common"]), passes=v["passes"]) for p, v in t1.items()},
               T2={p: dict(const=s(v["const"]), coeff=s(v["coeff"]), asym=s(v["asym"]), pairing=s(v["pairing"]), coulomb=s(v["coulomb"]), rms=s(v["rms"]), passes=v["passes"]) for p, v in t2.items()},
               traced_to=traced,
               verdict=("constant traced to model piece(s) " + ",".join(traced)) if traced else
               "scope-(a) negative: no single piece of the production strong part supplies the per-transition constant")
    for _k, _v in out.items():
        print(_k, _v)
    checks = {"n_transitions_is_1009": n == 1009, "piece_sum_reproduces_B_pred_to_1e-5": idmax < mpf("1e-5")}
    atomic_write_json(os.path.join(HERE, "beta-conversion-strong-split.witness.json"),
                      dict(description="Model strong-part change per beta- conversion by piece (diagnostic; prereg PREREGISTRATION.md; bean qou-ymc9)",
                           q0Anchor="proton", checks=checks, allPassed=all(checks.values()), data=out),
                      indent=1, ensure_ascii=True)


if __name__ == "__main__":
    main()
