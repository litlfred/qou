"""Where could the order-zero-E0 Q_beta excess (R = 0.8957) live? Requirement table; see addendum in the audit. Closed forms only."""
from qou_substrate.constants import Q_MP  # noqa: E402
from qou_substrate.witness import _mpf_strict_json_default
import json, pathlib
from qou_substrate.precision import set_compute_dps  # noqa: E402
import mpmath as mp
set_compute_dps(30)
q = Q_MP; x = q*q; me = mp.mpf('0.51099895069'); T = mp.mpf('0.78233343')  # T comparison only
P = x**6-3*x**5+3*x**4-5*x**3+3*x**2-3*x+1
assert abs(P-(x**3*(x-1)**3-(4*x**3-3*x**2+3*x-1))) < mp.mpf(10)**-25   # exact split of P
eps = (x-1)*P/(3*q**7)
E00 = me/(q*(q-1)); R = T/(abs(eps)*E00)
flow = (x-1)*x**3*(x-1)**3/(3*q**7); main = (x-1)*(4*x**3-3*x**2+3*x-1)/(3*q**7)
out = dict(R=str(R), eps_per_state=str(eps), flow_part=str(flow), main_part=str(main), flow_share=str(flow/abs(eps)),
           dimW_needed=str(3/R), q_power_needed=str(mp.log(1/R)/mp.log(q)))
json.dump(out, open(pathlib.Path(__file__).with_name('split_result.json'), 'w'), indent=1, default=_mpf_strict_json_default); print(json.dumps(out, indent=1, default=_mpf_strict_json_default))
