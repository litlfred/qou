"""Front F8f: binding as the log-ratio of knot determinants (conductance complexities), per braid branch.

Owner, 2026-12-01: "Is conductivity the complexity of the intertwining knot ... the conductivity and the
resistance of the free versus bound?"; card on the fork: "Per braid branch".

PRE-REGISTERED (sent to the lead before computing):
* The nucleon words contain averaged letters sigma - h/2 = (sigma + sigma^-1)/2 (two per nucleon), so a
  nucleon is a superposition of 4 braids. Per the owner's card, every braid branch is computed separately
  (4 per nucleon, 4^A per nucleus), and every branch plus the mean is reported.
* det(L) = |Delta_L(-1)|, from the reduced Burau representation:
  det(I - B(beta)(t)) = +-t^k Delta(t) (1 + t + ... + t^{n-1}).  For n odd evaluate at t = -1 directly;
  for n even both sides vanish at t = -1, so use derivatives (dual numbers t = -1 + eps):
  |Delta(-1)| = |P'(-1) / Q'(-1)|, P = det(I - B), Q = 1 + t + ... + t^{n-1}.  Exact integers throughout.
* Free baseline (owner ruling, cluster decomposition): the unlinked tensor product, whose det is the product
  of the nucleon dets (Lean det_wedge / multiplicativity).  Bound: the F10j couplers T1 (full twist of all
  strands with each nucleon's own Delta_3^2 removed) and T2 (R33^2 between neighbouring nucleons).
* B_cx(branch) = ln[ det(bound) / prod det(free nucleons) ];  ratios to 2H first; 4He/2H vs AME 12.72.
No fitting; AME is a diagnostic only.

Run: python3 computations/probes/mtower/f8f_conductance_complexity_probe.py
"""
import itertools
import sys
from fractions import Fraction
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
sys.path.insert(0, str(Path(__file__).resolve().parents[3] / "computations" / "substrate"))  # registry
from codata_constants import (AME_B_DEUTERON_MEV_VALIDATION, AME_B_TRITIUM_MEV_VALIDATION,  # noqa: E402
                              AME_B_HE3_MEV_VALIDATION, AME_B_HE4_MEV_VALIDATION)
import f2c_gg_bond_links_probe as F2C  # noqa: E402

# AME2020 from the registry, as exact decimals
AME = {k: Fraction(str(v)) for k, v in {"2H": AME_B_DEUTERON_MEV_VALIDATION, "3H": AME_B_TRITIUM_MEV_VALIDATION,
       "3He": AME_B_HE3_MEV_VALIDATION, "4He": AME_B_HE4_MEV_VALIDATION}.items()}


# ---------------------------------------------------------------- dual-number integer matrices
def eye(m):
    return [[1 if i == j else 0 for j in range(m)] for i in range(m)]


def zeros(m):
    return [[0] * m for _ in range(m)]


def mmul(A, B):
    m = len(A)
    Bt = list(zip(*B))
    return [[sum(a * b for a, b in zip(row, col)) for col in Bt] for row in A]


def madd(A, B, s=1):
    return [[a + s * b for a, b in zip(ra, rb)] for ra, rb in zip(A, B)]


def dmul(X, Y):
    """(A0 + eps A1)(B0 + eps B1) = A0 B0 + eps (A0 B1 + A1 B0)."""
    A0, A1 = X
    B0, B1 = Y
    return (mmul(A0, B0), madd(mmul(A0, B1), mmul(A1, B0)))


def burau_gen(n, i, inv=False):
    """Reduced Burau matrix of sigma_i (i = 1..n-1) at t = -1 + eps, as (value, derivative), (n-1)x(n-1).
    Conventions: sigma_1 -> [[-t,0],[1,1]] (+) I; sigma_{n-1} -> I (+) [[1,t],[0,-t]];
    otherwise I (+) [[1,t,0],[0,-t,0],[0,1,1]] (+) I, block starting at row i-2."""
    m = n - 1
    V, D = eye(m), zeros(m)
    t0, t1 = -1, 1                     # t = t0 + eps t1

    def put(r, c, val, der):
        if 0 <= r < m and 0 <= c < m:
            V[r][c], D[r][c] = val, der
    if i == 1:
        put(0, 0, -t0, -t1); put(0, 1, 0, 0); put(1, 0, 1, 0); put(1, 1, 1, 0)
    elif i == n - 1:
        put(m - 2, m - 2, 1, 0); put(m - 2, m - 1, t0, t1); put(m - 1, m - 2, 0, 0); put(m - 1, m - 1, -t0, -t1)
    else:
        a = i - 2
        blk_v = [[1, t0, 0], [0, -t0, 0], [0, 1, 1]]
        blk_d = [[0, t1, 0], [0, -t1, 0], [0, 0, 0]]
        for r in range(3):
            for c in range(3):
                put(a + r, a + c, blk_v[r][c], blk_d[r][c])
    if not inv:
        return (V, D)
    # inverse of a dual matrix: V^-1 - eps V^-1 D V^-1 (V has det t^{+-1} = unit at t = -1)
    Vi = minv(V)
    return (Vi, [[-x for x in row] for row in mmul(mmul(Vi, D), Vi)])


