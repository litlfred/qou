"""Chart probe R1-R5 for docs/audits/2026-12-07-nu-q-which-half.md section 7 (preregistered).
sympy, exact, symbolic q; no floats."""
import sympy as sp
q = sp.symbols('q', positive=True)
hq = 1 - 1/q
cq = 1/(q - 1)
res = {}
def ok(n, c):
    res[n] = bool(c); print(f"{n}: {'PASS' if c else 'FAIL'}")
nu = lambda a, c: a**2/(2*c)
charts = {'K1': (1, 1), 'K2': (1, hq), 'K3': (1/q, hq), 'K4': (hq, hq), 'K5': (1, 1/hq), "K3'": (1/q, 1)}
expect = {'K1': sp.Rational(1, 2), 'K2': 1/(2*hq), 'K3': hq*cq**2/2, 'K4': hq/2, 'K5': hq/2, "K3'": q**-2/2}
for k, (a, c) in charts.items():
    v = sp.simplify(nu(sp.sympify(a), sp.sympify(c)))
    print(k, 'nu =', sp.factor(v), ' a/c =', sp.factor(sp.sympify(a)/c))
    ok(f"R1 {k}", sp.simplify(v - expect[k]) == 0)
speed = {k: sp.simplify(sp.sympify(a)/c) for k, (a, c) in charts.items()}
ok("R2 K3 speed = c_q", sp.simplify(speed['K3'] - cq) == 0)
ok("R2 K4 speed = 1", sp.simplify(speed['K4'] - 1) == 0)
ok("R2 K1,K2,K5 speed != c_q", all(sp.simplify(speed[k] - cq) != 0 for k in ('K1', 'K2', 'K5')))
ok("R3 nu/c_q^2 (K3) = hbar_q/2", sp.simplify(nu(1/q, hq)/cq**2 - hq/2) == 0)
ok("R3 nu (K4) = hbar_q/2", sp.simplify(nu(hq, hq) - hq/2) == 0)
Re = lambda V, L, n: sp.simplify(V*L/n)
ok("R4 Re in K4 = 2", Re(1, hq, hq/2) == 2)
ok("R4 Re in K3 = 2", Re(cq, hq*cq, hq*cq**2/2) == 2)
print("R4 block's mixed Re =", sp.factor(Re(cq, hq, hq/2)))
ok("R4 mixed = 2/(q-1)", sp.simplify(Re(cq, hq, hq/2) - 2/(q - 1)) == 0)
ok("R5 a_K3^2 = q^-2 (horizontal conductance scaling of #13054 (a))", sp.simplify(sp.Rational(1)*(1/q)**2 - q**-2) == 0)
print("ALL:", res, "\nFAILS:", [k for k, v in res.items() if not v])
