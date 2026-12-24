"""Is the degenerate quark crossing the gl5 Lambda^2 braiding? See PREREGISTRATION.md.
Exact arithmetic (sympy Rational). Writes quark-crossing-lambda2.witness.json."""
import itertools, json, sys
from pathlib import Path
import sympy as sp

W, V = (1, 2, 3), (4, 5)

def rcheck_action(q, a, b):
    """Hecke check-R on e_a (x) e_b -> dict {(c,d): coeff}. Eigenvalues q, -1/q."""
    if a == b:
        return {(a, a): q}
    if a < b:
        return {(b, a): sp.Integer(1)}
    return {(b, a): sp.Integer(1), (a, b): q - 1 / q}

def sector_basis(weight):
    return sorted(set(itertools.permutations(weight)))

def op_matrix(q, basis, pos):
    idx = {t: i for i, t in enumerate(basis)}
    M = sp.zeros(len(basis))
    for j, t in enumerate(basis):
        for (c, d), co in rcheck_action(q, t[pos], t[pos + 1]).items():
            u = list(t); u[pos], u[pos + 1] = c, d
            M[idx[tuple(u)], j] += co
    return M

def colspace(M):
    cols = M.columnspace()
    return sp.Matrix.hstack(*cols) if cols else sp.zeros(M.rows, 0)

def restrict(B, basisM):
    """Matrix of B on span(basisM) if invariant, else None."""
    try:
        X, params = basisM.gauss_jordan_solve(B * basisM)
    except ValueError:
        return None
    if params.shape[0]:
        X = X.subs({p: 0 for p in params})
    return X if sp.simplify(basisM * X - B * basisM) == sp.zeros(*basisM.shape) else None

def invariant(B, basisM):
    aug = sp.Matrix.hstack(basisM, B * basisM)
    return aug.rank() == basisM.rank()

def distinct_roots(M):
    return sorted(set(sp.nsimplify(r) for r in M.eigenvals().keys()), key=lambda r: float(r))

def run(q):
    out = {"q": str(q), "sectors": {}}
    pooled = set()
    for name, wt in [("e1+e2+e4+e5", (1, 2, 4, 5)), ("e1+e1+e4+e5", (1, 1, 4, 5)),
                     ("e1+e2+e4+e4", (1, 2, 4, 4)), ("e1+e1+e4+e4", (1, 1, 4, 4))]:
        basis = sector_basis(wt)
        n = len(basis); I = sp.eye(n)
        R12, R23, R34 = (op_matrix(q, basis, p) for p in (0, 1, 2))
        ns = (R12 + I / q).col_join(R34 + I / q).nullspace()
        S = sp.Matrix.hstack(*ns) if ns else sp.zeros(n, 0)
        B = R23 * R12 * R34 * R23
        rec = {"dim_S": S.shape[1]}
        if S.shape[1]:
            BS = restrict(B, S)
            rec["S_invariant"] = BS is not None
            if BS is not None:
                roots = distinct_roots(BS); pooled |= set(roots)
                rec["B_on_S_roots"] = [str(r) for r in roots]
        idx = {t: i for i, t in enumerate(basis)}
        gens = []
        for t in basis:
            if t[0] in W and t[1] in V and t[2] in W and t[3] in V:
                e = sp.zeros(n, 1); e[idx[t]] = 1
                gens.append((R12 - q * I) * (R34 - q * I) * e)
        QQ = colspace(sp.Matrix.hstack(*gens)) if gens else sp.zeros(n, 0)
        rec["dim_QQ"] = QQ.shape[1]
        if QQ.shape[1]:
            rec["QQ_invariant"] = bool(invariant(B, QQ))
            BQ = restrict(B, QQ)
            if BQ is not None:
                rec["B_on_QQ_roots"] = [str(r) for r in distinct_roots(BQ)]
        out["sectors"][name] = rec
    out["pooled_S_roots"] = [str(r) for r in sorted(pooled, key=float)]
    # T4 control: R_W (x) R_V on (W(x)V)(x)(W(x)V), same q
    ctrl = set()
    for wa, wb in [(1, 2), (1, 1)]:
        for va, vb in [(4, 5), (4, 4)]:
            bw = sector_basis((wa, wb)); bv = sector_basis((va, vb))
            RW = op_matrix(q, bw, 0); RV = op_matrix(q, bv, 0)
            K = sp.kronecker_product(RW, RV)
            ctrl |= set(sp.nsimplify(r) for r in K.eigenvals().keys())
    out["T4_control_roots"] = [str(r) for r in sorted(ctrl, key=float)]
    return out

if __name__ == "__main__":
    res = {"description": "Quark crossing vs gl5 Lambda^2 braiding; exact sympy; scope (a)",
           "q0Anchor": "independent",
           "q0AnchorReason": "exact rational algebra at q = 2 and q = 3/2; never reads q0",
           "runs": [run(sp.Integer(2)), run(sp.Rational(3, 2))]}
    p = Path(__file__).with_name("quark-crossing-lambda2.witness.json")
    p.write_text(json.dumps(res, indent=1) + "\n")
    print(json.dumps(res, indent=1))
