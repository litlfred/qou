import sys, json, os
from pathlib import Path
_HERE = Path(__file__).resolve().parent
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), "../../../tools/qou-substrate/python"))
from qou_substrate.precision import set_compute_dps; set_compute_dps()
from qou_substrate.constants import q_at  # proton-pinned q0 at full precision (qou-rlqb)
import mpmath as mp
from qou_substrate.witness import _mpf_strict_json_default  # mpf-safe json default (qou-rlqb)
from qou_substrate.witness import q0_stamped  # q0Anchor stamp (qou-rlqb)
q0 = q_at(); bottle = mp.mpf("878.4")
qn = lambda k, b: (b**k - b**-k)/(b - 1/b)
def g(arm, b):
    r = qn(3, b)/qn(2, b)**2
    return mp.mpf(5)/3*r if arm == "5/3" else (3 - 4/qn(3, b))*r
def V2(b): h = b - 1/b; return qn(2, b)**2/(qn(2, b)**2 + 4*h**2)
# Inputs read from the producing witness (PR 13760), not copied as literals (qou-rlqb).
_UP = json.load(open(os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "inner-gamma-w-radiative-box-beta-probe.witness.json")))["data"]
_IG, _TM = _UP["inner_gamma_w_radiative_box"], _UP["free_neutron_lifetime_matrix"]
a2pi = 1/(mp.mpf(_UP["calibration_and_electroweak_scales"]["alpha_em_inv_form_c_bloch_b3"])*2*mp.pi)
dR0 = mp.mpf(_IG["Delta_R_V_qou_pred"])
tauR1 = {"5/3": mp.mpf(_TM["sym3_5_over_3_axial_arm"]["outer_plus_inner_plus_born_delta_rc_lambda"]["tau_n_pred_s"]),
         "sharedG": mp.mpf(_TM["shared_g_qcg_axial_arm"]["outer_plus_inner_plus_born_delta_rc_lambda"]["tau_n_pred_s"])}
dRCw = {"5/3": mp.mpf(_IG["delta_RC_lambda_born_sym3"]),
        "sharedG": mp.mpf(_IG["delta_RC_lambda_born_shared_g"])}
dR = lambda arm, b: dR0 + a2pi*mp.mpf(3)/2*(g(arm, b) - g(arm, q0))
dRC = lambda arm, b: a2pi*mp.mpf(3)/4*(6/g(arm, b) - g(arm, b))
lam = lambda arm, b: g(arm, b)*(1 + dRC(arm, b))
def tau_full(arm, b):
    return tauR1[arm]*V2(q0)*(1+dR0)*(1+3*lam(arm, q0)**2)/(V2(b)*(1+dR(arm, b))*(1+3*lam(arm, b)**2))
def tau_fixed(arm, b):
    l0 = g(arm, q0)*(1+dRCw[arm]); l1 = g(arm, b)*(1+dRCw[arm])
    return tauR1[arm]*V2(q0)*(1+3*l0**2)/(V2(b)*(1+3*l1**2))
Vpdg = mp.mpf("0.97373")
# b at which the model's V_ud equals the PDG value (comparison only). Closed form:
# with x = b - 1/b, [2]_b^2 = x^2 + 4 and V2 = (x^2 + 4)/(5x^2 + 4), so
# V2 = v^2 gives x^2 = 4(1 - v^2)/(5v^2 - 1) and b = (x + sqrt(x^2 + 4))/2 (b > 1).
_x = mp.sqrt(4*(1 - Vpdg**2)/(5*Vpdg**2 - 1))
bV = (_x + mp.sqrt(_x**2 + 4))/2
out = {"bV": mp.nstr(bV, 8), "P1": {}, "H1": {}, "H2": {}, "H3": {}}
out["sanity_dRC_q0_vs_witness"] = {a: mp.nstr(dRC(a, q0)-dRCw[a], 3) for a in dRCw}
for arm in tauR1:
    tf, tx = tau_full(arm, bV), tau_fixed(arm, bV)
    out["P1"][arm] = {"tau_fixed": mp.nstr(tx, 8), "tau_bdep": mp.nstr(tf, 8), "rel_shift": mp.nstr((tf-tx)/tx, 4),
        "dR_bV": mp.nstr(dR(arm, bV), 8), "dRC_bV": mp.nstr(dRC(arm, bV), 6), "GF_rel_increase_to_close": mp.nstr(mp.sqrt(tf/bottle)-1, 4)}
A0pdg = mp.mpf("-0.11958")
A = lambda l: -2*l*(l-1)/(1+3*l*l)
for arm in tauR1:
    for bn, b in (("q0", q0), ("bV", bV)):
        for dr in ("undressed", "born"):
            l = g(arm, b)*(1 + (dRC(arm, b) if dr == "born" else 0))
            a = A(l); out["H1"][f"{arm}_{bn}_{dr}"] = {"lambda": mp.nstr(l, 6), "A0": mp.nstr(a, 6), "rel_vs_pdg": mp.nstr((a-A0pdg)/abs(A0pdg), 4), "passes_1pct": bool(abs((a-A0pdg)/A0pdg) <= mp.mpf("0.01"))}
Ft0 = mp.mpf("3043.050458105217518646381597733044940162864969511"); Ftx = mp.mpf("3072.27")
for arm in tauR1:
    for bn, b in (("q0", q0), ("bV", bV)):
        ft = Ft0*V2(q0)*(1+dR0)/(V2(b)*(1+dR(arm, b))); out["H2"][f"{arm}_{bn}"] = {"Ft": mp.nstr(ft, 8), "rel": mp.nstr((ft-Ftx)/Ftx, 4), "passes_0.3pct": bool(abs((ft-Ftx)/Ftx) <= mp.mpf("0.003"))}
for bn, b in (("q0", q0), ("bV", bV)):
    vus = mp.sqrt(1-V2(b)); out["H3"][bn] = {"V_us": mp.nstr(vus, 6), "rel_vs_0.2243": mp.nstr((vus-mp.mpf("0.2243"))/mp.mpf("0.2243"), 4)}
from qou_substrate.witness import WitnessBuilder as _WB_prov  # noqa: E402
print(json.dumps(out, indent=1, default=_mpf_strict_json_default))
_payload = _WB_prov.stamp_staleness_metadata(q0_stamped({"scriptFile": Path(__file__).name, **out}, "proton"), script_path=__file__, engine="mpmath", q0_anchor="proton")
with (_HERE / "heldout.witness.json").open("w", encoding="utf-8") as _wf:
    json.dump(_payload, _wf, indent=1, default=_mpf_strict_json_default)
