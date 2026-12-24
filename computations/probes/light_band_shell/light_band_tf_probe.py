"""Light band under the TF edge rule (PREREGISTRATION-TF.md). mpmath only, scope (a), nothing wired."""
import importlib.util, json, os, sys
from pathlib import Path
HERE = Path(__file__).resolve().parent; COMP = HERE.parents[1]
spec = importlib.util.spec_from_file_location("elc", COMP / "probes/edge_link_closure/edge_link_closure_probe.py")
P = importlib.util.module_from_spec(spec); spec.loader.exec_module(P)
mp = P.mp
import pauli_ladder_conditional as PL
from coulomb_energy import HBAR_C_MEV_FM, R0_FM
from qou_substrate.witness import _mpf_strict_json_default, q0_stamped
F = lambda x: mp.mpf(str(x))
mt = json.load(open(COMP / "mass-table-comprehensive.witness.json"))["data"]["summ" "ary"]
mn = (F(mt["m_p_pred_MeV"]) + F(mt["m_n_pred_MeV"])) / 2
r0 = (mp.mpf(3) / (4 * mp.pi * mp.sqrt(2))) ** (mp.mpf(1) / 3) * (mp.mpf(3) / 2) * R0_FM
epsF = (9 * mp.pi / 8) ** (mp.mpf(2) / 3) * HBAR_C_MEV_FM ** 2 / (2 * mn * r0 ** 2)
ame = {}
for e in P.ame:
    if e.get("binding_energy_total_keV") and not e.get("binding_energy_per_A_estimated"):
        z, n = int(e["Z"]), int(e["N"])
        if 2 <= z + n <= 20 and z >= 1: ame[(z, n)] = F(e["binding_energy_total_keV"]) / 1000
keys = sorted(k for k in ame if ame[k] > 0)
tf = {k: P.Bfull(k[0], k[1], "TF") for k in keys}
tfl = {k: tf[k] - PL.ladder_shift(k[1], k[0], epsF) for k in keys}
pct = lambda t, k: 100 * abs(t[k] - ame[k]) / ame[k]
def m(t, ks): return mp.fsum(pct(t, k) for k in ks) / len(ks)
ka = keys; kb = [k for k in keys if sum(k) >= 4]
rise = m(tfl, ka) - m(tf, ka)
small = [k for k in ka if sum(k) <= 3]
share = mp.fsum(pct(tfl, k) - pct(tf, k) for k in small) / len(ka) / rise
out = {"eps_F_MeV": mp.nstr(epsF, 10), "n_a": len(ka), "n_b": len(kb), "A<=3": [f"Z{z}N{n}" for z, n in small],
       "TF_a": mp.nstr(m(tf, ka), 5), "TFL_a": mp.nstr(m(tfl, ka), 5), "TF_b": mp.nstr(m(tf, kb), 5), "TFL_b": mp.nstr(m(tfl, kb), 5),
       "share_A<=3_of_rise": mp.nstr(share, 5),
       "per_A<=3": {f"Z{z}N{n}": {"AME": mp.nstr(ame[(z, n)], 6), "TF": mp.nstr(tf[(z, n)], 6), "TFL": mp.nstr(tfl[(z, n)], 6)} for z, n in small}}
Q1 = m(tfl, ka) >= mp.mpf("1.5") * m(tf, ka); Q2 = m(tfl, kb) - m(tf, kb) < mp.mpf("1.5"); Q3 = share >= mp.mpf("0.8")
out["predictions"] = {"Q1": bool(Q1), "Q2": bool(Q2), "Q3": bool(Q3)}
json.dump(q0_stamped(out, "proton"), open(HERE / "light-band-tf.witness.json", "w"), indent=1, default=_mpf_strict_json_default)
for k, v in out.items(): print(k, v)
