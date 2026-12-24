"""Discrete Yekutieli kite / tetrahedron probe for the ruled lepton words.

Exact symbolic arithmetic only (sympy over Q(q)); no numeric q0 anywhere.
Pre-registration: docs/audits/2026-11-29-nonabelian-stokes-combinatorics-preregistration.md
"""
import sympy as sp
import mpmath as mp

q, t = sp.symbols('q t', nonzero=True)
I2 = sp.eye(2)
T0 = sp.Matrix([[q, 1], [0, -1/q]])
T1 = sp.Matrix([[-1/q, 0], [1, q]])
gen = {(0, 1): T0, (0, -1): T0.inv(), (1, 1): T1, (1, -1): T1.inv()}

def rho(word):
    M = I2
    for g in word:
        M = M * gen[g]
    return M.applyfunc(sp.simplify)

s0, s1, S0, S1 = (0, 1), (1, 1), (0, -1), (1, -1)
e = [s0, s1, s0]
mu = [s0, s0, s0, s0, S1]
tau = [s0, s0, S1, s0, S1]
L = [s0, S1]
einv = [S0, S1, S0]
g = mu + einv              # mu e^-1 = s0^4 s1^-1 s0^-1 s1^-1 s0^-1 -> braid-reduce check below
out = {}

# 1. Hexagon 2-cell (braid relation) kite: boundary holonomy
hexa = rho([s0, s1, s0, S1, S0, S1])
out['hexagon_kite_boundary_holonomy_is_identity'] = hexa == I2
# quadratic (Hecke) 2-cell
out['hecke_quadratic'] = sp.simplify((T0 - q*I2)*(T0 + I2/q)) == sp.zeros(2)

# 2. centre Delta^2 = (s0 s1)^3 acts by a scalar
D2 = rho([s0, s1]*3)
out['Delta2'] = D2
# 3. word data on the (2,1) block
for name, w in [('e', e), ('mu', mu), ('tau', tau), ('L', L), ('fig8=L^2', L+L), ('g=mu e^-1', g)]:
    M = rho(w)
    out[f'tr {name}'] = sp.factor(sp.simplify(M.trace()))
    out[f'det {name}'] = sp.simplify(M.det())
# pair invariants (Fricke): tr(e mu), commutator trace
Me, Mm = rho(e), rho(mu)
comm = (Me*Mm*Me.inv()*Mm.inv()).applyfunc(sp.simplify)
out['tr(e mu)'] = sp.factor(sp.simplify((Me*Mm).trace()))
out['tr[e,mu]'] = sp.factor(sp.simplify(comm.trace()))
out['tr[e,mu]-2'] = sp.factor(sp.simplify(comm.trace() - 2))

# h-adic: h = q - 1 expansion of tr[e,mu] (rational coefficients by construction)
h = sp.symbols('h')
ser = sp.series(out['tr[e,mu]'].subs(q, 1 + h), h, 0, 5).removeO()
out['tr[e,mu] h-series'] = sp.expand(ser)

# 4. reduced Burau (t) -> Alexander polynomial of closures, exact
B0 = sp.Matrix([[-t, 1], [0, 1]])
B1 = sp.Matrix([[1, 0], [t, -t]])
bur = {(0, 1): B0, (0, -1): B0.inv(), (1, 1): B1, (1, -1): B1.inv()}
def alex(word):
    M = sp.eye(2)
    for x in word:
        M = M * bur[x]
    num = sp.factor(sp.simplify((sp.eye(2) - M).det() * (1 - t) / (1 - t**3)))
    return num
for name, w in [('e', e), ('mu', mu), ('tau', tau), ('L', L), ('L^2', L+L), ('L^3', L*3), ('g', g)]:
    out[f'Alexander(closure {name}) up to units'] = alex(w)

# 5. ideal tetrahedra of 4_1 = closure(L^2): Thurston gluing, exact shapes
z = sp.symbols('z')
# complete structure: both tetrahedra shape z, z^2 - z + 1 = 0
roots = sp.solve(z**2 - z + 1, z)
zr = [r for r in roots if sp.im(r) > 0][0]
out['4_1 shape'] = zr
out["shape z' = 1/(1-z) equals z"] = sp.simplify(1/(1 - zr) - zr) == 0
out["shape z'' = 1-1/z equals z"] = sp.simplify(1 - 1/zr - zr) == 0
out['edge eq z^2 z\' w^2 w\' (w=z) = 1'] = sp.simplify(zr**2*(1/(1-zr))*zr**2*(1/(1-zr))) == 1
# Bloch-Wigner at 80 dps (mpmath, not float64)
with mp.workdps(max(80, mp.mp.dps)):
    def D(x):
        return mp.im(mp.polylog(2, x)) + mp.arg(1 - x) * mp.log(abs(x))
    zz = mp.exp(1j * mp.pi / 3)
    vol = 2 * D(zz)
    cl2 = mp.clsin(2, mp.pi / 3)
    out['2 D(e^{i pi/3}) (80 dps)'] = mp.nstr(vol, 40)
    out['2 Cl2(pi/3)    (80 dps)'] = mp.nstr(2 * cl2, 40)
    out['|2D - 2Cl2|'] = mp.nstr(abs(vol - 2 * cl2), 5)

    for k, v in out.items():
        print(f'{k}: {v}')
