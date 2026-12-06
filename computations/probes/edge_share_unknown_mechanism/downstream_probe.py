"""Downstream of the unknown-mechanism bulk share (PREREGISTRATION.md §Downstream). Scope (a), mpmath only.
(1) beta-minus and mirror displacement DeltaB errors on the 2542 table (binding differences; masses cancel);
(2) D(n alpha) = B(n alpha) - n B(4He) for n = 2..6 via the evaluator, arms P, L1, U_sqrt2."""
from qou_substrate.witness import _mpf_strict_json_default, q0_stamped
import os, sys, json
import mpmath as mp
import edge_share_unknown_mechanism_probe as E
H = E.H; COMP = E.COMP; F = E.F; rows = E.rows; zD = E.zD; ev = E.ev; q = E.q
from coulomb_energy import coulomb_energy_mev
from nuclear_shell_term import ShellTerm
import mass_table_comprehensive as M
half = mp.mpf(1) / 2
ARMS = {"P": (half, half), "L1": (zD, half), "U_sqrt2": (zD, zD ** mp.sqrt(2))}
sp = E.get_split(); R = {(r["Z"], r["N"]): r for r in rows}
def Btab(z, n, arm):
    r = R[(z, n)]; le1, ge2 = sp[(z, n)]; s1, s2 = ARMS[arm]
    return s1 * le1 + s2 * ge2 + F(r["face"]) + F(r["tet"]) + F(r["hinge"]) - F(r["Cc"]) + F(r["shell"])
def stats(errs):
    n = len(errs)
    if not n: return None
    s = sorted(abs(x) for x in errs)
    return {"n": n, "median_abs_MeV": mp.nstr(s[n // 2], 5), "mean_abs_MeV": mp.nstr(mp.fsum(s) / n, 5), "rms_MeV": mp.nstr(mp.sqrt(mp.fsum(x * x for x in errs) / n), 5)}
out = {}
BL = {"all": lambda A: True, "A<=20": lambda A: A <= 20, "20<A<60": lambda A: 20 < A < 60, "A>=60": lambda A: A >= 60}
for arm in ARMS:
    res = {}
    for bn, f in BL.items():
        qb, mir = [], []
        for (z, n), r in R.items():
            A = z + n
            if not f(A): continue
            if (z + 1, n - 1) in R:   # beta-minus Q error = dB error difference (B_d - B_p)
                qb.append((Btab(z + 1, n - 1, arm) - Btab(z, n, arm)) - (F(R[(z + 1, n - 1)]["Bame"]) - F(r["Bame"])))
            if z < n and (n, z) in R:  # mirror pair displacement B(Z,N)-B(N,Z), Z<N
                mir.append((Btab(z, n, arm) - Btab(n, z, arm)) - (F(r["Bame"]) - F(R[(n, z)]["Bame"])))
        res[bn] = {"beta_minus_dB": stats(qb), "mirror_dB": stats(mir)}
    out.setdefault("table", {})[arm] = res
    print(arm, {k: (v["beta_minus_dB"], v["mirror_dB"]) for k, v in res.items() if k in ("all",)})
# (2) alpha multiples
shell = ShellTerm(M.borromean_mass_prediction(q, 1, 0)["m_p_pred_MeV"], q)
ame = json.loads(open(os.path.join(COMP, "data", "ame2020.json")).read())["entries"]
ame_d = {(int(e["Z"]), int(e["N"])): mp.mpf(str(e["binding_energy_total_keV"])) / 1000 for e in ame if e.get("binding_energy_total_keV")}
def Bev(z, n, arm):
    from collections import defaultdict
    a = z + n; comp = E.prep(a); pp, npf = comp["p_pref"], comp["n_pref"]; is_p = [False] * a
    for i in (pp[:z] if z <= len(pp) else pp + npf[: z - len(pp)]): is_p[i] = True
    nt = defaultdict(int)
    for t in comp["tet_caps"]:
        i, j, k, m = t[:4]
        for x, y in ((i, j), (i, k), (i, m), (j, k), (j, m), (k, m)): nt[(min(x, y), max(x, y))] += 1
    b_like = ev.b_pair_mev * ev.w_like_ratio; s1, s2 = ARMS[arm]
    e = mp.fsum((s1 if nt[(min(u, v), max(u, v))] <= 1 else s2) * (ev.b_pair_mev if is_p[u] != is_p[v] else b_like) for u, v, _c in comp["edge_caps"])
    wf, wt = ev.b_pair_mev * ev.rho_q1, ev.b_pair_mev * ev.rho_q1 ** 2
    tri = wf * mp.fsum(c for i, j, k, c in comp["tri_caps"] if (is_p[i] + is_p[j] + is_p[k]) in (1, 2))
    tet = wt * mp.fsum(c for i, j, k, m, c in comp["tet_caps"] if is_p[i] + is_p[j] + is_p[k] + is_p[m] == 2)
    hin = ev.w_hinge * mp.fsum(c for _u, _v, t1, t2, c in comp["hinge_caps"] if sum(is_p[x] for x in t1) == 2 and sum(is_p[x] for x in t2) == 2)
    pre = e + tri + tet + hin - mp.mpf(coulomb_energy_mev(z, a))
    return pre + shell.delta_b(z, n, pre)
out["alpha"] = {}
f = lambda x: mp.nstr(x, 5)
for arm in ARMS:
    b4 = Bev(2, 2, arm); r = {"B4_err_pct": f(100 * (b4 - ame_d[(2, 2)]) / ame_d[(2, 2)]), "D": {}}
    for k in (2, 3, 4, 5, 6):
        bk = Bev(2 * k, 2 * k, arm); Dm = bk - k * b4; Da = ame_d[(2 * k, 2 * k)] - k * ame_d[(2, 2)]
        r["D"][str(4 * k)] = {"D_model": f(Dm), "D_AME": f(Da), "excess_MeV": f(Dm - Da), "Bnalpha_err_pct": f(100 * (bk - ame_d[(2 * k, 2 * k)]) / ame_d[(2 * k, 2 * k)])}
    out["alpha"][arm] = r; print(arm, r)
json.dump(q0_stamped(out, "proton"), open(os.path.join(H, "downstream.witness.json"), "w"), indent=1, default=_mpf_strict_json_default)
