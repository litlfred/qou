"""A=3 zero-point spread of site positions (see PREREGISTRATION.md). mpmath only."""
from qou_substrate.witness import _mpf_strict_json_default
from qou_substrate.witness import q0_stamped  # noqa: E402
import sys, os, json
from qou_substrate.precision import set_compute_dps  # noqa: E402
HERE = os.path.dirname(os.path.abspath(__file__))
COMP = os.path.normpath(os.path.join(HERE, "..", ".."))
sys.path.insert(0, COMP); sys.path.insert(0, os.path.join(COMP, "..", "tools", "qou-substrate", "python"))
import mpmath as mp
set_compute_dps(30)
from coulomb_energy import LAMBDA_BAR_PI_FM as LAM, alpha_em_hbar_c_mev_fm
AHC = alpha_em_hbar_c_mev_fm()
AME = mp.mpf("0.763755")   # comparison boundary only

def V(r, a):
    if a is None:
        return AHC / r
    return AHC / r * (1 - mp.e ** (-r / a) * (1 + r / (2 * a)))

def avg(d, sig, a):
    """<V(|d+x|)>, x ~ isotropic 3D Gaussian, per-component sigma: radial formula."""
    if sig == 0:
        return V(d, a)
    # exact closed form: int_0^inf g(s)[phi(s-d)-phi(s+d)] ds, g = s V(s), phi = Gaussian density (sd sig)
    c = 1 / (d * sig * mp.sqrt(2 * mp.pi))
    def G0(m):  # int_0^inf e^{-(s-m)^2/2sig^2} ds
        return sig * mp.sqrt(mp.pi / 2) * mp.erfc(-m / (sig * mp.sqrt(2)))
    if a is None:
        return AHC * c * (G0(d) - G0(-d))
    def J0(m):  # int_0^inf e^{-(s-m)^2/2sig^2 - s/a} ds
        return (sig * mp.sqrt(mp.pi / 2) * mp.e ** (-m / a + sig ** 2 / (2 * a ** 2))
                * mp.erfc((sig ** 2 / a - m) / (sig * mp.sqrt(2))))
    def J1(m):  # same with weight s
        return m * J0(m) + sig ** 2 * mp.e ** (-m ** 2 / (2 * sig ** 2)) - sig ** 2 / a * J0(m)
    def K(m):  # int_0^inf e^{-(s-m)^2/2sig^2} e^{-s/a}(1+s/2a) ds
        return J0(m) + J1(m) / (2 * a)
    return AHC * c * ((G0(d) - G0(-d)) - (K(d) - K(-d)))

d = mp.mpf(3) / 2 * LAM
out = {"d_fm": mp.nstr(d, 8), "lambda_pi_fm": mp.nstr(LAM, 8), "arms": {}}
for name, a in (("smeared_a=lam/2", LAM / 2), ("point", None)):
    sigs = [mp.mpf(k) / 20 * LAM for k in range(0, 21)]
    vals = [avg(d, s, a) for s in sigs]
    mono = all(vals[i + 1] <= vals[i] + mp.mpf(10) ** -20 for i in range(len(vals) - 1))
    out["arms"][name] = dict(V_sigma0=mp.nstr(vals[0], 8), V_sigma_max=mp.nstr(vals[-1], 8), monotone_decreasing=bool(mono),
                             max_over_sigma=mp.nstr(max(vals), 8), reaches_AME=bool(max(vals) >= AME),
                             err_pct_sigma0=mp.nstr((vals[0] - AME) / AME * 100, 5))
    print(name, out["arms"][name], flush=True)
from qou_substrate.witness import WitnessBuilder as _WB
_payload = q0_stamped(out, "proton")
_WB.stamp_staleness_metadata(_payload, script_path=__file__, engine="mpmath", q0_anchor="proton")
json.dump(_payload, open(os.path.join(HERE, "zero-point-spread.witness.json"), "w"), indent=1, default=_mpf_strict_json_default)
