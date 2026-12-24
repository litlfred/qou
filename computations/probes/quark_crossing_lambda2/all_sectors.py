"""Addendum 1: T1 and T2 on every weight sector of 5^{(x)4}. Exact sympy."""
import itertools, json
from pathlib import Path
import sympy as sp
from probe import W, V, sector_basis, op_matrix, colspace, restrict, invariant, distinct_roots

def run(q):
    pooled, rows = set(), []
    for wt in itertools.combinations_with_replacement(range(1, 6), 4):
        basis = sector_basis(wt); n = len(basis); I = sp.eye(n)
        R12, R23, R34 = (op_matrix(q, basis, p) for p in (0, 1, 2))
        ns = (R12 + I / q).col_join(R34 + I / q).nullspace()
        rec = {"weight": list(wt), "dim": n, "dim_S": len(ns)}
        B = R23 * R12 * R34 * R23
        if ns:
            S = sp.Matrix.hstack(*ns); BS = restrict(B, S)
            rec["S_invariant"] = BS is not None
            if BS is not None:
                r = distinct_roots(BS); pooled |= set(r); rec["roots"] = [str(x) for x in r]
        idx = {t: i for i, t in enumerate(basis)}
        gens = []
        for t in basis:
            if t[0] in W and t[1] in V and t[2] in W and t[3] in V:
                e = sp.zeros(n, 1); e[idx[t]] = 1
                gens.append((R12 - q * I) * (R34 - q * I) * e)
        if gens:
            QQ = colspace(sp.Matrix.hstack(*gens))
            rec["dim_QQ"] = QQ.shape[1]; rec["QQ_invariant"] = bool(invariant(B, QQ))
        rows.append(rec)
    return {"q": str(q), "sectors": len(rows),
            "pooled_roots": [str(x) for x in sorted(pooled, key=float)],
            "S_not_invariant": [r["weight"] for r in rows if r.get("S_invariant") is False],
            "QQ_sectors": sum(1 for r in rows if "dim_QQ" in r),
            "QQ_not_invariant": [r["weight"] for r in rows if r.get("QQ_invariant") is False],
            "rows": rows}

if __name__ == "__main__":
    res = {"description": "Addendum 1: all 70 weight sectors", "q0Anchor": "independent", "q0AnchorReason": "exact rational algebra at q = 2 and q = 3/2; never reads q0", "runs": [run(sp.Integer(2)), run(sp.Rational(3, 2))]}
    Path(__file__).with_name("quark-crossing-lambda2-all-sectors.witness.json").write_text(json.dumps(res, indent=1) + "\n")
    for r in res["runs"]:
        print(r["q"], r["sectors"], r["pooled_roots"], "S not inv:", r["S_not_invariant"], "QQ sectors:", r["QQ_sectors"], "QQ not inv:", r["QQ_not_invariant"])
