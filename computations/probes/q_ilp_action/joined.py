"""Two nucleons joined by exchanges: degree of the action against the number of crossings.

Rows, as in q_ilp_exchange: the characters on the blocks with at most two rows are non-negative at
the given q, for the word (isospin) and for the mirror word (spin), and so is the colour singlet."""
import os, sys, itertools
from collections import Counter
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "q_ilp_exchange"))
from inserted_crossings import words as inserted, perm, ctype
from degrees import chi, full2, mirror, mul, top, value, apart
P6 = [(6, 0), (5, 1), (4, 2), (3, 3)]
def passes(w, q):
    m = mirror(w)
    return all(value(chi(u, l), q) >= 0 for u in (w, m) for l in P6) and value(chi(w, (2, 2, 2)), q) >= 0
def data(w):
    f = full2(w, 6); s = full2(mirror(w), 6); c = chi(w, (2, 2, 2))
    return top(mul(f, s))[0], top(mul(c, mul(f, s)))[0]
if __name__ == "__main__":
    print("apart: crossings", len(apart), "degree isospin x spin, with colour singlet", data(apart), "passes", passes(apart, 1.11))
    two = sorted({sum(p, ()) for p in inserted(2) if ctype(perm(sum(p, ()))) == (2, 2)})
    four = [apart + tuple(zip((2, 1, 3, 2), t)) for t in itertools.product((1, -1), repeat=4)]
    for name, ws in (("two exchanged strands, 14 crossings", two), ("two exchanged strands, 16 crossings", four)):
        C = Counter()
        for w in ws: C[data(w) + tuple(passes(w, q) for q in (1.01, 1.11))] += 1
        print(name, len(ws))
        for k, v in sorted(C.items()): print("  degrees", k[:2], "passes at 1.01, 1.11:", k[2:], "words", v)
