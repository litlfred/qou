"""F6b: identify the links in the nucleon lift (owner 2026-11-30: q-Jacobi / q-Bessel recurrences?).

Each nucleon element is a weighted sum of braid closures (sign-weighted lift). We compute, exactly in
sympy, the framing-normalised colour-1 invariant V(L) = [2]^n q^(-2 wr) tau(beta) of each closure
(convention D, Temperley-Lieb rep on (C^2)^n with K = diag(1, q^-2)), with the number of components and
the writhe, to identify the links (torus / twist families have q-hypergeometric coloured Jones).

Run from the repository root:
    python3 computations/probes/mtower/f6b_link_id_probe.py
"""
import sys
from pathlib import Path

import sympy as sp

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import f3_presentation_invariance_probe as F  # noqa: E402
import f6b_colored_trace_probe as C  # noqa: E402
import f6b_tower_variants_probe as TV  # noqa: E402

M, X = F.M, F.X
q = sp.symbols("q", positive=True)
E2 = sp.Matrix([[0, 0, 0, 0], [0, q, -1, 0], [0, -1, 1 / q, 0], [0, 0, 0, 0]])
RP = q * sp.eye(4) - E2
RM = sp.eye(4) / q - E2


def op(Mloc, i, n):
    return sp.kronecker_product(sp.kronecker_product(sp.eye(2 ** i), Mloc), sp.eye(2 ** (n - i - 2)))


def V(word, n):
    T = sp.eye(2 ** n)
    for g, s in word:
        T = T * op(RP if s > 0 else RM, g, n)
    K = sp.diag(*[q ** (-2 * bin(i).count("1")) for i in range(2 ** n)])
    tau = (T * K).trace() / (1 + q ** -2) ** n
    wr = sum(s for _, s in word)
    return sp.factor(sp.simplify((q + 1 / q) ** n * q ** (-2 * wr) * tau)), wr


def main():
    for nm, Z, N in (("p", 1, 0), ("n", 0, 1)):
        Tm = C.lift(M.atom_braid_word_3A(Z, N, q=X.q))
        print(f"== {nm}: {len(Tm)} lift terms ==")
        for c, w in Tm:
            v, wr = V(w, 3)
            word = " ".join(f"s{g}{'' if s > 0 else '^-1'}" for g, s in w)
            print(f"  weight {float(c)}  wr {wr:+d}  components {TV.components(w, 3)}  word: {word}")
            print(f"     V = {v}")
    # references for identification
    print("== references ==")
    for lab, w, n in (("unknot", [], 1), ("Hopf + (s0^2)", [(0, 1)] * 2, 2), ("Hopf - (s0^-2)", [(0, -1)] * 2, 2),
                      ("T(2,4) (s0^4)", [(0, 1)] * 4, 2), ("T(2,4) mirror", [(0, -1)] * 4, 2),
                      ("Borromean (s0 s1^-1)^3", [(0, 1), (1, -1)] * 3, 3), ("trefoil (s0^3)", [(0, 1)] * 3, 2),
                      ("Whitehead (s0^2 s1^-1 s0 s1^-2)", [(0, 1), (0, 1), (1, -1), (0, 1), (1, -1), (1, -1)], 3)):
        v, wr = V(w, n)
        print(f"  {lab:<34} V = {v}")


if __name__ == "__main__":
    main()
