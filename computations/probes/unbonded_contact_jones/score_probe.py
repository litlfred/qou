"""J4-J6 of PREREGISTRATION.md (unbonded contact = 1/[2]^2 of a bond). Diagnostic only; AME2020 is the
comparison boundary; nothing enters production or a proof. mpmath; same pipeline and rows as
probes/contact_dependent_budget (B = S - C_corpus, production FCC shell ordering)."""
import sys, os, json, time
HERE = os.path.dirname(os.path.abspath(__file__))
COMPD = os.path.abspath(os.path.join(HERE, "..", ".."))
sys.path.insert(0, COMPD)
import mpmath as mp
from qou_substrate.precision import set_compute_dps  # noqa: E402
set_compute_dps(30)
from qou_substrate.witness import _mpf_strict_json_default as _mpf_json_default
import tetrahedral_3d_simplicial_binding as TB
from coulomb_energy import coulomb_energy_mev
from q_parameter import q_at
from codata_constants import M_E_MEV

summ = json.load(open(os.path.join(COMPD, "mass-table-comprehensive.witness.json")))["data"]["summary"]
ame = json.load(open(os.path.join(COMPD, "data", "ame2020.json")), parse_float=str)["entries"]
ev = TB.TetrahedralSimplicialEvaluator(q_at(85), mp.mpf(str(M_E_MEV)), mp.mpf(summ["m_p_pred_MeV"]), max_a=430)
bl = ev.b_pair_mev * ev.w_like_ratio
q0 = ev.q0
J = 1 / (q0 + 1 / q0) ** 2          # unbonded / bonded, Jones relation (Lean UnbondedContactJonesWeight)


def parts(Z, N):
    A = Z + N; c = ev.complex_for_a(A); pp, npf = c["p_pref"], c["n_pref"]; isp = [False] * A
    for i in (pp[:Z] if Z <= len(pp) else pp + npf[:Z - len(pp)]): isp[i] = True
    w = lambda u, v: ev.b_pair_mev if isp[u] != isp[v] else bl
    e1 = mp.fsum(w(u, v) for u, v, _ in c["edge_caps"])               # every contact at share 1
    ep = mp.fsum(w(u, v) * ce for u, v, ce in c["edge_caps"])          # production capped (bonded part)
    r = ev.evaluate(Z, N)
    return e1, ep, r["b_strong_MeV"] - ep, r["b_strong_MeV"]


t0 = time.time(); rows = []
for e in ame:
    if int(e["A"]) < 2 or e.get("binding_energy_per_A_estimated") or e.get("binding_energy_per_A_keV") is None: continue
    Z, N = int(e["Z"]), int(e["N"]); A = Z + N
    B = mp.mpf(str(e["binding_energy_total_keV"])) / 1000; C = mp.mpf(coulomb_energy_mev(Z, A))
    e1, ep, cells, sp_ = parts(Z, N)
    rows.append(dict(Z=Z, N=N, A=A, B=B, C=C, e1=e1, ep=ep, cells=cells, sp=sp_))
    if len(rows) % 250 == 0: print(f"{len(rows)} rows, {time.time()-t0:.0f} s", flush=True)
print(f"{len(rows)} nuclides in {time.time()-t0:.0f} s", flush=True)

ARMS = {
    "P production (capped)": lambda x: x["sp"],
    "R-b share 1/2 every contact (Conditional reference)": lambda x: x["e1"] / 2 + x["cells"],
    "J bonded cap + unbonded 1/[2]^2": lambda x: x["ep"] + J * (x["e1"] - x["ep"]) + x["cells"],
}


def semf(pairs):
    X = [mp.mpf(a) ** (-mp.mpf(1) / 3) for a, _ in pairs]; Y = [y for _, y in pairs]
    n = len(X); sx, sy = mp.fsum(X), mp.fsum(Y); sxx = mp.fsum(t * t for t in X); sxy = mp.fsum(a * b for a, b in zip(X, Y))
    sl = (n * sxy - sx * sy) / (n * sxx - sx * sx); return (sy - sl * sx) / n, -sl


big = [x for x in rows if x["A"] >= 16]
av_d, as_d = semf([(x["A"], (x["B"] + x["C"]) / x["A"]) for x in big])
he4 = next(x for x in rows if (x["Z"], x["N"]) == (2, 2))
res = {"n_rows": len(rows), "J_ratio_at_q0": mp.nstr(J, 25),
       "J5_bulk_deg12_share": mp.nstr(mp.mpf(1) / 4 + 3 * J / 4, 15),
       "J4_he4_J_minus_P_MeV": mp.nstr(ARMS["J bonded cap + unbonded 1/[2]^2"](he4) - he4["sp"], 10),
       "AME_plus_C_T1": {"a_v": mp.nstr(av_d, 6), "a_s": mp.nstr(as_d, 6), "ratio": mp.nstr(as_d / av_d, 5)}}
for name, f in ARMS.items():
    av, as_ = semf([(x["A"], f(x) / x["A"]) for x in big])
    rel = [(f(x) - x["C"] - x["B"]) / x["B"] for x in rows]
    a = sorted(abs(r) for r in rel)
    d = {"T1_a_v": mp.nstr(av, 6), "T1_a_s": mp.nstr(as_, 6), "T1_ratio": mp.nstr(as_ / av, 5),
         "mean_abs_pct": mp.nstr(100 * mp.fsum(a) / len(a), 4), "median_abs_pct": mp.nstr(100 * a[len(a) // 2], 4)}
    for lo, hi in [(2, 16), (17, 56), (57, 150), (151, 400)]:
        sel = [r for r, x in zip(rel, rows) if lo <= x["A"] <= hi]
        d[f"signed_pct_{lo}-{hi}"] = mp.nstr(100 * mp.fsum(sel) / len(sel), 4)
    res[name] = d

from qou_substrate.witness import WitnessBuilder as _WB, atomic_write_json
_w = {"probe": "unbonded_contact_jones", "beans": ["qou-h1e0"], "data": res,
      "status": "diagnostic; preregistered (PREREGISTRATION.md); nothing wired; AME comparison only",
      "scriptFile": os.path.basename(__file__)}
_WB.stamp_staleness_metadata(_w, script_path=__file__, q0_anchor="proton", q0_anchor_reason="evaluator at q_at(85), proton pin")
atomic_write_json(os.path.join(HERE, "unbonded-contact-jones.witness.json"), _w)
print(json.dumps(res, indent=2, default=_mpf_json_default))
