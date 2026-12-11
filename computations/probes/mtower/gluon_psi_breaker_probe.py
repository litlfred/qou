"""Gluon colour block: psi-breaker search. Pre-registration: gluon_psi_breaker_preregistration.md.
Exact (sympy Rational, q = 2). Reuses the H4 model of gluon_meson_selection_probe.py.

Run from the repository root:
    python3 computations/probes/mtower/gluon_psi_breaker_probe.py
"""
import sys
from pathlib import Path

import sympy as sp

sys.path.insert(0, str(Path(__file__).resolve().parent))
import gluon_meson_selection_probe as G  # noqa: E402

q, h = G.q, G.h
S4, IDX = G.S4, G.IDX


def kron(*ms):
    out = ms[0]
    for m in ms[1:]:
        out = sp.kronecker_product(out, m)
    return out


S = sp.Matrix([[q, 0, 0, 0], [0, 0, 1, 0], [0, 1, h, 0], [0, 0, 0, q]])   # corpus generator (f18b)
I2 = sp.eye(2)


def gens(Sm):
    return [kron(Sm, I2, I2), kron(I2, Sm, I2), kron(I2, I2, Sm)]


def rep(elem, Gs):
    """Image of an H4 element (coefficients on T_w) under T_s -> Gs[s]."""
    out = sp.zeros(16)
    for w, c in zip(S4, elem):
        if c == 0:
            continue
        M = sp.eye(16)
        for s in G.reduced_word(w):
            M = M * Gs[s]
        out += c * M
    return out


def central_idempotents():
    L = [G.ONE]
    for k in range(3):
        L.append(G.mul(G.mul(G.gen(k), L[-1]), G.gen(k)))
    z = [sum(x) for x in zip(*L)]
    Z = G.rmat(z)
    vals = sorted(Z.eigenvals().keys())
    idem = {}
    for v in vals:
        e = G.ONE
        for u in vals:
            if u != v:
                e = G.mul(e, G.add(z, G.ONE, sp.Integer(1) / (v - u), -u / (v - u)))
        idem[v] = e
    return idem


NAMES = {sp.Rational(85): "(4)", sp.Rational(85, 4): "(3,1)", sp.Rational(25, 4): "(2,2)",
         sp.Rational(85, 16): "(2,1,1)", sp.Rational(85, 64): "(1,1,1,1)"}


def main():
    idem = central_idempotents()
    # quantum trace on (C^2)^{⊗4}: K = diag(q, q^-1) per factor (q-dimension weights), normalised by [2]^4
    K = sp.diag(q, 1 / q)
    K4 = kron(K, K, K, K)
    br2 = q + 1 / q
    for label, Sm in (("B1 corpus generator S", S), ("B2 psi(S) = h - S", h * sp.eye(4) - S)):
        Gs = gens(Sm)
        # sanity: Hecke relation and braid relation hold in this representation
        assert all(sp.simplify(g * g - h * g - sp.eye(16)) == sp.zeros(16) for g in Gs)
        assert sp.simplify(Gs[0] * Gs[1] * Gs[0] - Gs[1] * Gs[0] * Gs[1]) == sp.zeros(16)
        print(f"\n== {label} ==")
        for v, e in idem.items():
            M = rep(e, Gs)
            r = M.rank()
            qtr = sp.nsimplify((K4 * M).trace() / br2 ** 4)
            print(f"  block {NAMES[v]:>9}: rank in (C^2)^⊗4 = {r:2d};  quantum-trace weight / [2]^4 = {qtr}")
    # B3: canonical trace tau_0 (coefficient of T_1) on the idempotents
    print("\n== B3 canonical trace tau_0 (coefficient of T_identity) ==")
    for v, e in idem.items():
        print(f"  block {NAMES[v]:>9}: tau_0(e) = {e[IDX[(0, 1, 2, 3)]]}")


if __name__ == "__main__":
    main()
