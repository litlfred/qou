#!/usr/bin/env python3
"""q-Dirac curvature [c_λ]_q² vs the braiding twist defect on a block (audit D4).

Preregistered in PREREGISTRATION_q_dirac_curvature_twist_defect.md (commit e356ef4d0) before the
first run. Exact arithmetic only: Fraction matrices for the Hecke regular representation, sympy
for the symbolic identity. No float, no measured value.

H1  The right-regular matrix of the full twist Δ² = (σ₁⋯σ_{n−1})^n on H_n(q) (basis T_w,
    σ eigenvalues q, −q⁻¹) satisfies ∏_λ (Δ² − q^{2c_λ}) = 0, and dim ker(Δ² − q^{2c_λ}) =
    Σ_{c_μ = c_λ} (f^μ)², for n = 2..5 and q ∈ {2, 3/2}.
H2  (q − q⁻¹)² [c]_q² = t + t⁻¹ − 2 with t = q^{2c}, symbolically, |c| ≤ 15.
H3  t_λ = 1 iff c_λ = 0 at the test q, all λ ⊢ n ≤ 5.
"""
from __future__ import annotations

import itertools
import json
import sys
from fractions import Fraction
from math import factorial
from pathlib import Path

import sympy as sp

HERE = Path(__file__).resolve().parent
WITNESS = HERE / "q-dirac-curvature-twist-defect.witness.json"


def partitions(n, maxpart=None):
    maxpart = n if maxpart is None else maxpart
    if n == 0:
        yield ()
        return
    for k in range(min(n, maxpart), 0, -1):
        for rest in partitions(n - k, k):
            yield (k,) + rest


def content(lam):
    return sum(j - i for i, row in enumerate(lam) for j in range(row))


def n_syt(lam):
    n = sum(lam)
    conj = [sum(1 for r in lam if r > j) for j in range(lam[0])] if lam else []
    hooks = 1
    for i, row in enumerate(lam):
        for j in range(row):
            hooks *= (row - j - 1) + (conj[j] - i - 1) + 1
    return factorial(n) // hooks


def right_mult_matrix(n, i, q, perms, index):
    """Matrix of x ↦ x·T_{s_i} on basis T_w (columns = images of basis vectors)."""
    N = len(perms)
    h = q - 1 / q
    M = [[Fraction(0)] * N for _ in range(N)]
    for col, w in enumerate(perms):
        ws = list(w)
        ws[i], ws[i + 1] = ws[i + 1], ws[i]
        ws = tuple(ws)
        if w[i] < w[i + 1]:  # length goes up
            M[index[ws]][col] += 1
        else:  # T_w T_s = h T_w + T_{ws}
            M[col][col] += h
            M[index[ws]][col] += 1
    return M


def matmul(A, B):
    N = len(A)
    Bt = list(zip(*B))
    return [[sum(a * b for a, b in zip(row, colv) if a and b) for colv in Bt] for row in A]


def rank(M):
    A = [r[:] for r in M]
    rows, cols = len(A), len(A[0])
    r = 0
    for c in range(cols):
        piv = next((k for k in range(r, rows) if A[k][c] != 0), None)
        if piv is None:
            continue
        A[r], A[piv] = A[piv], A[r]
        pv = A[r][c]
        A[r] = [x / pv for x in A[r]]
        for k in range(rows):
            if k != r and A[k][c] != 0:
                f = A[k][c]
                A[k] = [x - f * y for x, y in zip(A[k], A[r])]
        r += 1
        if r == rows:
            break
    return r


def h1(n, q):
    perms = list(itertools.permutations(range(n)))
    index = {w: k for k, w in enumerate(perms)}
    N = len(perms)
    gens = [right_mult_matrix(n, i, q, perms, index) for i in range(n - 1)]
    ident = [[Fraction(int(a == b)) for b in range(N)] for a in range(N)]
    cox = ident
    for g in gens:  # right action: x·σ₁·σ₂⋯ = matrix product in this order on the right
        cox = matmul(g, cox)
    full = ident
    for _ in range(n):
        full = matmul(cox, full)
    lams = list(partitions(n))
    tvals = {}
    for lam in lams:
        tvals.setdefault(content(lam), []).append(lam)
    rows = []
    prod = ident
    ok = True
    for c, group in sorted(tvals.items()):
        t = q ** (2 * c)
        shifted = [[full[a][b] - (t if a == b else 0) for b in range(N)] for a in range(N)]
        kdim = N - rank(shifted)
        expected = sum(n_syt(m) ** 2 for m in group)
        rows.append({"content": c, "partitions": [list(m) for m in group],
                     "t": str(t), "ker_dim": kdim, "expected": expected})
        ok &= kdim == expected
        prod = matmul(shifted, prod)
    annihilates = all(x == 0 for r in prod for x in r)
    ok &= annihilates
    return ok, {"n": n, "q": str(q), "dim": N, "annihilated": annihilates, "blocks": rows}


def h2():
    q = sp.symbols("q", positive=True)
    ok = True
    for c in range(-15, 16):
        qc = (q**c - q**(-c)) / (q - 1 / q)
        lhs = (q - 1 / q) ** 2 * qc**2
        t = q ** (2 * c)
        ok &= sp.simplify(lhs - (t + 1 / t - 2)) == 0
    return ok


def h3(q):
    out = True
    for n in range(2, 6):
        for lam in partitions(n):
            c = content(lam)
            out &= ((q ** (2 * c) == 1) == (c == 0))
    return out


def main():
    results = {"H1": [], "H2": None, "H3": {}}
    all_ok = True
    for q in (Fraction(2), Fraction(3, 2)):
        for n in range(2, 6):
            ok, rec = h1(n, q)
            rec["pass"] = ok
            results["H1"].append(rec)
            all_ok &= ok
            print(f"H1 n={n} q={q}: {'PASS' if ok else 'FAIL'}", flush=True)
        r3 = h3(q)
        results["H3"][str(q)] = r3
        all_ok &= r3
        print(f"H3 q={q}: {'PASS' if r3 else 'FAIL'}")
    r2 = h2()
    results["H2"] = r2
    all_ok &= r2
    print(f"H2: {'PASS' if r2 else 'FAIL'}")
    verdict = ("[c_λ]_q² = (t_λ + t_λ⁻¹ − 2)/(q − q⁻¹)² with t_λ = q^{2c_λ} the full-twist "
               "(twist-defect) scalar on the λ block: a function of the twist defect, not the "
               "twist defect itself; zero exactly on the blocks where the defect is the identity."
               if all_ok else "a preregistered hypothesis failed; see records")
    witness = {
        "schema": "probe-witness/v1",
        "probe": "q_dirac_curvature_twist_defect_probe.py",
        "preregistration": "computations/probes/PREREGISTRATION_q_dirac_curvature_twist_defect.md",
        "arithmetic": "exact (fractions.Fraction, sympy); no float",
        "q0Anchor": "independent",
        "q0AnchorReason": "generic rational test values q = 2, 3/2; no substrate pin",
        "all_pass": all_ok,
        "verdict": verdict,
        "results": results,
    }
    WITNESS.write_text(json.dumps(witness, indent=2, ensure_ascii=False) + "\n")
    print("VERDICT:", verdict)
    return 0 if all_ok else 1


if __name__ == "__main__":
    sys.exit(main())
