"""T5 of PREREGISTRATION.md: order of vanishing of 1 - T and 1 - O at q = 1 for the T4 pair. Exact."""
import json, os
import sympy as sp

q, e = sp.symbols("q e")
pair = {"[2]^2/[4]": q * (q ** 2 + 1) / (q ** 4 + 1), "[4]/(q[2]^2)": (q ** 4 + 1) / (q ** 2 * (q ** 2 + 1))}
out = {}
for name, f in pair.items():
    d = sp.factor(1 - f)
    s = sp.series((1 - f).subs(q, 1 + e), e, 0, 3).removeO()
    order = min(sp.Poly(s, e).monoms())[0]
    out[name] = {"one_minus": str(d), "series_in_q_minus_1": str(s), "order_at_q_eq_1": order}
here = os.path.dirname(os.path.abspath(__file__))
with open(os.path.join(here, "classical-limit.json"), "w") as f:
    json.dump(out, f, indent=1)
print(json.dumps(out, indent=1))
