"""Full impact of the one-sided weak-vertex factor and its backups on masses, binding and beta- Q (Conditional comparison, scope a).

Conditional only (class OneSidedVertexNormalised, exponent underived); scored rows are never replaced, nothing is wired.
Every m_* column of the mass table is Z m_p + N m_n - B(K) with B independent of m_n, so a neutron shift dm moves each m column by exactly
N*dm and every B column by 0 (verified in the shifted_nucleon_mass probe). A beta- transition (Z,N)->(Z+1,N-1) then has Q' = Q + dm.
Variants: factor f multiplies the scored free-neutron Q; dm = Q (f-1); m_p fixed.
Usage: variants_impact.py   (cwd repo root, PYTHONPATH=tools/qou-substrate/python:computations). Exact mpmath."""
import json, statistics as st, mpmath as mp
from qou_substrate.constants import q_at
from qou_substrate.witness import atomic_write_json as _awj, _mpf_strict_json_default as _mpfj, q0_stamped  # noqa: E402,F401
from qou_substrate.precision import set_compute_dps
import sys; sys.path.insert(0,"computations/substrate")
from codata_constants import M_P_MEV_VALIDATION as MP, M_N_MEV_VALIDATION as MN

def main():
    set_compute_dps()
    q = q_at(); o = mp.tanh(mp.log(q))
    P = json.load(open("computations/m-p-substrate-identity-50dps.witness.json"))["data"]["predictions"]
    Q0 = mp.mpf(P["Q_beta_MeV"]); mn0 = mp.mpf(P["m_n_MeV"]); mp_ = mp.mpf(P["m_p_MeV"])
    from codata_constants import M_E_MEV as _CODATA_M_E  # noqa: E402  (registry, bean qou-q5pf)
    me = +_CODATA_M_E
    mpv, mnv = mp.mpf(str(MP)), mp.mpf(str(MN))
    variants = [("scored (no factor)", mp.mpf(1)),
        ("(1+o)^-2 [primary, PR 12419]", (1+o)**-2), ("1/(1+2o) [backup]", 1/(1+2*o)), ("(1-o)^2 [backup]", (1-o)**2),
        ("(1+o)^-1 [k=1 of per-vertex rule]", 1/(1+o)), ("(1+o)^-3 [k=3]", (1+o)**-3), ("(1+o)^-4 [k=4]", (1+o)**-4)]
    rows = json.load(open("computations/mass-table-comprehensive.witness.json"))["data"]["rows"]
    R = {(int(r["Z"]), int(r["N"])): r for r in rows}
    ame = json.load(open("computations/data/ame2020.json"))
    ame = ame if isinstance(ame, list) else next(v for v in ame.values() if isinstance(v, list))
    meas = [e for e in ame if e["A"] >= 2 and not e.get("binding_energy_per_A_estimated") and e.get("binding_energy_total_keV") is not None]
    tr = []
    for e in ame:
        z, n = int(e["Z"]), int(e["N"])
        if e.get("beta_decay_energy_estimated") or e.get("beta_decay_energy_keV") is None: continue
        qq = mp.mpf(str(e["beta_decay_energy_keV"])) / 1000
        if qq > mp.mpf("0.01") and (z, n) in R and (z+1, n-1) in R and n >= 2 and z >= 1: tr.append((z, n, qq))
    print(f"o = {mp.nstr(o,12)}; scored Q = {mp.nstr(Q0,12)}; nuclei {len(meas)}; beta- transitions {len(tr)}")
    out = []
    for name, f in variants:
        dm = Q0*(f-1); Qn = Q0*f; mn = mn0+dm
        cell = {"name": name, "f": mp.nstr(f, 12), "Q": mp.nstr(Qn, 10), "dm": mp.nstr(dm, 10),
                "mn_ppm": mp.nstr((mn-mnv)/mnv*1e6, 6), "Q_ppm_vs_codata_Q": mp.nstr((Qn-(mnv-mpv-me))/(mnv-mpv-me)*1e6, 6)}
        for c in ("m_symbolic_MeV", "m_ruled_MeV"):
            rel = []
            for e in meas:
                r = R.get((int(e["Z"]), int(e["N"])))
                if r is None or r.get(c) in (None, ""): continue
                mo = e["Z"]*mpv + e["N"]*mnv - mp.mpf(str(e["binding_energy_total_keV"]))/1000
                rel.append(abs(mp.mpf(str(r[c])) + int(e["N"])*dm - mo)/mo*100)
            cell[c] = (float(sum(rel)/len(rel)), float(st.median(rel)), len(rel))
        for c in ("m_symbolic_MeV", "m_ruled_MeV"):
            rel = []
            for z, n, qq in tr:
                a, b = R[(z, n)].get(c), R[(z+1, n-1)].get(c)
                if a in (None, "") or b in (None, ""): continue
                qp = mp.mpf(str(a)) - mp.mpf(str(b)) - me + dm
                rel.append(abs(qp-qq)/qq*100)
            cell["beta_"+c] = (float(sum(rel)/len(rel)), float(st.median(rel)), len(rel))
        out.append(cell)
    print(f"{'variant':36s} {'f':>9s} {'Q MeV':>11s} {'m_n ppm':>9s} {'Q ppm':>10s} | m_symb mean/med % | m_ruled mean/med % | beta- symb mean/med % | beta- ruled mean/med %")
    for c in out:
        print(f"{c['name']:36s} {c['f']:>9s} {c['Q']:>11s} {c['mn_ppm']:>9s} {c['Q_ppm_vs_codata_Q']:>10s} | "
              f"{c['m_symbolic_MeV'][0]:.5f}/{c['m_symbolic_MeV'][1]:.5f} | {c['m_ruled_MeV'][0]:.5f}/{c['m_ruled_MeV'][1]:.5f} | "
              f"{c['beta_m_symbolic_MeV'][0]:.2f}/{c['beta_m_symbolic_MeV'][1]:.2f} | {c['beta_m_ruled_MeV'][0]:.2f}/{c['beta_m_ruled_MeV'][1]:.2f}")
    print("binding B_pred: byte-identical in every variant (B does not read m_n).")
    _awj("computations/probes/vertex_variants_impact/variants_impact.json", out, indent=1)
main()
