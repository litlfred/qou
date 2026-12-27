"""Exact check of the covariant one-strand operators on the mirror-invariant nucleon.

Rational arithmetic only, no measured input. The closed forms were derived by hand first
(docs/audits/2026-12-24-weak-coupling-premises.md); this script checks them on the full
64-dimensional space (spin^3) x (isospin^3) at several rational q.

Conventions: K = diag(q, 1/q), Delta E = E x K + 1 x E, Delta F = F x 1 + K^-1 x F, and the
symmetric R-check with eigenvalues q and -1/q. The mirror action is T_i = R_i x R_i^-1.
"""
import itertools
import json
import pathlib
from fractions import Fraction as Fr

import sympy as sp


def kron(*ms):
    out = sp.Matrix([[1]])
    for m in ms:
        out = sp.kronecker_product(out, m)
    return out


def run(q):
    q = sp.Rational(q.numerator, q.denominator)
    qi, h = 1 / q, q - 1 / q
    I = sp.eye(2)
    Kd = sp.diag(q, qi)
    two, three = q + qi, q**2 + 1 + qi**2
    zero, one = 0, 1
    # R-check on (++, +-, -+, --), both placements of h; keep the one that commutes with U_q.
    E = sp.Matrix([[zero, one], [zero, zero]])
    F = E.T
    dE3 = kron(E, Kd, Kd) + kron(I, E, Kd) + kron(I, I, E)
    dF3 = kron(F, I, I) + kron(Kd.inv(), F, I) + kron(Kd.inv(), Kd.inv(), F)
    # The symmetric form lives in the basis where E is rescaled by K^(1/2); equivalently use
    # E' with Delta E' = E' x k + k^-1 x E', k = K^(1/2). For rational entries take q = p^2.
    p = sp.sqrt(q)
    assert p.is_Rational
    k = sp.diag(p, 1 / p)
    ki = k.inv()
    sE = kron(E, k, k) + kron(ki, E, k) + kron(ki, ki, E)
    sF = kron(F, k, k) + kron(ki, F, k) + kron(ki, ki, F)
    sK = kron(Kd, Kd, Kd)
    Rs = [sp.Matrix([[q, 0, 0, 0], [0, a, 1, 0], [0, 1, h - a, 0], [0, 0, 0, q]]) for a in (0, h)]
    good = []
    for R in Rs:
        R1, R2 = kron(R, I), kron(I, R)
        if all((R1 * X - X * R1).is_zero_matrix and (R2 * X - X * R2).is_zero_matrix for X in (sE, sF)):
            good.append((R1, R2))
    assert len(good) == 1 or q == 1, "one placement of h commutes with the coproduct"
    R1, R2 = good[0]
    assert (R1 * R2 * R1 - R2 * R1 * R2).is_zero_matrix

    # Covariance of Z on the first strand: ad_x(A) = x1 A S(x2) for the generator E = k E'.
    bE = kron(k, k, k) * sE
    bK = sK

    def adE(A):
        return (bE * A - A * bE) * bK.inv()

    Z = sp.diag(qi, -q)
    Z1 = kron(Z, I, I)
    assert (bK * Z1 - Z1 * bK).is_zero_matrix
    assert adE(adE(Z1)).is_zero_matrix, "Z on strand 1 is a rank-one component"
    assert (Kd * Z).trace() == 0, "no scalar part"
    assert (Kd * sp.diag(1, -1)).trace() == h, "undeformed sigma_z has one unless q = 1/q"
    for site3 in (kron(I, I, Z), kron(I, I, sp.diag(q, -qi))):
        assert q == 1 or not adE(adE(site3)).is_zero_matrix, "nor is a bare operator on strand 3"

    # Mirror-fixed vectors of weight (1/2, 1/2): matrices P (spin x iso) on the 3 x 3 weight block.
    idx = [i for i, s in enumerate(itertools.product((0, 1), repeat=3)) if sum(s) == 1]
    r1, r2 = (M.extract(idx, idx) for M in (R1, R2))
    e1 = (sE * sp.eye(8)).extract([0], idx)
    P = sp.Matrix(3, 3, sp.symbols("x:9"))
    eqs = list(r1 * P * r1.inv().T - P) + list(r2 * P * r2.inv().T - P) + list(e1 * P) + list(P * e1.T)
    sol = sp.linsolve(eqs, list(P))
    vec = sp.Matrix(3, 3, list(next(iter(sol))))
    free = sorted(vec.free_symbols, key=str)
    assert len(free) == 1, "the nucleon is unique up to scale"
    v = vec.subs(free[0], 1)
    # The closed form of the state.
    u = sp.zeros(3, 1)
    w = sp.zeros(3, 1)
    names = [s for s in itertools.product((0, 1), repeat=3) if sum(s) == 1]
    for j, s in enumerate(names):
        u[j] = {(0, 1, 0): q**2, (0, 0, 1): q, (1, 0, 0): -two}[s]
        w[j] = {(0, 1, 0): 1, (0, 0, 1): -q, (1, 0, 0): 0}[s]
    match = [e for e in (1, -1)
             if sp.Matrix.hstack(sp.Matrix(list(v)), sp.Matrix(list(e * u * u.T + three * w * w.T))).rank() == 1]
    assert len(match) == 1

    z = Z1.extract(idx, idx)

    def ev(A, B):  # <p| A(spin) x B(iso) |p> / <p|p>
        return sp.simplify((v.T * A * v * B.T).trace() / (v.T * v).trace())

    one3 = sp.eye(3)
    zz, zs, zi = ev(z, z), ev(z, one3), ev(one3, z)
    # Every braid transport of the strand-1 operator has the same expectation
    # (spin moves by g, isospin by the mirror word r_i -> r_i^-1).
    pairs = [(r1, r1.inv()), (r2 * r1, r2.inv() * r1.inv()), (r1.inv(), r1), (r2 * r1.inv(), r2.inv() * r1)]
    for gs, gi in pairs:
        assert ev(gs * z * gs.inv(), gi * z * gi.inv()) == zz
        assert ev(gs * z * gs.inv(), one3) == zs
    ga = zz / (zi * qi)
    assert ga == (three**2 + 1) / (three * (three - 1))
    assert zs == zi
    assert zz == qi**2 * (three**2 + 1) / (2 * three**2)
    return {"q": str(q), "sign": match[0], "gA_over_gV": str(ga), "one_strand_charge": str(sp.simplify(zi / qi))}


out = [run(Fr(n * n, d * d)) for n, d in ((1, 1), (3, 2), (2, 3), (5, 4), (21, 20))]
pathlib.Path(__file__).with_name("result.json").write_text(json.dumps(out, indent=1) + "\n")
print(json.dumps(out, indent=1))