def minv(A):
    m = len(A)
    M = [[Fraction(x) for x in row] + [Fraction(1 if i == j else 0) for j in range(m)] for i, row in enumerate(A)]
    for c in range(m):
        p = next(r for r in range(c, m) if M[r][c] != 0)
        M[c], M[p] = M[p], M[c]
        pv = M[c][c]
        M[c] = [x / pv for x in M[c]]
        for r in range(m):
            if r != c and M[r][c] != 0:
                f = M[r][c]
                M[r] = [x - f * y for x, y in zip(M[r], M[c])]
    out = [[M[i][m + j] for j in range(m)] for i in range(m)]
    assert all(x.denominator == 1 for row in out for x in row)
    return [[int(x) for x in row] for row in out]


def det(A):
    m = len(A)
    M = [[Fraction(x) for x in row] for row in A]
    d = Fraction(1)
    for c in range(m):
        p = next((r for r in range(c, m) if M[r][c] != 0), None)
        if p is None:
            return Fraction(0)
        if p != c:
            M[c], M[p] = M[p], M[c]; d = -d
        d *= M[c][c]
        for r in range(c + 1, m):
            f = M[r][c] / M[c][c]
            if f:
                M[r] = [x - f * y for x, y in zip(M[r], M[c])]
    return d


def adj_trace(A, B):
    """d/deps det(A + eps B) at eps = 0 = sum_{i,j} B_ij * cofactor_ij(A)."""
    m = len(A)
    tot = Fraction(0)
    for i in range(m):
        for j in range(m):
            if B[i][j] == 0:
                continue
            minor = [row[:j] + row[j + 1:] for k, row in enumerate(A) if k != i]
            tot += B[i][j] * (-1) ** (i + j) * (det(minor) if minor else 1)
    return tot


def knot_det(word, n):
    """|Delta(-1)| of the closure of a braid word [(gen 1..n-1, inv?)] on n strands."""
    m = n - 1
    X = (eye(m), zeros(m))
    for g, inv in word:
        X = dmul(X, burau_gen(n, g, inv))
    A0 = madd(eye(m), X[0], -1)                 # I - B
    A1 = [[-x for x in row] for row in X[1]]
    P0 = det(A0)
    if n % 2 == 1:
        return abs(P0)                           # Q(-1) = 1
    assert P0 == 0, P0
    P1 = adj_trace(A0, A1)
    Q1 = sum(j * (-1) ** (j - 1) for j in range(1, n))   # Q'(-1), Q = sum_{j<n} t^j
    return abs(P1 / Q1)


# ---------------------------------------------------------------- words and branches
def branches(word):
    """All braid branches of a Hecke word: letter (1, 0, g) -> sigma, (1, -h, g) -> sigma^-1,
    (1, -h/2, g) -> either. Generators 0-based in the corpus, 1-based for Burau."""
    h = F2C.h
    opts = []
    for c, d, g in word:
        r = d / h if d else 0
        if abs(r) < 1e-30:
            opts.append([(g + 1, False)])
        elif abs(r + 1) < 1e-30:
            opts.append([(g + 1, True)])
        elif abs(r + mpfh) < 1e-30:
            opts.append([(g + 1, False), (g + 1, True)])
        else:
            raise ValueError(r)
    return [list(p) for p in itertools.product(*opts)]


mpfh = F2C.mp.mpf("0.5")
mp = F2C.mp


def ln(x):
    x = Fraction(x)
    return mp.log(mp.mpf(x.numerator) / x.denominator)


def prod(xs):
    r = Fraction(1)
    for x in xs:
        r *= x
    return r



