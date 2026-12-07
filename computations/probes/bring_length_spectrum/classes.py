"""Count closed geodesics of Bring's surface by exact trace.

#unoriented closed geodesics with primitive length l0 and trace t
   = (30 / l0) * sum_{g in Gamma/{+-1}, tr g = +-t} len(axis(g) ∩ D),
where D is a Dirichlet domain of Delta2 = O^1/{+-1} (index 60 over Gamma, Gamma normal).
Lengths inside D are computed in the Klein model centred at the Dirichlet centre p.
Traces are exact (q5); geometry is floating point (mpmath, 40 digits).
"""
import math, sys
import mpmath as mp
from q5 import *
from enum_gamma import zphi_in_box, sqrt_K, enumerate_gamma

mp.mp.dps = 40
SPHI = mp.sqrt(mp.mpf(PHI.val()))


def kval(x):
    return mp.mpf(x.a.numerator) / x.a.denominator + mp.mpf(x.b.numerator) / x.b.denominator * mp.sqrt(5)


def mat(g):
    a, b, c, d = (kval(x) for x in g)
    s = SPHI
    return mp.matrix([[a + c * s, -b + d * s], [b + d * s, a - c * s]])


def mob(M, z):
    return (M[0, 0] * z + M[0, 1]) / (M[1, 0] * z + M[1, 1])


def enumerate_O1(C):
    """All g in O^1 (mod sign) with a^2+b^2+phi(c^2+d^2) <= C (displacement of i)."""
    sC = math.sqrt(C)
    half = F(1, 2)
    found = {}
    # a = x_e/2: |a| <= sC, |a'| <= 1
    for xe in zphi_in_box(-2 * sC, 2 * sC, -2, 2):
        a = xe * half
        av, avs = a.val(), a.sval()
        rb, rbs = math.sqrt(max(C - av * av, 0)), math.sqrt(max(1 - avs * avs, 0))
        for xi in zphi_in_box(-rb - av, rb - av, -rbs - avs, rbs - avs):
            b = a + xi
            bv, bvs = b.val(), b.sval()
            rem, rems = C - av * av - bv * bv, 1 - avs * avs - bvs * bvs
            if rem < -1e-9 or rems < -1e-9:
                continue
            pe = PHI * a
            pv, pvs = pe.val(), pe.sval()
            rc, rcs = math.sqrt(max(rem / PHI.val(), 0)), math.sqrt(max(rems * PHI.val(), 0))
            for xj in zphi_in_box(-rc - pv, rc - pv, -rcs - pvs, rcs - pvs):
                c = pe + xj
                d2 = (a * a + b * b - PHI * c * c - ONE) / PHI
                for d in sqrt_K(d2):
                    if not (d - pe).is_int():
                        continue
                    g = (a, b, c, d)
                    if qkey(qscale(-1, g)) in found:
                        continue
                    found[qkey(g)] = g
    return list(found.values())


def to_disk(z, p):
    if z is None:  # the point at infinity
        return mp.mpc(1)
    return (z - p) / (z - mp.conj(p))


def poinc_to_klein(w):
    return 2 * w / (1 + abs(w) ** 2)


def dirichlet(p, elems):
    """Half-planes x.u <= h of the Dirichlet domain at p, Klein model centred at p."""
    hs = []
    for g in elems:
        M = mat(g)
        q = mob(M, p)
        if abs(q - p) < mp.mpf(10) ** -20:
            continue
        w = to_disk(q, p)
        dist = 2 * mp.atanh(abs(w))
        u = w / abs(w)
        hs.append((u, mp.tanh(dist / 2)))
    return hs


def fixed_points(M):
    a, b, c, d = M[0, 0], M[0, 1], M[1, 0], M[1, 1]
    disc = mp.sqrt((a + d) ** 2 - 4)
    if abs(c) < mp.mpf(10) ** -30:
        return None, b / (d - a)
    return ((a - d) + disc) / (2 * c), ((a - d) - disc) / (2 * c)


def clip_len(A, B, hs):
    """Hyperbolic length of chord AB (Klein, endpoints on the circle) inside the polygon."""
    t0, t1 = mp.mpf(0), mp.mpf(1)
    dvec = B - A
    for u, h in hs:
        # (A + t dvec).u <= h  with z.u = Re(z conj u)
        au = mp.re(A * mp.conj(u)); du = mp.re(dvec * mp.conj(u))
        if abs(du) < mp.mpf(10) ** -35:
            if au > h:
                return mp.mpf(0)
            continue
        tt = (h - au) / du
        if du > 0:
            t1 = min(t1, tt)
        else:
            t0 = max(t0, tt)
        if t0 >= t1:
            return mp.mpf(0)
    # Klein distance between P = A + t0 d, Q = A + t1 d on chord with ends A (t=0), B (t=1)
    # d = 1/2 log( (t1 (1 - t0)) / (t0 (1 - t1)) )
    return mp.log((t1 * (1 - t0)) / (t0 * (1 - t1))) / 2


def count(C_dir, C_gamma, p, tmax):
    O1 = enumerate_O1(C_dir)
    hs = dirichlet(p, O1)
    gs = enumerate_gamma(C_gamma)
    acc = {}
    for g in gs:
        t = trd(g)
        if abs(t.val()) <= 2:
            continue
        key = (t.a, t.b) if t.val() > 0 else (-t.a, -t.b)
        if K(*key).val() > tmax:
            continue
        M = mat(g)
        z1, z2 = fixed_points(M)
        A = poinc_to_klein(to_disk(z1, p)); B = poinc_to_klein(to_disk(z2, p))
        acc[key] = acc.get(key, mp.mpf(0)) + clip_len(A, B, hs)
    return len(O1), len(hs), acc


if __name__ == "__main__":
    C_dir = float(sys.argv[1]); C_gamma = float(sys.argv[2]); tmax = float(sys.argv[3])
    p = mp.mpc(mp.mpf("0.1234"), mp.mpf("1.0731"))
    n1, nh, acc = count(C_dir, C_gamma, p, tmax)
    print(f"O1 elements for the Dirichlet domain: {n1}, half-planes {nh}")
    for key in sorted(acc, key=lambda kk: K(*kk).val()):
        t = K(*key)
        l = 2 * mp.acosh(kval(t) / 2)
        n = 30 * acc[key] / l
        print(f"t = {t!r:>12}  ℓ = {mp.nstr(l, 12):>14}   geodesics (if primitive) = {mp.nstr(n, 15)}")
