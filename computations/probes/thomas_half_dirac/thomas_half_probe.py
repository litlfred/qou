import sympy as sp, json
from pathlib import Path
from qou_substrate.witness import q0_stamped  # noqa: E402
x, y, z = sp.symbols('x y z', real=True)
m, f, k, eps = sp.symbols('m f k epsilon', positive=True)
r = sp.sqrt(x**2 + y**2 + z**2)
X = (x, y, z)
sig = [sp.Matrix([[0, 1], [1, 0]]), sp.Matrix([[0, -sp.I], [sp.I, 0]]), sp.Matrix([[1, 0], [0, -1]])]
def sdot(v, psi):  # sigma . v applied: v list of operators-as-functions on spinor
    out = sp.zeros(2, 1)
    for i in range(3): out += sig[i] * v[i](psi)
    return out
def Lop(i, psi):
    j, l = (i + 1) % 3, (i + 2) % 3
    # L_i = -i (r x grad)_i
    return (-sp.I) * (X[j] * psi.diff(X[l]) - X[l] * psi.diff(X[j]))
def sL(psi): return sum((sig[i] * Lop(i, psi) for i in range(3)), sp.zeros(2, 1))
def run(V, fv):
    g = 1 / (2*m + eps - V)
    A = [lambda p, i=i: -sp.I * p.diff(X[i]) + sp.I * m * fv * X[i] * p for i in range(3)]
    B = [lambda p, i=i: -sp.I * p.diff(X[i]) - sp.I * m * fv * X[i] * p for i in range(3)]
    def O(psi):
        inner = sdot(B, psi) * g
        return sdot(A, inner)
    # two l=1 test spinors; find sigma.L eigenvalues exactly
    psiA = sp.Matrix([x + sp.I*y, 0])          # j = l + 1/2, sigma.L = +1
    psiB = sp.Matrix([z, (x + sp.I*y)])       # candidate j = l - 1/2, sigma.L = -2
    la = sp.simplify(sL(psiA)[0] / psiA[0]); chkA = sp.simplify(sL(psiA) - la * psiA)
    lb = sp.simplify(sL(psiB)[0] / psiB[0]); chkB = sp.simplify(sL(psiB) - lb * psiB)
    assert chkA == sp.zeros(2, 1) and chkB == sp.zeros(2, 1), "test spinors are not sigma.L eigenstates"
    ev = (la, lb)
    OA, OB = O(psiA), O(psiB)
    ra = sp.simplify(OA[0] / psiA[0]); rb = sp.simplify(OB[0] / psiB[0])
    # both are eigen: O psi = (s + c*lam) psi
    c = sp.simplify((ra - rb) / (la - lb))
    return ev, c
V0 = sp.Integer(0); Vh = k * (x**2 + y**2 + z**2) / 2
res = {}
for name, V, fv in (("control f=0,V=0", V0, 0), ("vector only", Vh, 0), ("tensor only", V0, f), ("both", Vh, f)):
    ev, c = run(V, fv)
    t = sp.symbols('t', positive=True)
    ser = sp.series(c.subs(m, 1/t), t, 0, 3).removeO()
    res[name] = {"sigmaL_eigenvalues": [str(e) for e in ev], "c_exact": str(c), "c_series_in_1_over_m": str(sp.simplify(ser))}
    print(name, ev, "\n  c =", c, "\n  series:", sp.simplify(ser))
from qou_substrate.witness import WitnessBuilder as _WB
_payload = q0_stamped(res, "independent", "exact sympy Dirac/Thomas-half algebra; never reads q0")
_WB.stamp_staleness_metadata(_payload, script_path=__file__, engine="sympy", q0_anchor="independent")
json.dump(_payload, open(Path(__file__).parent / "thomas-half.witness.json", "w"), indent=1)
