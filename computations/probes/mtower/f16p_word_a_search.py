"""F16p: search braid-equivalent diagrams of word a (braid relation, free and cyclic reduction,
cyclic rotation) for one whose min-degree state S1 is adequate, or whose S1 bound beats
-7k^2 - 11k.  Breadth-first, length <= 13.  Pre-registration: f16p_preregistration.md."""
import sys
from collections import deque
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from f16p_adequacy_probe import state  # noqa: E402
from f12f_jk_table import WORDS  # noqa: E402
from f12f_jones_modp import reduce_word  # noqa: E402


def canon(w):
    rots = [tuple(w[i:] + w[:i]) for i in range(len(w))] or [()]
    return min(rots)


def moves(w):
    L = len(w)
    for i in range(L):
        x, y, z = w[i], w[(i + 1) % L], w[(i + 2) % L]
        if L >= 3 and x[0] == z[0] != y[0] and x[1] == y[1] == z[1]:
            # s_a s_b s_a -> s_b s_a s_b (same sign)
            new = [y, x, y]
            ww = list(w)
            idx = [i, (i + 1) % L, (i + 2) % L]
            for j, v in zip(idx, new):
                ww[j] = v
            yield ww
        # mixed-sign relation s_a s_b s_a^-1 = s_b^-1 s_a s_b
        if L >= 3 and x[0] == z[0] != y[0] and x[1] == -z[1] and y[1] == x[1]:
            ww = list(w)
            idx = [i, (i + 1) % L, (i + 2) % L]
            for j, v in zip(idx, [(y[0], -y[1]), x, y]):
                ww[j] = v
            yield ww


def cyc_reduce(w):
    w = reduce_word(list(w))
    while len(w) >= 2 and w[0][0] == w[-1][0] and w[0][1] == -w[-1][1]:
        w = w[1:-1]
    return w


if __name__ == "__main__":
    start = cyc_reduce(WORDS["a"])
    seen = {canon(start)}
    Q = deque([start])
    best = None
    while Q and len(seen) < 20000:
        w = Q.popleft()
        cp = sum(1 for _, s in w if s > 0)
        wr = 2 * cp - len(w)
        a1, s1 = state(w, True)
        bound = (-cp, -(s1 + wr))
        if best is None or bound > best[0]:
            best = (bound, a1, w)
        if a1:
            print("S1-adequate diagram found:", w, "min =", bound)
            break
        for v in moves(w):
            v = cyc_reduce(v)
            c = canon(v)
            if c not in seen and len(v) <= 13:
                seen.add(c)
                Q.append(v)
    print(f"searched {len(seen)} diagrams; best min-degree bound (k^2, k) = {best[0]}, adequate = {best[1]}")
    print("best word:", best[2])
