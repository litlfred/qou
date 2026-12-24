"""T12 (preregistered: docs/audits/2026-12-04-electron-unit-braid-class-preregistration.md).

The electron unit from the braid CLASS (def:mass-identity), not from a braid word.
Exact sympy. The q0 line is comparison only.
"""
import json
import sympy as sp

q, H, Z = sp.symbols("q h z")
h_q, z_q = q - 1 / q, q**3 / (q**2 + 1)
two = q + 1 / q
A = sp.sqrt((Z - H) / Z)                      # two-variable framing factor, a^2 = (z-h)/z
C = 1 / (A * Z)

# T12a: prefactor identity and electron ring mass
for n in range(1, 6):
    w = sp.symbols("w")
    assert sp.simplify((1 + q**2)**n * q**(-n) - two**n) == 0
tau_e = h_q * z_q**2 + z_q
m_e = sp.factor(two**3 * q**-6 * tau_e)
assert sp.simplify(m_e - (q**6 + q**4 + q**2 + 1) / q**6) == 0       # [4]/q^3

# T12b: class mass [2] I(beta) for three representatives of the Hopf link, two-variable lift
reps = {
    "2-braid s1^2": (2, 2, H * Z + 1),
    "3-braid s1 s2 s1": (3, 3, H * Z**2 + Z),
    "4-braid, neg. stab.": (2, 4, sp.expand((Z - H) * (H * Z**2 + Z))),
}
cls = {}
for k, (wr, n, t) in reps.items():
    cls[k] = sp.simplify(A**wr * C**(n - 1) * t)
base = cls["2-braid s1^2"]
same = all(sp.simplify(v - base) == 0 for v in cls.values())
# h-split of the invariant a(h + 1/z): rewrite part a h, free part a/z
a_q = q**-2
assert sp.simplify(((Z - H) / Z).subs({H: h_q, Z: z_q}) - a_q**2) == 0   # a = q^-2 (branch a(1) = 1)
m_rw = sp.factor(two * a_q * h_q)
m_free = sp.factor(two * a_q / z_q)
assert sp.simplify(m_rw + m_free - m_e) == 0

# T12c: fraction
f = sp.factor(m_rw / m_e)
assert sp.simplify(f - (h_q * z_q) / (h_q * z_q + 1)) == 0
u = sp.factor(f / (q * (q - 1)))
par = "even" if sp.simplify(f.subs(q, -q) - f) == 0 else "not even"

# T12d
P = q**12 - 3*q**10 + 3*q**8 - 5*q**6 + 3*q**4 - 3*q**2 + 1
eps = (q**2 - 1) * P / (q**4 * (q**2 + 1)**3)
q0 = sp.Float("1.1099785827513808075916690956107688798744991218736", 50)
out = {
    "T12a electron class mass": str(m_e),
    "T12b class invariant equal for all three representatives": same,
    "a (convention D)": str(a_q),
    "m_rw = [2] a h": str(m_rw), "m_free = [2] a / z": str(m_free),
    "T12c f": str(f), "f parity": par, "u = f/(q(q-1))": str(u), "u(1)": str(u.subs(q, 1)),
    "T12d Q_beta/m_e under m_e/f: q->+1, q->-1": [str(sp.limit(eps / f, q, 1)), str(sp.limit(eps / f, q, -1))],
    "Lambda_f / E0 = 1/u at q0 (comparison only)": str(sp.N((1 / u).subs(q, q0), 12)),
}
print(json.dumps(out, indent=1))
