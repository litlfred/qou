"""Audit for bean qou-fi1p: writhe sign of bondL vs the production bond log-form. See PREREGISTRATION.md."""
import json, pathlib
from mpmath import mp, mpf, log
from qou_substrate.constants import M_E_MEV_STR, Q_50_DIGIT_STR
from qou_substrate.precision import set_compute_dps
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)
set_compute_dps()
q = mpf(Q_50_DIGIT_STR); h = q - 1 / q; z = q**3 / (q**2 + 1)
me = mpf(M_E_MEV_STR); alpha = me / (q * (q - 1)); wr = log(1 - h)
prod = lambda d, e: -log(z + d) - (e / 2) * wr
split_prod = alpha * (prod(-h, -1) - prod(0, 1))
bondL = lambda t, s: -log(z - h * t) - s * (t - mpf(1) / 2) * wr     # s=+1: Lean as written
split_lean = alpha * (bondL(1, 1) - bondL(0, 1))
split_flip = alpha * (bondL(1, -1) - bondL(0, -1))
dL = lambda t: h / (z - h * t) + wr                                    # d/dt of flipped form
ts = [mpf(i) / 100 for i in range(101)]
res = dict(
    P1_prod_MeV=str(split_prod), P2_bondL_MeV=str(split_lean), P2_ratio=str(split_lean / split_prod),
    P3_flipped_minus_prod=str(split_flip - split_prod),
    P4_min_dLdt=str(min(dL(t) for t in ts)),
    checks=dict(P1=abs(split_prod - mpf("0.76532")) < mpf("1e-5"),
                P2=abs(split_lean - mpf("2.7288")) < mpf("1e-4"),
                P3=abs(split_flip - split_prod) < mpf("1e-30"),
                P4=min(dL(t) for t in ts) > 0))
res["checks"] = {k: bool(v) for k, v in res["checks"].items()}
print(json.dumps(res, indent=1, default=_mpf_strict_json_default))
pathlib.Path(__file__).with_name("fi1p-writhe-sign.result.json").write_text(json.dumps(res, indent=1, default=_mpf_strict_json_default))
