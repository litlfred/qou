"""Convergence of the Turaev-Viro-type state sum on the figure-eight complement at real q > 1.

Pre-registration: tv_figure_eight_register.md (bean qou-xg15). Exact rational arithmetic only (python-flint fmpq); no floats, no set precision.
Convergence ONLY: no volume is computed or compared anywhere.
"""
import itertools
import sys
import time
from fractions import Fraction
from pathlib import Path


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


# ---------- exact enclosures (amendment 2) -------------------------------------------------------------
def K_enclosure(p_lo, p_hi, min_terms=8):
    """Rational interval containing K(p) = sum_j (-1)^j p^{j(3j+1)/2} / (p;p)_j^3 for every p in [p_lo, p_hi].

    Each term t_j(p) is increasing in p on (0, 1). Even terms are taken at the end that makes the sum small
    (resp. large), odd terms at the other. Once the ratio t_{j+1}/t_j = p^{3j+2}/(1-p^{j+1})^3 is < 1 at p_hi
    (it is decreasing in j and increasing in p), the tail is alternating with decreasing terms, so it is
    enclosed by stopping after an odd and after an even index."""
    def terms(p, J):
        out, poch = [], 1
        for j in range(J + 1):
            if j:
                poch = poch * (1 - p ** j)
            out.append(p ** (j * (3 * j + 1) // 2) / poch ** 3)
        return out

    J = min_terms
    while True:
        r = p_hi ** (3 * J + 2) / (1 - p_hi ** (J + 1)) ** 3
        if r < 1:
            break
        J += 1
    J += 12 + (J % 2)                      # J even, well inside the decreasing regime
    lo_t, hi_t = terms(p_lo, J + 1), terms(p_hi, J + 1)
    # lower bound: even terms at p_lo, odd terms at p_hi, stop after the odd index J + 1
    lower = sum((lo_t[j] if j % 2 == 0 else -hi_t[j]) for j in range(J + 2))
    # upper bound: even terms at p_hi, odd terms at p_lo, stop after the even index J
    upper = sum((hi_t[j] if j % 2 == 0 else -lo_t[j]) for j in range(J + 1))
    return lower, upper, J


GRID = 10 ** 90


def rdown(x):
    """Largest multiple of 1/GRID that is <= x (x a flint fmpq)."""
    from flint import fmpq
    return fmpq(int(x.numerator) * GRID // int(x.denominator), GRID)


def rup(x):
    """Smallest multiple of 1/GRID that is >= x."""
    from flint import fmpq
    return fmpq(-((-int(x.numerator) * GRID) // int(x.denominator)), GRID)


def poch_inf_enclosure(p_lo, p_hi, N):
    """Rational interval containing (p;p)_infinity for p in [p_lo, p_hi]: decreasing in p, and
    P_N (1 - p^{N+1}/(1-p)) <= (p;p)_inf <= P_N. Every factor lies in (0, 1); the running products and powers
    are rounded outward to the grid 1/GRID, which only widens the interval."""
    upper, pw = 1, 1                       # upper bound: P_N at p_lo, rounded up; powers of p_lo rounded down
    for k in range(1, N + 1):
        pw = rdown(pw * p_lo)
        upper = rup(upper * (1 - pw))
    lower, pw = 1, 1                       # lower bound: P_N at p_hi, rounded down; powers of p_hi rounded up
    for k in range(1, N + 1):
        pw = rup(pw * p_hi)
        lower = rdown(lower * (1 - pw))
    pw = rup(pw * p_hi)                    # >= p_hi^(N+1)
    lower = rdown(lower * (1 - rup(pw / (1 - p_hi))))
    return lower, upper


def L_enclosure(p_lo, p_hi, N):
    klo, khi, J = K_enclosure(p_lo, p_hi)
    plo, phi = poch_inf_enclosure(p_lo, p_hi, N)
    ksq_lo = 0 if klo <= 0 <= khi else min(klo * klo, khi * khi)
    ksq_hi = max(klo * klo, khi * khi)
    return (klo, khi, J), (plo, phi), (plo * plo * ksq_lo, phi * phi * ksq_hi)


def dec(x, digits=24):
    """Decimal string of a rational, truncated towards zero (display only; integer arithmetic)."""
    n, d = int(x.numerator), int(x.denominator)
    sign = "-" if n < 0 else ""
    v = abs(n) * 10 ** digits // d
    return f"{sign}{v // 10 ** digits}.{v % 10 ** digits:0{digits}d}"


def sci(x):
    """Rough magnitude string of a rational, three digits (display only; integer arithmetic)."""
    n, d = abs(int(x.numerator)), int(x.denominator)
    if n == 0:
        return "0"
    e = (n.bit_length() - d.bit_length()) * 30103 // 100000      # about log10(n/d)

    def mant(e):
        return n * 10 ** (2 - e) // d if e <= 2 else n // (d * 10 ** (e - 2))
    while mant(e) >= 1000:
        e += 1
    while mant(e) < 100:
        e -= 1
    v = mant(e)
    return f"{v // 100}.{v % 100:02d}e{e}"


def main():
    from flint import fmpq
    t0 = time.time()
    ok = triangulation_check()
    ok = orthogonality_check() and ok
    if not ok:
        print("INSTRUMENT CHECK FAILED: the run is void")
        return 1
    # C1 (registered rule; FAILED on the first run, kept) and C1' (amendment 1), exact (amendment 2)
    c1 = c1p = True
    for qn, qd in ((2, 1), (3, 2)):
        q = fmpq(qn, qd)
        p = 1 / (q * q)
        (klo, khi, J), _, (Llo, Lhi) = L_enclosure(p, p, 400)
        Q = QN(q, 8 * 30 + 16)
        e, fails, worst = {}, 0, 0
        for m in range(1, 31):
            T = Q.term(2 * m, 2 * m)
            e[m] = max(abs(T / Llo - 1), abs(T / Lhi - 1))
            if m >= 10:
                # e_m < p^(m/2) is tested exactly as e_m^2 < p^m
                fails += (not e[m] * e[m] < p ** m)
                worst = max(worst, e[m] * e[m] / p ** m)   # the SQUARE of the ratio e_m / p^(m/2)
        halving = all(e[m + 5] < e[m] / 2 for m in range(10, 26))
        small = e[30] < p ** 10
        c1 = c1 and fails == 0
        c1p = c1p and halving and small
        print(f"C1 q = {qn}/{qd}: K in [{dec(klo)}, {dec(khi)}] ({J} terms), L in [{dec(Llo)}, {dec(Lhi)}]; "
              f"m = 10..30: {fails} failures of e_m < p^(m/2), worst squared ratio {sci(worst)}")
        print("   e_m (upper bounds) for m = 5, 10, ..., 30: " + ", ".join(sci(e[m]) for m in (5, 10, 15, 20, 25, 30))
              + f";  C1' (i) halving over 5 steps: {halving}; (ii) e_30 < p^10: {small}")
    print("C1 (registered rule)", "PASSES" if c1 else "FAILS")
    print("C1' (amendment 1)", "PASSES" if c1p else "FAILS")
    if not c1p:
        print("D is refuted as derived; nothing further is run")
        return 0
    # C2: q0 as a rational interval
    from qou_substrate.constants import q_at
    r = q_at(60)
    man, exp = int(r.man), int(r.exp)
    r = fmpq(man * 2 ** exp, 1) if exp >= 0 else fmpq(man, 2 ** (-exp))
    eps = fmpq(1, 10 ** 50)
    q_lo, q_hi = r - eps, r + eps
    # outward rounding to the grid 10^-60 keeps every rational small; the interval only widens
    G = 10 ** 60
    p_lo, p_hi = 1 / (q_hi * q_hi), 1 / (q_lo * q_lo)
    p_lo = fmpq(int(p_lo.numerator) * G // int(p_lo.denominator), G)
    p_hi = fmpq(-((-int(p_hi.numerator) * G) // int(p_hi.denominator)), G)
    r = fmpq(int(r.numerator) * 10 ** 55 // int(r.denominator), 10 ** 55)   # a rational inside [q_lo, q_hi]
    assert q_lo < r < q_hi
    (klo, khi, J), (plo, phi), (Llo, Lhi) = L_enclosure(p_lo, p_hi, 450)
    print(f"C2 q0 in [r - 1e-50, r + 1e-50], r = {dec(r, 30)} (qou_substrate.constants.q_at(60))")
    print(f"   K(p0) in [{dec(klo, 30)}, {dec(khi, 30)}] ({J} terms), width {sci(khi - klo)}")
    print(f"   (p0;p0)_inf in [{dec(plo, 30)}, {dec(phi, 30)}]")
    print(f"   L(q0) in [{dec(Llo, 30)}, {dec(Lhi, 30)}]")
    done = 0
    for m in (5, 10, 20, 30, 40):
        if time.time() - t0 > 30:
            break
        Q = QN(r, 8 * m + 16)
        T = Q.term(2 * m, 2 * m)
        print(f"   T({2*m},{2*m}) at q = r: {dec(T, 30)}   |T/L - 1| <= {sci(max(abs(T / Llo - 1), abs(T / Lhi - 1)))}")
        done = m
    print(f"   largest m run: {done}")
    excl = not (klo <= 0 <= khi)
    print("VERDICT:", "DIVERGES at q0: K(p0) != 0, so the diagonal terms tend to L(q0) > 0" if excl
          else "undecided: the interval for K(p0) contains 0")
    # sign table (descriptive; amendment 2)
    signs = []
    for k in range(1, 63):
        pk = fmpq(k, 64)
        lo, hi, _ = K_enclosure(pk, pk)
        signs.append("+" if lo > 0 else "-" if hi < 0 else "?")
    changes = [f"({k}/64, {k + 1}/64)" for k in range(1, 62) if signs[k - 1] != signs[k]]
    print("sign of K(p) at p = k/64, k = 1..62: " + "".join(signs))
    print("   sign changes between: " + (", ".join(changes) if changes else "none"))
    print(f"elapsed {time.time() - t0:.1f} s")
    return 0


if __name__ == "__main__":
    sys.exit(main())
