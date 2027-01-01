"""Convergence of the Turaev-Viro-type state sum on the figure-eight complement at real q > 1.

Pre-registration: tv_figure_eight_register.md (bean qou-xg15). Exact rationals and mpmath only; no floats.
Convergence ONLY: no volume is computed or compared anywhere.
"""
import itertools
import sys
import time
from fractions import Fraction
from pathlib import Path

import mpmath as mp

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent.parent))  # computations/
import _path_bridge  # noqa: E402,F401  (makes qou_substrate importable)


# ---------- I1: the triangulation -------------------------------------------------------------------
def triangulation_check():
    """Edge classes of the two-tetrahedron triangulation from SnapPy's gluing of 4_1."""
    glue = {0: [(1, "0132"), (1, "1302"), (1, "1023"), (1, "2031")],
            1: [(0, "0132"), (0, "1302"), (0, "1023"), (0, "2031")]}
    par = {}

    def find(x):
        while par.setdefault(x, x) != x:
            x = par[x]
        return x

    for t in (0, 1):
        for f in range(4):
            t2, p = glue[t][f]
            p = [int(c) for c in p]
            for u, v in itertools.combinations([w for w in range(4) if w != f], 2):
                par[find((t, frozenset((u, v))))] = find((t2, frozenset((p[u], p[v]))))
    roots = sorted({find((t, frozenset(e))) for t in (0, 1) for e in itertools.combinations(range(4), 2)}, key=str)
    ok = len(roots) == 2
    name = {r: "ab"[i] for i, r in enumerate(roots)} if ok else {}
    for t in (0, 1):
        lab = {frozenset(e): name.get(find((t, frozenset(e))), "?") for e in itertools.combinations(range(4), 2)}
        pairs = sorted("".join(sorted((lab[frozenset(p)], lab[frozenset(set(range(4)) - set(p))])))
                       for p in ((0, 1), (0, 2), (0, 3)))
        faces = sorted("".join(sorted(lab[frozenset(e)] for e in itertools.combinations([v for v in range(4) if v != f], 2)))
                       for f in range(4))
        ok = ok and pairs == ["aa", "ab", "bb"] and faces == ["aab", "aab", "abb", "abb"]
    print(f"I1 triangulation: 2 edge classes, opposite pairs (a,a),(a,b),(b,b), faces aab x2, abb x2: {'ok' if ok else 'MISMATCH'}")
    return ok


