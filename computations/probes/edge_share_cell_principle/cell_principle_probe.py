"""Candidates A, B (per-edge cell shares) and diagnostic D (chordality) of PREREGISTRATION.md. mpmath only, 30 dps, scope (a), nothing wired.
Needs ../binding_error_budget/rows_cache.json. Shares are mpf throughout (no float arithmetic)."""
from qou_substrate.witness import _mpf_strict_json_default
import os, sys, json, mpmath as mp
H = os.path.dirname(os.path.abspath(__file__)); COMP = os.path.abspath(os.path.join(H, "..", ".."))
sys.path[:0] = [COMP, os.path.join(COMP, "substrate")]
from qou_substrate.precision import set_compute_dps
set_compute_dps(30)
from qou_substrate.constants import q_at, M_E_MEV
from tetrahedral_3d_simplicial_binding import TetrahedralSimplicialEvaluator as T
from mass_table_comprehensive import borromean_mass_prediction
import pauli_ladder_conditional as PL
from coulomb_energy import HBAR_C_MEV_FM, R0_FM
F = lambda x: mp.mpf(str(x))
q = q_at(30); nuc = borromean_mass_prediction(q, 1, 0)
ev = T(q, mp.mpf(str(M_E_MEV)), nuc["m_p_pred_MeV"], max_a=430)
mt = json.load(open(os.path.join(COMP, "mass-table-comprehensive.witness.json")))["data"]["summ" "ary"]
mn = (F(mt["m_p_pred_MeV"]) + F(mt["m_n_pred_MeV"])) / 2
r0 = (mp.mpf(3) / (4 * mp.pi * mp.sqrt(2))) ** (mp.mpf(1) / 3) * (mp.mpf(3) / 2) * R0_FM
epsF = (9 * mp.pi / 8) ** (mp.mpf(2) / 3) * HBAR_C_MEV_FM ** 2 / (2 * mn * r0 ** 2)
d = json.load(open(os.path.join(COMP, "probes", "binding_error_budget", "rows_cache.json"))); zD = F(d["zD"]); rows = d["rows"]
b_like = ev.b_pair_mev * ev.w_like_ratio
cc = {}
def cellinfo(A):
    if A in cc: return cc[A]
    comp = ev.complex_for_a(A); t = {}; m = {}; adj = {i: set() for i in range(A)}
    for i, j, k, _ in comp["tri_caps"]:
        for a, b in ((i, j), (i, k), (j, k)): key = (min(a, b), max(a, b)); t[key] = t.get(key, 0) + 1
    for i, j, k, l, _ in comp["tet_caps"]:
        v = (i, j, k, l)
        for x in range(4):
            for y in range(x + 1, 4): key = (min(v[x], v[y]), max(v[x], v[y])); m[key] = m.get(key, 0) + 1
    for u, v, _ in comp["edge_caps"]: adj[u].add(v); adj[v].add(u)
    cc[A] = (comp, t, m, adj); return cc[A]
def chordal(adj):  # maximum cardinality search + perfect elimination check (Tarjan-Yannakakis)
    n = len(adj); w = {v: 0 for v in adj}; done = []; pos = {}
    for _ in range(n):
        v = max((x for x in adj if x not in pos), key=lambda x: w[x]); pos[v] = len(done); done.append(v)
        for u in adj[v]:
            if u not in pos: w[u] += 1
    for v in done:
        earlier = [u for u in adj[v] if pos[u] < pos[v]]
        if earlier:
            p = max(earlier, key=lambda u: pos[u])
            if not all((u == p or u in adj[p]) for u in earlier): return False
    return True
def share(r, arm):
    Z, N = r["Z"], r["N"]; A = Z + N; comp, t, m, adj = cellinfo(A); pp, npf = comp["p_pref"], comp["n_pref"]
    is_p = [False] * A
    for i in (pp[:Z] if Z <= len(pp) else pp + npf[: Z - len(pp)]): is_p[i] = True
    num = mp.mpf(0); den = mp.mpf(0)
    for u, v, _c in comp["edge_caps"]:
        key = (min(u, v), max(u, v)); be = ev.b_pair_mev if is_p[u] != is_p[v] else b_like
        te = t.get(key, 0); me = m.get(key, 0)
        x = F(te) / 3 if arm == "A" else (F(te) / 3 - F(me) / 2)
        num += be * zD ** x; den += be
    return num / den
