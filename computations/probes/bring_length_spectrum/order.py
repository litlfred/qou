"""A maximal order O of A = (-1, phi / Q(sqrt5)) containing O0 = Z[phi]<1,i,j,k>."""
import itertools
from q5 import *

E = [(ONE, ZERO, ZERO, ZERO), (ZERO, ONE, ZERO, ZERO), (ZERO, ZERO, ONE, ZERO), (ZERO, ZERO, ZERO, ONE)]
REPS = [ZERO, ONE, PHI, PHI * PHI]  # Z[phi]/2 = F4


def in_O0(p):
    return all(x.is_int() for x in p)


def integral(p):
    return trd(p).is_int() and nrd(p).is_int()


def find_e():
    out = []
    for us in itertools.product(REPS, repeat=4):
        if all(u == ZERO for u in us):
            continue
        p = tuple(u * F(1, 2) for u in us)
        if integral(p):
            out.append(p)
    return out


def make_member(e):
    def in_O(p):
        return any(in_O0(qsub(p, qscale(c, e))) for c in REPS)
    return in_O


def closed(e, in_O):
    gens = E + [e]
    return all(in_O(qmul(a, b)) for a in gens for b in gens)


def trace_det(basis):
    """det of the trd-pairing on a Z[phi]-basis (4 elements), in Q(sqrt5)."""
    M = [[trd(qmul(a, b)) for b in basis] for a in basis]
    # Laplace expansion, 4x4
    def det(m):
        if len(m) == 1:
            return m[0][0]
        s = K(0)
        for c in range(len(m)):
            minor = [row[:c] + row[c + 1:] for row in m[1:]]
            term = m[0][c] * det(minor)
            s = s + term if c % 2 == 0 else s - term
        return s
    return det(M)


if __name__ == "__main__":
    cands = find_e()
    print("integral half-elements:", len(cands))
    for e in cands:
        in_O = make_member(e)
        if closed(e, in_O):
            print("order found with e =", e)
            break
