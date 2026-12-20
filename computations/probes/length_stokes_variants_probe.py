"""Preregistered in docs/audits/length-dimensional/2026-12-12-stokes-variants-prereg.md (scope a)."""
import json
from mpmath import mpf
from qou_substrate.precision import set_compute_dps
set_compute_dps()
from qou_substrate.constants import q_at
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)
q = q_at(); a = (q**4 + q**2 + 1) / (q**2 + 1)**2; b = q**2 / (q**2 + 1)**2
def W1(A):
    e = A % 2
    return a * q**e + b * (-1 / q)**e
def W3(A):
    c = A * (A - 1) // 2
    return a * q**(A + c) + b * (-1)**A * q**(-A + c)
out = {}
for name, W in (("V1_signed", W1), ("V3_steinberg", W3)):
    for N in (6, 9, 12):
        F = lambda k: k * (W(k + 1) - W(k)) + N * W(k)
        vals = [F(k) for k in range(0, 201)]
        out[f"{name}_N{N}"] = {"sign_changes": [k for k in range(200) if vals[k] * vals[k + 1] < 0][:6],
                               "F_min": str(min(vals))[:10]}
print(out)
json.dump(out, open("docs/audits/length-dimensional/2026-12-12-stokes-variants-output.json", "w"), indent=1, default=_mpf_strict_json_default)