def shift(w, m):
    return [(g + m, inv) for g, inv in w]


def full_twist(n):
    return [(g, False) for _ in range(n) for g in range(1, n)]


def R33(a=0):
    w = []
    for t in range(3):
        w += [(a + 3 + t, False), (a + 2 + t, False), (a + 1 + t, False)]
    return w


def coupler(T, k):
    n = 3 * k
    if T == "T1":
        w = full_twist(n)
        for i in range(k):
            w += [(3 * i + 2, True), (3 * i + 1, True)] * 3
        return w
    w = []
    for i in range(k - 1):
        w += R33(3 * i) + R33(3 * i)
    return w


def main():
    # sanity
    print("== sanity (det of known closures) ==")
    print("  sigma1^3 sigma2 (trefoil) =", knot_det([(1, False)] * 3 + [(2, False)], 3))
    print("  (sigma1 sigma2^-1)^2 (figure-eight) =", knot_det([(1, False), (2, True)] * 2, 3))
    print("  sigma1 sigma2 sigma3 (unknot, n=4) =", knot_det([(1, False), (2, False), (3, False)], 4))
    print("  sigma1^2 sigma2 sigma3 (Hopf, n=4) =", knot_det([(1, False)] * 2 + [(2, False), (3, False)], 4))
    print("  sigma1^5 sigma2 sigma3 (T(2,5)#unknots, n=4) =", knot_det([(1, False)] * 5 + [(2, False), (3, False)], 4))

    W = {"p": F2C.WP, "n": F2C.WN}
    NB = {Y: branches(W[Y]) for Y in W}
    dfree = {Y: [knot_det(b, 3) for b in NB[Y]] for Y in W}
    print("\n== free nucleons: det per branch (averaged letters -> sigma / sigma^-1) ==")
    for Y in W:
        print(f"  {Y}: {[int(x) for x in dfree[Y]]}  mean {sum(dfree[Y]) / 4}")

    nuclei = {"2H": "pn", "3H": "pnn", "3He": "ppn", "4He": "ppnn"}
    res = {}
    for T in ("T1", "T2"):
        print(f"\n== bound, coupler {T} ==")
        res[T] = {}
        for nm, order in nuclei.items():
            k = len(order); n = 3 * k
            cw = coupler(T, k)
            vals = []
            for combo in itertools.product(*[range(4) for _ in order]):
                word = []
                for i, (Y, bi) in enumerate(zip(order, combo)):
                    word += shift(NB[Y][bi], 3 * i)
                db = knot_det(word + cw, n)
                df = prod(dfree[Y][bi] for Y, bi in zip(order, combo))
                vals.append((db, df))
            Bs = [ln(db / df) if db > 0 and df > 0 else None for db, df in vals]
            good = [b for b in Bs if b is not None]
            mean_ratio = sum((Fraction(db) / df for db, df in vals if df > 0), Fraction(0)) / len(vals)
            res[T][nm] = (mp.fsum(good) / len(good) if good else None, ln(mean_ratio) if mean_ratio > 0 else None)
            dist = {}
            for db, df in vals:
                dist[(int(db), int(df))] = dist.get((int(db), int(df)), 0) + 1
            print(f"  {nm} [{order}] {n} strands, {len(vals)} branches; (det bound, det free) -> count: "
                  + ", ".join(f"{k_}:{v}" for k_, v in sorted(dist.items())[:12])
                  + (" ..." if len(dist) > 12 else ""))
            fm = lambda v: "undefined" if v is None else mp.nstr(v, 8)
            print(f"     mean_branch ln(ratio) = {fm(res[T][nm][0])}   ln(mean ratio) = {fm(res[T][nm][1])}"
                  f"   zero-det branches {len(Bs) - len(good)} of {len(Bs)}")
        for idx, lab in ((0, "mean_branch ln ratio"), (1, "ln mean ratio")):
            b2 = res[T]["2H"][idx]
            if b2:
                print(f"  {T} ratios ({lab}): " + "  ".join(
                    f"{nm}/2H = {('undefined' if res[T][nm][idx] is None else mp.nstr(res[T][nm][idx] / b2, 6))}"
                    f" (AME {mp.nstr(mp.mpf(AME[nm].numerator) / AME[nm].denominator / (mp.mpf(AME['2H'].numerator) / AME['2H'].denominator), 5)})" for nm in ("3H", "3He", "4He")))


if __name__ == "__main__":
    main()
