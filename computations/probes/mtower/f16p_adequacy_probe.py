"""F16p: semi-adequacy of the closed 3-braid diagrams of the nucleon pure words (combinatorial, exact).

For each crossing choose the vertical (oriented) or horizontal (cup-cap) smoothing.  The two
candidate all-A / all-B states are S1: positive -> horizontal, negative -> vertical and S2: the
opposite (which is A and which is B depends only on the crossing convention, so both are tested).
A state is adequate iff at every crossing its two smoothing arcs lie on DIFFERENT state circles.
Reports circle counts |S1|, |S2| too.  Pre-registration: f16p_preregistration.md.
"""
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from f12f_jk_table import WORDS  # noqa: E402

CONTROLS = {"trefoil s0^3 s1": [(0, 1)] * 3 + [(1, 1)], "figure-eight (s0 s1^-1)^2": [(0, 1), (1, -1)] * 2,
            "Borromean (s0 s1^-1)^3": [(0, 1), (1, -1)] * 3}


class UF:
    def __init__(self):
        self.p = {}

    def f(self, x):
        self.p.setdefault(x, x)
        while self.p[x] != x:
            self.p[x] = self.p[self.p[x]]
            x = self.p[x]
        return x

    def u(self, a, b):
        self.p[self.f(a)] = self.f(b)


def state(word, horiz_for_positive, n=3):
    L = len(word)
    node = lambda t, s: (t % L, s)
    uf = UF()
    arcs = []
    for t, (g, sg) in enumerate(word):
        horiz = horiz_for_positive if sg > 0 else not horiz_for_positive
        for s in range(n):
            if s not in (g, g + 1):
                uf.u(node(t, s), node(t + 1, s))
        if horiz:
            A, B = (node(t, g), node(t, g + 1)), (node(t + 1, g), node(t + 1, g + 1))
        else:
            A, B = (node(t, g), node(t + 1, g)), (node(t, g + 1), node(t + 1, g + 1))
        uf.u(*A); uf.u(*B)
        arcs.append((A[0], B[0]))
    circles = len({uf.f((t, s)) for t in range(L) for s in range(n)})
    adequate = all(uf.f(a) != uf.f(b) for a, b in arcs)
    return adequate, circles


if __name__ == "__main__":
    for nm, w in list(CONTROLS.items()) + list(WORDS.items()):
        a1, c1 = state(w, True)
        a2, c2 = state(w, False)
        wr = sum(s for _, s in w)
        cp = sum(1 for _, s in w if s > 0)
        print(f"{nm:28s} c+={cp:2d} c-={len(w)-cp:2d} wr={wr:+d}  S1(pos->horiz): adequate={a1!s:5s} |S|={c1}   "
              f"S2(pos->vert): adequate={a2!s:5s} |S|={c2}")
