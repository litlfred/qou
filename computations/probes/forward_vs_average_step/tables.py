"""Run forward / midpoint (trapezoid) anchorings through the 14972-row mass table. Exact mpmath.
Mass column m = Z m_p + N m_n - B (B independent of m_n, m_p); a re-anchoring shifts it by Z*dp + N*dn. Binding B is byte-identical.
Usage: PYTHONPATH=tools/qou-substrate/python:computations python3 tables.py"""
import json, statistics as st
import mpmath as mp
from qou_substrate.constants import q_at
from qou_substrate.precision import set_compute_dps
set_compute_dps()
q = q_at(); o = mp.tanh(mp.log(q))
P = json.load(open("computations/m-p-substrate-identity-50dps.witness.json"))["data"]["predictions"]
mp0, mn0, Q0, M0 = (mp.mpf(P[k]) for k in ("m_p_MeV", "m_n_MeV", "Q_beta_MeV", "M_N_MeV"))
import _path_bridge  # noqa: F401
from codata_constants import M_E_MEV as _CODATA_M_E  # noqa: E402  (registry, bean qou-q5pf)
me = +_CODATA_M_E; D0 = mn0 - mp0
W = {(int(r["Z"]), int(r["N"])): r for r in json.load(open("computations/mass-table-comprehensive.witness.json"))["data"]["rows"]}
ame = json.load(open("computations/data/ame2020.json"))["entries"]
from codata_constants import M_P_MEV_VALIDATION as MPV, M_N_MEV_VALIDATION as MNV
mpv, mnv = mp.mpf(str(MPV)), mp.mpf(str(MNV))
meas = [e for e in ame if e["A"] >= 2 and not e.get("binding_energy_per_A_estimated") and e.get("binding_energy_total_keV") is not None and (int(e["Z"]), int(e["N"])) in W and W[(int(e["Z"]), int(e["N"]))].get("m_ruled_MeV") not in (None, "")]
tr = [(int(e["Z"]), int(e["N"]), mp.mpf(str(e["beta_decay_energy_keV"]))/1000) for e in ame if not e.get("beta_decay_energy_estimated") and e.get("beta_decay_energy_keV") is not None and mp.mpf(str(e["beta_decay_energy_keV"]))/1000 > mp.mpf("0.01") and (int(e["Z"]), int(e["N"])) in W and (int(e["Z"])+1, int(e["N"])-1) in W and e["N"] >= 2 and e["Z"] >= 1]
print("measured nuclei", len(meas), "beta- transitions", len(tr))
Fs = {"scored": mp.mpf(1), "(1+o)^-2": (1+o)**-2, "trapezoid ((1-o/2)/(1+o/2))^2": ((1-o/2)/(1+o/2))**2}
scen = []
for fn, F in Fs.items():
    Dp = (Q0*F + me)
    scen.append((f"forward, p pinned, F={fn}", 0, Dp - D0))
    scen.append((f"midpoint, M_N held, F={fn}", (M0 - Dp/2) - mp0, (M0 + Dp/2) - mn0))
for col in ("m_ruled_MeV", "m_symbolic_MeV"):
    print(col); print(f"{'scenario':58s} {'dm_p ppm':>9s} {'dm_n ppm':>9s} {'mean|err|%':>10s} {'median%':>8s} {'signed MeV':>10s} {'beta- med%':>10s} {'beta- mean%':>11s}")
    for name, dp, dn in scen:
        rel, sg = [], []
        for e in meas:
            z, n = int(e["Z"]), int(e["N"])
            mo = z*mpv + n*mnv - mp.mpf(str(e["binding_energy_total_keV"]))/1000
            x = mp.mpf(str(W[(z, n)][col])) + z*dp + n*dn - mo
            rel.append(abs(x)/mo*100); sg.append(x)
        br = []
        for z, n, Qo in tr:
            Qp = mp.mpf(str(W[(z, n)][col])) - mp.mpf(str(W[(z+1, n-1)][col])) - me + (dn - dp)
            br.append(abs(Qp-Qo)/Qo*100)
        print(f"{name:58s} {float(dp/mp0*1e6):9.2f} {float(dn/mn0*1e6):9.2f} {float(sum(rel)/len(rel)):10.5f} {float(st.median(rel)):8.5f} {float(sum(sg)/len(sg)):10.3f} {float(st.median(br)):10.3f} {float(sum(br)/len(br)):11.3f}")
