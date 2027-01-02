"""A=3 s-wave spread at fixed <r^2> = d^2 (see PREREGISTRATION.md). mpmath only."""
from qou_substrate.witness import _mpf_strict_json_default
from qou_substrate.witness import q0_stamped  # noqa: E402
import sys, os, json
from qou_substrate.precision import set_compute_dps  # noqa: E402
HERE = os.path.dirname(os.path.abspath(__file__))
COMP = os.path.normpath(os.path.join(HERE, "..", ".."))
sys.path.insert(0, COMP); sys.path.insert(0, os.path.join(COMP, "..", "tools", "qou-substrate", "python"))
import mpmath as mp
set_compute_dps(30)
from coulomb_energy import LAMBDA_BAR_PI_FM as LAM, alpha_em_hbar_c_mev_fm, coulomb_energy_mev
AHC = alpha_em_hbar_c_mev_fm(); AME = mp.mpf("0.763755")
def V(r, a):
    return AHC / r if a is None else AHC / r * (1 - mp.e ** (-r / a) * (1 + r / (2 * a)))
d = mp.mpf(3) / 2 * LAM; sig = d / mp.sqrt(3)
def swave(a):  # <V(|x|)>, x ~ 3D Gaussian centred 0, per-component sigma
    f = lambda r: V(r, a) * 4 * mp.pi * r ** 2 * mp.e ** (-r ** 2 / (2 * sig ** 2)) / (2 * mp.pi * sig ** 2) ** 1.5
    return mp.quad(f, [0, sig, 3 * sig, 8 * sig])
out = {"d_fm": mp.nstr(d, 8), "AME": "0.763755", "arms": {}}
for name, a in (("point", None), ("smeared_a=lam/2", LAM / 2)):
    rigid, sw = V(d, a), swave(a)
    out["arms"][name] = dict(rigid=mp.nstr(rigid, 8), swave=mp.nstr(sw, 8),
        rigid_err_pct=mp.nstr((rigid - AME) / AME * 100, 5), swave_err_pct=mp.nstr((sw - AME) / AME * 100, 5),
        bracket_AME=bool(rigid < AME < sw), swave_over_rigid=mp.nstr(sw / rigid, 6))
    print(name, out["arms"][name], flush=True)
dP1 = abs(swave(None) - mp.sqrt(6 / mp.pi) * V(d, None))
out["P1_abs_diff_quad_vs_exact"] = mp.nstr(dP1, 5)
out["P1_holds_to_1e-8"] = bool(dP1 < mp.mpf(10) ** -8)
# production q-Hankel value at A=3 (derived f, cell q0^2), for reference only
prod = coulomb_energy_mev(2, 3) - coulomb_energy_mev(1, 3)
out["production_qhankel_A3_split"] = mp.nstr(prod, 8); out["production_err_pct"] = mp.nstr((prod - AME) / AME * 100, 5)
print({k: v for k, v in out.items() if k != "arms"})
from qou_substrate.witness import WitnessBuilder as _WB
_payload = q0_stamped(out, "proton")
_WB.stamp_staleness_metadata(_payload, script_path=__file__, engine="mpmath", q0_anchor="proton")
json.dump(_payload, open(os.path.join(HERE, "swave-spread.witness.json"), "w"), indent=1, default=_mpf_strict_json_default)
