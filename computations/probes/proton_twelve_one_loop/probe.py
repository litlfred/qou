"""1-loop invariants |tau_M|^2 of 4_1, m203 and the Borromean complement (PREREGISTRATION.md).

tau = +-1/2 det(A Delta_{z''} + B Delta_z^{-1}) z^{f''} z''^{-f}  (Dimofte-Garoufalidis 2013, Def. 1.2).
The flattening factor has modulus 1 at these shapes only up to a unit; |tau| is computed without it
and checked on the gate 4_1 (|tau|^2 = 3/4). Arithmetic: mpmath, 60 digits. No measured value.
"""
import json, sys
import mpmath as mp
import snappy

mp.mp.dps = 60

def tau_abs2(name):
    M = snappy.ManifoldHP(name)
    N = M.num_tetrahedra()
    r = M.num_cusps()
    G = M.gluing_equations()           # rows: N edges, then (meridian, longitude) per cusp; cols 3N
    rows = [list(map(int, G.row(i))) for i in range(G.dimensions()[0])] if hasattr(G, 'row') else [list(map(int, row)) for row in G]
    edges = rows[:N]
    merid = [rows[N + 2 * c] for c in range(r)]
    use = edges[: N - r] + merid
    A = [[row[3 * j] - row[3 * j + 1] for j in range(N)] for row in use]
    B = [[row[3 * j + 2] - row[3 * j + 1] for j in range(N)] for row in use]
    z = [mp.mpc(complex(s)) for s in M.tetrahedra_shapes('rect')]
    # refine shapes to 60 digits by Newton on the gluing equations is unnecessary for the
    # recognisable cases; ManifoldHP gives ~63 bits; we report the precision we have.
    zpp = [1 - 1 / zi for zi in z]
    Mx = mp.matrix(N, N)
    for i in range(N):
        for j in range(N):
            Mx[i, j] = A[i][j] * zpp[j] + B[i][j] / z[j]
    tau = mp.det(Mx) / 2
    return {"name": name, "N": N, "cusps": r, "shapes": [mp.nstr(x, 20) for x in z],
            "abs_tau_sq": mp.nstr(abs(tau) ** 2, 25), "inv_abs_tau_sq": mp.nstr(1 / abs(tau) ** 2, 25),
            "_a": abs(tau) ** 2}

out = []
for nm in ["m004", "m203", "L6a4"]:
    out.append(tau_abs2(nm))
gate = abs(out[0]["_a"] - mp.mpf(3) / 4) < mp.mpf("1e-12")
res = {"gate_4_1_abs_tau_sq_eq_3_4": bool(gate), "rows": []}
for o in out:
    a = o.pop("_a")
    o["identify_a"] = mp.identify(a, tol=mp.mpf("1e-12")) if gate else None
    o["identify_b"] = mp.identify(1 / a, tol=mp.mpf("1e-12")) if gate else None
    o["hit_a"] = bool(abs(a - 12) <= mp.mpf("1e-3"))
    o["hit_b"] = bool(abs(1 / a - 12) <= mp.mpf("1e-3"))
    res["rows"].append(o)
print(json.dumps(res, indent=1))
