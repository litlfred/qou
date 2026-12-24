"""Preregistered in docs/audits/length-dimensional/2026-12-12-haar-volume-factor-prereg.md (scope a)."""
import json
from qou_substrate.precision import set_compute_dps
set_compute_dps()
from qou_substrate.constants import q_at
q = q_at(); Q = 1 / q
cands = {"H1": lambda k: (1 - Q**2) / (1 - Q**(2 * k + 2)),
         "H2": lambda k: (q - 1 / q) / (q**(k + 1) - q**(-(k + 1)))}
out = {}
for name, W in cands.items():
    for N in (6, 9, 12):
        F = lambda k: k * (W(k + 1) - W(k)) + N * W(k)
        v = [F(k) for k in range(201)]
        out[f"{name}_N{N}"] = {"sign_changes": [k for k in range(200) if v[k] * v[k + 1] < 0][:5], "F_min": str(min(v))[:10]}
print(out)
json.dump(out, open("docs/audits/length-dimensional/2026-12-12-haar-volume-factor-output.json", "w"), indent=1)
