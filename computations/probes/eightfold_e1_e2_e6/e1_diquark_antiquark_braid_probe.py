"""Round-3 probe for eightfold gap E1 (preregistered in
docs/audits/2026-12-13-eightfold-e1-e2-e6-census.md, Round 3, committed before this file).
Exact arithmetic only (Fraction); no measured input, no float.

P-E1c J_V(unknot) = J_{L2V}(unknot) = 1 from sigma_1 and sigma_1^{-1}  (Markov weight check)
P-E1d J_{L2V}(T(2,n)) == J_V(T(2,n)) iff N == 3, for n in {3, 5}, q in {11/10, 7/5}
P-E1e at N = 3: J_{L2V}(T(2,3))(q) != J_V(T(2,3))(1/q)   (orientation, not mirror)
"""
from fractions import Fraction as F
from itertools import product


def make(N, q):
    h = q - 1 / q

    def R(vec, a):
        """Apply R-check on tensor slots a, a+1 to a sparse vector {tuple: coeff}."""
        out = {}
        for basis, c in vec.items():
            i, j = basis[a], basis[a + 1]
            def add(b, x):
                if x:
                    out[b] = out.get(b, 0) + x
            if i == j:
                add(basis, q * c)
            elif i < j:
                b = basis[:a] + (j, i) + basis[a + 2:]
                add(b, c)
            else:  # i > j
                b = basis[:a] + (j, i) + basis[a + 2:]
                add(b, c)
                add(basis, h * c)
        return {k: v for k, v in out.items() if v}

    def Rinv(vec, a):
        # R^{-1} = R - h  (Hecke: R^2 = h R + 1)
        r = R(vec, a)
        for k, v in vec.items():
            r[k] = r.get(k, 0) - h * v
        return {k: v for k, v in r.items() if v}

    def proj(vec, a):
        # p_- = (R - q) / (-1/q - q)
        r = R(vec, a)
        for k, v in vec.items():
            r[k] = r.get(k, 0) - q * v
        d = -1 / q - q
        return {k: v / d for k, v in r.items() if v}

    return R, Rinv, proj


def qtr(N, q, strands, op, Kexp):
    """Quantum trace sum_e K(e) <e| op |e>, K(e) = prod q^{Kexp(i)}."""
    tot = F(0)
    for e in product(range(N), repeat=strands):
        w = F(1)
        for i in e:
            w *= q ** Kexp(N, i)
        tot += w * op({e: F(1)}).get(e, 0)
    return tot


def invariants(N, q, Kexp):
    R, Rinv, proj = make(N, q)

    def word(vec, letters):
        for f, a in letters:
            vec = f(vec, a)
        return vec

    dimV = sum(q ** Kexp(N, i) for i in range(N))
    out = {}
    # V on two strands
    tV = qtr(N, q, 2, lambda v: R(v, 0), Kexp) / dimV
    tVi = qtr(N, q, 2, lambda v: Rinv(v, 0), Kexp) / dimV
    out["unknot_V"] = (tV / tV, tVi * tV)  # J = theta^{-w} qtr/dim ; sigma^{-1}: w=-1
    # W = Lambda^2 V on cabled strands: positions (0,1) and (2,3)
    P = [(proj, 0), (proj, 2)]
    cab = [(R, 1), (R, 0), (R, 2), (R, 1)]
    cabi = [(Rinv, 1), (Rinv, 2), (Rinv, 0), (Rinv, 1)]
    dimW = qtr(N, q, 2, lambda v: proj(v, 0), Kexp)
    if dimW == 0:
        return None
    thW = qtr(N, q, 4, lambda v: word(v, P + cab), Kexp) / dimW
    thWi = qtr(N, q, 4, lambda v: word(v, P + cabi), Kexp) / dimW
    out["unknot_W"] = (thW / thW, thWi * thW)
    out["dimW"] = dimW
    out["dimV"] = dimV
    for n in (3, 5):
        jV = qtr(N, q, 2, lambda v: word(v, [(R, 0)] * n), Kexp) / dimV / tV ** n
        jW = qtr(N, q, 4, lambda v: word(v, P + cab * n), Kexp) / dimW / thW ** n
        out[n] = (jV, jW)
    return out


def check_curl_scalar(N, q, Kexp):
    """Partial quantum trace of R over slot 2 must be a scalar on V (Markov property)."""
    R, _, _ = make(N, q)
    vals = set()
    for i in range(N):
        s = F(0)
        for j in range(N):
            r = R({(i, j): F(1)}, 0)
            for (a, b), c in r.items():
                if b == j:
                    if a != i:
                        return False
                    s += c * q ** Kexp(N, j)
        vals.add(s)
    return len(vals) == 1


Kchoices = {
    "K=q^(N-1-2i)": lambda N, i: N - 1 - 2 * i,
    "K=q^(2i-N+1)": lambda N, i: 2 * i - N + 1,
}

if __name__ == "__main__":
    qs = [F(11, 10), F(7, 5)]
    Ns = [2, 3, 4]
    # pick the Markov weight by the curl test (asserted, not assumed)
    Kname = None
    for name, K in Kchoices.items():
        if all(check_curl_scalar(N, q, K) for N in Ns for q in qs):
            Kname = name
            break
    assert Kname, "no diagonal K gives a scalar curl"
    K = Kchoices[Kname]
    print("Markov weight:", Kname)
    res = {}
    c_ok, d_ok = True, True
    for q in qs:
        for N in Ns:
            inv = invariants(N, q, K)
            uV, uW = inv["unknot_V"], inv["unknot_W"]
            c_ok &= uV == (1, 1) and uW == (1, 1)
            for n in (3, 5):
                jV, jW = inv[n]
                eq = jV == jW
                print(f"q={q} N={N} n={n}: J_V={jV}  J_L2V={jW}  equal={eq}")
                d_ok &= (eq == (N == 3))
            res[(q, N)] = inv
    print("P-E1c (unknot = 1 both crossings):", c_ok)
    print("P-E1d (equal iff N == 3):", d_ok)
    e_ok = True
    for q in qs:
        jW = res[(q, 3)][3][1]
        jV_mirror = invariants(3, 1 / q, K)[3][0]
        print(f"q={q}: J_L2V(T23)(q)={jW}  J_V(T23)(1/q)={jV_mirror}")
        e_ok &= jW != jV_mirror
    print("P-E1e (not the mirror):", e_ok)
    print("ALL:", c_ok and d_ok and e_ok)
