import json, sys
from math import factorial
from mpmath import mp, mpf
sys.path.insert(0, 'computations')
from y_lambda_su_n import y_lambda_su_n
from qou_substrate.constants import q_at
from qou_substrate.precision import set_compute_dps
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)
set_compute_dps()
q = q_at()
def hook_dim(lam):
    n = sum(lam); conj = [sum(1 for r in lam if r > j) for j in range(lam[0])]
    h = 1
    for i, r in enumerate(lam):
        for j in range(r): h *= (r - j - 1) + (conj[j] - i - 1) + 1
    return factorial(n) // h
def content(lam): return sum(j - i for i, r in enumerate(lam) for j in range(r))
out = {}
for A in (2, 3, 4):
    n, N = 3 * A, 3 * A
    y = y_lambda_su_n(n, q, 2)
    ch = [(tuple(l), hook_dim(tuple(l)) * mpf(v), content(tuple(l))) for l, v in y.items() if v != 0]
    W = lambda m: sum(w * q ** (2 * c * m) for _, w, c in ch)
    F = lambda m: m * (W(m + 1) - W(m)) + N * W(m)
    vals = [F(m) for m in range(0, 51)]
    sign = [m for m in range(50) if vals[m] * vals[m + 1] < 0]
    out[A] = {"norm": str(sum(w for _, w, _ in ch)), "min_content": min(c for _, _, c in ch),
              "F_first": [str(v)[:12] for v in vals[:4]], "sign_changes": sign,
              "all_positive": all(v > 0 for v in vals)}
    print(A, out[A])
json.dump(out, open('docs/audits/length-dimensional/2026-12-12-bound-state-3A-output.json', 'w'), indent=1, default=_mpf_strict_json_default)
