"""T11 (post-hoc Reading, unscored): the representative-independent rewrite channel of the Hopf link.

Invariant I(beta) = a^{e} c^{n-1} tr(beta), with a c z = 1 and c (z - h)/a = 1 so that both
stabilisations are free: a^2 = (z - h)/z, c = 1/(a z). Skein: a^-1 I(+) - a I(-) = h I(0).
I(Hopf) = a (h + 1/z) for every braid representative; its h-part is a h.
Worked out by hand during T10, before this run: Reading only.
"""
import json
import sympy as sp

q, H, Z, A = sp.symbols("q h z a")
h_q = q - 1 / q
z_q = q**3 / (q**2 + 1)
a2 = sp.factor(((Z - H) / Z).subs({H: h_q, Z: z_q}))
a_q = 1 / q**2
assert sp.simplify(a2 - a_q**2) == 0
c = 1 / (A * Z)

def inv(e, n, t):
    return sp.simplify(A**e * c**(n - 1) * t)

I2 = inv(2, 2, H * Z + 1)
I3 = inv(3, 3, H * Z**2 + Z)
assert sp.simplify(I2 - I3) == 0
I4 = inv(2, 4, sp.expand((Z - H) * Z * (H * Z + 1)))    # e = 3 - 1
I4 = sp.simplify(I4.subs(A**2, (Z - H) / Z))
I2s = sp.simplify(I2)
assert sp.simplify((I4 - I2s).subs(A, sp.sqrt((Z - H) / Z))) == 0
w = sp.factor((A * H).subs({A: a_q, H: h_q}))
P = q**12 - 3*q**10 + 3*q**8 - 5*q**6 + 3*q**4 - 3*q**2 + 1
eps = (q**2 - 1) * P / (q**4 * (q**2 + 1)**3)
ratio = sp.factor(w / (q * (q - 1)))
q0 = sp.Float("1.1099785827513808075916690956107688798744991218736", 50)
out = {
    "a^2 in convention D": str(a2),
    "I(Hopf), any representative": str(sp.expand(I2s)),
    "invariant rewrite channel a h": str(w),
    "parity under q->-q": "odd" if sp.simplify(w.subs(q, -q) + w) == 0 else "not odd",
    "a h / (q(q-1))": str(ratio), "at q=1": str(ratio.subs(q, 1)),
    "Q_beta/m_e, unit m_e/(a h): q->+1, q->-1": [str(sp.limit(eps / w, q, 1)), str(sp.limit(eps / w, q, -1))],
    "a h / (q(q-1)) at q0 (comparison only)": str(sp.N(ratio.subs(q, q0), 12)),
    "I(2-component unlink) = c": str(sp.factor((1 / (A * Z)).subs({A: a_q, Z: z_q}))),
}
print(json.dumps(out, indent=1))
