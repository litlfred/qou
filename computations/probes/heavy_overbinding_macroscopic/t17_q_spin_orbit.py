"""T17 of PREREGISTRATION.md (Addendum 14): Raychev et al. (1998) eq. 48 at q0, kappa = (q0 - 1)/2; control without q-terms."""
import json
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)
from pathlib import Path
import mpmath as mp
import sys
H = Path(__file__).resolve().parent
sys.path.insert(0, str(H.parent / "shell_coulomb_attribution")); sys.argv = ["x"]
import shell_coulomb_attribution_probe as P
mp.mp.dps = 40
Q0 = mp.mpf(P.Q0)
half, three_half = mp.mpf(1) / 2, mp.mpf(3) / 2

def levels(q, kappa, qterms=True, nmax=14):
    if qterms:
        qn = lambda x: (q ** x - q ** (-x)) / (q - 1 / q)
    out = []
    for n in range(nmax + 1):
        for l in range(n, -1, -2):
            for j2 in ([1] if l == 0 else [2 * l + 1, 2 * l - 1]):
                j = mp.mpf(j2) / 2
                if qterms:
                    e = (qn(n) * q ** (n + 1) - (q * (q - 1 / q) / qn(2)) * qn(l) * qn(l + 1)
                         - kappa * (qn(j) * qn(j + 1) - qn(l) * qn(l + 1) - qn(half) * qn(three_half)
                                    - ((q - 1 / q) ** 2 / qn(2)) * qn(l) * qn(l + 1) * qn(half) * qn(three_half)))
                else:
                    e = n - kappa * (j * (j + 1) - l * (l + 1) - mp.mpf(3) / 4)
                out.append((float(e), j2 + 1))
    out.sort()
    cum, g = 0, []
    for i in range(len(out) - 1):
        cum += out[i][1]
        if cum > 184:
            break
        g.append((out[i + 1][0] - out[i][0], cum))
    g.sort(reverse=True)
    top = [(c, round(x, 4)) for x, c in g[:10]]
    return top, sorted({2, 8, 20, 28, 50, 82, 126} & {c for c, _ in top})

kap = (Q0 - 1) / 2
res = {}
for lab, qt in (("q0_raychev_eq48", True), ("control_no_q_terms", False)):
    top, hits = levels(Q0, kap, qt)
    res[lab] = {"kappa": mp.nstr(kap, 10), "top10": top, "magic_hits": hits}
(H / "t17-q-spin-orbit.json").write_text(json.dumps(res, indent=1, default=_mpf_strict_json_default))
print(json.dumps(res, default=_mpf_strict_json_default))
