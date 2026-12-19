"""1-loop invariants |tau_M|^2 of 4_1, m203 and the Borromean complement (PREREGISTRATION.md). Exact.

tau = +-1/2 det(A Delta_{z''} + B Delta_z^{-1}) z^{f''} z''^{-f}  (Dimofte-Garoufalidis 2013, Def. 1.2).
The flattening factor is dropped (it only changes the phase); |tau|^2 is exact in Q(sqrt-3) / Q(i).
Shapes are declared exactly below (the complete structures SnapPy 3.3.2 reports for its default
triangulations) and CHECKED exactly against every gluing equation (edges, meridians, longitudes) taken
as integer data from SnapPy. Arithmetic: sympy, exact. No measured value.
"""
import json
import sympy as sp
import snappy

zeta = sp.Rational(1, 2) + sp.sqrt(3) * sp.I / 2
h = sp.Rational(1, 2) + sp.I / 2
SHAPES = {
    "m004": [zeta] * 2,
    "m203": [zeta] * 4,
    "L6a4": [h, 2 * h, 2 * h, 2 * h, 2 * h, h, h, h],
}

def exact_gluing_ok(M, z):
    for a, b, c in M.gluing_equations('rect'):
        val = sp.Integer(c)
        for j in range(len(z)):
            val *= z[j] ** int(a[j]) * (1 - z[j]) ** int(b[j])
        if sp.simplify(sp.expand_complex(val) - 1) != 0:
            return False
    return True

def tau_abs2(name):
    M = snappy.Manifold(name)
    N, r = M.num_tetrahedra(), M.num_cusps()
    z = SHAPES[name]
    ok = exact_gluing_ok(M, z)
    G = M.gluing_equations()
    rows = [[int(x) for x in G[i]] for i in range(N + 2 * r)]
    use = rows[: N - r] + [rows[N + 2 * c] for c in range(r)]
    A = [[row[3 * j] - row[3 * j + 1] for j in range(N)] for row in use]
    B = [[row[3 * j + 2] - row[3 * j + 1] for j in range(N)] for row in use]
    zpp = [1 - 1 / zi for zi in z]
    Mx = sp.Matrix(N, N, lambda i, j: A[i][j] * zpp[j] + B[i][j] / z[j])
    tau = Mx.det() / 2
    a = sp.simplify(sp.expand_complex(tau * sp.conjugate(tau)))
    return name, N, r, ok, sp.simplify(a)

res = {"rows": []}
for nm in ["m004", "m203", "L6a4"]:
    name, N, r, ok, a = tau_abs2(nm)
    res["rows"].append({"name": name, "tetrahedra": N, "cusps": r, "gluing_exact": ok,
                        "abs_tau_sq": str(a), "inv_abs_tau_sq": str(sp.simplify(1 / a)),
                        "hit": bool(a == 12 or sp.simplify(1 / a) == 12)})
res["gate_4_1_abs_tau_sq_eq_3_4"] = bool(sp.simplify(sp.sympify(res["rows"][0]["abs_tau_sq"]) - sp.Rational(3, 4)) == 0)
print(json.dumps(res, indent=1))
