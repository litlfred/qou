"""qou-fejz T2: colour singlet/octet exponent ratio from sl_n Cartan data (exact). See PREREGISTRATION.md."""
import json, pathlib
from fractions import Fraction as F

def c_fund(n): return F(n * n - 1, n)            # <w1, w1 + 2 rho> = (n^2-1)/n
def c_adj(n): return F(2 * n)                    # <theta, theta + 2 rho> = 2n
def channels(n):
    pair = 2 * c_fund(n)
    return dict(singlet=F(0) - pair, adjoint=c_adj(n) - pair)
res = {}
for n in (2, 3):
    ch = channels(n)
    res[f"n{n}"] = dict(c_fund=str(c_fund(n)), c_adj=str(c_adj(n)), singlet=str(ch["singlet"]),
                        adjoint=str(ch["adjoint"]), ratio=str(ch["singlet"] / ch["adjoint"]))
res["checks"] = dict(
    P1=(c_fund(3) == F(8, 3) and c_adj(3) == 6 and channels(3)["singlet"] == F(-16, 3) and channels(3)["adjoint"] == F(2, 3)),
    P2=(channels(3)["singlet"] / channels(3)["adjoint"] == -8),
    P3=(channels(2)["singlet"] / channels(2)["adjoint"] == -3))
print(json.dumps(res, indent=1))
pathlib.Path(__file__).with_name("fejz-colour-casimir.result.json").write_text(json.dumps(res, indent=1))
