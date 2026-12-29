"""The smoothing X = {sum x = sum x^3 = 0, sum x^2 = 1} of Bring's cone in C^5. Exact arithmetic only.

1. X is smooth: a singular point has at most two different coordinates.
2. Euler number of X, as the double cover of the Clebsch cubic surface minus Bring's curve.
3. Euler number of the real points X in S^3, by integer signs on a triangulated 3-sphere.
"""
import itertools
import sympy as sp

a, b = sp.symbols('a b')
for eps in (0, 1):
    for k in range(1, 5):
        sol = sp.solve([k*a + (5-k)*b, k*a**3 + (5-k)*b**3, k*a**2 + (5-k)*b**2 - eps], [a, b], dict=True)
        print('Q =', eps, ' k =', k, ' singular points:', sol)

print('chi(X) = 2*(9 - (-6)) =', 2*(9 + 6))

# Integer linear map R^4 -> {sum x = 0}; any invertible one gives the same surface up to isotopy.
M = ((93, 21, -13, 17), (-20, 95, 11, -8), (10, -13, 97, 5), (-15, 10, -3, 96))
assert sp.Matrix(M).det() != 0


def sign(p, n, memo={}):
    if (p, n) not in memo:
        v = [2*t - n for t in p]
        y = [sum(m*t for m, t in zip(row, v)) for row in M]
        y.append(-sum(y))
        c = sum(t**3 for t in y)
        assert c != 0
        memo[p, n] = c > 0
    return memo[p, n]


def euler(n):
    """Boundary of the 4-cube, cut into n^3 cubes a face, each into 6 tetrahedra."""
    tets = set()
    for ax in range(4):
        rest = [i for i in range(4) if i != ax]
        for side in (0, n):
            for corner in itertools.product(range(n), repeat=3):
                for perm in itertools.permutations(range(3)):
                    cur, chain = list(corner), []
                    for step in (None, *perm):
                        if step is not None:
                            cur[step] += 1
                        p = [0]*4
                        p[ax] = side
                        for i, o in enumerate(rest):
                            p[o] = cur[i]
                        chain.append(tuple(p))
                    tets.add(tuple(sorted(chain)))
    tris = {t[:i] + t[i+1:] for t in tets for i in range(4)}
    edges = {t[:i] + t[i+1:] for t in tris for i in range(3)}
    cut = lambda S: sum(1 for t in S if len({sign(p, n) for p in t}) == 2)
    return cut(edges) - cut(tris) + cut(tets)


for n in (20, 24, 28):
    print('n =', n, ' chi of the real surface =', euler(n))