# ---------- quantum numbers over any field-like type ----------------------------------------------
class QN:
    def __init__(self, q, nmax):
        self.q = q
        qi = 1 / q
        h = q - qi
        self.int = [(q ** n - qi ** n) / h for n in range(nmax + 2)]
        self.fac = [q ** 0 * 1]
        for n in range(1, nmax + 2):
            self.fac.append(self.fac[-1] * self.int[n])

    def delta2(self, x, y, z):
        F = self.fac
        return F[(-x + y + z) // 2] * F[(x - y + z) // 2] * F[(x + y - z) // 2] / F[(x + y + z) // 2 + 1]

    def sixj_sq(self, j1, j2, j3, j4, j5, j6):
        """Square of the unitary 6j symbol {j1 j2 j3; j4 j5 j6} (labels are twice the spins)."""
        F = self.fac
        faces = [(j1 + j2 + j3) // 2, (j1 + j5 + j6) // 2, (j4 + j2 + j6) // 2, (j4 + j5 + j3) // 2]
        pairs = [(j1 + j2 + j4 + j5) // 2, (j1 + j3 + j4 + j6) // 2, (j2 + j3 + j5 + j6) // 2]
        R = 0
        for z in range(max(faces), min(pairs) + 1):
            t = F[z + 1]
            for f in faces:
                t = t / F[z - f]
            for p in pairs:
                t = t / F[p - z]
            R = R - t if z & 1 else R + t
        d = self.delta2(j1, j2, j3) * self.delta2(j1, j5, j6) * self.delta2(j4, j2, j6) * self.delta2(j4, j5, j3)
        return d * R * R

    def term(self, a, b):
        """T(a, b) = [a+1][b+1] {a a b; a b b}^2."""
        return self.int[a + 1] * self.int[b + 1] * self.sixj_sq(a, a, b, a, b, b)


def adm(x, y, z):
    return (x + y + z) % 2 == 0 and abs(x - y) <= z <= x + y


# ---------- I0: orthogonality ------------------------------------------------------------------------
def orthogonality_check(L=6):
    Q = QN(Fraction(2), 4 * L + 8)
    n = bad = 0
    for j1, j2, j4, j5 in itertools.product(range(L + 1), repeat=4):
        for y in range(0, 2 * L + 1):
            if not (adm(j1, j5, y) and adm(j4, j2, y)):
                continue
            xs = [x for x in range(0, 2 * L + 1) if adm(j1, j2, x) and adm(j4, j5, x)]
            if not xs:
                continue
            s = sum(Q.int[x + 1] * Q.int[y + 1] * Q.sixj_sq(j1, j2, x, j4, j5, y) for x in xs)
            n += 1
            bad += (s != 1)
    print(f"I0 orthogonality at q = 2, labels <= {L}: {n} sums, {bad} differ from 1")
    return bad == 0


# ---------- the limit L(q) ---------------------------------------------------------------------------
def K_series(p, tol_digits):
    """K(p) = sum_j (-1)^j p^{j(3j+1)/2} / (p;p)_j^3 with a certified alternating tail bound."""
    s = mp.mpf(0)
    poch = mp.mpf(1)
    prev = None
    j = 0
    while True:
        if j:
            poch *= (1 - p ** j)
        t = p ** (mp.mpf(j * (3 * j + 1)) / 2) / poch ** 3
        if prev is not None and t < prev and t < mp.mpf(10) ** (-tol_digits):
            # terms decrease from here on? ratio t_{j+1}/t_j = p^{3j+2}/(1-p^{j+1})^3 is decreasing in j
            ratio = p ** (3 * j + 2) / (1 - p ** (j + 1)) ** 3
            if ratio < 1:
                return s, t, j          # |K - s| <= t (first omitted term)
        s += (-t if j & 1 else t)
        prev = t
        j += 1


def L_limit(q, tol_digits):
    p = 1 / (q * q)
    K, tail, J = K_series(p, tol_digits)
    qp = mp.qp(p)  # (p;p)_infinity
    return p, K, tail, J, (qp * K) ** 2


def main():
    t0 = time.time()
    ok = triangulation_check()
    ok = orthogonality_check() and ok
    if not ok:
        print("INSTRUMENT CHECK FAILED: the run is void")
        return 1
    # C1 (registered rule; FAILED on the first run, kept and printed) and C1' (amendment 1)
    mp.mp.dps = 80
    c1 = True
    c1p = True
    for q in (Fraction(2), Fraction(3, 2)):
        p, K, tail, J, L = L_limit(mp.mpf(q.numerator) / q.denominator, 70)
        Q = QN(q, 8 * 30 + 16)
        worst = mp.mpf(0)
        fails = 0
        e = {}
        for m in range(1, 31):
            T = Q.term(2 * m, 2 * m)
            Tm = mp.mpf(T.numerator) / T.denominator
            e[m] = abs(Tm / L - 1)
            if m >= 10:
                bound = p ** (mp.mpf(m) / 2)
                fails += (not e[m] < bound)
                worst = max(worst, e[m] / bound)
        c1 = c1 and fails == 0
        halving = all(e[m + 5] < e[m] / 2 for m in range(10, 26))
        small = e[30] < p ** 10
        c1p = c1p and halving and small
        print(f"C1 q = {q}: p = {mp.nstr(p, 8)}, K(p) = {mp.nstr(K, 30)} (tail <= {mp.nstr(tail, 3)}, {J} terms), "
              f"L = {mp.nstr(L, 30)}; m = 10..30: {fails} failures of |T/L - 1| < p^(m/2), worst ratio {mp.nstr(worst, 3)}")
        print("   e_m for m = 5, 10, ..., 30: " + ", ".join(mp.nstr(e[m], 4) for m in (5, 10, 15, 20, 25, 30))
              + f";  C1' (i) halving over 5 steps: {halving}; (ii) e_30 < p^10 = {mp.nstr(p ** 10, 3)}: {small}")
    print("C1 (registered rule)", "PASSES" if c1 else "FAILS")
    print("C1' (amendment 1)", "PASSES" if c1p else "FAILS")
    if not c1p:
        print("D is refuted as derived; nothing further is run")
        return 0
    # C2
    mp.mp.dps = 60
    from qou_substrate.constants import q_at
    q0 = mp.mpf(q_at(mp.mp.dps))
    p, K, tail, J, L = L_limit(q0, 50)
    print(f"C2 q0 = {mp.nstr(q0, 20)} (qou_substrate.constants.q_at), p0 = {mp.nstr(p, 20)}")
    print(f"   K(p0) = {mp.nstr(K, 30)} with |tail| <= {mp.nstr(tail, 3)} after {J} terms; (p0;p0)_inf = {mp.nstr(mp.qp(p), 20)}")
    print(f"   L(q0) = {mp.nstr(L, 30)}")
    Q = QN(q0, 8 * 400 + 16)
    m = 1
    last = None
    while time.time() - t0 < 45 and m <= 400:
        T = Q.term(2 * m, 2 * m)
        last = (m, T)
        if m in (1, 2, 5, 10, 20, 50, 100, 200, 400):
            print(f"   T({2*m},{2*m}) = {mp.nstr(T, 25)}   T/L - 1 = {mp.nstr(T / L - 1, 5)}")
        m = m * 2 if m >= 100 else (m + 1)
    print(f"   largest m run: {last[0]}")
    excl = abs(K) > tail
    print("VERDICT:", "DIVERGES at q0: the diagonal terms tend to L(q0) > 0" if excl else "undecided: the interval for K(p0) contains 0")
    print(f"elapsed {time.time() - t0:.1f} s")
    return 0


if __name__ == "__main__":
    sys.exit(main())
