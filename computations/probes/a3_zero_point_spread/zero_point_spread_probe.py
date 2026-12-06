"""A=3 zero-point spread of site positions (see PREREGISTRATION.md). mpmath only."""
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
    f = lambda s: V(s, a) * s / (d * sig * mp.sqrt(2 * mp.pi)) * (
        mp.e ** (-(s - d) ** 2 / (2 * sig ** 2)) - mp.e ** (-(s + d) ** 2 / (2 * sig ** 2)))
    return mp.quad(f, [0, d, d + 6 * sig, d + 12 * sig])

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
json.dump(out, open(os.path.join(HERE, "zero-point-spread.witness.json"), "w"), indent=1)
