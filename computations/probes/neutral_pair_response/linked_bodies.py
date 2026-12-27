"""Second-order answer of linked bodies, exact, against the count proved in
QOU/Observations/NeutralPairResponse.lean (bean qou-zf5a). No data is read.

Each strand of one body passes once round each strand of the other, in the sense given by the product
of the charges. The leading term in e = ln q must be 3/2 * n * n', whatever the words inside are."""
import pathlib
import sys

import sympy as S

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
from hecke_trace import h, tr, word, z  # noqa: E402

eps = S.symbols("e")


def link(i, j, s):
    """Strand j passes round strand i < j once, in the sense s."""
    c = list(range(j - 1, i, -1))
    return c + [i * s] * 2 + [-k for k in reversed(c)]


def lead(p):
    f = p.subs({h: S.exp(eps) - S.exp(-eps), z: S.exp(3 * eps) / (S.exp(2 * eps) + 1)})
    return S.nsimplify(S.series(f, eps, 0, 3).removeO())


def run(ch1, ch2, w=()):
    n1, n2 = len(ch1), len(ch2)
    x = list(w)
    for j, b in enumerate(ch2):
        for i, a in enumerate(ch1):
            x += link(i + 1, n1 + j + 1, a * b)
    got = lead(S.expand(tr(word(n1 + n2, x)) - tr(word(n1 + n2, list(w)))))
    want = S.Rational(3, 2) * n1 * n2 * eps**2
    print(ch1, ch2, list(w), got, "matches" if S.expand(got - want) == 0 else "FAILS")
    return S.expand(got - want) == 0


if __name__ == "__main__":
    ok = [
        run([-1, 1], [1]),
        run([-1, 1], [1], [1, 1]),
        run([-1, 1], [1, -1]),
        run([-1, 1, -1, 1], [1]),
        run([-1, 1, -1, 1], [1], [2, 2]),
        run([-1, 1, 1, -1], [1], [1, 1, 3, 3]),
        run([-1, 1], [1, -1], [1, 1, 3, 3]),
        run([-1, 1, -1, 1], [1, -1]),
    ]
    sys.exit(0 if all(ok) else 1)
