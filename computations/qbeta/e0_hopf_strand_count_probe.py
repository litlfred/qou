"""T10 (post-hoc Reading, unscored): how the closure rewrite channel depends on the braid representative.

Two-variable Ocneanu trace (h, z independent): tr(x sigma_n) = z tr(x),
tr(x sigma_n^-1) = (z - h) tr(x). The h-positive part of the trace is the "rewrite channel".
Hopf link as the 2-braid sigma1^2 versus the ruled 3-braid sigma1 sigma2 sigma1 (= sigma1^2 sigma2
up to conjugation), and under one negative stabilisation.
Formed during the T7-T9 analysis, after its numbers were known: Reading only, no scoring.
"""
import json
import sympy as sp

q, H, Z = sp.symbols("q h z")
h_q = q - 1 / q
z_q = q**3 / (q**2 + 1)

tr2 = sp.expand(H * Z + 1)                 # tr(sigma1^2) = h tr(sigma1) + tr(1)
tr3 = sp.expand(Z * tr2)                    # positive stabilisation: sigma1^2 sigma2
tr4neg = sp.expand((Z - H) * tr3)           # negative stabilisation: sigma1^2 sigma2 sigma3^-1


def split(t):
    p = sp.Poly(t, H)
    hfree = p.coeff_monomial(1)
    return sp.expand(t - hfree), hfree


out = {}
for name, t in [("2-braid sigma1^2", tr2), ("3-braid ruled", tr3), ("4-braid, negative stabilisation", tr4neg)]:
    hp, hf = split(t)
    out[name] = {"trace": str(t), "h-part": str(hp), "h-free": str(hf),
                 "h-part / trace": str(sp.factor(hp / t))}

P = q**12 - 3*q**10 + 3*q**8 - 5*q**6 + 3*q**4 - 3*q**2 + 1
eps = (q**2 - 1) * P / (q**4 * (q**2 + 1)**3)
w2 = sp.factor((H * Z).subs({H: h_q, Z: z_q}))          # 2-strand rewrite weight h z
ratio = sp.factor(w2 / (q * (q - 1)))                    # (h z) / (q(q-1))
out["2-strand weight h z"] = str(w2)
out["h z / (q(q-1))"] = str(ratio)
out["h z / (q(q-1)) at q=1"] = str(ratio.subs(q, 1))
out["Q_beta/m_e, unit m_e/(h z): q->+1, q->-1"] = [str(sp.limit(eps / w2, q, 1)), str(sp.limit(eps / w2, q, -1))]
q0 = sp.Float("1.1099785827513808075916690956107688798744991218736", 50)
out["h z / (q(q-1)) at q0 (comparison only)"] = str(sp.N(ratio.subs(q, q0), 12))
print(json.dumps(out, indent=1))
