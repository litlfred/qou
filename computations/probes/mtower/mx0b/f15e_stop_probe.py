"""F15e stop-condition test (pre-registration f15e_stop_preregistration.md).

Unit-weight Hodge 1-Laplacian L1 = B1^T B1 + B2 B2^T on the edges of the 2-skeleton of the nucleon
simplex (A = 2, 3, 4), with and without faces. B(A) = sum over edge modes of g(c*lambda), with
g(y) = f(s+y) - f(s) and f the production slot function. mpmath 50 digits, no float64; AME is
comparison only.
"""
import itertools
import mpmath as mp

mp.mp.dps = 50
q = mp.mpf("1.109978582751380807591669")
h = q - 1 / q
m2 = q + 1 / q - 2

def f(x):
    tot, eps = mp.mpf(0), 1 / q
    while x * eps > mp.mpf("1e-3"):
        tot += mp.log(1 + x * eps); eps /= q ** 2
    n, tail = 1, mp.mpf(0)
    while True:
        t = (-1) ** (n + 1) * (x * eps) ** n / n / (1 - q ** (-2 * n))
        tail += t
        if abs(t) < mp.mpf(10) ** (-55): break
        n += 1
    return h * (tot + tail)

def hodge_L1(A, faces=True):
    V = list(range(A)); E = list(itertools.combinations(V, 2)); F = list(itertools.combinations(V, 3)) if faces else []
    B1 = mp.zeros(len(V), len(E))          # vertex x edge, d(a,b) = b - a
    for j, (a, b) in enumerate(E): B1[a, j] = -1; B1[b, j] = 1
    B2 = mp.zeros(len(E), max(len(F), 1))  # edge x face, d[a,b,c] = [b,c] - [a,c] + [a,b]
    for k, (a, b, c) in enumerate(F):
        B2[E.index((b, c)), k] += 1; B2[E.index((a, c)), k] -= 1; B2[E.index((a, b)), k] += 1
    L = B1.T * B1 + (B2 * B2.T if F else mp.zeros(len(E), len(E)))
    return L

def B(A, s, c, faces=True):
    ev = mp.eigsy(hodge_L1(A, faces), eigvals_only=True)
    lam = [ev[i] for i in range(ev.rows)]
    return mp.fsum(f(s + c * l) - f(s) for l in lam), [mp.nstr(l, 8) for l in lam]

AME = {"2H": mp.mpf("2.224566"), "3H": mp.mpf("8.481798"), "4He": mp.mpf("28.295673")}
print(f"q0 = {mp.nstr(q, 25)}  m^2 = {mp.nstr(m2, 20)}")
print(f"AME (comparison only): 3H/2H = {mp.nstr(AME['3H']/AME['2H'], 8)}  4He/2H = {mp.nstr(AME['4He']/AME['2H'], 8)}")
for A in (2, 3, 4):
    print(f"A={A} L1 spectrum with faces {B(A, 0, 1)[1]}, edges only {B(A, 0, 1, False)[1]}")
t = mp.sqrt(m2 / 2)
for name, s, c in [("T normalisation (m^2, 1)", m2, mp.mpf(1)), ("Kenyon strip (2t, 1/t)", 2 * t, 1 / t), ("ungrounded (0, 1)", mp.mpf(0), mp.mpf(1))]:
    for faces in (True, False):
        b2, b3, b4 = (B(A, s, c, faces)[0] for A in (2, 3, 4))
        print(f"== {name}, {'faces' if faces else 'edges only'}: B3/B2 = {mp.nstr(b3/b2, 15)}   B4/B2 = {mp.nstr(b4/b2, 15)}")
