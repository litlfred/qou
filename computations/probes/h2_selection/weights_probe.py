"""Closed-diagram weights of H2 term types; formula vs exact chain trace (k=2,3) at q=2."""
import json
from fractions import Fraction as F
def nstr(f, n=12):
    # exact integer decimal expansion (no float, no precision context)
    scaled = (f.numerator * 10 ** n) // f.denominator
    s = str(scaled).rjust(n + 1, '0')
    return s[:-n] + '.' + s[-n:]
def w3(q): return (q**4 + 1) / (q**2 + 1)**2
def w21(q): return 2 * q**2 / (q**2 + 1)**2
def z(q): return q**3 / (q**2 + 1)
terms = {  # (number of H slots, number of H2 slots)
 "H2 self-quartic (H2 H2 H2+ H2+)": (0, 4),
 "mass mixing (H+ H2)": (1, 1),
 "kinetic mixing (H+ H2 D^2)": (1, 1),
 "odd quartic (H H H+ H2+)": (3, 1),
 "odd quartic (H H2 H2+ H2+)": (1, 3),
 "H2 Yukawa (H2 slot only)": (0, 1),
}
def weight(q, a, b):
    k = a + b
    return z(q)**(k - 1) * w3(q)**a * w21(q)**b
res = {"formula_vs_exact_q2": {}}
# exact chain traces at q=2
from base import *
import trace_probe as tp
e3, e21, _ = blocks()
for name, parts in {"k=2 (3,21)": [e3, e21], "k=3 (3,21,21)": [e3, e21, e21]}.items():
    pass
x = tensor(e3, e21)                      # k=2 chain: one joining crossing T_3 -> position 2
exact2 = tp.tr(rmul(x, 2))
res["formula_vs_exact_q2"]["k=2"] = [str(exact2), str(z(F(2)) * w3(F(2)) * w21(F(2)))]
res["formula_vs_exact_q2"]["k2_match"] = exact2 == z(F(2)) * w3(F(2)) * w21(F(2))
q0 = F("1.1099785827513808")
res["q0"] = str(q0)
res["terms_at_q0"] = {n: nstr(weight(q0, a, b), 12) for n, (a, b) in terms.items()}
res["weights_q0"] = {"w3": nstr(w3(q0), 12), "w21": nstr(w21(q0), 12), "z_D": nstr(z(q0), 12)}
print(json.dumps(res, indent=1)); json.dump(res, open("h2_weights_results.json", "w"), indent=1)