def stat(arm, cond):
    e = []; ep = []; bs = []
    for r in rows:
        A = r["Z"] + r["N"]
        if not cond(A): continue
        s = zD ** (F(r["n_t"]) / F(r["n_e"])) if arm == "N3" else share(r, arm)
        b = s * F(r["edge_unc"]) + F(r["face"]) + F(r["tet"]) + F(r["hinge"]) - F(r["Cc"]) + F(r["shell"]) - PL.ladder_shift(r["N"], r["Z"], epsF)
        Ba = F(r["Bame"]); e.append(b - Ba); ep.append((b - Ba) / Ba); bs.append(Ba)
    n = len(ep); sp = sorted(ep)
    return {"n": n, "mean_abs_pct": mp.nstr(100 * mp.fsum(abs(x) for x in ep) / n, 5), "weighted_abs_pct": mp.nstr(100 * mp.fsum(abs(x) for x in e) / mp.fsum(bs), 5),
            "median_signed_pct": mp.nstr(100 * sp[n // 2], 4)}
CL = {"all": lambda A: True, "light A<=8": lambda A: A <= 8, "A<=20": lambda A: A <= 20, "medium 20<A<60": lambda A: 20 < A < 60, "heavy A>=60": lambda A: A >= 60}
out = {"zD": mp.nstr(zD, 15), "bulk_analytic": {"A": mp.nstr(zD ** (mp.mpf(4) / 3), 6), "B": mp.nstr(zD ** (mp.mpf(4) / 3 - 2), 6)}}
for arm in ("N3", "A", "B"):
    for cn, f in CL.items(): out[f"{arm}|{cn}"] = stat(arm, f)
    print(arm, {k: v for k, v in out.items() if k.startswith(arm)}, flush=True)
# identity check sum_e x_e = n_t (candidate A) and max |A - N3| share difference
mx = mp.mpf(0); idn = True
for r in rows[::25]:
    A = r["Z"] + r["N"]; comp, t, m, adj = cellinfo(A)
    idn &= sum(t.get((min(u, v), max(u, v)), 0) for u, v, _ in comp["edge_caps"]) == 3 * len(comp["tri_caps"])
    mx = max(mx, share(r, "A") - zD ** (F(r["n_t"]) / F(r["n_e"])))
out["identity_sum_t_e_eq_3n_t"] = bool(idn); out["max_A_minus_N3_share"] = mp.nstr(mx, 6)
ch = {}
for A in range(2, 61):
    comp, t, m, adj = cellinfo(A); ch[A] = chordal(adj)
out["chordal_by_A"] = "".join("1" if ch[A] else "0" for A in range(2, 61))
cas = [r for r in rows if r["Z"] + r["N"] <= 60]
ce = [(100 * ((zD ** (F(r["n_t"]) / F(r["n_e"]))) * F(r["edge_unc"]) + F(r["face"]) + F(r["tet"]) + F(r["hinge"]) - F(r["Cc"]) + F(r["shell"]) - PL.ladder_shift(r["N"], r["Z"], epsF) - F(r["Bame"])) / F(r["Bame"]), ch[r["Z"] + r["N"]]) for r in cas]
ec = [abs(x) for x, c in ce if c]; en = [abs(x) for x, c in ce if not c]
out["N3_mean_abs_err_chordal_A<=60"] = mp.nstr(mp.fsum(ec) / max(1, len(ec)), 5) + f" (n={len(ec)})"
out["N3_mean_abs_err_nonchordal_A<=60"] = mp.nstr(mp.fsum(en) / max(1, len(en)), 5) + f" (n={len(en)})"
from qou_substrate.witness import q0_stamped
json.dump(q0_stamped(out, "proton"), open(os.path.join(H, "cell-principle.witness.json"), "w"), indent=1, default=_mpf_strict_json_default)
for k in ("identity_sum_t_e_eq_3n_t", "max_A_minus_N3_share", "chordal_by_A", "N3_mean_abs_err_chordal_A<=60", "N3_mean_abs_err_nonchordal_A<=60", "bulk_analytic"): print(k, out[k])
