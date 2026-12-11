"""Preregistered probe: docs/audits/2026-12-05-non-hyperbolic-knots-su2-bring.md section 4.
Exact Alexander polynomials (sympy integer arithmetic) + Regina Seifert recognition + SnapPy volume spread."""
import warnings; warnings.filterwarnings("ignore")
import sympy as sp, regina, snappy, spherogram, json, statistics
t = sp.symbols("t")

def burau_alex(word, n):
    # reduced-free: unreduced Burau, Alexander = det(I - reduced) (1-t)/(1-t^n); use unreduced minor trick
    M = sp.eye(n)
    for g in word:
        i = abs(g) - 1
        B = sp.eye(n)
        if g > 0:
            B[i, i] = 1 - t; B[i, i+1] = t; B[i+1, i] = 1; B[i+1, i+1] = 0
        else:
            B[i, i] = 0; B[i, i+1] = 1; B[i+1, i] = 1/t; B[i+1, i+1] = 1 - 1/t
        M = M * B
    A = (sp.eye(n) - M)[:n-1, :n-1]
    d = sp.simplify(A.det() * (1 - t) / (1 - t**n))
    d = sp.factor(sp.cancel(d))
    num = sp.numer(sp.together(d)); p = sp.Poly(sp.expand(num), t)
    # normalise: strip t powers, sign so constant term positive
    c = p.all_coeffs()[::-1]
    while c and c[0] == 0: c = c[1:]
    if c[0] < 0: c = [-x for x in c]
    return c

def cyclo(a, b):
    return sp.Poly(sp.cancel((t**(a*b)-1)*(t-1)/((t**a-1)*(t**b-1))), t).all_coeffs()[::-1]

def sfs(M):
    T = regina.Triangulation3(M)
    T.intelligentSimplify()
    s = regina.StandardTriangulation.recognise(T)
    return (s.manifold().name() if s and s.manifold() else None), T.isIrreducible() if hasattr(T,"isIrreducible") else None

out = {"A": [], "B": [], "C": []}
A = [("T(2,%d)"%n, [1]*n, 2, (2,n)) for n in range(2,8)] + [("T(3,4)", [1,2]*4, 3, (3,4)), ("T(3,5)", [1,2]*5, 3, (3,5))]
for name, w, n, (a,b) in A:
    M = spherogram.ClosedBraid(w).exterior()
    comps = len(spherogram.ClosedBraid(w).link_components)
    r = {"name": name, "components": comps}
    r["regina_sfs"] = sfs(M)[0]
    if comps == 1:
        al = burau_alex(w, n); r["alexander"] = [int(x) for x in al]; r["alexander_matches_cyclotomic"] = (al == cyclo(a,b))
    out["A"].append(r)
for k in range(2, 7):
    w = [1,-2]*k
    L = spherogram.ClosedBraid(w); vols = []
    for _ in range(25):
        M = L.exterior(); M.randomize(); vols.append(float(M.volume()))
    M0 = L.exterior()
    out["B"].append({"n": k, "components": len(L.link_components), "regina_sfs": sfs(M0)[0], "vol_mean": statistics.mean(vols),
                     "vol_rel_spread": (max(vols)-min(vols))/abs(statistics.mean(vols)) if statistics.mean(vols) else None, "vol_min": min(vols)})
for name, w in [("sigma1 sigma2 sigma1 (3 strands)", [1,2,1]), ("sigma1^3 (2 strands)", [1,1,1])]:
    M = spherogram.ClosedBraid(w).exterior()
    out["C"].append({"name": name, "components": len(spherogram.ClosedBraid(w).link_components), "regina_sfs": sfs(M)[0]})
print(json.dumps(out, indent=1))
json.dump(out, open("computations/probes/non-hyperbolic-knot-inventory.json","w"), indent=1)
