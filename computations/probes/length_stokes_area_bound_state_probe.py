"""Stokes-area bound-state test, preregistered in
docs/audits/length-dimensional/2026-12-12-stokes-area-bound-state-prereg.md (scope a)."""
import json
from mpmath import mpf
from qou_substrate.precision import set_compute_dps
set_compute_dps()
from qou_substrate.constants import q_at
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)
q = q_at(); a = (q**4 + q**2 + 1) / (q**2 + 1)**2; b = q**2 / (q**2 + 1)**2
W = lambda k: a * q**k + b * (-1 / q)**k
out = {"a": str(a)[:20], "b": str(b)[:20], "a+b": str(a + b)[:12]}
for N in (6, 9, 12):
    F = lambda k: k * (W(k + 1) - W(k)) + N * W(k)
    out[N] = {"int_sign_changes": [k for k in range(60) if F(k) * F(k + 1) < 0],
              "F_min_int": str(min(F(k) for k in range(61)))[:10], "F_0": str(F(0))[:8]}
print(out)
json.dump(out, open("docs/audits/length-dimensional/2026-12-12-stokes-area-bound-state-output.json", "w"), indent=1, default=_mpf_strict_json_default)
