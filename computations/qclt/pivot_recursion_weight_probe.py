"""Why the triangle inequality on the moment-cumulant recursion cannot give the FMN bound.

wt(w): the majorant obtained from cum(V) = M(V) - sum_{b in U < V} cum(U) M(V \\ U) by the
triangle inequality, |M| <= A^|.|, keeping only gapless U (others have cum = 0), pivot b = the
first letter of minimal index:  wt(V) = 1 + sum_{b in U < V, U gapless} wt(U).
It counts chains of nested gapless sub-words. Prints, for words of length r with min index 0
and first letter 0:
  N(r) = sum_w wt(w),  (r-1)! * Bell(r)  (the maximal chains alone),  and r^(r-2) 6^(r-1).
Integers only. usage: python3 pivot_recursion_weight_probe.py <rmax>
"""
import itertools, sys
from functools import lru_cache

def factorial(n: int) -> int:
    out = 1
    for i in range(2, n + 1):
        out *= i
    return out


def gapless(w):
    s = set(w)
    return max(s) - min(s) + 1 == len(s)


@lru_cache(None)
def wt(w):
    m = min(w); b = w.index(m)
    rest = [i for i in range(len(w)) if i != b]; k = len(rest); tot = 1
    for mask in range(2 ** k - 1):
        U = sorted([b] + [rest[i] for i in range(k) if mask >> i & 1])
        x = tuple(w[i] for i in U)
        if gapless(x):
            tot += wt(x)
    return tot


def bell(n):
    row = [1]
    for _ in range(n - 1):
        new = [row[-1]]
        for x in row:
            new.append(new[-1] + x)
        row = new
    return row[-1]


if __name__ == '__main__':
    rmax = int(sys.argv[1]) if len(sys.argv) > 1 else 7
    for r in range(1, rmax + 1):
        N = sum(wt(w) for w in itertools.product(range(r), repeat=r)
                if w[0] == 0 and gapless(w))
        print(r, N, factorial(r - 1) * bell(r), r ** max(r - 2, 0) * 6 ** (r - 1), flush=True)
    # exact integer comparison: first r at which (r-1)! Bell(r) exceeds r^(r-2) C^r
    print('asymptotics (exact integers): first r with (r-1)! Bell(r) > r^(r-2) C^r')
    bells = [1, 1]
    row = [1]
    for n in range(2, 1201):
        new = [row[-1]]
        for x in row:
            new.append(new[-1] + x)
        row = new
        bells.append(row[-1])
    for C in (6, 24):
        f = 1
        hit = None
        for r in range(2, 1201):
            f *= (r - 1)
            if f * bells[r] > r ** (r - 2) * C ** r:
                hit = r
                break
        print('C =', C, 'first crossing r =', hit)
